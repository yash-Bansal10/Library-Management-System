<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>LMS Register</title>
    <style>
        body { font-family: sans-serif; background-color: #e8eaf6; display: flex; justify-content: center; align-items: center; min-height: 100vh; margin: 0; }
        .register-container { background-color: #ffffff; padding: 40px; border-radius: 12px; box-shadow: 0 8px 30px rgba(27, 42, 63, 0.15); width: 350px; }
        h2 { text-align: center; color: #388e3c; margin-bottom: 25px; }
        input[type="text"], input[type="password"], input[type="email"] { width: 100%; padding: 12px; margin: 10px 0 20px 0; display: inline-block; border: 1px solid #ccc; border-radius: 6px; box-sizing: border-box; }
        button { background-color: #43a047; color: white; padding: 14px 20px; margin: 8px 0; border: none; border-radius: 6px; cursor: pointer; width: 100%; font-size: 16px; font-weight: bold; transition: background-color 0.3s, transform 0.2s; }
        button:hover { background-color: #388e3c; transform: translateY(-1px); }
        .message { padding: 10px; margin-bottom: 15px; border-radius: 6px; text-align: center; font-weight: 500; }
        .error { background-color: #ffcdd2; color: #c62828; border: 1px solid #c62828; }
        .login-link { text-align: center; margin-top: 15px; font-size: 14px; }
        .login-link a { color: #3949ab; text-decoration: none; }
        .login-link a:hover { text-decoration: underline; }
    </style>
</head>
<body>

<%
    // --- JDBC Connection Settings ---
    final String JDBC_URL = "jdbc:mysql://localhost:3306/library_management";
    final String JDBC_USER = "root";
    final String JDBC_PASSWORD = "Yash.acc@mysql";

    String errorMessage = null;

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email = request.getParameter("email");

        if (username == null || username.trim().isEmpty() || password == null || password.trim().isEmpty()) {
            errorMessage = "Username and password are required.";
        } else {
            Connection conn = null;
            PreparedStatement ps = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASSWORD);
                String sql = "INSERT INTO users (username, password, email) VALUES (?, ?, ?)";
                ps = conn.prepareStatement(sql);
                ps.setString(1, username);
                ps.setString(2, password);
                ps.setString(3, email);

                int rowsAffected = ps.executeUpdate();

                if (rowsAffected > 0) {
                    // Registration Success: Redirect to login page with a success message
                    request.setAttribute("successMessage", "Registration successful! Please log in.");
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                    return; // Stop further JSP processing
                } else {
                    errorMessage = "Registration failed. Please try again.";
                }

            } catch (SQLException e) {
                // Check for duplicate key error (username unique constraint)
                if (e.getSQLState().startsWith("23")) { 
                    errorMessage = "Registration failed: The username or email already exists.";
                } else {
                    errorMessage = "Database error: " + e.getMessage();
                }
                e.printStackTrace();
            } catch (ClassNotFoundException e) {
                errorMessage = "JDBC Driver not found.";
                e.printStackTrace();
            } finally {
                // Close resources
                if (ps != null) try { ps.close(); } catch (SQLException ignore) {}
                if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
            }
        }
    }
%>

<div class="register-container">
    <h2>Register for LMS</h2>

    <%-- Display error messages --%>
    <% 
        if (errorMessage != null) {
    %>
        <div class="message error"><%= errorMessage %></div>
    <%
        }
    %>

    <form action="register.jsp" method="post">
        <label for="username"><b>Username</b></label>
        <input type="text" placeholder="Enter Username" name="username" id="username" required>

        <label for="email"><b>Email</b></label>
        <input type="email" placeholder="Enter Email" name="email" id="email" required>

        <label for="password"><b>Password</b></label>
        <input type="password" placeholder="Enter Password" name="password" id="password" required>
            
        <button type="submit">Register</button>
    </form>
    
    <div class="login-link">
        Already have an account? <a href="login.jsp">Login Here</a>
    </div>
</div>

</body>
</html>