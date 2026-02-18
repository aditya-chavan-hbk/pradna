# Pradna - Full Stack Application

A modern full-stack web application with a **Java Spring Boot backend** and **Vue.js 3 frontend**.

## Project Structure

```
pradna/
├── backend/
│   └── pradna-api/          # Java Spring Boot REST API
│       ├── src/
│       │   ├── main/
│       │   │   ├── java/com/pradna/
│       │   │   │   ├── PradnaApiApplication.java
│       │   │   │   └── controller/
│       │   │   │       └── HelloController.java
│       │   │   └── resources/
│       │   │       └── application.properties
│       │   └── test/
│       └── pom.xml
├── frontend/                # Vue.js 3 Application
│   ├── src/
│   │   ├── App.vue
│   │   ├── main.js
│   │   └── components/
│   │       └── HelloWorld.vue
│   ├── index.html
│   ├── vite.config.js
│   └── package.json
├── README.md
└── .gitignore
```

## Prerequisites

- **Java 11+** (for backend)
- **Node.js 16+** (for frontend)
- **npm** or **yarn** (for frontend package management)
- **Maven 3.6+** (for backend build)

## Backend Setup

### 1. Navigate to the backend directory

```bash
cd backend/pradna-api
```

### 2. Build the project

```bash
mvn clean install
```

### 3. Run the Spring Boot application

```bash
mvn spring-boot:run
```

The backend will start on `http://localhost:8080`

### Available API Endpoints

- `GET /api/hello` - Returns a greeting message with backend information
- `GET /api/health` - Health check endpoint
- `GET /api/info` - Application information

## Frontend Setup

### 1. Navigate to the frontend directory

```bash
cd frontend
```

### 2. Install dependencies

```bash
npm install
```

### 3. Run the development server

```bash
npm run dev
```

The frontend will start on `http://localhost:3000` or `http://localhost:5173` (depending on Vite configuration)

### Available Scripts

- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run preview` - Preview production build

## Full Stack Development Workflow

### 1. Start the Backend

```bash
cd backend/pradna-api
mvn spring-boot:run
```

### 2. Start the Frontend (in a new terminal)

```bash
cd frontend
npm run dev
```

### 3. Open in Browser

Navigate to `http://localhost:3000` to see the application

The frontend is configured with a proxy to the backend API at `http://localhost:8080`

## Technology Stack

### Backend
- **Framework**: Spring Boot 3.2.0
- **Language**: Java 11
- **Build Tool**: Maven
- **Database**: H2 (in-memory)
- **ORM**: Hibernate/JPA
- **API**: RESTful Web Services

### Frontend
- **Framework**: Vue.js 3
- **Build Tool**: Vite
- **Language**: JavaScript (ES6+)
- **Styling**: CSS 3
- **HTTP Client**: Fetch API

## CORS Configuration

The backend is configured to accept requests from:
- `http://localhost:3000`
- `http://localhost:5173`

## Project Features

✅ Full-stack architecture
✅ RESTful API endpoints
✅ Component-based Vue.js frontend
✅ CORS enabled for cross-origin requests
✅ Modern build tools (Maven + Vite)
✅ Responsive design
✅ Easy to extend

## Git Workflow

The project is set up with a `develop` branch for development work:

```bash
# Switch to develop branch
git checkout develop

# Make your changes
git add .
git commit -m "Your commit message"

# Push to remote
git push origin develop
```

## Environment Variables

### Backend
- `server.port=8080` - Backend server port

### Frontend
- Proxy configured in `vite.config.js` to `http://localhost:8080`

## Troubleshooting

### Backend won't start
- Ensure Java 11+ is installed: `java -version`
- Clear Maven cache: `mvn clean`
- Check if port 8080 is available

### Frontend won't load data
- Ensure backend is running on port 8080
- Check browser console for CORS errors
- Verify Vite proxy settings in `vite.config.js`

### Node modules issues
- Delete `node_modules` and `package-lock.json`
- Run `npm install` again

## Contributing

1. Create a new branch from `develop`
2. Make your changes
3. Commit with meaningful messages
4. Push and create a Pull Request

## License

ISC

## Author

Manoj Kumar Sadhula

## Support

For issues or questions, please open an issue in the GitHub repository.

---

Happy coding! 🚀
