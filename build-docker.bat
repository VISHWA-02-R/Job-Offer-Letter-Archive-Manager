@echo off
REM Build script for Docker image from src/Dockerfile (Windows)
REM This script builds the Docker image using the Dockerfile in src/ directory

echo Building Job Tracker Backend Docker image...
echo Using Dockerfile: src/Dockerfile
echo Build context: . (project root)
echo.

REM Build the Docker image
docker build -f src/Dockerfile -t jobtracker-backend:latest .

if %errorlevel% equ 0 (
    echo.
    echo Docker image built successfully!
    echo.
    echo To run the container:
    echo   docker run -p 8081:8081 jobtracker-backend:latest
    echo.
    echo Or use docker-compose:
    echo   docker-compose up
) else (
    echo.
    echo Docker build failed!
    exit /b 1
)

