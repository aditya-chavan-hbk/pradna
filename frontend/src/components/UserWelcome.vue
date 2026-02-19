<template>
  <div class="user-welcome">
    <!-- Header -->
    <header class="user-header">
      <div class="header-content">
        <h1>Pradna - Your Community</h1>
        <div class="header-actions">
          <span class="user-info">Welcome, <strong>{{ username }}</strong></span>
          <button class="logout-btn" @click="handleLogout">Logout</button>
        </div>
      </div>
    </header>

    <!-- Main Content -->
    <main class="user-main">
      <!-- Welcome Section -->
      <section class="welcome-banner">
        <h2>Welcome to Pradna, {{ username }}!</h2>
        <p>Connect with friends, share your moments, and be part of our growing community.</p>
      </section>

      <!-- Features Grid -->
      <div class="features-grid">
        <!-- Friends Feed Card -->
        <div class="feature-card">
          <div class="card-icon">
            <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
            </svg>
          </div>
          <h3>Friends Feed</h3>
          <p>See updates from all your friends in one place</p>
          <button class="action-btn">Open Feed</button>
        </div>

        <!-- Friendships Card -->
        <div class="feature-card">
          <div class="card-icon friendship">
            <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
              <circle cx="9" cy="7" r="4"></circle>
              <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
              <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
            </svg>
          </div>
          <h3>Manage Friends</h3>
          <p>Add new friends or manage your friend list</p>
          <button class="action-btn">View Friends</button>
        </div>

        <!-- Share Moments Card -->
        <div class="feature-card">
          <div class="card-icon moments">
            <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
              <circle cx="8.5" cy="8.5" r="1.5"></circle>
              <polyline points="21 15 16 10 5 21"></polyline>
            </svg>
          </div>
          <h3>Share Moments</h3>
          <p>Post photos and updates with your friends</p>
          <button class="action-btn">Create Post</button>
        </div>

        <!-- Messages Card -->
        <div class="feature-card">
          <div class="card-icon messages">
            <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
              <circle cx="9" cy="10" r="1"></circle>
              <circle cx="12" cy="10" r="1"></circle>
              <circle cx="15" cy="10" r="1"></circle>
            </svg>
          </div>
          <h3>Direct Messages</h3>
          <p>Chat privately with your friends anytime</p>
          <button class="action-btn">Messages</button>
        </div>

        <!-- Profile Card -->
        <div class="feature-card">
          <div class="card-icon profile">
            <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
              <circle cx="12" cy="7" r="4"></circle>
            </svg>
          </div>
          <h3>My Profile</h3>
          <p>Manage your profile and preferences</p>
          <button class="action-btn">Edit Profile</button>
        </div>

        <!-- Settings Card -->
        <div class="feature-card">
          <div class="card-icon settings">
            <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <circle cx="12" cy="12" r="3"></circle>
              <path d="M12 1v6m0 6v6M4.22 4.22l4.24 4.24m5.08 5.08l4.24 4.24M1 12h6m6 0h6M4.22 19.78l4.24-4.24m5.08-5.08l4.24-4.24"></path>
            </svg>
          </div>
          <h3>Settings</h3>
          <p>Customize your account settings</p>
          <button class="action-btn">Settings</button>
        </div>
      </div>

      <!-- Friendship Quote Section -->
      <section class="quote-section">
        <h3>A Quote About Friendship</h3>
        <blockquote>
          "Friendship is the most important thing in the world. Share it, cherish it, and celebrate it every day."
        </blockquote>
        <p class="quote-author">— Pradna Community</p>
      </section>

      <!-- Quick Stats -->
      <section class="quick-stats">
        <div class="stat-box">
          <span class="stat-number">12</span>
          <span class="stat-label">Friends</span>
        </div>
        <div class="stat-box">
          <span class="stat-number">5</span>
          <span class="stat-label">Posts</span>
        </div>
        <div class="stat-box">
          <span class="stat-number">28</span>
          <span class="stat-label">Messages</span>
        </div>
      </section>
    </main>

    <!-- Footer -->
    <footer class="user-footer">
      <p>&copy; 2026 Pradna Group - Connecting Friendships. All rights reserved.</p>
    </footer>
  </div>
</template>

<script>
export default {
  name: 'UserWelcome',
  props: {
    username: {
      type: String,
      required: true
    }
  },
  emits: ['logout'],
  methods: {
    handleLogout() {
      if (confirm('Are you sure you want to logout?')) {
        this.$emit('logout')
      }
    }
  }
}
</script>

<style scoped>
.user-welcome {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
  background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
}

.user-header {
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  padding: 1.5rem 2rem;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.header-content {
  max-width: 1400px;
  margin: 0 auto;
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 2rem;
}

.user-header h1 {
  margin: 0;
  font-size: 2rem;
  font-weight: bold;
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 1.5rem;
}

.user-info {
  font-size: 1rem;
  opacity: 0.95;
}

.logout-btn {
  padding: 0.6rem 1.5rem;
  background: rgba(255, 255, 255, 0.2);
  color: white;
  border: 2px solid white;
  border-radius: 6px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s;
  font-size: 0.95rem;
}

.logout-btn:hover {
  background: rgba(255, 255, 255, 0.3);
  transform: translateY(-2px);
}

.user-main {
  flex: 1;
  max-width: 1400px;
  margin: 0 auto;
  width: 100%;
  padding: 2rem;
}

.welcome-banner {
  background: white;
  padding: 2rem;
  border-radius: 12px;
  margin-bottom: 2rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  border-left: 5px solid #667eea;
}

.welcome-banner h2 {
  margin: 0 0 0.5rem 0;
  color: #333;
  font-size: 1.8rem;
}

.welcome-banner p {
  margin: 0;
  color: #666;
  font-size: 1.05rem;
}

.features-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 1.5rem;
  margin-bottom: 2rem;
}

.feature-card {
  background: white;
  padding: 1.5rem;
  border-radius: 12px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  transition: all 0.3s;
  border-top: 4px solid #667eea;
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.feature-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
}

.card-icon {
  width: 60px;
  height: 60px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  border-radius: 10px;
  display: flex;
  align-items: center;
  justify-content: center;
  color: white;
}

.card-icon.friendship {
  background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
}

.card-icon.moments {
  background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
}

.card-icon.messages {
  background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
}

.card-icon.profile {
  background: linear-gradient(135deg, #fa709a 0%, #fee140 100%);
}

.card-icon.settings {
  background: linear-gradient(135deg, #30cfd0 0%, #330867 100%);
}

.feature-card h3 {
  margin: 0;
  color: #333;
  font-size: 1.1rem;
}

.feature-card p {
  margin: 0;
  color: #666;
  font-size: 0.9rem;
}

.action-btn {
  padding: 0.6rem 1rem;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  border-radius: 6px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s;
  align-self: flex-start;
}

.action-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(102, 126, 234, 0.4);
}

.quote-section {
  background: white;
  padding: 2rem;
  border-radius: 12px;
  margin-bottom: 2rem;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  border-left: 5px solid #f5576c;
  text-align: center;
}

.quote-section h3 {
  margin: 0 0 1rem 0;
  color: #333;
  font-size: 1.3rem;
}

.quote-section blockquote {
  margin: 0 0 1rem 0;
  font-size: 1.2rem;
  font-style: italic;
  color: #666;
  line-height: 1.6;
}

.quote-author {
  margin: 0;
  color: #999;
  font-size: 0.95rem;
}

.quick-stats {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
  gap: 1.5rem;
  margin-bottom: 2rem;
}

.stat-box {
  background: white;
  padding: 1.5rem;
  border-radius: 12px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  text-align: center;
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
  align-items: center;
  justify-content: center;
}

.stat-number {
  font-size: 2.5rem;
  font-weight: bold;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.stat-label {
  color: #666;
  font-size: 0.95rem;
  font-weight: 500;
}

.user-footer {
  background: #2c3e50;
  color: white;
  text-align: center;
  padding: 1.5rem;
  margin-top: 2rem;
}

.user-footer p {
  margin: 0;
  font-size: 0.9rem;
}

@media (max-width: 768px) {
  .header-content {
    flex-direction: column;
    align-items: flex-start;
    gap: 1rem;
  }

  .user-header h1 {
    font-size: 1.5rem;
  }

  .header-actions {
    flex-direction: column;
    gap: 1rem;
    width: 100%;
  }

  .user-info {
    width: 100%;
  }

  .logout-btn {
    width: 100%;
  }

  .user-main {
    padding: 1rem;
  }

  .features-grid {
    grid-template-columns: 1fr;
  }

  .quick-stats {
    grid-template-columns: 1fr;
  }

  .welcome-banner h2 {
    font-size: 1.5rem;
  }

  .quote-section blockquote {
    font-size: 1rem;
  }
}
</style>

