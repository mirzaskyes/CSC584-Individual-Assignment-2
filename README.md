# CSC584 Individual Assignment 2 - Updated Personal Profile Web Application

## Project Description
A database-driven Personal Profile Web Application built using the MVC architecture as part of the CSC584 course assignment requirements. It collects user profile information through an HTML form, encapsulates the data in a `ProfileBean` JavaBean, persists and retrieves records from an Apache Derby (Java DB) database via a Java Servlet and JDBC, and displays both individual submitted profiles and a searchable, manageable directory on JSP pages.

## Author
Name: HARITH MIRZA BIN MADRADZI
Student ID: 2025178523

## Implemented Features
- **MVC Architecture:** Separates data modeling (`ProfileBean`), request and database processing (`ProfileServlet` & `DBConnection`), and presentation views (`index.html`, `profile.jsp`, `viewProfiles.jsp`).
- **Profile Registration (`index.html` & `ProfileServlet`):** Collects Student ID, Full Name, Programme, Email Address, Hobbies, and Self-Introduction via an HTTP `POST` request and inserts records into Java DB using `PreparedStatement`.
- **Submitted Profile View (`profile.jsp`):** Displays the newly saved profile details using JavaBean Expression Language (`${profile.*}`) with confirmation and error alerts.
- **Student Profile Directory (`viewProfiles.jsp`):** Retrieves and displays all stored database records in a responsive table via an HTTP `GET` request.
- **Search Functionality:** Filters student records dynamically by Student ID or Name (case-insensitive).

## Output Screenshots
### Form Page
![Form Screenshot](screenshots/form2.jpeg)

### Profile Page
![Profile Updated Screenshot](screenshots/profile2.jpeg)

### All Profile Page
![All Profile Screenshot](screenshots/allprofile.jpeg)

### Search Result Page
![Search Result Screenshot](screenshots/searchresult.jpeg)

### Delete Profile Message
![Delete Profile Screenshot](screenshots/deleteprofile.jpeg)
