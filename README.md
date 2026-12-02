# Module 13: FastAPI Application, JWT Authentication, Testing and CI/CD

## Project Overview

Module 13 implements a FastAPI application with user registration, JWT authentication, protected calculation endpoints, PostgreSQL database integration, Redis token management, frontend pages, automated testing, Docker containerization, security scanning, and continuous deployment.

The application uses PostgreSQL for persistent data storage and Redis for JWT token blacklist functionality.

## Repository

- **GitHub:** https://github.com/quameboakye/module13_is601
- **Docker Hub:** https://hub.docker.com/r/slasha1982/module13_is601
- **GitHub Actions:** https://github.com/quameboakye/module13_is601/actions/workflows/test.yml

## Technology Stack

- Python 3.11
- FastAPI
- SQLAlchemy 2
- Pydantic
- PostgreSQL 17
- Redis 7
- JWT authentication
- Password hashing with bcrypt
- Pytest and pytest-cov
- Playwright
- Docker and Docker Compose
- Docker Buildx
- GitHub Actions
- Trivy vulnerability scanning
- Docker Hub

## Application Features

- User registration and authentication.
- JWT access-token and refresh-token functionality.
- OAuth2 password authentication endpoint.
- Redis-backed token blacklist functionality.
- PostgreSQL database integration.
- SQLAlchemy user and calculation models.
- Pydantic request validation and response schemas.
- Protected calculation endpoints.
- Calculation creation, listing, retrieval, updating, and deletion.
- Frontend pages for the application.
- Unit, integration, and end-to-end tests.
- Docker containerization.
- Automated CI/CD with GitHub Actions.
- Trivy container vulnerability scanning.
- Automated Docker Hub image publishing.

## Project Structure

```text
module13_is601/
├── .github/
│   └── workflows/
│       └── test.yml
├── app/
│   ├── auth/
│   │   ├── dependencies.py
│   │   ├── jwt.py
│   │   └── redis.py
│   ├── core/
│   │   └── config.py
│   ├── models/
│   │   ├── calculation.py
│   │   └── user.py
│   ├── operations/
│   ├── schemas/
│   │   ├── auth.py
│   │   ├── base.py
│   │   ├── calculation.py
│   │   ├── token.py
│   │   └── user.py
│   ├── config.py
│   ├── database.py
│   ├── database_init.py
│   └── main.py
├── tests/
│   ├── e2e/
│   ├── integration/
│   ├── unit/
│   └── conftest.py
├── Dockerfile
├── docker-compose.yml
├── .dockerignore
├── requirements.txt
├── pytest.ini
├── README.md
└── REFLECTION.md
```

## Prerequisites

Install:

- Python 3.11
- Git
- Docker Engine
- Docker Compose

Verify the installations:

```bash
python3 --version
git --version
docker --version
docker compose version
```

## Clone the Repository

```bash
git clone https://github.com/quameboakye/module13_is601.git
cd module13_is601
```

## Python Environment Setup

Create and activate a virtual environment:

```bash
python3 -m venv venv
source venv/bin/activate
```

Install dependencies:

```bash
python -m pip install --upgrade pip
pip install -r requirements.txt
```

## Environment Configuration

The application uses environment-based configuration.

Important environment variables include:

| Variable | Purpose |
|---|---|
| DATABASE_URL | PostgreSQL connection URL |
| TEST_DATABASE_URL | Test database connection URL |
| REDIS_URL | Redis connection URL |
| JWT_SECRET_KEY | JWT access-token signing secret |
| JWT_REFRESH_SECRET_KEY | JWT refresh-token signing secret |
| ACCESS_TOKEN_EXPIRE_MINUTES | Access-token expiration |
| REFRESH_TOKEN_EXPIRE_DAYS | Refresh-token expiration |
| BCRYPT_ROUNDS | Password hashing cost |

The Docker Compose configuration supplies development values for these variables.

Do not use development credentials in production. Use strong, independently generated secrets and do not commit real credentials, `.env` files, or access tokens.

## Running the Application with Docker Compose

Build and start the application and its supporting services:

```bash
docker compose up -d --build
```

The Compose configuration starts four services:

| Service | Container | Host port |
|---|---|---:|
| FastAPI | module13-app | 8004 |
| PostgreSQL 17 | module13-postgres | 5435 |
| Redis 7 | module13-redis | 6380 |
| pgAdmin | module13-pgadmin | 5051 |

Open the application:

- Frontend: http://localhost:8004/
- Login: http://localhost:8004/login
- Registration: http://localhost:8004/register
- Dashboard: http://localhost:8004/dashboard
- Swagger API documentation: http://localhost:8004/docs
- OpenAPI specification: http://localhost:8004/openapi.json
- Health endpoint: http://localhost:8004/health
- pgAdmin: http://localhost:5051/

Check running containers:

```bash
docker compose ps
```

View application logs:

```bash
docker compose logs -f web
```

Stop the services:

```bash
docker compose down
```

## API Endpoints

### Frontend Pages

| Method | Endpoint | Purpose |
|---|---|---|
| GET | `/` | Application home page |
| GET | `/login` | Login page |
| GET | `/register` | Registration page |
| GET | `/dashboard` | User dashboard |

### Health

| Method | Endpoint | Purpose |
|---|---|---|
| GET | `/health` | Application health check |

### Authentication

| Method | Endpoint | Purpose |
|---|---|---|
| POST | `/auth/register` | Register a user |
| POST | `/auth/login` | Authenticate a user and obtain access and refresh tokens |
| POST | `/auth/token` | OAuth2 password-flow access token |

### Calculations

Calculation endpoints require an authenticated user.

| Method | Endpoint | Purpose |
|---|---|---|
| POST | `/calculations` | Create a calculation |
| GET | `/calculations` | List the authenticated user's calculations |
| GET | `/calculations/{calc_id}` | Retrieve a calculation |
| PUT | `/calculations/{calc_id}` | Update a calculation |
| DELETE | `/calculations/{calc_id}` | Delete a calculation |

The calculation endpoints associate records with the authenticated user and restrict access to that user's calculations.

## Manual API Testing

Open Swagger:

http://localhost:8004/docs

Suggested testing sequence:

1. Register a user with `POST /auth/register`.
2. Log in with `POST /auth/login`.
3. Obtain an OAuth2 access token through `POST /auth/token` when using the Swagger Authorize flow.
4. Authorize protected requests.
5. Create a calculation using `POST /calculations`.
6. List calculations using `GET /calculations`.
7. Retrieve a calculation using `GET /calculations/{calc_id}`.
8. Update a calculation using `PUT /calculations/{calc_id}`.
9. Delete a calculation using `DELETE /calculations/{calc_id}`.
10. Verify that unauthenticated requests and unauthorized access are rejected.

## Running the Tests

The project includes unit, integration, and end-to-end tests.

Run the test suite inside the application container:

```bash
docker compose exec web python -m pytest -v
```

Run the suite including slow tests:

```bash
docker compose exec web python -m pytest -v --run-slow
```

The pytest configuration generates terminal and HTML coverage reports.

The latest verified local test run produced:

- **100 tests collected**
- **99 passed**
- **1 skipped**
- **66% total code coverage**
- **0 failed tests**

The skipped test is a slow integration test that can be included with `--run-slow`.

## Docker Image

The application is built using the Python 3.11 slim base image.

The Dockerfile includes:

- Application dependency installation.
- Application source code.
- A non-root application user.
- Database initialization.
- Uvicorn application server.
- Container health check.

Build the local image:

```bash
docker build -t module13_is601:test .
```

The application listens on port 8000 inside the container.

## GitHub Actions CI/CD

The workflow is located at:

`.github/workflows/test.yml`

It runs automatically when changes are pushed to `main` or when a pull request targets `main`.

The pipeline contains three jobs.

### 1. Test

- Uses Python 3.11.
- Starts PostgreSQL 17 and Redis 7 services.
- Installs project dependencies.
- Installs Playwright and Chromium.
- Runs the automated test suite.
- Generates test and coverage reports.
- Uploads test reports as workflow artifacts.

### 2. Security

- Builds the Docker image.
- Runs Trivy vulnerability scanning.
- Checks for HIGH and CRITICAL vulnerabilities.
- Fails the job when qualifying vulnerabilities are detected.

The scan is configured to ignore unfixed vulnerabilities.

### 3. Deploy

- Runs after the test and security jobs succeed.
- Publishes images for pushes to `main`.
- Authenticates with Docker Hub using GitHub Actions secrets.
- Builds and pushes multi-platform Docker images.

The workflow publishes two image tags:

```text
slasha1982/module13_is601:latest
slasha1982/module13_is601:<commit-sha>
```

Configure these GitHub Actions secrets:

- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN`

Never place Docker Hub credentials directly in the workflow or application source code.

## Deployment Verification

The latest GitHub Actions workflow completed successfully.

The following pipeline stages passed:

- Test.
- Security.
- Deploy.

The successful workflow was triggered by commit:

`4b3bc4accc43835ea9910070e5b7d131e0136465`

The Docker Hub repository is:

https://hub.docker.com/r/slasha1982/module13_is601

The following tags were confirmed in Docker Hub:

- `latest`
- `4b3bc4accc43835ea9910070e5b7d131e0136465`

The published image was independently pulled:

```bash
docker pull slasha1982/module13_is601:latest
```

It was then started in a separate container using the Module 13 Docker network:

```bash
docker run -d \
  --name module13-dockerhub-test \
  --network module13_network \
  -p 8006:8000 \
  -e DATABASE_URL="postgresql://postgres:postgres@db:5432/fastapi_db" \
  -e REDIS_URL="redis://redis:6379/0" \
  -e JWT_SECRET_KEY="module13-test-secret-key-at-least-32-characters" \
  -e JWT_REFRESH_SECRET_KEY="module13-refresh-secret-key-at-least-32-chars" \
  slasha1982/module13_is601:latest
```

The independent Docker Hub container passed these checks:

| Verification | Result |
|---|---|
| Docker Hub image pull | Successful |
| Container startup | Successful |
| Container health check | Healthy |
| `/health` endpoint | HTTP 200 |
| Health response | `{"status":"ok"}` |

The health endpoint was tested with:

```bash
curl -i http://localhost:8006/health
```

The published image returned HTTP 200 with the expected JSON response.

## Security Considerations

Before production use:

- Generate strong, independent JWT secrets.
- Use secure database credentials.
- Store sensitive configuration in a secrets manager.
- Use HTTPS for external application traffic.
- Restrict database and Redis network access.
- Monitor dependencies and container vulnerabilities.
- Review authentication, authorization, and token expiration settings.
- Replace development credentials before deployment.

## Submission Checklist

- [x] FastAPI application implemented.
- [x] User registration and JWT authentication implemented.
- [x] Access-token and refresh-token functionality.
- [x] Redis-backed token blacklist functionality.
- [x] PostgreSQL database integration.
- [x] Protected calculation endpoints.
- [x] Frontend pages implemented.
- [x] Unit, integration, and end-to-end tests executed.
- [x] Local Docker image built successfully.
- [x] Local test suite completed with 99 passed and 1 skipped.
- [x] GitHub Actions test job passed.
- [x] GitHub Actions security job passed.
- [x] GitHub Actions deployment job passed.
- [x] Docker Hub image published.
- [x] Docker Hub image pulled independently.
- [x] Published image container reported healthy.
- [x] Published image health endpoint returned HTTP 200.
- [ ] Capture screenshots of the application and Swagger documentation.
- [ ] Capture screenshots of GitHub Actions and Docker Hub publication.
- [ ] Review REFLECTION.md.
- [ ] Confirm all documentation matches the final assignment requirements.

## Author

GitHub repository owner: `quameboakye`
