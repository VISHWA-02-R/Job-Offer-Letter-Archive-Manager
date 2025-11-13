# 🚀 Quick Start Guide - Job Tracker Application

## ✅ Application is Starting!

The Spring Boot application is being started. It should be available in a few seconds.

## 🌐 Access Your Application

Once started, open your web browser and navigate to:

### **Main Application (Frontend)**
```
http://localhost:8081
```

### **API Endpoints**
```
http://localhost:8081/api
```

### **H2 Database Console**
```
http://localhost:8081/h2-console
```

## 🎯 What You Can Do

1. **Register a New Account**
   - Click "Create Account"
   - Enter your email and password (min 6 characters)
   - Register

2. **Login**
   - Use your registered email and password
   - Login to access the dashboard

3. **Track Job Applications**
   - Add new job applications
   - Update application status
   - View statistics
   - Edit or delete applications

## 🛠 How to Run (If Needed)

### Windows:
```bash
# Option 1: Use the run script
run.bat

# Option 2: Use Maven directly
mvn spring-boot:run
```

### Linux/Mac:
```bash
# Option 1: Use the run script
chmod +x run.sh
./run.sh

# Option 2: Use Maven directly
mvn spring-boot:run
```

### Docker:
```bash
# Build and run with Docker
docker build -f src/Dockerfile -t jobtracker-backend:latest .
docker run -p 8081:8081 jobtracker-backend:latest

# Or use Docker Compose
docker-compose up -d
```

## 🔍 Check if Application is Running

### Windows PowerShell:
```powershell
netstat -ano | Select-String ":8081"
```

### Windows CMD:
```cmd
netstat -ano | findstr :8081
```

### Linux/Mac:
```bash
lsof -i :8081
```

## 🐛 Troubleshooting

### Application Not Starting?
1. Check if port 8081 is already in use
2. Verify Java 21 is installed: `java -version`
3. Verify Maven is installed: `mvn -version`
4. Check console for error messages

### Port Already in Use?
```bash
# Windows - Find and kill process
netstat -ano | findstr :8081
taskkill /PID <PID> /F

# Linux/Mac
lsof -ti:8081 | xargs kill -9
```

### Frontend Not Loading?
1. Ensure backend is running on port 8081
2. Clear browser cache
3. Check browser console for errors
4. Verify you're accessing http://localhost:8081

## 📝 Notes

- **Database**: H2 in-memory database (data is lost when application stops)
- **Port**: 8081
- **Frontend**: Automatically served from Spring Boot
- **CORS**: Enabled for all origins

## 🎉 You're All Set!

The application should now be running. Open your browser and go to **http://localhost:8081** to start using the Job Tracker!

---

**Need Help?** Check `RUN_APPLICATION.md` for detailed instructions.

