<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>StayMate - Login</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/auth.css">
</head>
<body>

    <div class="auth-container">

        <div class="auth-left">
            <h1>Welcome Back</h1>
            <p>Login to continue finding your place, finding your people.</p>
            <a href="register.jsp" class="btn-outline">Register</a>
        </div>

        <div class="auth-right">
            <h2>Login Here</h2>

            <% if ("true".equals(request.getParameter("registered"))) { %>
                <p style="color:#27ae60; font-size:14px; margin-bottom:10px;">
                    Registration successful! Please login below.
                </p>
            <% } %>

            <form action="LoginServlet" method="post">

                <label>Login As</label>
                <select name="role" required>
                    <option value="" disabled selected>Select Role</option>
                    <option value="student">Student</option>
                    <option value="owner">Hostel Owner</option>
                </select>

                <label>Email</label>
                <input type="email" name="email" placeholder="Enter your email" required>

                <label>Password</label>
                <input type="password" name="password" placeholder="Enter your password" required>

                <div class="btn-row">
                    <button type="submit" class="btn-primary">Login</button>
                    <a href="index.html" class="btn-cancel">Cancel</a>
                </div>

                <p class="switch-link">Don't have an account? <a href="register.jsp">Register here</a></p>

            </form>
        </div>

    </div>

</body>
</html>