# Farmingdale Shuttle Tracker

A full-stack shuttle tracking application developed by **Shuttle Squad** as a senior capstone project at **Farmingdale State College**. The system helps students check shuttle locations, routes, schedules, estimated arrival times, and available seating, while providing administrators with tools to manage shuttle operations.

> **Project status:** Completed academic prototype. GPS positions are simulated for demonstration and testing; this is not a live tracking feed from college vehicles.

## Features

### Student-facing

- Interactive map built with Leaflet and OpenStreetMap  
- Shuttle location updates and smooth marker animation  
- Shuttle routes, stops, and scheduled trip information  
- Estimated arrival times (ETAs)  
- Passenger occupancy and available-seat information  
- Service alerts and notification bell  
- Verified driver feedback and ratings

### Administrator-facing

- Database-backed administrator login and session management  
- Role-protected administrative API operations  
- Start/stop GPS trip simulation, including a **5× demonstration speed**  
- Update passenger boarding, exiting, and occupancy data  
- Create and deactivate service alerts  
- View administrative feedback information

## Technology stack

| Layer | Technology |
| :---- | :---- |
| Frontend | HTML, CSS, JavaScript, Leaflet, OpenStreetMap |
| Backend | Java 21, Spring Boot 4, Spring Web MVC |
| Security | Spring Security, session authentication, CSRF protection |
| Persistence | Spring Data JPA / Hibernate |
| Primary database | Supabase-hosted PostgreSQL |
| Standalone demo database | Embedded H2 |
| Testing and build | JUnit, Maven |
| Windows distribution | `jpackage` with bundled Java runtime |

## Architecture

```
Browser (HTML / CSS / JavaScript / Leaflet)
                  |
                REST API
                  |
         Spring Boot backend
     Controllers / Services / Security
                  |
            Spring Data JPA
                  |
      PostgreSQL (main application)
          or H2 (standalone demo)
```

The frontend polls backend endpoints for shuttle positions, ETAs, schedules, and alerts. An administrator can start a simulated trip; the backend advances the shuttle along predefined route waypoints and records GPS updates approximately every five seconds. The displayed map marker animates between updates.

## Shuttle service coverage

The application models shuttle operations involving these locations:

- Farmingdale LIRR station  
- Nold Hall  
- Aviation Center

The standalone demo includes the full project snapshot of **3 shuttles, 3 stops, 51 trips, and 109 schedule entries**. Some demo trip data is simulated and should not be treated as the college's current official timetable.

## Repository layout

```
Farmingdale-Shuttle-Tracker/
├── shuttle-backend/    # Spring Boot API, security, services, persistence and tests
├── shuttle-frontend/   # HTML, CSS and JavaScript frontend
├── docs/               # Project documentation
├── Testing/            # Test-related materials
├── supabase/           # Database-related project resources
└── README.md
```

## Run the main application locally

**Requirements:** JDK 21, a working PostgreSQL/Supabase database with the project schema and data, and an internet connection for map resources.

1. Clone the repository:

```sh
git clone https://github.com/abhiskeks31/Farmingdale-Shuttle-Tracker.git
cd Farmingdale-Shuttle-Tracker/shuttle-backend
```

2. Configure these environment variables with **your own** database credentials:

```
SUPABASE_DB_URL
SUPABASE_DB_USERNAME
SUPABASE_DB_PASSWORD
```

   The database URL must be a PostgreSQL JDBC URL. Do not commit secrets, local `.env` files, or production credentials.

3. Start the backend:

   ```powershell

   .\mvnw.cmd spring-boot:run

   ```

   On macOS/Linux, use `./mvnw spring-boot:run` instead.

4. Serve `shuttle-frontend/index.html` from a local development server. The original frontend is configured to use `http://localhost:8080/api`, and the backend CORS configuration permits the development origin `http://localhost:63342`. For the documented local setup, use that origin.

The backend exposes its REST API at `http://localhost:8080/api`.

> The primary application requires the configured PostgreSQL database. The Windows demo described below does **not** require a Supabase account or database credentials.

## Standalone Windows demo

A self-contained Windows build is available through [**GitHub Releases**](https://github.com/abhiskeks31/Farmingdale-Shuttle-Tracker/releases). Its source code is maintained separately on the [**`standalone-demo` branch**](https://github.com/abhiskeks31/Farmingdale-Shuttle-Tracker/tree/standalone-demo). The normal `main` branch remains PostgreSQL-backed.

### Run the demo

1. Download the Windows ZIP attachment from the relevant GitHub Release (**not** GitHub's automatically generated *Source code (zip)*).  
2. Extract the entire archive, including the `app` and `runtime` directories.  
3. Double-click `ShuttleTracker.exe`.  
4. The default browser opens the application at [**http\://localhost:8080**](http://localhost:8080).  
5. Keep the executable's console window open while using the application.

No separate Java installation, IntelliJ, Maven, or Supabase configuration is needed. Internet connectivity is required for OpenStreetMap tiles and external frontend resources.

The demo runs locally and uses a prepopulated H2 database. On first launch, it copies the starter database into the current user's Windows AppData directory; subsequent launches reuse that copy so changes can persist across sessions.

**Demo administrator credentials:** See the `README.txt` included with the Windows release package. These credentials are for the local demonstration only and must not be reused for production.

## Testing

The project was tested through automated backend tests and manual end-to-end verification, including:

- Authentication, authorization, session restoration, and CSRF handling  
- GPS simulation, route progression, ETA calculation, and trip controls  
- Occupancy management, service alerts, and driver feedback  
- Database schema and referential-integrity checks  
- Standalone Windows launching, frontend integration, and local H2 persistence  
- A portability check on a second Windows computer

Testing materials are stored in the repository's `Testing/` directory and related project documentation.

To run backend tests from `shuttle-backend`:

```powershell
.\mvnw.cmd test
```

&nbsp;

Some tests and integration workflows may require their configured database or test environment.

## Security and scope

- Administrative write operations require an authenticated administrator session.  
- CSRF protection is enabled for applicable state-changing requests.  
- Demo authentication and database files are separate from the live PostgreSQL configuration.  
- Shuttle locations in the prototype are **simulated**, not live vehicle telemetry.  
- The project is an academic prototype, not an officially operated college transit service.

## Team and project

**Team:** Shuttle Squad  
**Institution:** Farmingdale State College  
**Project:** Senior Capstone — Farmingdale Shuttle Tracker

This repository documents the team's design, implementation, integration, and testing of a web-based shuttle tracking information system.