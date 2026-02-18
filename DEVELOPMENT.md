# Development Guide - Pradna Web Application

## 🎯 Project Overview

Pradna is a full-stack web application with:
- **Backend**: Spring Boot 3.2 REST API (Java 11)
- **Frontend**: Vue.js 3 with Vite (JavaScript ES6+)
- **Build System**: Maven multi-module project
- **Database**: H2 (in-memory, can be switched to PostgreSQL/MySQL)

## 📂 Adding New Features

### Adding a New Backend Endpoint

1. **Create a new Controller**

```java
package com.pradna.controller;

import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/users")
public class UserController {

    @GetMapping
    public List<User> getAllUsers() {
        // Implementation
    }

    @GetMapping("/{id}")
    public User getUserById(@PathVariable Long id) {
        // Implementation
    }

    @PostMapping
    public User createUser(@RequestBody User user) {
        // Implementation
    }
}
```

2. **Create Entity Class**

```java
package com.pradna.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "users")
public class User {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    private String name;
    private String email;
    
    // Getters and setters
}
```

3. **Create Repository**

```java
package com.pradna.repository;

import com.pradna.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UserRepository extends JpaRepository<User, Long> {
    User findByEmail(String email);
}
```

4. **Create Service**

```java
package com.pradna.service;

import com.pradna.entity.User;
import com.pradna.repository.UserRepository;
import org.springframework.stereotype.Service;

@Service
public class UserService {
    private final UserRepository userRepository;
    
    public UserService(UserRepository userRepository) {
        this.userRepository = userRepository;
    }
    
    public User getUserById(Long id) {
        return userRepository.findById(id).orElse(null);
    }
}
```

### Adding a New Frontend Component

1. **Create Vue Component**

```vue
<!-- src/components/UserList.vue -->
<template>
  <div class="user-list">
    <h2>Users</h2>
    <div v-if="loading" class="loading">Loading...</div>
    <ul v-else class="list">
      <li v-for="user in users" :key="user.id">
        {{ user.name }} ({{ user.email }})
      </li>
    </ul>
  </div>
</template>

<script>
export default {
  name: 'UserList',
  data() {
    return {
      users: [],
      loading: true
    }
  },
  mounted() {
    this.fetchUsers()
  },
  methods: {
    fetchUsers() {
      fetch('/api/users')
        .then(response => response.json())
        .then(data => {
          this.users = data
          this.loading = false
        })
        .catch(error => {
          console.error('Error:', error)
          this.loading = false
        })
    }
  }
}
</script>

<style scoped>
.user-list {
  padding: 2rem;
}

.list {
  list-style: none;
  padding: 0;
}

.list li {
  padding: 0.5rem;
  border-bottom: 1px solid #eee;
}
</style>
```

2. **Import in App.vue**

```vue
<script>
import UserList from './components/UserList.vue'

export default {
  components: {
    UserList
  }
}
</script>

<template>
  <UserList />
</template>
```

## 🔄 Development Workflow

### Step 1: Start Backend
```bash
cd backend/pradna-api
mvn spring-boot:run
```

### Step 2: Start Frontend (new terminal)
```bash
cd frontend
npm run dev
```

### Step 3: Make Changes
- Edit backend code → Spring Boot auto-restarts (requires devtools)
- Edit frontend code → Vite hot reload (automatic)

### Step 4: Test Changes
```bash
# Backend tests
cd backend/pradna-api
mvn test

# Frontend testing (optional, requires jest)
cd frontend
npm test
```

### Step 5: Commit Changes
```bash
git add .
git commit -m "Add feature description"
git push origin develop
```

## 📋 Backend Development Best Practices

### 1. Naming Conventions
```
Controllers:    UserController, ProductController
Services:       UserService, ProductService
Repositories:   UserRepository, ProductRepository
Entities:       User, Product
DTOs:           UserDTO, ProductDTO
```

### 2. Exception Handling
```java
@RestControllerAdvice
public class GlobalExceptionHandler {
    
    @ExceptionHandler(ResourceNotFoundException.class)
    public ResponseEntity<ErrorResponse> handleNotFound(
            ResourceNotFoundException ex) {
        return ResponseEntity.status(HttpStatus.NOT_FOUND)
            .body(new ErrorResponse(ex.getMessage()));
    }
}
```

### 3. Validation
```java
@PostMapping
public ResponseEntity<User> createUser(@Valid @RequestBody User user) {
    return ResponseEntity.ok(userService.save(user));
}

public class User {
    @NotBlank(message = "Name is required")
    private String name;
    
    @Email(message = "Email should be valid")
    private String email;
}
```

### 4. Documentation
```java
/**
 * Get user by ID
 * @param id User ID
 * @return User object
 * @throws ResourceNotFoundException if user not found
 */
@GetMapping("/{id}")
public User getUserById(@PathVariable Long id) {
    // Implementation
}
```

## 🎨 Frontend Development Best Practices

### 1. Component Structure
```
components/
├── common/
│   ├── Header.vue
│   ├── Footer.vue
│   └── Navbar.vue
├── user/
│   ├── UserList.vue
│   ├── UserForm.vue
│   └── UserDetail.vue
└── product/
    ├── ProductList.vue
    └── ProductCard.vue
```

### 2. Reactive Data
```vue
<script>
import { ref, computed } from 'vue'

export default {
  setup() {
    const count = ref(0)
    
    const doubled = computed(() => count.value * 2)
    
    return { count, doubled }
  }
}
</script>
```

### 3. API Calls
```javascript
// Create api.js helper
export const apiCall = async (endpoint, options = {}) => {
  const response = await fetch(`/api${endpoint}`, {
    headers: {
      'Content-Type': 'application/json',
      ...options.headers
    },
    ...options
  })
  
  if (!response.ok) throw new Error(response.statusText)
  return response.json()
}
```

### 4. Error Handling
```vue
<template>
  <div v-if="error" class="error">{{ error }}</div>
  <div v-else-if="loading">Loading...</div>
  <div v-else>{{ data }}</div>
</template>

<script>
export default {
  data() {
    return {
      data: null,
      loading: true,
      error: null
    }
  },
  mounted() {
    this.fetchData()
  },
  methods: {
    async fetchData() {
      try {
        this.error = null
        const response = await fetch('/api/data')
        if (!response.ok) throw new Error('Failed to fetch')
        this.data = await response.json()
      } catch (err) {
        this.error = err.message
      } finally {
        this.loading = false
      }
    }
  }
}
</script>
```

## 🧪 Testing

### Backend Testing
```java
@SpringBootTest
public class UserControllerTest {
    @Autowired
    private MockMvc mockMvc;
    
    @Test
    public void testGetAllUsers() throws Exception {
        mockMvc.perform(get("/api/users"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$", hasSize(greaterThan(0))));
    }
}
```

### Frontend Testing (Optional)
```javascript
// tests/UserList.spec.js
import { mount } from '@vue/test-utils'
import UserList from '@/components/UserList.vue'

describe('UserList.vue', () => {
  it('renders list of users', async () => {
    const wrapper = mount(UserList)
    expect(wrapper.find('h2').text()).toBe('Users')
  })
})
```

## 🔐 Security Considerations

1. **Input Validation**
   - Validate all user inputs
   - Use @Valid for backend validation
   - Sanitize data before storing

2. **CORS**
   - Configure appropriate CORS headers
   - Limit allowed origins in production

3. **Authentication** (if needed)
   - Use Spring Security for backend
   - Store tokens securely in frontend

4. **Environment Variables**
   - Never commit sensitive data
   - Use `.env` files for configuration

## 📊 Database Migrations

To add database migrations (using Flyway):

1. Add dependency to pom.xml
2. Create migration files in `src/main/resources/db/migration/`
3. Follow naming: `V1__Initial_schema.sql`

## 🚀 Performance Tips

### Backend
- Use pagination for large datasets
- Implement caching with Spring Cache
- Optimize queries with proper indexing
- Use lazy loading for relationships

### Frontend
- Lazy load components
- Use v-show for frequently toggled elements
- Implement virtual scrolling for large lists
- Optimize images and assets

## 📚 Resources

- **Spring Boot Guide**: https://spring.io/guides
- **Vue.js Guide**: https://vuejs.org/guide/
- **REST API Design**: https://restfulapi.net/
- **Maven Guide**: https://maven.apache.org/guides/

## ❓ Common Issues & Solutions

### Issue: Backend doesn't reload on code changes
**Solution**: Add spring-boot-devtools dependency

```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-devtools</artifactId>
    <scope>runtime</scope>
    <optional>true</optional>
</dependency>
```

### Issue: CORS errors in browser
**Solution**: Check PradnaApiApplication.java CORS configuration

### Issue: Frontend can't find backend
**Solution**: Ensure proxy is configured in vite.config.js

---

Happy developing! 🚀

