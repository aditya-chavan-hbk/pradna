package com.pradna.controller;

import com.pradna.model.Group;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.*;

@RestController
@RequestMapping("/api/groups")
@CrossOrigin(origins = {"http://localhost:3000", "http://localhost:5173"})
public class GroupController {

    // Mock database - In production, this would be a real database
    private static List<Group> groups = new ArrayList<>();

    static {
        // Initialize with no default groups - groups will be created through admin/team signup
    }

    // Static method for AuthController to add groups when admin/team registers
    public static void addGroupFromAuth(String groupName) {
        // Check if group already exists
        boolean exists = groups.stream().anyMatch(g -> g.getName().equalsIgnoreCase(groupName));
        if (!exists) {
            Group newGroup = new Group();
            newGroup.setId((long) (groups.size() + 1));
            newGroup.setName(groupName);
            newGroup.setDescription("Team/Organization: " + groupName);
            newGroup.setCreatedAt(LocalDateTime.now());
            groups.add(newGroup);
        }
    }

    @GetMapping
    public Map<String, Object> getAllGroups() {
        Map<String, Object> response = new HashMap<>();
        response.put("status", "success");
        response.put("data", groups);
        response.put("count", groups.size());
        response.put("timestamp", LocalDateTime.now());
        return response;
    }

    @GetMapping("/{id}")
    public Map<String, Object> getGroupById(@PathVariable Long id) {
        Map<String, Object> response = new HashMap<>();
        Optional<Group> group = groups.stream().filter(g -> g.getId().equals(id)).findFirst();

        if (group.isPresent()) {
            response.put("status", "success");
            response.put("data", group.get());
        } else {
            response.put("status", "error");
            response.put("message", "Group not found");
        }
        return response;
    }

    @PostMapping
    public Map<String, Object> createGroup(@RequestBody Group group) {
        Map<String, Object> response = new HashMap<>();

        // Check if group with same name exists
        boolean exists = groups.stream().anyMatch(g -> g.getName().equalsIgnoreCase(group.getName()));
        if (exists) {
            response.put("status", "error");
            response.put("message", "Group with this name already exists");
            return response;
        }

        group.setId((long) (groups.size() + 1));
        group.setCreatedAt(LocalDateTime.now());
        groups.add(group);

        response.put("status", "success");
        response.put("message", "Group created successfully");
        response.put("data", group);
        return response;
    }

    @GetMapping("/names/all")
    public Map<String, Object> getAllGroupNames() {
        Map<String, Object> response = new HashMap<>();
        List<String> names = new ArrayList<>();

        for (Group group : groups) {
            names.add(group.getName());
        }

        response.put("status", "success");
        response.put("data", names);
        response.put("count", names.size());
        return response;
    }
}

