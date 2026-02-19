<template>
  <div class="admin-welcome">
    <!-- Header -->
    <header class="admin-header">
      <div class="header-content">
        <h1>Pradna Admin Dashboard</h1>
        <div class="header-actions">
          <span class="user-info">Welcome, <strong>{{ username }}</strong> (Admin)</span>
          <button class="logout-btn" @click="handleLogout">Logout</button>
        </div>
      </div>
    </header>

    <!-- Main Content -->
    <main class="admin-main">
      <!-- Welcome Section -->
      <section class="welcome-banner">
        <h2>Welcome back, {{ username }}!</h2>
        <p>You are logged in as an Administrator with full access to the system.</p>
      </section>

      <!-- Dashboard Grid -->
      <div class="dashboard-grid">
        <!-- Users Management Card -->
        <div class="dashboard-card">
          <div class="card-icon">
            <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
              <circle cx="9" cy="7" r="4"></circle>
              <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
              <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
            </svg>
          </div>
          <h3>User Management</h3>
          <p>Manage all users and their permissions</p>
          <button class="action-btn">View Users</button>
        </div>

        <!-- System Analytics Card -->
        <div class="dashboard-card">
          <div class="card-icon analytics">
            <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <polyline points="12 3 20 7.5 20 16.5 12 21 4 16.5 4 7.5 12 3"></polyline>
              <line x1="12" y1="12" x2="20" y2="7.5"></line>
              <line x1="12" y1="12" x2="12" y2="21"></line>
              <line x1="12" y1="12" x2="4" y2="7.5"></line>
            </svg>
          </div>
          <h3>Analytics</h3>
          <p>View system statistics and reports</p>
          <button class="action-btn">View Analytics</button>
        </div>

        <!-- Settings Card -->
        <div class="dashboard-card">
          <div class="card-icon settings">
            <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <circle cx="12" cy="12" r="3"></circle>
              <path d="M12 1v6m0 6v6M4.22 4.22l4.24 4.24m5.08 5.08l4.24 4.24M1 12h6m6 0h6M4.22 19.78l4.24-4.24m5.08-5.08l4.24-4.24"></path>
            </svg>
          </div>
          <h3>Settings</h3>
          <p>Configure system settings and preferences</p>
          <button class="action-btn">Open Settings</button>
        </div>

        <!-- Reports Card -->
        <div class="dashboard-card">
          <div class="card-icon reports">
            <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
              <polyline points="14 2 14 8 20 8"></polyline>
              <line x1="12" y1="11" x2="12" y2="17"></line>
              <line x1="9" y1="14" x2="15" y2="14"></line>
            </svg>
          </div>
          <h3>Reports</h3>
          <p>Generate and download system reports</p>
          <button class="action-btn">Generate Report</button>
        </div>
      </div>

      <!-- Admin Info Section -->
      <section class="admin-info">
        <h3>Admin Privileges</h3>
        <ul>
          <li>✓ Full user management access</li>
          <li>✓ System configuration control</li>
          <li>✓ Analytics and reporting</li>
          <li>✓ Security settings management</li>
          <li>✓ Content moderation</li>
        </ul>
      </section>
    </main>

    <!-- Footer -->
    <footer class="admin-footer">
      <p>&copy; 2026 Pradna Group - Admin Panel. All rights reserved.</p>
    </footer>
  </div>
</template>

<script>
export default {
  name: 'AdminWelcome',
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
.admin-welcome {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
  background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
}

.admin-header {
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

.admin-header h1 {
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

.admin-main {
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

.dashboard-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 1.5rem;
  margin-bottom: 2rem;
}

.dashboard-card {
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

.dashboard-card:hover {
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

.card-icon.analytics {
  background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
}

.card-icon.settings {
  background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
}

.card-icon.reports {
  background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
}

.dashboard-card h3 {
  margin: 0;
  color: #333;
  font-size: 1.1rem;
}

.dashboard-card p {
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

.admin-info {
  background: white;
  padding: 2rem;
  border-radius: 12px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  border-left: 5px solid #43e97b;
}

.admin-info h3 {
  margin: 0 0 1.5rem 0;
  color: #333;
  font-size: 1.3rem;
}

.admin-info ul {
  list-style: none;
  padding: 0;
  margin: 0;
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 1rem;
}

.admin-info li {
  color: #666;
  font-size: 1rem;
  padding: 0.5rem 0;
}

.admin-footer {
  background: #2c3e50;
  color: white;
  text-align: center;
  padding: 1.5rem;
  margin-top: 2rem;
}

.admin-footer p {
  margin: 0;
  font-size: 0.9rem;
}

@media (max-width: 768px) {
  .header-content {
    flex-direction: column;
    align-items: flex-start;
    gap: 1rem;
  }

  .admin-header h1 {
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

  .admin-main {
    padding: 1rem;
  }

  .dashboard-grid {
    grid-template-columns: 1fr;
  }

  .welcome-banner h2 {
    font-size: 1.5rem;
  }
}
</style>

