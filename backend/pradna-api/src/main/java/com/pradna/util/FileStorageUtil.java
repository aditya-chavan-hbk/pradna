package com.pradna.util;

import com.fasterxml.jackson.databind.ObjectMapper;
import java.io.*;
import java.nio.file.*;
import java.util.*;

public class FileStorageUtil {
    private static final String DATA_DIR = "data";
    private static final String USERS_FILE = "data/users.json";
    private static final ObjectMapper objectMapper = new ObjectMapper();

    static {
        // Create data directory if it doesn't exist
        try {
            Files.createDirectories(Paths.get(DATA_DIR));
        } catch (IOException e) {
            System.err.println("Failed to create data directory: " + e.getMessage());
        }
    }

    /**
     * Load all users from JSON file
     */
    public static Map<String, Map<String, Object>> loadUsers() {
        try {
            File file = new File(USERS_FILE);
            if (file.exists()) {
                return objectMapper.readValue(file, new com.fasterxml.jackson.core.type.TypeReference<Map<String, Map<String, Object>>>() {});
            }
        } catch (IOException e) {
            System.err.println("Error loading users from file: " + e.getMessage());
        }
        return new HashMap<>();
    }

    /**
     * Save users to JSON file
     */
    public static boolean saveUsers(Map<String, Map<String, Object>> users) {
        try {
            objectMapper.writerWithDefaultPrettyPrinter()
                .writeValue(new File(USERS_FILE), users);
            return true;
        } catch (IOException e) {
            System.err.println("Error saving users to file: " + e.getMessage());
            return false;
        }
    }

    /**
     * Save a single user signup record to CSV for auditing
     */
    public static boolean saveUserSignupRecord(Map<String, Object> userData) {
        try {
            String csvFile = "data/signup_records.csv";
            File file = new File(csvFile);
            boolean fileExists = file.exists();

            try (FileWriter fw = new FileWriter(csvFile, true);
                 BufferedWriter bw = new BufferedWriter(fw)) {

                // Write header if file is new
                if (!fileExists) {
                    bw.write("Timestamp,Username,Email,FullName,UserType,Group,TeamName,AdminName\n");
                }

                // Write record
                String timestamp = java.time.LocalDateTime.now().toString();
                String username = escapeCSV((String) userData.get("username"));
                String email = escapeCSV((String) userData.get("email"));
                String fullname = escapeCSV((String) userData.get("fullname"));
                String userType = escapeCSV((String) userData.get("userType"));
                String group = escapeCSV((String) userData.get("group"));
                String teamname = escapeCSV((String) userData.getOrDefault("teamname", ""));
                String adminname = escapeCSV((String) userData.getOrDefault("adminName", ""));

                bw.write(String.format("%s,%s,%s,%s,%s,%s,%s,%s\n",
                        timestamp, username, email, fullname, userType, group, teamname, adminname));
                bw.flush();
            }
            return true;
        } catch (IOException e) {
            System.err.println("Error saving signup record: " + e.getMessage());
            return false;
        }
    }

    /**
     * Escape CSV values
     */
    private static String escapeCSV(String value) {
        if (value == null) return "";
        if (value.contains(",") || value.contains("\"") || value.contains("\n")) {
            return "\"" + value.replace("\"", "\"\"") + "\"";
        }
        return value;
    }

    /**
     * Get path to data directory
     */
    public static String getDataDirectory() {
        return DATA_DIR;
    }

    /**
     * Get path to users JSON file
     */
    public static String getUsersFilePath() {
        return USERS_FILE;
    }

    /**
     * Get path to signup records CSV file
     */
    public static String getSignupRecordsPath() {
        return "data/signup_records.csv";
    }
}

