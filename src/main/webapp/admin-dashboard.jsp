<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            margin: 0;
            padding: 20px;
        }
        h1 {
            text-align: center;
            color: #333;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 30px;
        }
        th, td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: left;
        }
        th {
            background-color: #6a64f1;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
    </style>
</head>
<body>
    <h1>Admin Dashboard - Submitted Applications</h1>

    <table>
        <tr>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Email</th>
            <th>Gender</th>
            <th>Phone</th>
            <th>Position</th>
            <th>DOB</th>
            <th>Address</th>
            <th>Message</th>
        </tr>
        <%
            String dburl = "jdbc:mysql://localhost:3306/application";
            String dbuser = "root";
            String dbpass = "eit123";

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection(dburl, dbuser, dbpass);
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT * FROM info");

                while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getString("fname") %></td>
            <td><%= rs.getString("lname") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("gender") %></td>
            <td><%= rs.getString("phone") %></td>
            <td><%= rs.getString("position") %></td>
            <td><%= rs.getString("start") %></td>
            <td><%= rs.getString("address") %></td>
            <td><%= rs.getString("more") %></td>
        </tr>
        <%
                }
                conn.close();
            } catch (Exception e) {
                out.println("<tr><td colspan='9'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>
</body>
</html>
