<template>
  <div class="login-modal-overlay" @click.self="$emit('close')">
    <div class="login-modal">
      <!-- Step 1: User Type Selection -->
      <div v-if="step === 'userType'" class="login-step">
        <button class="close-btn" @click="$emit('close')">×</button>
        <h2>Login to Pradna</h2>
        <p class="step-description">Select your account type:</p>

        <div class="user-type-selection">
          <button class="user-type-btn admin-btn" @click="selectUserType('admin')">
            <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
              <circle cx="12" cy="7" r="4"></circle>
            </svg>
            <span>Admin Login</span>
          </button>

          <button class="user-type-btn user-btn" @click="selectUserType('user')">
            <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
              <circle cx="12" cy="7" r="4"></circle>
            </svg>
            <span>User Login</span>
          </button>
        </div>

        <!-- Signup Button Below -->
        <button class="signup-link-btn" @click="$emit('switchToSignup')">
          Don't have an account? <strong>Sign Up Here</strong>
        </button>
      </div>

      <!-- Step 2: Login Form -->
      <div v-else-if="step === 'loginForm'" class="login-step">
        <button class="close-btn" @click="$emit('close')">×</button>
        <h2>{{ selectedUserType === 'admin' ? 'Admin' : 'User' }} Login</h2>
        <button class="back-btn" @click="step = 'userType'">← Back</button>

        <form @submit.prevent="submitLogin" class="login-form">
          <div class="form-group">
            <label for="group">Group/Team:</label>
            <select
              id="group"
              v-model="loginForm.group"
              required
              autofocus
            >
              <option value="" disabled>Select your group/team</option>
              <option v-for="groupName in groupNames" :key="groupName" :value="groupName">
                {{ groupName }}
              </option>
            </select>
          </div>

          <div class="form-group">
            <label for="username">Username:</label>
            <input
              id="username"
              v-model="loginForm.username"
              type="text"
              placeholder="Enter your username"
              required
            />
          </div>

          <div class="form-group">
            <label for="password">Password:</label>
            <input
              id="password"
              v-model="loginForm.password"
              type="password"
              placeholder="Enter your password"
              required
            />
          </div>

          <button type="submit" class="login-btn">Login</button>
        </form>


        <p class="signup-link">
          Don't have an account?
          <button type="button" @click="$emit('switchToSignup')" class="link-btn">Sign up here</button>
        </p>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'LoginDialog',
  emits: ['close', 'login', 'switchToSignup'],
  data() {
    return {
      step: 'userType',
      selectedUserType: null,
      loginForm: {
        username: '',
        password: '',
        group: ''
      },
      groupNames: []
    }
  },
  mounted() {
    this.fetchGroupNames()
  },
  watch: {
    // Refresh groups whenever the dialog becomes visible
    '$parent.showLoginDialog': function(newVal) {
      if (newVal) {
        this.fetchGroupNames()
      }
    }
  },
  methods: {
    async fetchGroupNames() {
      try {
        const response = await fetch('http://localhost:8080/api/groups/names/all')
        const data = await response.json()
        if (data.status === 'success') {
          this.groupNames = data.data
        }
      } catch (error) {
        console.error('Error fetching groups:', error)
        // No fallback groups - if API fails, show empty list
        this.groupNames = []
      }
    },
    selectUserType(userType) {
      this.selectedUserType = userType
      this.step = 'loginForm'
    },
    submitLogin() {
      if (this.loginForm.username.trim() && this.loginForm.password.trim() && this.loginForm.group.trim()) {
        this.$emit('login', {
          username: this.loginForm.username,
          password: this.loginForm.password,
          userType: this.selectedUserType,
          group: this.loginForm.group
        })
        // Reset form
        this.loginForm = { username: '', password: '', group: '' }
        this.step = 'userType'
      }
    }
  }
}
</script>

<style scoped>
.login-modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.5);
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 1000;
  animation: fadeIn 0.3s ease;
}

@keyframes fadeIn {
  from {
    opacity: 0;
  }
  to {
    opacity: 1;
  }
}

.login-modal {
  background: white;
  border-radius: 12px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
  max-width: 450px;
  width: 90%;
  overflow: hidden;
  animation: slideUp 0.3s ease;
}

@keyframes slideUp {
  from {
    transform: translateY(30px);
    opacity: 0;
  }
  to {
    transform: translateY(0);
    opacity: 1;
  }
}

.login-step {
  padding: 2rem;
  position: relative;
}

.close-btn {
  position: absolute;
  top: 1rem;
  right: 1rem;
  background: transparent;
  border: none;
  font-size: 2rem;
  color: #999;
  cursor: pointer;
  transition: color 0.3s;
}

.close-btn:hover {
  color: #333;
}

.back-btn {
  background: transparent;
  border: none;
  color: #667eea;
  font-size: 0.95rem;
  cursor: pointer;
  padding: 0.5rem 0;
  margin-bottom: 1rem;
  transition: color 0.3s;
}

.back-btn:hover {
  color: #764ba2;
}

h2 {
  margin: 0 0 1.5rem 0;
  color: #333;
  font-size: 1.8rem;
  text-align: center;
}

.step-description {
  text-align: center;
  color: #666;
  margin-bottom: 2rem;
  font-size: 1.05rem;
}

.user-type-selection {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 1.5rem;
  margin-top: 2rem;
}

.user-type-btn {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 1rem;
  padding: 2rem 1.5rem;
  border: 2px solid #e0e0e0;
  border-radius: 8px;
  background: white;
  cursor: pointer;
  transition: all 0.3s;
  font-size: 1rem;
  color: #333;
  font-weight: 500;
}

.user-type-btn:hover {
  border-color: #667eea;
  background: #f8f9ff;
  transform: translateY(-2px);
}

.admin-btn:hover {
  border-color: #667eea;
}

.user-btn:hover {
  border-color: #764ba2;
}

.signup-link-btn {
  width: 100%;
  padding: 0.75rem 1rem;
  background: white;
  border: 2px solid #43e97b;
  border-radius: 6px;
  color: #333;
  font-size: 0.95rem;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s;
  margin-top: 2rem;
  text-align: center;
}

.signup-link-btn:hover {
  background: linear-gradient(135deg, rgba(67, 233, 123, 0.1) 0%, rgba(56, 249, 215, 0.1) 100%);
  border-color: #43e97b;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(67, 233, 123, 0.2);
}

.signup-link-btn:active {
  transform: translateY(0);
}

.signup-link-btn strong {
  color: #43e97b;
  font-weight: 600;
}

.login-form {
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
  margin-top: 1.5rem;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 0.5rem;
}

label {
  font-weight: 600;
  color: #333;
  font-size: 0.95rem;
}

input,
select {
  padding: 0.75rem;
  border: 2px solid #e0e0e0;
  border-radius: 6px;
  font-size: 1rem;
  transition: border-color 0.3s;
  font-family: inherit;
}

input:focus,
select:focus {
  outline: none;
  border-color: #667eea;
  box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
}

.login-btn {
  padding: 0.85rem;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  color: white;
  border: none;
  border-radius: 6px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s;
  margin-top: 1rem;
}

.login-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(102, 126, 234, 0.4);
}

.login-btn:active {
  transform: translateY(0);
}


.signup-link {
  font-size: 0.9rem;
  color: #666;
  text-align: center;
  margin-top: 1.5rem;
  padding-top: 1.5rem;
  border-top: 1px solid #e0e0e0;
}

.link-btn {
  background: none;
  border: none;
  color: #667eea;
  font-weight: 600;
  cursor: pointer;
  text-decoration: underline;
  transition: color 0.3s;
  font-size: 0.9rem;
}

.link-btn:hover {
  color: #764ba2;
}

@media (max-width: 480px) {
  .login-modal {
    max-width: 100%;
    border-radius: 0;
  }

  .login-step {
    padding: 1.5rem;
  }

  h2 {
    font-size: 1.5rem;
  }

  .user-type-selection {
    grid-template-columns: 1fr;
    gap: 1rem;
  }

  .user-type-btn {
    padding: 1.5rem;
  }
}
</style>

