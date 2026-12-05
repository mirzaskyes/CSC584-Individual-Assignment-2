<%-- 
    Document   : viewProfile
    Created on : Dec 2, 2026, 2:22:55 PM
    Author     : Mirza
--%>

<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.profile.model.ProfileBean" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Student Profiles</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container container-wide">
        <div class="nav-links">
            <a href="index.html">Register Profile</a>
            <a href="ProfileServlet" class="active">View All Profiles</a>
        </div>

        <h2>Student Profile Directory</h2>

        <% if (request.getAttribute("message") != null) { %>
            <div class="alert-success">${message}</div>
        <% } %>

        <form action="ProfileServlet" method="get" class="search-bar">
            <input type="text" name="search" placeholder="Search by Student ID or Name..."
                   value="<%= request.getAttribute("searchQuery") != null ? request.getAttribute("searchQuery") : "" %>">
            <button type="submit" class="btn-small">Search</button>
            <a href="ProfileServlet" class="btn btn-small btn-secondary">Reset</a>
        </form>

        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>Student ID</th>
                        <th>Name</th>
                        <th>Programme</th>
                        <th>Email</th>
                        <th>Hobbies</th>
                        <th>Self-Introduction</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<ProfileBean> list = (List<ProfileBean>) request.getAttribute("profileList");
                        if (list != null && !list.isEmpty()) {
                            for (ProfileBean p : list) {
                    %>
                    <tr>
                        <td><strong><%= p.getStudentID() %></strong></td>
                        <td><%= p.getName() %></td>
                        <td><%= p.getProgramme() %></td>
                        <td><%= p.getEmail() %></td>
                        <td><%= p.getHobbies() %></td>
                        <td><%= p.getIntroduction() %></td>
                        <td>
                            <a href="ProfileServlet?action=delete&studentID=<%= p.getStudentID() %>"
                               class="btn-delete"
                               onclick="return confirm('Delete profile for <%= p.getName() %>?');">Delete</a>
                        </td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="7" style="text-align:center; padding: 20px;">
                            No student profiles found.
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
