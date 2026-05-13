<%-- 
    Name: ABDUL MUHAIMIN BIN MARZUKI
    Student ID: S77048
    Course: PEMBANGUNAN APLIKASI BERASASKAN WEB
    Date: 13/5/2026
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Student Registration</title>
</head>
<body>

    <h1>Lab 6 - Task 3</h1>
    <h2>Student Registration Form</h2>

    <form action="processStudent.jsp" method="post">

        <table>
            <tr>
                <td>Student ID:</td>
                <td>
                    <input type="text" name="stuid" required>
                </td>
            </tr>

            <tr>
                <td>Student Name:</td>
                <td>
                    <input type="text" name="stuname" required>
                </td>
            </tr>

            <tr>
                <td>Program:</td>
                <td>
                    <select name="stuprogram">
                        <option>BSc with IM</option>
                        <option>BSc Soft. Eng.</option>
                        <option>BSc in Robotics</option>
                    </select>
                </td>
            </tr>

            <tr>
                <td>Address:</td>
                <td>
                    <textarea name="address"></textarea>
                </td>
            </tr>

            <tr>
                <td colspan="2">
                    <input type="submit" value="Submit">
                    <input type="reset" value="Cancel">
                </td>
            </tr>

        </table>

    </form>

</body>
</html>