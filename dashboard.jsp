<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.List, java.util.ArrayList" %>
<%
    // --- Security Check ---
    if (session.getAttribute("isLoggedIn") == null || !(Boolean)session.getAttribute("isLoggedIn")) {
        response.sendRedirect("login.jsp");
        return;
    }
    String username = (String) session.getAttribute("username");

    // --- JDBC Connection Settings ---
    final String JDBC_URL = "jdbc:mysql://localhost:3306/library_management";
    final String JDBC_USER = "root";
    final String JDBC_PASSWORD = "Yash.acc@mysql";

    // Data structures to hold book info
    List<String[]> books = new ArrayList<>();
    String fetchError = null;

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(JDBC_URL, JDBC_USER, JDBC_PASSWORD);
        String sql = "SELECT title, author, isbn, quantity FROM books ORDER BY title";
        ps = conn.prepareStatement(sql);
        rs = ps.executeQuery();

        while (rs.next()) {
            String title = rs.getString("title");
            String author = rs.getString("author");
            String isbn = rs.getString("isbn");
            int quantity = rs.getInt("quantity");
            
            // Add book data as a String array: {Title, Author, ISBN, Quantity}
            books.add(new String[]{title, author, isbn, String.valueOf(quantity)});
        }

    } catch (SQLException e) {
        fetchError = "Error fetching books: " + e.getMessage();
        e.printStackTrace();
    } catch (ClassNotFoundException e) {
        fetchError = "JDBC Driver not found. Check setup.";
        e.printStackTrace();
    } finally {
        if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
        if (ps != null) try { ps.close(); } catch (SQLException ignore) {}
        if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>LMS Dashboard</title>
    <style>
        body { font-family: sans-serif; background-color: #f4f7f6; margin: 0; padding: 0; }
        .header { background-color: #3949ab; color: white; padding: 20px 40px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1); }
        .header h1 { margin: 0; font-size: 24px; }
        .header .user-info { font-size: 16px; display: flex; align-items: center; }
        .header a { color: #ffeb3b; text-decoration: none; margin-left: 20px; font-weight: bold; transition: color 0.3s; }
        .header a:hover { color: #fdd835; text-decoration: underline; }
        .container { padding: 40px; max-width: 1200px; margin: 0 auto; }
        .welcome { background-color: #e8eaf6; padding: 25px; border-radius: 8px; margin-bottom: 30px; border-left: 5px solid #3949ab; }
        h2 { color: #3949ab; border-bottom: 2px solid #ccc; padding-bottom: 10px; margin-top: 0; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; background-color: white; box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05); border-radius: 8px; overflow: hidden; }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid #eee; }
        th { background-color: #f1f4f9; color: #333; font-weight: 600; }
        tr:hover { background-color: #f9f9f9; }
        .quantity-in-stock { font-weight: bold; color: #43a047; }
        .error-message { color: #c62828; background-color: #ffcdd2; padding: 15px; border-radius: 6px; text-align: center; margin-bottom: 20px; }
    </style>
</head>
<body>

<div class="header">
    <h1>Library Management System</h1>
    <div class="user-info">
        <span>Welcome, <%= username %>!</span>
        <a href="logout.jsp">Logout</a>
    </div>
</div>

<div class="container">
    <div class="welcome">
        <h2>Your Library Dashboard</h2>
        <p>This is the main catalog. You currently have **<%= books.size() %>** unique book titles in the system.</p>
    </div>

    <% if (fetchError != null) { %>
        <div class="error-message">
            **Database Fetch Error:** <%= fetchError %>
        </div>
    <% } %>

    <h2>Book Inventory</h2>
    <table>
        <thead>
            <tr>
                <th>Title</th>
                <th>Author</th>
                <th>ISBN</th>
                <th>Quantity in Stock</th>
            </tr>
        </thead>
        <tbody>
            <% 
                if (books.isEmpty() && fetchError == null) {
            %>
                <tr><td colspan="4" style="text-align: center; color: #666;">No books found in the inventory.</td></tr>
            <% 
                } else {
                    for (String[] book : books) {
            %>
                <tr>
                    <td><%= book[0] %></td>
                    <td><%= book[1] %></td>
                    <td><%= book[2] %></td>
                    <td class="quantity-in-stock"><%= book[3] %></td>
                </tr>
            <% 
                    }
                }
            %>
        </tbody>
    </table>
    
</div>

</body>
</html>