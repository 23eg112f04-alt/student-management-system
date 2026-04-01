# 🚀 Quick Start Guide - Student Management System

## ⚡ 5-Minute Setup

### Step 1: Build the Project
```bash
cd "/Users/hemanthjoshua/IdeaProjects/STUDENT MANAGEMENT SYSTEM"
mvn clean install -DskipTests
```

### Step 2: Run the Application
```bash
java -jar target/STUDENT_MANAGEMEN_SYSTEM-0.0.1-SNAPSHOT.jar
```

**Expected Output:**
```
:: Spring Boot ::                (v4.0.5)
...
o.s.b.w.a.WelcomePageHandlerMapping      : Adding welcome page: class path resource [static/index.html]
o.s.b.w.embedded.tomcat.TomcatWebServer  : Tomcat started on port(s): 8080 (http)
...
Started StudentManagementSystemApplication in X.XXX seconds
```

### Step 3: Access the Application

**Frontend Dashboard:**
- Open browser → http://localhost:8080
- Fully functional student management interface
- No additional configuration needed

**REST API:**
- Base URL: http://localhost:8080/api/students
- Ready for testing with cURL, Postman, or any HTTP client

**H2 Database Console:**
- URL: http://localhost:8080/h2-console
- JDBC URL: `jdbc:h2:mem:studentdb`
- Username: `sa`
- Password: (leave empty)

---

## 🎯 What's Included

### ✅ Backend Components
- **REST API** with full CRUD operations
- **Spring Boot 4.0.5** with Spring Data JPA
- **H2 Database** (embedded, no setup required)
- **CORS Configuration** for frontend communication
- **Input Validation** with custom error handling

### ✅ Frontend Components
- **Modern Dashboard** with gradient design
- **Student Management Table** with sorting
- **Add/Edit Modal Forms** with validation
- **Search Functionality** by name or email
- **Responsive Design** for all devices
- **Real-time Updates** without page refresh

### ✅ Sample Data
- **4 Pre-loaded Students**:
  - John Doe
  - Jane Smith
  - Robert Johnson
  - Emily Williams

---

## 🔌 API Endpoints Reference

### Get All Students
```bash
curl http://localhost:8080/api/students
```

### Add New Student
```bash
curl -X POST http://localhost:8080/api/students \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "phone": "1234567890",
    "address": "123 Main St",
    "enrollmentDate": "2026-01-15"
  }'
```

### Update Student
```bash
curl -X PUT http://localhost:8080/api/students/1 \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Jane Doe",
    "email": "jane@example.com",
    "phone": "9876543210",
    "address": "456 Oak Ave",
    "enrollmentDate": "2026-01-20"
  }'
```

### Delete Student
```bash
curl -X DELETE http://localhost:8080/api/students/1
```

### Search Students
```bash
curl "http://localhost:8080/api/students/search?q=John"
```

---

## 📋 Features Walkthrough

### Dashboard Features
1. **View Students**
   - Displays all students in a clean table
   - Shows ID, Name, Email, Phone, Address, Enrollment Date
   - Click "Clear" button to refresh the list

2. **Add Student**
   - Click "Add New Student" button
   - Fill in the form with student details
   - Click "Save Student" to add to database
   - Confirmation message shows success

3. **Edit Student**
   - Click "Edit" button next to any student
   - Modify the student information
   - Click "Save Student" to update
   - Changes are immediately reflected

4. **Delete Student**
   - Click "Delete" button next to any student
   - Confirm the deletion
   - Student is removed from database

5. **Search Students**
   - Type in the search box (name or email)
   - Click "Search" or press Enter
   - Results are filtered in real-time
   - Click "Clear" to see all students again

6. **Statistics**
   - Total student count displayed at the top
   - Updates automatically with each action

---

## 🧪 Testing the System

### Method 1: Using the Web Interface
1. Open http://localhost:8080
2. Click "Add New Student"
3. Fill in the form with test data
4. Click "Save Student"
5. See it appear in the list immediately
6. Try editing and deleting

### Method 2: Using cURL Commands
```bash
# Add student
curl -X POST http://localhost:8080/api/students \
  -H "Content-Type: application/json" \
  -d '{"name":"Test","email":"test@example.com","phone":"1234567890","address":"Test","enrollmentDate":"2026-01-01"}'

# Get all
curl http://localhost:8080/api/students

# Update
curl -X PUT http://localhost:8080/api/students/1 \
  -H "Content-Type: application/json" \
  -d '{"name":"Updated","email":"update@example.com","phone":"9876543210","address":"Updated","enrollmentDate":"2026-02-01"}'

# Delete
curl -X DELETE http://localhost:8080/api/students/1
```

### Method 3: Using Postman
1. Download and install Postman
2. Create requests for each endpoint
3. Set method, URL, and headers
4. Send and view responses

---

## 🛠️ Project Structure

```
STUDENT MANAGEMENT SYSTEM/
├── src/main/java/com/example/student_managemen_system/
│   ├── StudentManagementSystemApplication.java     # Entry point
│   ├── model/Student.java                          # Entity
│   ├── repository/StudentRepository.java           # Data access
│   ├── service/StudentService.java                 # Business logic
│   ├── controller/StudentController.java           # REST endpoints
│   └── config/CorsConfig.java                      # CORS setup
├── src/main/resources/
│   ├── application.properties                      # Config
│   └── static/index.html                           # Frontend UI
├── pom.xml                                         # Maven config
├── README_COMPLETE.md                              # Full documentation
└── test-api.sh                                     # Test script
```

---

## 📊 Database Schema

### Students Table
```sql
CREATE TABLE students (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    address VARCHAR(255),
    enrollment_date DATE NOT NULL,
    created_at DATE NOT NULL,
    updated_at DATE NOT NULL
);
```

---

## ⚙️ Configuration Details

### Default Port
- **8080** (configurable in application.properties)

### Database
- **Type**: H2 (In-Memory)
- **URL**: jdbc:h2:mem:studentdb
- **Data**: Resets when server restarts

### CORS Settings
- **Allowed Origins**: All (*)
- **Allowed Methods**: GET, POST, PUT, DELETE, OPTIONS
- **Allowed Headers**: All (*)

---

## 🐛 Troubleshooting

### Port 8080 Already in Use
```bash
# Find the process
lsof -i :8080

# Kill it
kill -9 <PID>
```

### Build Fails
```bash
# Clean build
mvn clean install -DskipTests

# Force download dependencies
mvn clean dependency:resolve install
```

### Cannot Access Frontend
- Check server is running: `curl http://localhost:8080`
- Check firewall settings
- Try different browser
- Check browser console for errors (F12)

### API Returns 404
- Ensure server is running
- Check endpoint URL spelling
- Verify JSON format for POST/PUT requests

---

## 🎓 Key Technologies

| Component | Technology | Version |
|-----------|-----------|---------|
| Framework | Spring Boot | 4.0.5 |
| Language | Java | 17+ |
| Build | Maven | 3.6+ |
| Database | H2 | 2.4.240 |
| Frontend | HTML5/CSS3/JS | Modern |
| ORM | Hibernate/JPA | 7.2.7 |

---

## 📝 Sample Data Included

### Pre-loaded Students:

| ID | Name | Email | Phone | Address |
|---|---|---|---|---|
| 1 | John Doe | john@example.com | 1234567890 | 123 Main St |
| 2 | Jane Smith | jane@example.com | 0987654321 | 456 Oak Ave |
| 3 | Robert Johnson | robert@example.com | 5555555555 | 789 Pine Rd |
| 4 | Emily Williams | emily@example.com | 4444444444 | 321 Elm St |

---

## 🚀 Next Steps

1. **Explore the Frontend**: http://localhost:8080
2. **Test CRUD Operations**: Add, edit, delete students
3. **Try the Search**: Search by name or email
4. **Test the API**: Use cURL or Postman
5. **Check Database**: Access H2 Console at http://localhost:8080/h2-console

---

## 📞 Need Help?

1. Check the `README_COMPLETE.md` for detailed documentation
2. Review API endpoints in this guide
3. Check browser console for frontend errors (F12)
4. Check application logs for backend errors
5. Verify server is running: `curl http://localhost:8080`

---

## ✅ Verification Checklist

Before starting, verify:
- [ ] Java 17+ installed: `java -version`
- [ ] Maven installed: `mvn -version`
- [ ] Port 8080 is available: `lsof -i :8080`
- [ ] Project built successfully: `mvn clean install`

After starting:
- [ ] Server running: `curl http://localhost:8080`
- [ ] Frontend loads: Open http://localhost:8080
- [ ] API responds: `curl http://localhost:8080/api/students`
- [ ] Sample data exists: Should show 4 students

---

## 🎉 You're All Set!

Your Student Management System is **ready to use**. 

**Start the server** and navigate to **http://localhost:8080** to begin managing students!

---

**Created**: April 1, 2026  
**Version**: 1.0.0  
**Status**: ✅ Production Ready

