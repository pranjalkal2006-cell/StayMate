<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>StayMate - Register</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/auth.css">
</head>
<body>

    <div class="auth-container">

        <div class="auth-left">
            <h1>Hi Here</h1>
            <p>Join StayMate and find your place, find your people.</p>
            <a href="login.jsp" class="btn-outline">Login</a>
        </div>

        <div class="auth-right">
            <h2>Register Here</h2>

            <form action="RegisterServlet" method="post" onsubmit="return validateForm()">

                <label>Register As</label>
                <select name="role" required>
                    <option value="" disabled selected>Select Role</option>
                    <option value="student">Student</option>
                    <option value="owner">Hostel Owner</option>
                </select>

                <label>Full Name</label>
                <input type="text" name="name" placeholder="Enter your full name" required>

                <label>Email</label>
                <input type="email" name="email" placeholder="Enter your email" required>

                <label>Contact Number</label>
                <input type="tel" name="contact" id="contact" placeholder="10-digit mobile number"
                       maxlength="10" pattern="[0-9]{10}" title="Enter exactly 10 digits" required>

                <label>Password</label>
                <input type="password" name="password" id="password" placeholder="Create a password (8-20 characters)"
                 minlength="8" maxlength="20" oninput="checkStrength()" required>
                <div class="strength-bar"><div id="strengthFill"></div></div>
                <p id="strengthText" class="strength-text"></p>

                <label>Confirm Password</label>
                <input type="password" name="confirmPassword" id="confirmPassword" placeholder="Re-enter your password" required>
                <p id="matchText" class="strength-text"></p>

                <div class="btn-row">
                    <button type="submit" class="btn-primary">Register</button>
                    <a href="index.html" class="btn-cancel">Cancel</a>
                </div>

                <p class="switch-link">Already have an account? <a href="login.jsp">Login here</a></p>

            </form>
        </div>

    </div>

    <script>
        // Restrict phone field to digits only
        document.getElementById('contact').addEventListener('input', function(e) {
            this.value = this.value.replace(/[^0-9]/g, '');
        });

        function checkStrength() {
            const val = document.getElementById('password').value;
            const fill = document.getElementById('strengthFill');
            const text = document.getElementById('strengthText');
            let score = 0;

            if (val.length >= 6) score++;
            if (val.length >= 10) score++;
            if (/[A-Z]/.test(val)) score++;
            if (/[0-9]/.test(val)) score++;
            if (/[^A-Za-z0-9]/.test(val)) score++;

            let width = (score / 5) * 100;
            fill.style.width = width + '%';

            if (score <= 2) {
                fill.style.backgroundColor = '#e74c3c';
                text.textContent = 'Weak password';
                text.style.color = '#e74c3c';
            } else if (score <= 3) {
                fill.style.backgroundColor = '#f39c12';
                text.textContent = 'Medium password';
                text.style.color = '#f39c12';
            } else {
                fill.style.backgroundColor = '#27ae60';
                text.textContent = 'Strong password';
                text.style.color = '#27ae60';
            }
        }

        function validateForm() {
    const contact = document.getElementById('contact').value;
    const pass = document.getElementById('password').value;
    const confirm = document.getElementById('confirmPassword').value;
    const matchText = document.getElementById('matchText');

    if (contact.length !== 10) {
        alert('Contact number must be exactly 10 digits.');
        return false;
    }

    if (pass.length < 8) {
        alert('Password must be at least 8 characters long.');
        return false;
    }
    if (!/[A-Z]/.test(pass)) {
        alert('Password must contain at least one uppercase letter.');
        return false;
    }
    if (!/[0-9]/.test(pass)) {
        alert('Password must contain at least one number.');
        return false;
    }
    if (!/[^A-Za-z0-9]/.test(pass)) {
        alert('Password must contain at least one special character (e.g. !, @, #, $).');
        return false;
    }

    if (pass !== confirm) {
        matchText.textContent = 'Passwords do not match';
        matchText.style.color = '#e74c3c';
        return false;
    }
    return true;
}
    </script>

</body>
</html>