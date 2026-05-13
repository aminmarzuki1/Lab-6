<%-- 
    Name: ABDUL MUHAIMIN BIN MARZUKI
    Student ID: S77048
    Course: PEMBANGUNAN APLIKASI BERASASKAN WEB
    Date: 13/5/2026
--%>

<html>
<head>
    <title>Insert Author</title>
</head>
<body>

<h1>Register New Author</h1>

<form action="processAuthor.jsp" method="post">
    Author No: <input type="text" name="authno"><br><br>
    Name: <input type="text" name="name"><br><br>
    Address: <input type="text" name="address"><br><br>
    City: <input type="text" name="city"><br><br>
    State: <input type="text" name="state"><br><br>
    Zip:
    <select name="zip">
        <option value="84000">84000</option>
        <option value="43000">43000</option>
        <option value="22000">22000</option>
    </select><br><br>

    <input type="submit" value="Submit">
    <input type="reset" value="Cancel">
</form>

</body>
</html>