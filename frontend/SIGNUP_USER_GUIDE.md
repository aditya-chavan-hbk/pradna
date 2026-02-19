# 🎯 Signup Feature - User Guide

## Feature Overview

The Pradna application now has a complete signup system alongside the existing login functionality. Users can create new accounts as either:
- **Regular Users** - for individual users
- **Admin/Team** - for organization/team accounts

---

## How to Access Signup

### Step 1: Click Login Icon
On the home page, click the login icon (👤) in the top-right corner

### Step 2: See Two Options
The login dialog will show:
- **Login Section**: For existing users
- **Sign up here**: Link to create a new account

### Step 3: Click "Sign up here"
This takes you to the signup flow

---

## Signup Process

### Account Type Selection

You'll see two options:

#### Option 1: User Signup 👤
- For individual users
- Creates a regular user account
- Standard signup fields

#### Option 2: Admin/Team Signup 👥
- For teams and organizations
- Admin account with additional organization field
- Team management capabilities

---

## User Signup Form

When you select "User Signup", fill in:

```
┌─────────────────────────────────────┐
│         User Signup                 │
├─────────────────────────────────────┤
│                                     │
│ Full Name:                          │
│ [Enter your full name............]  │
│                                     │
│ Email:                              │
│ [user@example.com................]  │
│                                     │
│ Username:                           │
│ [Choose a username...............]  │
│                                     │
│ Password:                           │
│ [••••••••••••••••••••••••••••]      │
│                                     │
│ Confirm Password:                   │
│ [••••••••••••••••••••••••••••]      │
│                                     │
│ ☑ I agree to Terms and Conditions  │
│                                     │
│      [Create Account Button]        │
│                                     │
│ Already have an account?            │
│ Sign in here                        │
└─────────────────────────────────────┘
```

---

## Admin/Team Signup Form

When you select "Admin/Team Signup", fill in:

```
┌─────────────────────────────────────┐
│      Admin/Team Signup              │
├─────────────────────────────────────┤
│                                     │
│ Full Name:                          │
│ [Enter your full name............]  │
│                                     │
│ Email:                              │
│ [admin@example.com..............]   │
│                                     │
│ Team/Organization Name:             │
│ [Enter team name................]   │
│                                     │
│ Username:                           │
│ [Choose a username...............]  │
│                                     │
│ Password:                           │
│ [••••••••••••••••••••••••••••]      │
│                                     │
│ Confirm Password:                   │
│ [••••••••••••••••••••••••••••]      │
│                                     │
│ ☑ I agree to Terms and Conditions  │
│                                     │
│      [Create Account Button]        │
│                                     │
│ Already have an account?            │
│ Sign in here                        │
└─────────────────────────────────────┘
```

**Key Difference**: Admin/Team signups have an extra field for Organization/Team Name

---

## Form Validation Rules

The signup form validates:

### ✅ Required Fields
- All fields must be filled

### ✅ Email Format
- Must be a valid email address

### ✅ Password Requirements
- Minimum 6 characters long
- Must match the confirmation password

### ✅ Terms Acceptance
- You must check the terms checkbox

### Error Messages
If validation fails, you'll see clear error messages:
- "Please fill in all required fields"
- "Passwords do not match"
- "Password must be at least 6 characters long"
- "Please agree to the Terms and Conditions"

---

## Complete Signup Flow (Step by Step)

### Example: Creating a User Account

```
Step 1: Click Login Icon
├─ Location: Top-right corner of homepage
└─ Result: Login dialog opens

Step 2: Click "Sign up here"
├─ Location: Bottom of login dialog
└─ Result: Account type selection screen

Step 3: Select Account Type
├─ Click: "User Signup"
└─ Result: User signup form appears

Step 4: Fill Username
├─ Full Name: John Doe
├─ Email: john@example.com
├─ Username: johndoe
├─ Password: SecurePass123
├─ Confirm Password: SecurePass123
├─ Check: Terms checkbox
└─ Result: All fields filled

Step 5: Submit Form
├─ Click: "Create Account" button
└─ Result: Success message appears

Step 6: Return to Login
├─ Message: "Your account has been created successfully"
├─ Action: Click "Sign in here" to login
└─ Result: Back to login dialog
```

---

## Visual Design

### Colors Used

**Signup Button Gradient**:
- Green: `#43e97b`
- Teal: `#38f9d7`
- Creates a distinct "Create" action feel

### Animations
- Smooth fade-in when dialog appears
- Slide-up animation for modal
- Hover effects on all buttons
- Smooth transitions between steps

### Responsive Design
- **Desktop**: Full form visible
- **Tablet**: Optimized spacing
- **Mobile**: Single column, full-width

---

## Features

### Step Navigation
- Back button to return to account type selection
- Close button (×) to exit signup
- "Sign in here" link to return to login

### Field Validation
- Real-time validation on submit
- Clear error messages
- User-friendly feedback

### Password Strength
- Minimum 6 characters requirement
- Confirmation field to prevent typos
- Password toggle (future enhancement)

### Accessibility
- All form fields have labels
- Clear error messages
- Keyboard navigation support
- WCAG compliant

---

## After Successful Signup

### What Happens
1. Welcome message appears: "Account has been created successfully"
2. Dialog automatically switches back to login
3. You can now login with your new credentials

### Next Steps
1. Click "Sign up here" link or close dialog
2. Click Login icon again
3. Select your account type (Admin or User)
4. Enter your new username and password
5. Click Login button
6. See your personalized dashboard

---

## Troubleshooting

### Issue: "Passwords do not match"
**Solution**: Ensure both password fields are identical (case-sensitive)

### Issue: "Password must be at least 6 characters"
**Solution**: Enter a password with at least 6 characters

### Issue: "Please fill in all required fields"
**Solution**: Make sure every field has content

### Issue: "Please agree to the Terms and Conditions"
**Solution**: Check the checkbox before submitting

### Issue: Form won't submit
**Solution**: Check all validation requirements are met

---

## Security Notes

⚠️ **Important**: 
- This is a frontend demo application
- Passwords are NOT encrypted in the current version
- Backend authentication will be added later
- For production, always use:
  - HTTPS encryption
  - Password hashing
  - Email verification
  - Rate limiting

---

## Browser Compatibility

✅ **Tested on**:
- Chrome/Chromium (v90+)
- Firefox (v88+)
- Safari (v14+)
- Edge (v90+)

✅ **Mobile Browsers**:
- iOS Safari
- Android Chrome
- Samsung Internet

---

## Demo Test Cases

### Test Case 1: Valid User Signup
```
Input:
- Full Name: Alice Smith
- Email: alice@example.com
- Username: alicesmith
- Password: Test123456
- Confirm Password: Test123456
- Terms: ☑

Expected Result: Success message, return to login
```

### Test Case 2: Invalid Password Match
```
Input:
- Full Name: Bob Jones
- Email: bob@example.com
- Username: bobjones
- Password: Test123456
- Confirm Password: Test123457 (different)
- Terms: ☑

Expected Result: Error - "Passwords do not match"
```

### Test Case 3: Short Password
```
Input:
- Full Name: Carol White
- Email: carol@example.com
- Username: carolwhite
- Password: Test12
- Confirm Password: Test12
- Terms: ☑

Expected Result: Error - "Password must be at least 6 characters"
```

### Test Case 4: Valid Admin/Team Signup
```
Input:
- Full Name: David Brown
- Email: david@company.com
- Team Name: Tech Startup Inc
- Username: davidbrown
- Password: SecurePass123
- Confirm Password: SecurePass123
- Terms: ☑

Expected Result: Success message, new team account created
```

---

## FAQ

### Q: Can I change my account type after signup?
**A**: Currently, you need to create a new account. This feature will be added in future updates.

### Q: What if I forget my password?
**A**: Password reset functionality will be available after backend integration.

### Q: Can I use my email to login instead of username?
**A**: Currently username is required. Email login will be added in future versions.

### Q: Is my data secure?
**A**: This is a demo application. Production version will have full encryption and security measures.

### Q: Can multiple people share one account?
**A**: Team accounts can have multiple members (future feature).

### Q: How do I logout?
**A**: After login, you'll see a logout button in your dashboard.

---

## What's Next?

### Coming Soon ✨
- [ ] Email verification
- [ ] Password reset functionality
- [ ] Profile picture upload
- [ ] Two-factor authentication
- [ ] OAuth integration (Google, GitHub)
- [ ] Team member management
- [ ] Account settings page

### Backend Integration
- [ ] API endpoints for signup
- [ ] Database storage
- [ ] Email verification
- [ ] Security improvements
- [ ] Rate limiting

---

## Contact & Support

For issues or feature requests:
1. Check TROUBLESHOOTING section above
2. Review form validation rules
3. Test with demo accounts first
4. Check browser console for errors

---

**Status**: ✅ Feature Complete  
**Last Updated**: February 18, 2026  
**Version**: 1.0.0

