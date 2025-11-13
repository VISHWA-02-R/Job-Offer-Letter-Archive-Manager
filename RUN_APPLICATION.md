# How to Run the Job Tracker Application

## 🚀 Quick Start

### Option 1: Run with Maven (Recommended for Development)

```bash
mvn spring-boot:run
```

The application will start on **http://localhost:8081**

### Option 2: Run with Docker

```bash
# Build the image
docker build -f src/Dockerfile -t jobtracker-backend:latest .

# Run the container
docker run -p 8081:8081 jobtracker-backend:latest
```

### Option 3: Run with Docker Compose

```bash
docker-compose up -d
```

### Option 4: Build JAR and Run

```bash
# Build the JAR
mvn clean package

# Run the JAR
java -jar target/jobtracker-backend-1.0.0.jar
```

## 🌐 Access the Application

Once the application is running, access it at:

- **Main Application**: http://localhost:8081
- **API Endpoints**: http://localhost:8081/api
- **H2 Database Console**: http://localhost:8081/h2-console

## 📋 Prerequisites

- Java 21 or higher
- Maven 3.6+ (for Maven commands)
- Docker (for Docker options)

## 🔍 Verify Application is Running

### Check if port 8081 is in use:
```bash
# Windows
netstat -ano | findstr :8081

# Linux/Mac
lsof -i :8081
```

### Check application logs:
The application will display startup logs in the console. Look for:
```
Started JobTrackerApplication in X.XXX seconds
```

## 🛠 Troubleshooting

### Port 8081 already in use:
```bash
# Windows - Find process using port 8081
netstat -ano | findstr :8081

# Kill the process (replace PID with actual process ID)
taskkill /PID <PID> /F

# Linux/Mac - Find and kill process
lsof -ti:8081 | xargs kill -9
```

### Application won't start:
1. Check Java version: `java -version` (should be 21+)
2. Check Maven is installed: `mvn -version`
3. Clean and rebuild: `mvn clean install`
4. Check for errors in console output

### Frontend not loading:
1. Ensure backend is running on port 8081
2. Check browser console for errors
3. Verify `src/main/resources/static/` contains frontend files
4. Clear browser cache

## 📝 Development Notes

- The application uses H2 in-memory database (data is lost on restart)
- Frontend is automatically served from `src/main/resources/static/`
- API is accessible at `/api` endpoints
- CORS is enabled for all origins

## 🎯 Quick Commands Reference

```bash
# Run application
mvn spring-boot:run

# Build application
mvn clean package

# Run tests
mvn test

# Clean build
mvn clean install

# Stop application
Press Ctrl+C in the terminal
```

