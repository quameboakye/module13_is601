# Module 13 Project Reflection

## Introduction

Module 13 focused on developing, testing, containerizing, securing, and deploying a FastAPI application with JWT authentication, database integration, frontend pages, and automated CI/CD.

The project brought together Python, FastAPI, SQLAlchemy, Pydantic, PostgreSQL, Redis, JWT authentication, Pytest, Playwright, Docker, GitHub Actions, Trivy, and Docker Hub.

The main objective was to develop an application with user registration and authentication, protect calculation endpoints, test the application, and establish an automated workflow for security scanning and deployment.

## Application Development

FastAPI was used to develop the application's API endpoints and frontend pages. SQLAlchemy manages database operations, while Pydantic schemas handle data validation and serialization.

The application includes user registration, login, access tokens, refresh tokens, and protected calculation endpoints. The calculation functionality supports creating, listing, retrieving, updating, and deleting calculations.

Frontend pages were also implemented for the application home page, login, registration, and dashboard.

Working through the application structure helped me understand how routes, schemas, models, configuration, authentication, and supporting services interact. It also reinforced the importance of separating application responsibilities into appropriate modules.

## Database and Redis Integration

PostgreSQL was integrated as the application's relational database. SQLAlchemy was used to interact with the database and manage user and calculation records.

Redis was incorporated to support JWT token blacklist functionality.

I verified database connectivity from the application environment by executing a SQL query. I also tested Redis connectivity, and Redis returned a successful PING response.

These checks helped confirm that the application could communicate with its supporting services in the Docker environment.

## Authentication and Security

JWT authentication was implemented to protect application functionality. The application supports access tokens and refresh tokens, while Redis supports token blacklist operations.

User passwords are hashed using bcrypt rather than stored as plain text. Sensitive authentication configuration is supplied through environment variables.

This work helped me better understand token-based authentication, password protection, token expiration, and the importance of managing application secrets securely.

## Testing and Quality Assurance

Pytest was used to run the application's unit, integration, and end-to-end tests. Playwright was used for browser-based testing.

The latest verified local test run produced:

- **100 tests collected**
- **99 passed**
- **1 skipped**
- **0 failed**
- **66% total code coverage**

The skipped test is marked as a slow integration test and can be included using the `--run-slow` option.

The successful test run provided evidence that the implemented functionality passed the current automated test suite. The coverage result also identified an opportunity to improve testing by exercising more application code.

## Docker Containerization

Docker was used to package the application and its runtime dependencies into a container image.

The Dockerfile uses Python 3.11 slim as its base image. It installs the required dependencies, copies the application into the image, and configures the application to run as a non-root user.

A health check was configured to monitor the application's `/health` endpoint.

I built and ran the application locally using Docker Compose. I verified the application health endpoint, Swagger documentation, and OpenAPI specification. The application container reported a healthy status.

Docker Compose also configured PostgreSQL and Redis as supporting services, with the application communicating with them over the Docker network.

This experience improved my understanding of container images, service dependencies, container networking, health checks, and running a multi-service application.

## Security Scanning

Trivy was integrated into the CI/CD workflow to scan the Docker image for HIGH and CRITICAL vulnerabilities.

During troubleshooting, I investigated vulnerability findings in the image and reviewed the installed dependency versions and image metadata. I updated the relevant configuration and rebuilt the image.

The final local Trivy scan completed with zero HIGH or CRITICAL vulnerabilities. The GitHub Actions security job also completed successfully.

This process demonstrated the importance of reviewing security scan findings, checking dependency versions, and verifying the final image rather than relying only on application tests.

## CI/CD and Deployment

GitHub Actions was configured to automate testing, security scanning, and deployment.

The workflow contains three main jobs:

1. **Test:** Installs dependencies, starts the required PostgreSQL and Redis services, and runs the automated test suite.
2. **Security:** Builds the Docker image and scans it with Trivy for HIGH and CRITICAL vulnerabilities.
3. **Deploy:** Publishes the Docker image to Docker Hub after the preceding jobs succeed.

The workflow completed successfully for all three jobs: test, security, and deploy.

The deployment workflow publishes the image using both the `latest` tag and a commit-specific tag. Docker Hub credentials are supplied through GitHub repository secrets rather than being written directly into the workflow file.

I independently pulled the published `slasha1982/module13_is601:latest` image from Docker Hub and ran it in a separate container connected to the Module 13 Docker network.

The independent container reported a healthy status, and its `/health` endpoint returned HTTP 200 with the expected response:

`{"status":"ok"}`

This verified that the published image could be pulled and started successfully outside the original application container.

## Challenges and Lessons Learned

One of the main challenges was ensuring compatibility between application dependencies, Python, Docker, and the CI environment.

I also learned that local testing alone is not sufficient to establish deployment readiness. Automated testing, security scanning, and independent container verification each provide a different form of assurance.

Troubleshooting the Docker image and Trivy findings improved my understanding of dependency management, image contents, and vulnerability scanning.

Configuring GitHub Actions also strengthened my understanding of workflow dependencies, repository secrets, Docker image tagging, and automated publishing.

## Areas for Further Improvement

Although the current test suite passes and the CI/CD workflow completes successfully, there are areas I would improve further:

- Increase code coverage beyond the current 66%.
- Expand tests for authentication, token refresh, and token blacklist edge cases.
- Add further tests for error handling and invalid requests.
- Continue monitoring dependency vulnerabilities and updating packages when necessary.
- Improve application logging and operational monitoring.
- Continue verifying published Docker images after deployment.

## Conclusion

Module 13 provided practical experience in developing, testing, containerizing, securing, and deploying a FastAPI application with JWT authentication.

I gained a better understanding of how FastAPI, PostgreSQL, Redis, SQLAlchemy, JWT authentication, Docker, Playwright, and GitHub Actions work together in a modern application environment.

The successful local test run, Docker container health checks, Trivy security scan, and GitHub Actions test, security, and deployment jobs represent important milestones in the project.

Overall, the module strengthened my understanding of backend development, authentication, automated testing, containerization, application security, and CI/CD practices. It also highlighted the importance of continuous improvement through stronger test coverage, security maintenance, and deployment verification.
