<!DOCTYPE html>
<html>
<head>
    <title>Add Student</title>
</head>
<body style="font-family:Arial; text-align:center;">
    <h2>Add Student Details</h2>
    <form action="addStudent" method="post">
        <label>Name:</label> <input type="text" name="name" required><br><br>
        <label>Email:</label> <input type="email" name="email" required><br><br>
        <label>Course:</label> <input type="text" name="course" required><br><br>
        <input type="submit" value="Save Student">
    </form>
    <br>
    <a href="index.jsp">Back to Home</a>
</body>
</html>
