<template>
  <div id="app" class="app-container">
    <!-- Route-based content -->
    <HomePage v-if="currentPage === 'home'" @login="openLoginDialog" />
    <AdminWelcome v-else-if="currentPage === 'adminWelcome'" :username="loggedInUser" @logout="logout" />
    <UserWelcome v-else-if="currentPage === 'userWelcome'" :username="loggedInUser" @logout="logout" />

    <!-- Login Dialog Modal -->
    <LoginDialog
      v-if="showLoginDialog && !showSignupDialog"
      @close="showLoginDialog = false"
      @login="handleLogin"
      @switchToSignup="switchToSignup"
    />

    <!-- Signup Dialog Modal -->
    <SignupDialog
      v-if="showSignupDialog && !showLoginDialog"
      @close="showSignupDialog = false"
      @signup="handleSignup"
      @switchToLogin="switchToLogin"
    />
  </div>
</template>

<script>
import HomePage from './components/HomePage.vue'
import LoginDialog from './components/LoginDialog.vue'
import SignupDialog from './components/SignupDialog.vue'
import AdminWelcome from './components/AdminWelcome.vue'
import UserWelcome from './components/UserWelcome.vue'

export default {
  name: 'App',
  components: {
    HomePage,
    LoginDialog,
    SignupDialog,
    AdminWelcome,
    UserWelcome
  },
  data() {
    return {
      currentPage: 'home',
      showLoginDialog: false,
      showSignupDialog: false,
      loggedInUser: null,
      userRole: null
    }
  },
  methods: {
    openLoginDialog() {
      this.showLoginDialog = true
    },
    switchToSignup() {
      this.showLoginDialog = false
      this.showSignupDialog = true
    },
    switchToLogin() {
      this.showSignupDialog = false
      this.showLoginDialog = true
    },
    async handleLogin(loginData) {
      try {
        const response = await fetch('http://localhost:8080/api/auth/login', {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json'
          },
          body: JSON.stringify(loginData)
        })

        const data = await response.json()

        if (data.status === 'success') {
          const { username, userType } = data
          this.loggedInUser = username
          this.userRole = userType
          this.showLoginDialog = false

          if (userType === 'admin') {
            this.currentPage = 'adminWelcome'
          } else {
            this.currentPage = 'userWelcome'
          }
        } else {
          // Show error message to user
          alert('Login failed: ' + data.message)
        }
      } catch (error) {
        console.error('Login error:', error)
        alert('An error occurred during login. Please try again.')
      }
    },
    async handleSignup(signupData) {
      try {
        // Prepare data for backend
        const payload = {
          fullname: signupData.fullname,
          email: signupData.email,
          username: signupData.username,
          password: signupData.password,
          userType: signupData.userType,
          group: signupData.group || signupData.teamname,
          adminName: signupData.adminname,
          teamname: signupData.teamname
        }

        const response = await fetch('http://localhost:8080/api/auth/signup', {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json'
          },
          body: JSON.stringify(payload)
        })

        const data = await response.json()

        if (data.status === 'success') {
          alert(`Welcome ${signupData.fullname}! Your account has been created successfully.`)
          this.showSignupDialog = false
          this.showLoginDialog = true
        } else {
          alert('Signup failed: ' + data.message)
        }
      } catch (error) {
        console.error('Signup error:', error)
        alert('An error occurred during signup. Please try again.')
      }
    },
    logout() {
      this.loggedInUser = null
      this.userRole = null
      this.currentPage = 'home'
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
</style>

