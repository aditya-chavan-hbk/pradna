<template>
  <div class="hello-world">
    <h2>Welcome Component</h2>
    <p>This is a simple Vue.js component demonstrating component reusability.</p>
    <div class="features">
      <h3>Features:</h3>
      <ul>
        <li>✓ Vue.js 3 Frontend</li>
        <li>✓ Java Spring Boot Backend</li>
        <li>✓ RESTful API Integration</li>
        <li>✓ Modern UI with Responsive Design</li>
        <li>✓ Component-based Architecture</li>
      </ul>
    </div>
  </div>
</template>

<script>
export default {
  name: 'HelloWorld',
  props: {
    msg: {
      type: String,
      default: 'Welcome to Pradna'
    }
  }
}
</script>

<style scoped>
.hello-world {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  margin: 2rem 0;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.hello-world h2 {
  color: #667eea;
  margin-top: 0;
  border-bottom: 2px solid #667eea;
  padding-bottom: 0.5rem;
}

.hello-world p {
  color: #666;
  font-size: 1.1rem;
}

.features h3 {
  color: #333;
  margin-bottom: 1rem;
}

.features ul {
  list-style: none;
  padding: 0;
}

.features li {
  padding: 0.5rem 0;
  color: #555;
  font-size: 1rem;
  border-bottom: 1px solid #eee;
}

.features li:last-child {
  border-bottom: none;
}
</style>

