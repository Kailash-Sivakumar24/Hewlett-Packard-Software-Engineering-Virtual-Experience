# Employee REST Service

1.A Spring Boot RESTful web service to manage employee data.
2.Can accept and respond to HTTP requests as well as support uploading JSON data.
3.Unit tests to access application's performances.

## Features

- **Task 2**: Basic web server with GET endpoint to retrieve all employees
- **Task 3**: POST endpoint to upload JSON employee data
- **Task 4**: Comprehensive unit tests to validate application functionality

## API Endpoints

### GET /employees/
Returns a list of all employees in JSON format.

**Response:**
```json
{
  "employeeList": [
    {
      "employee_id": "1",
      "first_name": "First1",
      "last_name": "Last1",
      "email": "Email1",
      "title": "Title1"
    }
  ]
}
```

### POST /employees/
Adds a new employee to the system.

**Request Body:**
```json
{
  "employee_id": "djones3",
  "first_name": "Daria",
  "last_name": "Jones",
  "email": "dariajones@gmail.com",
  "title": "Software developer"
}
```

**Response:**
- Status: 201 Created
- Location header: `/employees/{id}`

## Prerequisites

- Java 17 or higher
- Maven 3.6+ 

## Running the Application

### Build the project
```powershell
mvn clean install
```

### Run the application
```powershell
mvn spring-boot:run
```

The server will start on `http://localhost:8080`

### Test the endpoints

**Get all employees:**
```powershell
curl http://localhost:8080/employees/
or
./test-get.ps1
```

**Add a new employee:**
```powershell
curl.exe -i -X POST "http://localhost:8080/employees/" -H "Content-Type: application/json" -d '{"employee_id":"djones3","first_name":"test","last_name":"1","email":"test1@gmail.com","title":"Software developer"}'
or
./test-post.ps1

**Delete an employee:**
```powershell
curl.exe -i -X DELETE "http://localhost:8080/employees/{id}"
or
./test-delete.ps1
```
```

## Running Tests

Execute all unit tests:
```powershell
mvn test
```

## Project Structure

```
employees/
├── src/
│   ├── main/
│   │   ├── java/com/example/restservice/
│   │   │   ├── Employee.java              # Employee model
│   │   │   ├── Employees.java             # Employee list wrapper
│   │   │   ├── EmployeeManager.java       # Repository layer
│   │   │   ├── EmployeeController.java    # REST controller
│   │   │   └── RestServiceApplication.java # Main application
│   │   └── resources/
│   │       └── application.properties      # Configuration
│   └── test/
│       └── java/com/example/restservice/
│           └── RestServiceApplicationTests.java # Unit tests
└── pom.xml                                 # Maven configuration
```

## Technologies Used

- Spring Boot 3.1.5
- Java 17
- JUnit 5
- Mockito
- Maven
