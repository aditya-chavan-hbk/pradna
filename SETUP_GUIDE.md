# Pradna - Full Stack Web Application Setup Guide

## 📋 Project Structure

```
pradna/
├── pom.xml                          # Root Maven POM (Multi-module)
├── backend/
│   ├── pom.xml                      # Backend Parent POM
│   └── pradna-api/                  # Backend Application
│       ├── pom.xml
│       ├── src/
│       │   ├── main/
│       │   │   ├── java/com/pradna/
│       │   │   │   ├── PradnaApiApplication.java
│       │   │   │   ├── controller/
│       │   │   │   │   └── HelloController.java
│       │   │   │   ├── entity/
│       │   │   │   ├── repository/
│       │   │   │   └── service/
│       │   │   └── resources/
│       │   │       └── application.properties
│       │   └── test/
│       │       └── java/com/pradna/
│       └── target/
├── frontend/                        # Frontend Application (Vue.js)
│   ├── public/
│   ├── src/
│   │   ├── components/
│   │   ├── App.vue
│   │   └── main.js
│   ├── index.html
│   ├── vite.config.js
│   ├── package.json
│   └── node_modules/
├── docs/                            # Documentation
│   ├── API.md
│   ├── ARCHITECTURE.md
│   └── DEVELOPMENT.md
├── README.md
├── .gitignore
└── SETUP_GUIDE.md
```

## 🚀 Prerequisites

- **Java Development Kit (JDK)**: Version 11 or higher
  - Check: `java -version`
  - Download: https://adoptopenjdk.net/

- **Maven**: Version 3.6.0 or higher
  - Check: `mvn -version`
  - Download: https://maven.apache.org/download.cgi

- **Node.js**: Version 16 or higher (for frontend)
  - Check: `node -v`
  - Download: https://nodejs.org/

- **npm**: Version 7 or higher (comes with Node.js)
  - Check: `npm -v`

## 🔧 Development Setup

### 1. Clone the Repository

```bash
cd /Users/msadhu01/Documents/pradna
git checkout develop
```

### 2. Build Backend (Maven)

```bash
cd /Users/msadhu01/Documents/pradna

# Clean and install all modules
mvn clean install

# Or build specific module
mvn clean install -f backend/pom.xml
```

### 3. Run Backend Server

```bash
cd backend/pradna-api

# Start Spring Boot application
mvn spring-boot:run

# OR using Maven directly
mvn clean spring-boot:run

# The server will start on: http://localhost:8080
```

### 4. Setup Frontend

```bash
cd frontend

# Install dependencies
npm install

# Start development server
npm run dev

# The app will start on: http://localhost:3000 or http://localhost:5173
```

### 5. Open in Browser

Navigate to `http://localhost:3000` (or the Vite port shown in terminal)

## 📁 Directory Explanation

### Backend Structure
```
backend/
├── pradna-api/                  # Main Spring Boot application
│   ├── src/main/java/
│   │   └── com/pradna/
│   │       ├── PradnaApiApplication.java    # Entry point
│   │       ├── controller/                  # REST Controllers
│   │       ├── service/                     # Business Logic
│   │       ├── repository/                  # Data Access Layer
│   │       └── entity/                      # JPA Entities
│   ├── src/main/resources/
│   │   └── application.properties           # Configuration
│   ├── src/test/java/                       # Unit Tests
│   └── pom.xml                              # Maven Configuration
```

### Frontend Structure
```
frontend/
├── src/
│   ├── App.vue                  # Root Vue component
│   ├── main.js                  # Application entry point
│   └── components/              # Reusable Vue components
│       └── HelloWorld.vue
├── public/                      # Static assets
├── index.html                   # HTML template
├── vite.config.js              # Vite configuration
└── package.json                # NPM dependencies
```

## 🔌 API Endpoints

### Backend API (http://localhost:8080/api)

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/hello` | Returns greeting message |
| GET | `/api/health` | Health check status |
| GET | `/api/info` | Application information |

### Example Requests

```bash
# Health check
curl http://localhost:8080/api/health

# Get hello message
curl http://localhost:8080/api/hello

# Application info
curl http://localhost:8080/api/info
```

## 🛠 Common Commands

### Backend (Maven)

```bash
# Clean build
mvn clean

# Install dependencies
mvn install

# Run tests
mvn test

# Run the application
mvn spring-boot:run

# Build JAR
mvn package

# Skip tests during build
mvn clean install -DskipTests
```

### Frontend (npm)

```bash
# Install dependencies
npm install

# Development server with hot reload
npm run dev

# Build for production
npm run build

# Preview production build
npm run preview

# Update packages
npm update
```

## 🌐 CORS Configuration

The backend is configured to accept requests from:
- `http://localhost:3000` (npm dev server)
- `http://localhost:5173` (Vite dev server)

To add more origins, edit `backend/pradna-api/src/main/java/com/pradna/PradnaApiApplication.java`

## 📝 Configuration Files

### Backend Configuration
**File**: `backend/pradna-api/src/main/resources/application.properties`

```properties
spring.application.name=pradna-api
server.port=8080
spring.jpa.database-platform=org.hibernate.dialect.H2Dialect
spring.jpa.hibernate.ddl-auto=create-drop
spring.h2.console.enabled=true
```

### Frontend Configuration
**File**: `frontend/vite.config.js`

```javascript
export default defineConfig({
  plugins: [vue()],
  server: {
    port: 3000,
    proxy: {
      '/api': {
        target: 'http://localhost:8080',
        changeOrigin: true
      }
    }
  }
})
```

## 🐛 Troubleshooting

### Backend Issues

**Port 8080 already in use**
```bash
# Kill process using port 8080
lsof -ti:8080 | xargs kill -9

# Or change port in application.properties
server.port=8081
```

**Maven build fails**
```bash
# Clear Maven cache
rm -rf ~/.m2/repository

# Rebuild
mvn clean install
```

**Java version mismatch**
```bash
# Check Java version
java -version

# Ensure JAVA_HOME is set
export JAVA_HOME=/path/to/java11
```

### Frontend Issues

**Port 3000 already in use**
```bash
# Vite will automatically use next available port
# Or specify port in vite.config.js
server: { port: 3001 }
```

**Cannot connect to backend**
```bash
# Ensure backend is running on port 8080
curl http://localhost:8080/api/health

# Check proxy settings in vite.config.js
# Check CORS headers in backend
```

**Module not found errors**
```bash
# Clear node_modules and reinstall
rm -rf node_modules package-lock.json
npm install
```

## 📚 Additional Resources

- **Spring Boot Documentation**: https://spring.io/projects/spring-boot
- **Vue.js 3 Documentation**: https://vuejs.org/guide/introduction.html
- **Vite Documentation**: https://vitejs.dev/
- **Maven Documentation**: https://maven.apache.org/guides/
- **REST API Best Practices**: https://restfulapi.net/

## 🚢 Deployment

### Backend (JAR)
```bash
cd backend/pradna-api
mvn package
java -jar target/pradna-api-1.0.0.jar
```

### Frontend (Build)
```bash
cd frontend
npm run build
# Output in: frontend/dist/
```

## 📖 Git Workflow

All development happens in the `develop` branch:

```bash
# Switch to develop
git checkout develop

# Create feature branch
git checkout -b feature/your-feature

# Make changes and commit
git add .
git commit -m "Add your feature"

# Push to develop
git push origin feature/your-feature

# Create Pull Request
```

## ✅ Quick Start Checklist

- [ ] Java 11+ installed
- [ ] Maven 3.6+ installed
- [ ] Node.js 16+ installed
- [ ] Backend builds successfully
- [ ] Frontend dependencies installed
- [ ] Backend server runs on port 8080
- [ ] Frontend dev server runs on port 3000/5173
- [ ] Can access http://localhost:3000
- [ ] Click "Load Data from Backend" button works

## 🤝 Support

For issues or questions, please refer to:
1. Check logs in console
2. Review troubleshooting section above
3. Check specific module's README
4. Open issue in repository

---

**Happy coding! 🎉**

