package com.pradna.controller;

import org.springframework.web.bind.annotation.*;
import com.pradna.util.FileStorageUtil;
import java.time.LocalDateTime;
import java.util.*;

@RestController
@RequestMapping("/api/auth")
@CrossOrigin(origins = {"http://localhost:3000", "http://localhost:5173"})
public class AuthController {

    // Mock user database - In production, this would be a real database with encrypted passwords
    private static Map<String, Map<String, Object>> users = new HashMap<>();
    private static Map<String, String> adminUsers = new HashMap<>();

    // Reference to groups - will be injected or shared with GroupController
    private static List<String> dynamicGroups = new ArrayList<>();

    static {
        // Initialize empty - users will be created through signup only
        // Load existing users from file on startup
        users = FileStorageUtil.loadUsers();
    }

    @PostMapping("/login")
    public Map<String, Object> login(@RequestBody Map<String, String> credentials) {
        Map<String, Object> response = new HashMap<>();

        String username = credentials.get("username");
        String password = credentials.get("password");
        String userType = credentials.get("userType");
        String group = credentials.get("group");

        // Validate all required fields are provided
        if (username == null || username.trim().isEmpty()) {
            response.put("status", "error");
            response.put("message", "Username is required");
            return response;
        }

        if (password == null || password.trim().isEmpty()) {
            response.put("status", "error");
            response.put("message", "Password is required");
            return response;
        }

        if (userType == null || userType.trim().isEmpty()) {
            response.put("status", "error");
            response.put("message", "Account type is required");
            return response;
        }

        if (group == null || group.trim().isEmpty()) {
            response.put("status", "error");
            response.put("message", "Group/Team selection is required");
            return response;
        }

        // Check if user exists
        if (!users.containsKey(username)) {
            response.put("status", "error");
            response.put("message", "Invalid username or password");
            return response;
        }

        Map<String, Object> user = users.get(username);

        // Validate username exists (already checked above, but explicit)
        if (user == null) {
            response.put("status", "error");
            response.put("message", "Invalid username or password");
            return response;
        }

        // Validate password matches exactly
        if (!user.get("password").equals(password)) {
            response.put("status", "error");
            response.put("message", "Invalid username or password");
            return response;
        }

        // Validate user type matches
        if (!user.get("userType").equals(userType)) {
            response.put("status", "error");
            response.put("message", "Account type does not match. This user is registered as " + user.get("userType"));
            return response;
        }

        // Validate group matches
        if (!user.get("group").equals(group)) {
            response.put("status", "error");
            response.put("message", "Group/Team does not match. Please select the correct group");
            return response;
        }

        // All validations passed - login successful
        response.put("status", "success");
        response.put("message", "Login successful");
        response.put("userType", userType);
        response.put("username", username);
        response.put("fullname", user.get("fullname"));
        response.put("group", group);
        response.put("token", generateToken(username, userType));
        response.put("timestamp", LocalDateTime.now());

        return response;
    }

    @PostMapping("/signup")
    public Map<String, Object> signup(@RequestBody Map<String, String> signupData) {
        Map<String, Object> response = new HashMap<>();

        String username = signupData.get("username");
        String email = signupData.get("email");
        String password = signupData.get("password");
        String userType = signupData.get("userType");
        String group = signupData.get("group");

        // Check if username already exists
        if (users.containsKey(username)) {
            response.put("status", "error");
            response.put("message", "Username already exists");
            return response;
        }

        // Check if email already exists
        boolean emailExists = users.values().stream()
            .anyMatch(u -> u.get("email").equals(email));

        if (emailExists) {
            response.put("status", "error");
            response.put("message", "Email already registered");
            return response;
        }

        // Create new user
        Map<String, Object> newUser = new HashMap<>();
        newUser.put("username", username);
        newUser.put("email", email);
        newUser.put("password", password);
        newUser.put("userType", userType);
        newUser.put("fullname", signupData.get("fullname"));
        newUser.put("group", group);

        if ("admin".equals(userType)) {
            String teamname = signupData.get("teamname");
            newUser.put("adminName", signupData.get("adminName"));
            newUser.put("teamname", teamname);

            // Automatically create a group for the team/admin if it doesn't exist
            if (teamname != null && !teamname.trim().isEmpty()) {
                if (!dynamicGroups.contains(teamname)) {
                    dynamicGroups.add(teamname);
                    // Also notify GroupController to add this group
                    GroupController.addGroupFromAuth(teamname);
                }
                // Set the group to the team name
                newUser.put("group", teamname);
            }
        }

        users.put(username, newUser);

        // Save users to JSON file
        FileStorageUtil.saveUsers(users);

        // Also save signup record to CSV for auditing
        FileStorageUtil.saveUserSignupRecord(newUser);

        response.put("status", "success");
        response.put("message", "Signup successful");
        response.put("username", username);
        response.put("userType", userType);
        response.put("token", generateToken(username, userType));
        response.put("timestamp", LocalDateTime.now());

        return response;
    }

    private String generateToken(String username, String userType) {
        // Simple token generation - In production, use JWT
        return Base64.getEncoder().encodeToString(
            (username + ":" + userType + ":" + System.currentTimeMillis()).getBytes()
        );
    }

    @GetMapping("/validate-token")
    public Map<String, Object> validateToken(@RequestHeader(value = "Authorization", required = false) String token) {
        Map<String, Object> response = new HashMap<>();

        if (token != null && !token.isEmpty()) {
            response.put("status", "success");
            response.put("valid", true);
            response.put("message", "Token is valid");
        } else {
            response.put("status", "error");
            response.put("valid", false);
            response.put("message", "No token provided");
        }

        return response;
    }
}

