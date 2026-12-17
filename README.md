# Placement Management System

A web-based **Placement Management System** developed using Java, JSP, Servlets, JDBC, and MySQL. This application helps colleges manage student placement activities, job opportunities, candidates, and student job applications.

## Project Overview

The Placement Management System provides two separate modules:

- **Student Module:** Students can log in, view available jobs, apply for opportunities, check their applications, and view their profiles.
- **Admin Module:** Administrators can log in and manage candidates, job opportunities, and student applications.

The application uses Java Servlets for request handling, JSP for the user interface, JDBC for database connectivity, and MySQL for storing application data.

## Technologies Used

| Technology      | Usage                   |
| --------------- | ----------------------- |
| Java (JDK 21)   | Backend development     |
| JSP             | Dynamic web pages       |
| Servlets        | Request processing      |
| JDBC            | Database connectivity   |
| MySQL           | Database                |
| HTML5           | Page structure          |
| CSS3            | User interface styling  |
| Apache Tomcat 9 | Web server              |
| Eclipse IDE     | Development environment |

## Features

### Student Module

- Student login and authentication.
- Student dashboard.
- View available job opportunities.
- Apply for available jobs.
- View submitted applications.
- View student profile.
- Session management and logout.

### Admin Module

- Admin login using email and password.
- Admin dashboard.
- Candidate management.
- Add, update, view and delete candidate records (where implemented).
- Job management.
- View student job applications.
- Admin session management and logout.

## Demo Login Credentials

Use the following administrator credentials to access the admin module, provided this account and password are configured in the database:

| Field          | Demo Value         |
| -------------- | ------------------ |
| Admin Email    | `admin@portal.com` |
| Admin Password | `Admin@3001`       |

**How to access Admin Login:**

1. Start the application on Tomcat.
2. Open the application in your browser.
3. Navigate to the Admin Login page.
4. Enter the demo email and password above.
5. Click **Admin Login**.
6. After successful authentication, the Admin Dashboard will open.

**Student Login:**

Students should use an existing student account registered in the database. Use the student registration option if it is available in your project.

**Security Note:** These are demonstration credentials for local testing. Do not reuse them for a production application. Anyone who can access this public README can see these credentials. Change the password before using the application in a real environment.

## Project Architecture

The application follows a layered architecture:

1. **Model:** Contains Java classes representing application entities.
2. **DAO (Data Access Object):** Performs database operations.
3. **Controller:** Handles HTTP requests using Servlets.
4. **View:** Displays pages using JSP, HTML, and CSS.
5. **Database:** Stores application information in MySQL.

## Project Structure

```text
Placement_Management_System/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── placement/
│       │           ├── controller/
│       │           ├── dao/
│       │           ├── model/
│       │           └── util/
│       │
│       └── webapp/
│           ├── JSP Pages
│           ├── CSS Files
│           └── WEB-INF/
│
├── build/
├── .classpath
├── .project
└── README.md
```

## Prerequisites

Install the following software:

- JDK 21
- Eclipse IDE for Enterprise Java and Web Developers
- Apache Tomcat 9
- MySQL Server
- MySQL Connector/J

## Installation and Setup

### Step 1: Clone the Repository

Open Command Prompt or Terminal:

```bash
git clone https://github.com/BHUVANA489/Placement_Management_System.git
```

Navigate into the project:

```bash
cd Placement_Management_System
```

### Step 2: Import into Eclipse

1. Open Eclipse IDE.
2. Select **File → Import**.
3. Choose **General → Existing Projects into Workspace**.
4. Browse to the cloned project folder.
5. Select the project and click Finish.

### Step 3: Configure Apache Tomcat

1. Open the Servers tab in Eclipse.
2. Add Apache Tomcat 9.
3. Configure the JDK.
4. Add the project to the Tomcat server.

### Step 4: Configure MySQL

1. Start your MySQL server.
2. Create the database:

```sql
CREATE DATABASE placement_db;
```

3. Create the required tables using the database schema for this project.
4. Configure your MySQL URL, username, and password in `DBConnection.java`.
5. Make sure the MySQL Connector/J JAR is added to the project build path.

**Important:** The database schema and records must be set up before logging in. The demo admin account must exist in the `admins` table.

### Step 5: Run the Application

1. Right-click the project in Eclipse.
2. Select **Run As → Run on Server**.
3. Select Apache Tomcat 9.
4. Click Finish.

Open the application:

```text
http://localhost:8080/Placement_Management_System/
```

If your deployed context path is different, replace `Placement_Management_System` with the actual context path.

## Database Configuration

The project uses MySQL database `placement_db`.

The main application modules use database records for:

- Student information
- Admin information
- Candidate information
- Job opportunities
- Student job applications

Database connection settings are maintained in:

```text
com.placement.util.DBConnection
```

## Learning Outcomes

- Java web application development.
- JSP and Servlet implementation.
- JDBC and MySQL connectivity.
- DAO design pattern.
- Authentication and session management.
- CRUD operations.
- Role-based application modules.
- Integration of frontend pages with backend logic.

## Author

**Bhuvaneswari**

GitHub: [BHUVANA489](https://github.com/BHUVANA489)

## GitHub Repository

[Placement Management System](https://github.com/BHUVANA489/Placement_Management_System)

---

*Developed as a Java Web Development Project.*
