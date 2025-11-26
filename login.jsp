<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>LMS Login</title>
    <style>
        body { font-family: sans-serif; background-color: #e8eaf6; display: flex; justify-content: center; align-items: center; min-height: 100vh; margin: 0; }
        .login-container { background-color: #ffffff; padding: 40px; border-radius: 12px; box-shadow: 0 8px 30px rgba(27, 42, 63, 0.15); width: 350px; }
        h2 { text-align: center; color: #3949ab; margin-bottom: 25px; }
        input[type="text"], input[type="password"] { width: 100%; padding: 12px; margin: 10px 0 20px 0; display: inline-block; border: 1px solid #ccc; border-radius: 6px; box-sizing: border-box; }
        button { background-color: #3949ab; color: white; padding: 14px 20px; margin: 8px 0; border: none; border-radius: 6px; cursor: pointer; width: 100%; font-size: 16px; font-weight: bold; transition: background-color 0.3s, transform 0.2s; }
        button:hover { background-color: #303f9f; transform: translateY(-1px); }
        .message { padding: 10px; margin-bottom: 15px; border-radius: 6px; text-align: center; font-weight: 500; }
        .error { background-color: #ffcdd2; color: #c62828; border: 1px solid #c62828; }
        .success { background-color: #c8e6c9; color: #2e7d32; border: 1px solid #2e7d32; }
        .register-link { text-align: center; margin-top: 15px; font-size: 14px; }
        .register-link a { color: #3949ab; text-decoration: none; }
        .register-link a:hover { text-decoration: underline; }
    </style>
</head>
<body>

<%
    // --- JDBC Connection Settings ---
    final String JDBC_URL = "jdbc:mysql://localhost:3306/library_management?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
    final String JDBC_USER = "root";
    final String JDBC_PASSWORD = "Yash.acc@mysql";

    String errorMessage = null;
    String successMessage = (String) request.getAttribute("successMessage"); // Check for registration success message

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASSWORD);
            String sql = "SELECT username FROM users WHERE username = ? AND password = ?";
            ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);

            rs = ps.executeQuery();

            if (rs.next()) {
                // Login Success
                session.setAttribute("username", username);
                session.setAttribute("isLoggedIn", true);
                response.sendRedirect("dashboard.jsp");
                return; // Stop further JSP processing
            } else {
                errorMessage = "Invalid username or password.";
            }

        } catch (SQLException e) {
            errorMessage = "Database error: " + e.getMessage();
            e.printStackTrace();
        } catch (ClassNotFoundException e) {
            errorMessage = "JDBC Driver not found. Please ensure mysql-connector-java.jar is in WEB-INF/lib.";
            e.printStackTrace();
        } finally {
            // Close resources
            if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
            if (ps != null) try { ps.close(); } catch (SQLException ignore) {}
            if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
        }
    }
%>

<div class="login-container">
    <h2>Library Management Login</h2>

    <%-- Display success/error messages --%>
    <% 
        if (errorMessage != null) {
    %>
        <div class="message error"><%= errorMessage %></div>
    <%
        } else if (successMessage != null) {
    %>
        <div class="message success"><%= successMessage %></div>
    <%
        }
    %>

    <form action="login.jsp" method="post">
        <label for="username"><b>Username</b></label>
        <input type="text" placeholder="Enter Username" name="username" id="username" required>

        <label for="password"><b>Password</b></label>
        <input type="password" placeholder="Enter Password" name="password" id="password" required>
            
        <button type="submit">Login</button>
    </form>
    
    <div class="register-link">
        Don't have an account? <a href="register.jsp">Register Here</a>
    </div>
</div>

</body>
</html>