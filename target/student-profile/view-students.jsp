<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Students</title>
</head>
<body style="font-family:Arial; text-align:center;">
    <h2>All Student Records</h2>
    <table border="1" align="center" cellpadding="10">
        <tr>
            <th>Name</th>
            <th>Email</th>
            <th>Course</th>
        </tr>

        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/studentdb", "root", "root");
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM students");

                while (rs.next()) {
        %>
                    <tr>
                        <td><%= rs.getString("name") %></td>
                        <td><%= rs.getString("email") %></td>
                        <td><%= rs.getString("course") %></td>
                    </tr>
        <%
                }
                con.close();
            } catch (Exception e) {
                out.println("<tr><td colspan='3'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>
    <br>
    <a href="index.jsp">Back to Home</a>
</body>
</html>
