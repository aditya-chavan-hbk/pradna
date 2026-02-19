# 📊 File Storage Implementation - Signup Data Persistence

## ✅ Implementation Complete

The application now saves all signup information to JSON and CSV files, ensuring data persists across application restarts.

---

## 📁 File Storage Locations

### 1. **users.json** - Main User Database
- **Location**: `data/users.json`
- **Format**: JSON
- **Contents**: Complete user information
- **Updated**: Every time someone signs up

**Example Content:**
```json
{
  "john_admin": {
    "username": "john_admin",
    "email": "john@example.com",
    "password": "myPassword123",
    "userType": "admin",
    "fullname": "John Doe",
    "group": "Pradna Foundation",
    "adminName": "John Doe",
    "teamname": "Pradna Foundation"
  },
  "alice_user": {
    "username": "alice_user",
    "email": "alice@example.com",
    "password": "alicePass456",
    "userType": "user",
    "fullname": "Alice Smith",
    "group": "Pradna Foundation",
    "adminName": null,
    "teamname": null
  }
}
```

### 2. **signup_records.csv** - Signup Audit Trail
- **Location**: `data/signup_records.csv`
- **Format**: CSV (Comma-Separated Values)
- **Contents**: Timestamp log of all signups
- **Updated**: Every time someone signs up
- **Useful For**: Audit trails, analytics, backup

**Example Content:**
```csv
Timestamp,Username,Email,FullName,UserType,Group,TeamName,AdminName
2026-02-18T23:30:45.123456,john_admin,john@example.com,John Doe,admin,Pradna Foundation,Pradna Foundation,John Doe
2026-02-18T23:35:12.654321,alice_user,alice@example.com,Alice Smith,user,Pradna Foundation,,
```

---

## 🔄 How It Works

### **On Application Startup:**
1. `FileStorageUtil.loadUsers()` is called in AuthController's static block
2. If `data/users.json` exists, all users are loaded into memory
3. If the file doesn't exist, starts with empty user list
4. Application is ready to use with previously registered users

### **During Signup:**
1. New user data is validated
2. Group is created (for admin/team signups)
3. User is added to in-memory `users` HashMap
4. **FileStorageUtil.saveUsers()** saves entire users map to `users.json`
5. **FileStorageUtil.saveUserSignupRecord()** appends a CSV record to `signup_records.csv`
6. Success response is returned to frontend

### **During Login:**
1. User credentials are checked against in-memory users HashMap
2. In-memory data is used (faster than file access)
3. Users loaded from JSON file at startup are available

---

## 💾 Technical Details

### FileStorageUtil Class
**Location**: `com/pradna/util/FileStorageUtil.java`

**Key Methods:**

1. **loadUsers()** → `Map<String, Map<String, Object>>`
   - Reads `users.json` file
   - Deserializes JSON to HashMap
   - Returns empty map if file doesn't exist
   - Called on application startup

2. **saveUsers(users)** → `boolean`
   - Saves entire users HashMap to `users.json`
   - Uses Jackson ObjectMapper for pretty printing
   - Called after every signup
   - Returns true on success

3. **saveUserSignupRecord(userData)** → `boolean`
   - Appends new record to `signup_records.csv`
   - Creates file with header if doesn't exist
   - Escapes CSV special characters
   - Called after every signup
   - Returns true on success

---

## 🛡️ Data Safety Features

### ✅ Automatic Backup
- CSV file acts as an audit trail and backup
- Every signup is logged with timestamp

### ✅ Directory Creation
- `data/` directory is created automatically on startup
- No manual folder creation needed

### ✅ CSV Escaping
- Special characters (commas, quotes, newlines) are properly escaped
- Data integrity is maintained in CSV format

### ✅ File Persistence
- Data survives application restarts
- All previously registered users are available after restart

---

## 📋 File Structure on Disk

```
/Users/msadhu01/Documents/pradna/
├── data/                          (Created automatically)
│   ├── users.json                (JSON database of all users)
│   └── signup_records.csv         (CSV audit trail)
├── backend/
├── frontend/
└── ...
```

---

## 🔍 Example Usage

### View Registered Users (JSON)
```bash
cat data/users.json | jq .
```

### View Signup Audit Trail (CSV)
```bash
cat data/signup_records.csv
```

### Check Data Directory
```bash
ls -lh data/
```

---

## ✨ Benefits

| Feature | Benefit |
|---------|---------|
| **JSON Format** | Easy to read, human-friendly, can be processed by other apps |
| **CSV Format** | Compatible with Excel, useful for reports and analysis |
| **Automatic Saving** | No manual intervention needed |
| **Automatic Loading** | Previous users available immediately on restart |
| **Audit Trail** | Complete timestamp log of all signups |
| **Backup** | CSV serves as redundant backup |

---

## 🚀 Next Steps

The application now:
- ✅ Saves signup data to `data/users.json`
- ✅ Maintains CSV audit log in `data/signup_records.csv`
- ✅ Loads users on startup
- ✅ Validates logins against stored users
- ✅ Persists groups dynamically

**You can now:**
1. Sign up multiple users
2. Restart the application
3. Sign in with previously created accounts
4. Check `data/` folder for stored information
5. Use CSV for reporting and analysis

