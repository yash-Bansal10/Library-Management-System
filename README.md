# Library Management System (LMS) - College Project

This is a simple, browser-based Library Management System developed as a college assignment. It uses Java Server Pages (JSP) for the frontend and business logic, and JDBC to connect to a MySQL database for persistence.

The project is structured for easy deployment directly into the Apache Tomcat `webapps` directory without requiring complex build tools.

## 🛠️ Technology Stack

* **Frontend:** HTML/CSS (Embedded in JSP)
* **Backend Logic:** Java Scriptlets (JSP)
* **Database:** MySQL
* **Connectivity:** JDBC (Java Database Connectivity)
* **Server:** Apache Tomcat (Tested with 10.x)

## 🗄️ Database Schema

The system uses a single database, `library_management`, with two main tables: `users` (for authentication) and `books` (for inventory).

| Table | Purpose | Key Columns |
| :--- | :--- | :--- |
| **`users`** | Handles Login/Registration. | `username` (UNIQUE), `password` (Plain Text), `email` |
| **`books`** | Stores the library catalog. | `title`, `author`, `isbn` (UNIQUE), `quantity` |

## 🚀 Setup & Deployment Guide

Follow these steps to get the application running on your local machine.

### 1. Database Configuration

1.  **Start MySQL:** Ensure your MySQL server is running.
2.  **Create Database:** Execute the following SQL script to create the database, tables, and insert sample data (including login credentials).

    ```sql
    CREATE DATABASE IF NOT EXISTS `library_management`;
    USE `library_management`;

    -- Users Table
    CREATE TABLE IF NOT EXISTS `users` (
      `id` INT(11) NOT NULL AUTO_INCREMENT,
      `username` VARCHAR(100) NOT NULL UNIQUE,
      `password` VARCHAR(255) NOT NULL,
      `email` VARCHAR(100) NOT NULL,
      PRIMARY KEY (`id`)
    );

    -- Books Table
    CREATE TABLE IF NOT EXISTS `books` (
      `id` INT(11) NOT NULL AUTO_INCREMENT,
      `title` VARCHAR(255) NOT NULL,
      `author` VARCHAR(255) NOT NULL,
      `isbn` VARCHAR(20) NOT NULL UNIQUE,
      `quantity` INT(11) NOT NULL DEFAULT 1,
      PRIMARY KEY (`id`)
    );

    -- Sample Data
    INSERT INTO `users` (`username`, `password`, `email`) VALUES
    ('admin', 'admin123', 'admin@library.com'),
    ('testuser', 'password', 'test@user.com');

    INSERT INTO `books` (`title`, `author`, `isbn`, `quantity`) VALUES
    ('The Art of Programming', 'Jane Doe', '978-0131429017', 5),
    ('Database Systems Design', 'John Smith', '978-0321197825', 3);
    ```

3.  **Update Credentials:** **Crucially**, the JSP files are hardcoded with the following connection details. Ensure your MySQL root password matches this, or update the password in all JSP files (`login.jsp`, `register.jsp`, `dashboard.jsp`).

    * **User:** `root`
    * **Password:** `Yash.acc@mysql`
    * **URL:** `jdbc:mysql://localhost:3306/library_management`

### 2. Tomcat Deployment

1.  **Download JDBC Connector:** You need the **MySQL Connector/J (JDBC Driver)** JAR file. Download the appropriate version (e.g., `mysql-connector-java-X.X.X.jar`).
2.  **Copy Project:** Copy the entire `Library_Management_System` folder (which includes `login.jsp`, `dashboard.jsp`, and the `WEB-INF` folder) into your Apache Tomcat's `webapps` directory.
3.  **Place JAR:** Place the downloaded JDBC JAR file into the required library path:
    ```
    Library_Management_System/WEB-INF/lib/
    ```
4.  **Restart Tomcat:** Restart your Tomcat server to load the new application context and library.

### 3. Access the Application

Open your web browser and navigate to the application's login page using the exact folder name as the context root:


http://localhost:8080/Library_Management_System/login.jsp


### 4. Default Login Credentials

Use the following credentials to test the system:

| Username | Password |
| :--- | :--- |
| `admin` | `admin123` |
| `testuser` | `password` |

***
*This project was created for educational purposes.*
