<template>
  <div class="signup-modal-overlay" @click.self="$emit('close')">
    <div class="signup-modal">
      <!-- Step 1: Account Type Selection -->
      <div v-if="step === 'accountType'" class="signup-step">
        <button class="close-btn" @click="$emit('close')">×</button>
        <h2>Create Account</h2>
        <p class="step-description">Select account type:</p>

        <div class="account-type-selection">
          <button class="account-type-btn user-btn" @click="selectAccountType('user')">
            <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
              <circle cx="12" cy="7" r="4"></circle>
            </svg>
            <span>User Signup</span>
          </button>

          <button class="account-type-btn team-btn" @click="selectAccountType('team')">
            <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
              <circle cx="9" cy="7" r="4"></circle>
              <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
              <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
            </svg>
            <span>Admin/Team Signup</span>
          </button>
        </div>
      </div>

      <!-- Step 2: Signup Form -->
      <div v-else-if="step === 'signupForm'" class="signup-step">
        <button class="close-btn" @click="$emit('close')">×</button>
        <h2>{{ selectedAccountType === 'user' ? 'User' : 'Admin/Team' }} Signup</h2>
        <button class="back-btn" @click="step = 'accountType'">← Back</button>

        <form @submit.prevent="submitSignup" class="signup-form">
          <!-- Common fields -->
          <div class="form-group">
            <label for="fullname">Full Name:</label>
            <input
              id="fullname"
              v-model="signupForm.fullname"
              type="text"
              placeholder="Enter your full name"
              required
              autofocus
            />
          </div>

          <div class="form-group">
            <label for="email">Email:</label>
            <input
              id="email"
              v-model="signupForm.email"
              type="email"
              placeholder="Enter your email"
              required
            />
          </div>

          <!-- Team-specific fields -->
          <div v-if="selectedAccountType === 'team'" class="form-group">
            <label for="adminname">Admin Name:</label>
            <input
              id="adminname"
              v-model="signupForm.adminname"
              type="text"
              placeholder="Enter admin name"
              required
            />
          </div>

          <div v-if="selectedAccountType === 'team'" class="form-group">
            <label for="teamname">Team/Organization Name:</label>
            <input
              id="teamname"
              v-model="signupForm.teamname"
              type="text"
              placeholder="Enter team or organization name"
              required
            />
          </div>

          <!-- User-specific fields -->
          <div v-if="selectedAccountType === 'user'" class="form-group">
            <label for="group">Group/Team:</label>
            <select
              id="group"
              v-model="signupForm.group"
              required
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
              v-model="signupForm.username"
              type="text"
              placeholder="Choose a username"
              required
            />
          </div>

          <div class="form-group">
            <label for="password">Password:</label>
            <input
              id="password"
              v-model="signupForm.password"
              type="password"
              placeholder="Create a strong password"
              required
            />
          </div>

          <div class="form-group">
            <label for="confirmPassword">Confirm Password:</label>
            <input
              id="confirmPassword"
              v-model="signupForm.confirmPassword"
              type="password"
              placeholder="Confirm your password"
              required
            />
          </div>

          <!-- Agreement checkbox -->
          <div class="form-group checkbox-group">
            <input
              id="terms"
              v-model="signupForm.agreeToTerms"
              type="checkbox"
              required
            />
            <label for="terms" class="checkbox-label">
              I agree to the Terms and Conditions
            </label>
          </div>

          <button type="submit" class="signup-btn">Create Account</button>
        </form>

        <p class="signin-link">
          Already have an account?
          <button type="button" @click="$emit('switchToLogin')" class="link-btn">Sign in here</button>
        </p>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'SignupDialog',
  emits: ['close', 'signup', 'switchToLogin'],
  data() {
    return {
      step: 'accountType',
      selectedAccountType: null,
      signupForm: {
        fullname: '',
        email: '',
        adminname: '',
        teamname: '',
        group: '',
        username: '',
        password: '',
        confirmPassword: '',
        agreeToTerms: false
      },
      groupNames: []
    }
  },
  mounted() {
    this.fetchGroupNames()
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
    selectAccountType(accountType) {
      this.selectedAccountType = accountType
      this.step = 'signupForm'
    },
    submitSignup() {
      // Validation
      if (!this.signupForm.fullname.trim() || !this.signupForm.email.trim() ||
          !this.signupForm.username.trim() || !this.signupForm.password.trim()) {
        alert('Please fill in all required fields')
        return
      }

      if (this.selectedAccountType === 'team' && !this.signupForm.adminname.trim()) {
        alert('Please enter the admin name')
        return
      }

      if (this.selectedAccountType === 'team' && !this.signupForm.teamname.trim()) {
        alert('Please enter your team/organization name')
        return
      }

      if (this.selectedAccountType === 'user' && !this.signupForm.group.trim()) {
        alert('Please select a group/team')
        return
      }

      if (this.signupForm.password !== this.signupForm.confirmPassword) {
        alert('Passwords do not match')
        return
      }

      if (this.signupForm.password.length < 6) {
        alert('Password must be at least 6 characters long')
        return
      }

      if (!this.signupForm.agreeToTerms) {
        alert('Please agree to the Terms and Conditions')
        return
      }

      this.$emit('signup', {
        fullname: this.signupForm.fullname,
        email: this.signupForm.email,
        adminname: this.signupForm.adminname || null,
        teamname: this.signupForm.teamname || null,
        group: this.signupForm.group || null,
        username: this.signupForm.username,
        userType: this.selectedAccountType
      })

      // Reset form
      this.signupForm = {
        fullname: '',
        email: '',
        adminname: '',
        teamname: '',
        group: '',
        username: '',
        password: '',
        confirmPassword: '',
        agreeToTerms: false
      }
      this.step = 'accountType'
    }
  }
}
</script>

<style scoped>
.signup-modal-overlay {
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
  overflow-y: auto;
  padding: 1rem;
}

@keyframes fadeIn {
  from {
    opacity: 0;
  }
  to {
    opacity: 1;
  }
}

.signup-modal {
  background: white;
  border-radius: 12px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
  max-width: 450px;
  width: 100%;
  overflow: hidden;
  animation: slideUp 0.3s ease;
  margin: auto;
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

.signup-step {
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
  z-index: 10;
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

.account-type-selection {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 1.5rem;
  margin-top: 2rem;
}

.account-type-btn {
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

.account-type-btn:hover {
  border-color: #667eea;
  background: #f8f9ff;
  transform: translateY(-2px);
}

.user-btn:hover {
  border-color: #764ba2;
}

.team-btn:hover {
  border-color: #f093fb;
}

.signup-form {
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

.checkbox-group {
  flex-direction: row;
  gap: 0.75rem;
  align-items: flex-start;
}

label {
  font-weight: 600;
  color: #333;
  font-size: 0.95rem;
}

.checkbox-label {
  font-weight: 400;
  color: #666;
  font-size: 0.9rem;
  margin-top: 0.2rem;
}

input[type="text"],
input[type="email"],
input[type="password"] {
  padding: 0.75rem;
  border: 2px solid #e0e0e0;
  border-radius: 6px;
  font-size: 1rem;
  transition: border-color 0.3s;
  font-family: inherit;
}

input[type="text"]:focus,
input[type="email"]:focus,
input[type="password"]:focus {
  outline: none;
  border-color: #667eea;
  box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
}

select {
  padding: 0.75rem;
  border: 2px solid #e0e0e0;
  border-radius: 6px;
  font-size: 1rem;
  transition: border-color 0.3s;
  font-family: inherit;
  background-color: white;
  cursor: pointer;
}

select:focus {
  outline: none;
  border-color: #667eea;
  box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
}

input[type="checkbox"] {
  width: 1.1rem;
  height: 1.1rem;
  margin-top: 0.3rem;
  cursor: pointer;
}

.signup-btn {
  padding: 0.85rem;
  background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
  color: white;
  border: none;
  border-radius: 6px;
  font-size: 1rem;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s;
  margin-top: 1rem;
}

.signup-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(67, 233, 123, 0.4);
}

.signup-btn:active {
  transform: translateY(0);
}

.signin-link {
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
  .signup-modal {
    max-width: 100%;
    border-radius: 0;
  }

  .signup-step {
    padding: 1.5rem;
  }

  h2 {
    font-size: 1.5rem;
  }

  .account-type-selection {
    grid-template-columns: 1fr;
    gap: 1rem;
  }

  .account-type-btn {
    padding: 1.5rem;
  }
}
</style>

