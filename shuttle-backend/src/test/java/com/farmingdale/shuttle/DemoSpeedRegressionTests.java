package com.farmingdale.shuttle;

import com.farmingdale.shuttle.dto.ETAResponse;
import com.farmingdale.shuttle.dto.TripStopResponse;
import com.farmingdale.shuttle.entity.Trip;
import com.farmingdale.shuttle.repository.ShuttleRepository;
import com.farmingdale.shuttle.service.ETAService;
import com.farmingdale.shuttle.service.GPSLocationService;
import com.farmingdale.shuttle.service.TripFeedbackService;
import com.farmingdale.shuttle.service.TripService;
import com.farmingdale.shuttle.simulation.GPSSimulationService;
import com.farmingdale.shuttle.simulation.SimulationRoute;
import com.farmingdale.shuttle.simulation.SimulationRouteService;
import com.farmingdale.shuttle.simulation.SimulationState;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;

import java.math.BigDecimal;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class DemoSpeedRegressionTest {

    private static final Long SHUTTLE_ID = 1L;
    private static final Long TRIP_ID = 77L;

    // A long, straight segment lets us measure movement
    // without reaching the destination during one update.
    private static final List<List<Double>> WAYPOINTS =
            List.of(
                    List.of(40.0, -73.0),
                    List.of(40.0, -72.99)
            );

    @Mock
    private TripService tripService;

    @Mock
    private SimulationRouteService routeService;

    @Mock
    private GPSLocationService gpsLocationService;

    @Mock
    private ShuttleRepository shuttleRepository;

    @Mock
    private TripFeedbackService tripFeedbackService;

    // Used only to supply simulation states to ETAService.
    @Mock
    private GPSSimulationService statusProvider;

    private GPSSimulationService gpsService;
    private ETAService etaService;

    @BeforeEach
    void setUp() {

        gpsService = new GPSSimulationService(
                tripService,
                routeService,
                gpsLocationService,
                shuttleRepository,
                tripFeedbackService
        );

        etaService = new ETAService(
                statusProvider,
                tripService,
                routeService
        );
    }

    // Shared test route: Nold Hall -> Farmingdale LIRR.
    private void prepareRoute() {

        TripStopResponse start = new TripStopResponse(
                2L,
                "nold_hall",
                1L,
                BigDecimal.valueOf(40.0),
                BigDecimal.valueOf(-73.0),
                LocalTime.of(12, 20)
        );

        TripStopResponse destination = new TripStopResponse(
                1L,
                "farmingdale_lirr",
                2L,
                BigDecimal.valueOf(40.0),
                BigDecimal.valueOf(-72.99),
                LocalTime.of(12, 30)
        );

        when(tripService.getStopsForTrip(TRIP_ID))
                .thenReturn(List.of(start, destination));

        when(routeService.getRoute(2L, 1L))
                .thenReturn(
                        new SimulationRoute(2L, 1L, WAYPOINTS)
                );
    }

    // Prepares the repository responses used when starting trips.
    private void prepareShuttle(Long shuttleId) {

        when(shuttleRepository.existsById(shuttleId))
                .thenReturn(true);

        when(tripService.getTripById(TRIP_ID))
                .thenReturn(Optional.of(mock(Trip.class)));
    }

    // 1. Five-times speed should produce about one-fifth ETA.
    @Test
    void fiveXSpeedReducesETA() {

        prepareRoute();

        SimulationState normal = new SimulationState(
                SHUTTLE_ID, TRIP_ID, WAYPOINTS, 30.0, 1
        );

        SimulationState demo = new SimulationState(
                SHUTTLE_ID, TRIP_ID, WAYPOINTS, 30.0, 5
        );

        when(statusProvider.getSimulationStatus(SHUTTLE_ID))
                .thenReturn(normal, demo);

        ETAResponse normalETA =
                etaService.getETA(SHUTTLE_ID);

        ETAResponse demoETA =
                etaService.getETA(SHUTTLE_ID);

        assertEquals("EN_ROUTE", normalETA.status());
        assertEquals("EN_ROUTE", demoETA.status());

        assertEquals(
                normalETA.nextStopId(),
                demoETA.nextStopId()
        );

        // Both states start at exactly the same position.
        // Allow for Math.ceil rounding to whole seconds.
        assertEquals(
                (long) Math.ceil(normalETA.etaSeconds() / 5.0),
                demoETA.etaSeconds()
        );

        assertTrue(
                demoETA.etaSeconds() < normalETA.etaSeconds()
        );
    }

    // 2. Five-times speed advances five times farther per tick.
    @Test
    void fiveXSpeedIncreasesGPSMovement() {

        prepareRoute();
        prepareShuttle(1L);

        // A second shuttle allows both modes to run together.
        when(shuttleRepository.existsById(2L))
                .thenReturn(true);

        SimulationState normal =
                gpsService.startSimulation(1L, TRIP_ID, 1);

        SimulationState demo =
                gpsService.startSimulation(2L, TRIP_ID, 5);

        // Simulate one scheduled five-second update.
        gpsService.updateSimulations();

        assertEquals(1, normal.getSpeedMultiplier());
        assertEquals(5, demo.getSpeedMultiplier());

        // The test route is long enough that neither
        // shuttle reaches the next waypoint yet.
        assertEquals(0, normal.getCurrentWaypointIndex());
        assertEquals(0, demo.getCurrentWaypointIndex());

        double normalDistance =
                normal.getDistanceAlongSegmentMeters();

        double demoDistance =
                demo.getDistanceAlongSegmentMeters();

        assertTrue(normalDistance > 0);

        assertEquals(
                normalDistance * 5,
                demoDistance,
                0.001
        );

        assertTrue(normal.isRunning());
        assertTrue(demo.isRunning());
    }

    // 3. Old calls must continue starting at normal speed.
    @Test
    void defaultSimulationSpeedIsOneX() {

        prepareRoute();
        prepareShuttle(SHUTTLE_ID);

        SimulationState state =
                gpsService.startSimulation(
                        SHUTTLE_ID, TRIP_ID
                );

        assertEquals(1, state.getSpeedMultiplier());
        assertTrue(state.isRunning());
    }

    // 4. Unsupported speed multipliers must be rejected.
    @Test
    void invalidSpeedMultiplierIsRejected() {

        ResponseStatusException exception =
                assertThrows(
                        ResponseStatusException.class,
                        () -> gpsService.startSimulation(
                                SHUTTLE_ID, TRIP_ID, 10
                        )
                );

        assertEquals(
                HttpStatus.BAD_REQUEST,
                exception.getStatusCode()
        );

        verifyNoInteractions(gpsLocationService);
    }

    // 5. Manually stopping an accelerated trip
    // must not generate a feedback verification code.
    @Test
    void manualStopInDemoModeDoesNotGenerateFeedbackCode() {

        prepareRoute();
        prepareShuttle(SHUTTLE_ID);

        SimulationState state =
                gpsService.startSimulation(
                        SHUTTLE_ID, TRIP_ID, 5
                );

        gpsService.stopSimulation(SHUTTLE_ID);

        // Simulate another scheduled update.
        gpsService.updateSimulations();

        assertFalse(state.isRunning());

        verify(tripFeedbackService, never())
                .createFeedbackSession(anyLong(), anyLong());
    }
}
