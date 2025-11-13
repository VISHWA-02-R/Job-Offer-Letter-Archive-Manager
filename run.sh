#!/bin/bash

echo "Starting Job Tracker Application..."
echo ""
echo "The application will be available at:"
echo "  - Main Application: http://localhost:8081"
echo "  - API: http://localhost:8081/api"
echo "  - H2 Console: http://localhost:8081/h2-console"
echo ""
echo "Press Ctrl+C to stop the application"
echo ""

mvn spring-boot:run

