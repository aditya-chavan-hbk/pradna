<template>
  <div id="app" class="app-container">
    <header class="app-header">
      <h1>Pradna - Full Stack Application</h1>
      <nav class="app-nav">
        <a href="#home">Home</a>
        <a href="#about">About</a>
        <a href="#contact">Contact</a>
      </nav>
    </header>

    <main class="app-main">
      <section class="hero">
        <h2>Welcome to Pradna</h2>
        <p>A modern full-stack application with Java backend and Vue.js frontend</p>
        <button @click="fetchData" class="btn-primary">Load Data from Backend</button>
      </section>

      <section v-if="data" class="data-section">
        <h3>Backend Response:</h3>
        <pre>{{ JSON.stringify(data, null, 2) }}</pre>
      </section>

      <HelloWorld />
    </main>

    <footer class="app-footer">
      <p>&copy; 2026 Pradna Project. All rights reserved.</p>
    </footer>
  </div>
</template>

<script>
import HelloWorld from './components/HelloWorld.vue'

export default {
  name: 'App',
  components: {
    HelloWorld
  },
  data() {
    return {
      data: null
    }
  },
  methods: {
    fetchData() {
      fetch('http://localhost:8080/api/hello')
        .then(response => response.json())
        .then(data => {
          this.data = data
          console.log('Data from backend:', data)
        })
        .catch(error => {
          console.error('Error fetching data:', error)
          alert('Could not connect to backend. Make sure the Java server is running on port 8080')
        })
    }
  }
}
</script>

<style scoped>
.app-container {
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
  display: flex;
  flex-direction: column;
  min-height: 100vh;
  margin: 0;
  padding: 0;
}

.app-header {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 2rem;
  text-align: center;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.app-header h1 {
  margin: 0 0 1rem 0;
  font-size: 2.5rem;
}

.app-nav {
  display: flex;
  justify-content: center;
  gap: 2rem;
}

.app-nav a {
  color: white;
  text-decoration: none;
  font-weight: 500;
  transition: opacity 0.3s;
}

.app-nav a:hover {
  opacity: 0.8;
}

.app-main {
  flex: 1;
  padding: 2rem;
  max-width: 1200px;
  margin: 0 auto;
  width: 100%;
}

.hero {
  text-align: center;
  padding: 2rem 0;
}

.hero h2 {
  font-size: 2rem;
  margin-bottom: 1rem;
  color: #333;
}

.hero p {
  font-size: 1.1rem;
  color: #666;
  margin-bottom: 2rem;
}

.btn-primary {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 0.8rem 2rem;
  border: none;
  border-radius: 4px;
  font-size: 1rem;
  cursor: pointer;
  transition: transform 0.2s, box-shadow 0.2s;
}

.btn-primary:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(102, 126, 234, 0.4);
}

.data-section {
  background: #f5f5f5;
  padding: 1.5rem;
  border-radius: 4px;
  margin-top: 2rem;
}

.data-section h3 {
  color: #333;
  margin-top: 0;
}

.data-section pre {
  background: white;
  padding: 1rem;
  border-radius: 4px;
  overflow-x: auto;
  border: 1px solid #ddd;
}

.app-footer {
  background: #333;
  color: white;
  text-align: center;
  padding: 2rem;
  margin-top: 2rem;
}

.app-footer p {
  margin: 0;
}
</style>

