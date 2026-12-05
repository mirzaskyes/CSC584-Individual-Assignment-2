<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Submitted Profile</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <div class="nav-links">
            <a href="index.html">Register Profile</a>
            <a href="ProfileServlet">View All Profiles</a>
        </div>

        <h2>Student Personal Profile</h2>

        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="alert-error">${errorMessage}</div>
            <div class="action-btn">
                <a href="index.html" class="btn">Back to Form</a>
            </div>
        <% } else { %>
            <div class="alert-success">Profile successfully saved to database!</div>

            <div class="profile-card">
                <div class="profile-field">
                    <strong>Name:</strong>
                    <span>${profile.name}</span>
                </div>

                <div class="profile-field">
                    <strong>Student ID:</strong>
                    <span>${profile.studentID}</span>
                </div>

                <div class="profile-field">
                    <strong>Programme:</strong>
                    <span>${profile.programme}</span>
                </div>

                <div class="profile-field">
                    <strong>Email:</strong>
                    <span>${profile.email}</span>
                </div>

                <div class="profile-field">
                    <strong>Hobbies:</strong>
                    <span>${profile.hobbies}</span>
                </div>

                <div class="profile-field bio-field">
                    <strong>Self-Introduction:</strong>
                    <p>${profile.introduction}</p>
                </div>
            </div>

            <div class="action-btn">
                <a href="ProfileServlet" class="btn">View All Profiles</a>
                <a href="index.html" class="btn btn-secondary">Back to Form</a>
            </div>
        <% } %>
    </div>
</body>
</html>
