<%-- 
    Name: ABDUL MUHAIMIN BIN MARZUKI
    Student ID: S77048
    Course: PEMBANGUNAN APLIKASI BERASASKAN WEB
    Date: 13/5/2026
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Lab 6 - Task 5</title>

        <style>
            body {
                font-family: Arial;
                background-color: #f2f2f2;
            }

            .container {
                width: 400px;
                margin: auto;
                background: white;
                padding: 20px;
                margin-top: 50px;
                border-radius: 10px;
                box-shadow: 0 0 10px gray;
            }

            input, select {
                width: 100%;
                padding: 10px;
                margin-top: 5px;
                margin-bottom: 15px;
            }

            input[type=submit], input[type=reset] {
                width: 48%;
                cursor: pointer;
            }
        </style>
    </head>

    <body>

        <div class="container">

            <h2>Marathon Registration Form</h2>

            <form action="processMarathon.jsp" method="post">

                <label>Participant ID</label>
                <input type="text" name="participantID" required>

                <label>Participant Name</label>
                <input type="text" name="participantName" required>

                <label>Category</label>
                <select name="category">
                    <option value="5KM">5KM</option>
                    <option value="10KM">10KM</option>
                    <option value="21KM">21KM</option>
                    <option value="42KM">42KM</option>
                </select>

                <label>Email</label>
                <input type="email" name="email" required>

                <input type="submit" value="Register">
                <input type="reset" value="Cancel">

            </form>

        </div>

    </body>
</html>