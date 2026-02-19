<template>
  <div class="home-page">
    <!-- Header with Login Icon -->
    <header class="home-header">
      <div class="header-content">
        <h1>Pradna Group</h1>
        <!-- Login Icon in Top Right -->
        <button class="login-icon-btn" @click="$emit('login')" title="Login">
          <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
            <circle cx="12" cy="7" r="4"></circle>
          </svg>
        </button>
      </div>
    </header>

    <!-- Main Content -->
    <main class="home-main">
      <!-- Pradna Group Hero Image -->
      <section class="hero-image-section">
        <div class="pradna-image-container">
          <svg class="pradna-placeholder-image" viewBox="0 0 800 400" xmlns="http://www.w3.org/2000/svg">
            <!-- Gradient Background -->
            <defs>
              <linearGradient id="bgGradient" x1="0%" y1="0%" x2="100%" y2="100%">
                <stop offset="0%" style="stop-color:#667eea;stop-opacity:1" />
                <stop offset="100%" style="stop-color:#764ba2;stop-opacity:1" />
              </linearGradient>
            </defs>

            <!-- Background -->
            <rect width="800" height="400" fill="url(#bgGradient)"/>

            <!-- Decorative circles -->
            <circle cx="100" cy="80" r="60" fill="rgba(255,255,255,0.1)"/>
            <circle cx="700" cy="320" r="80" fill="rgba(255,255,255,0.1)"/>

            <!-- Main text -->
            <text x="400" y="180" font-size="80" font-weight="bold" text-anchor="middle" fill="white" font-family="Arial, sans-serif">
              PRADNA
            </text>
            <text x="400" y="260" font-size="32" text-anchor="middle" fill="rgba(255,255,255,0.9)" font-family="Arial, sans-serif">
              Connecting Friendships
            </text>
            <text x="400" y="310" font-size="20" text-anchor="middle" fill="rgba(255,255,255,0.8)" font-family="Arial, sans-serif">
              A Platform for Everyone
            </text>
          </svg>
        </div>
      </section>

      <!-- Introduction Section -->
      <section class="intro-section">
        <h2>Welcome to Pradna</h2>
        <p>Pradna is a community platform designed to help you connect with friends, share moments, and build meaningful relationships.</p>
        <p class="sub-text">Join us today and be part of a growing community!</p>
      </section>
    </main>

    <!-- Footer with Friendship Quote -->
    <footer class="home-footer">
      <div class="footer-content">
        <p class="friendship-quote">
          "A friend is someone who knows all about you and still loves you." - Elbert Hubbard
        </p>
        <p class="copyright">&copy; 2026 Pradna Group. All rights reserved.</p>
      </div>
    </footer>
  </div>
</template>

<script>
export default {
  name: 'HomePage',
  emits: ['login']
}
</script>

<style scoped>
.home-page {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
  background-color: #f9f9f9;
}

.home-header {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 1.5rem 2rem;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.header-content {
  display: flex;
  justify-content: space-between;
  align-items: center;
  max-width: 1200px;
  margin: 0 auto;
}

.home-header h1 {
  margin: 0;
  font-size: 2rem;
  font-weight: bold;
}

.login-icon-btn {
  background: rgba(255, 255, 255, 0.2);
  border: 2px solid white;
  color: white;
  width: 50px;
  height: 50px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: all 0.3s ease;
}

.login-icon-btn:hover {
  background: rgba(255, 255, 255, 0.3);
  transform: scale(1.1);
}

.login-icon-btn:active {
  transform: scale(0.95);
}

.home-main {
  flex: 1;
  padding: 2rem;
  max-width: 1200px;
  margin: 0 auto;
  width: 100%;
  display: flex;
  flex-direction: column;
  gap: 2rem;
}

.hero-image-section {
  display: flex;
  justify-content: center;
  align-items: center;
  margin: 1rem 0;
}

.pradna-image-container {
  width: 100%;
  max-width: 800px;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
}

.pradna-placeholder-image {
  width: 100%;
  height: auto;
  display: block;
}

.intro-section {
  text-align: center;
  padding: 2rem;
  background: white;
  border-radius: 12px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
}

.intro-section h2 {
  color: #333;
  font-size: 2rem;
  margin-top: 0;
  margin-bottom: 1rem;
}

.intro-section p {
  color: #666;
  font-size: 1.1rem;
  line-height: 1.6;
  margin: 1rem 0;
}

.sub-text {
  color: #999;
  font-style: italic;
  font-size: 1rem !important;
}

.home-footer {
  background: #2c3e50;
  color: white;
  padding: 2rem;
  margin-top: auto;
}

.footer-content {
  max-width: 1200px;
  margin: 0 auto;
  text-align: center;
}

.friendship-quote {
  font-size: 1.2rem;
  font-style: italic;
  color: #ecf0f1;
  margin: 0 0 1rem 0;
  line-height: 1.8;
}

.copyright {
  font-size: 0.9rem;
  color: #95a5a6;
  margin: 0;
}

@media (max-width: 768px) {
  .header-content {
    flex-direction: column;
    gap: 1rem;
  }

  .home-header h1 {
    font-size: 1.5rem;
  }

  .intro-section h2 {
    font-size: 1.5rem;
  }

  .intro-section p {
    font-size: 1rem;
  }

  .friendship-quote {
    font-size: 1rem;
  }

  .home-main {
    padding: 1rem;
  }
}
</style>

