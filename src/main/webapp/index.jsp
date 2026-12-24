
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AshokDevops | Login & Signup</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

body {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    overflow: hidden;
    background: linear-gradient(135deg, #080d35, #172b70, #501a80);
    background-size: 300% 300%;
    animation: gradient 8s ease infinite;
}

@keyframes gradient {
    0% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
    100% { background-position: 0% 50%; }
}

.circle {
    position: absolute;
    border-radius: 50%;
    background: rgba(255,255,255,0.08);
    animation: float 7s infinite ease-in-out;
}

.circle.one {
    width: 220px;
    height: 220px;
    top: 5%;
    left: 10%;
}

.circle.two {
    width: 150px;
    height: 150px;
    bottom: 5%;
    right: 12%;
    animation-delay: 2s;
}

.circle.three {
    width: 90px;
    height: 90px;
    bottom: 20%;
    left: 15%;
    animation-delay: 3s;
}

@keyframes float {
    0%,100% { transform: translateY(0) rotate(0); }
    50% { transform: translateY(-35px) rotate(180deg); }
}

.container {
    position: relative;
    width: 390px;
    max-width: 92%;
    padding: 35px;
    background: rgba(255,255,255,0.12);
    backdrop-filter: blur(20px);
    border: 1px solid rgba(255,255,255,0.25);
    border-radius: 22px;
    box-shadow: 0 20px 60px rgba(0,0,0,0.35);
    animation: appear 1s ease;
    z-index: 2;
}

@keyframes appear {
    from { opacity: 0; transform: translateY(40px); }
    to { opacity: 1; transform: translateY(0); }
}

.logo {
    text-align: center;
    font-size: 27px;
    font-weight: bold;
    color: #fff;
    margin-bottom: 8px;
}

.logo span {
    color: #42e8ff;
}

.subtitle {
    text-align: center;
    color: #d4d9ff;
    font-size: 13px;
    margin-bottom: 25px;
}

.tabs {
    display: flex;
    background: rgba(0,0,0,0.2);
    padding: 5px;
    border-radius: 10px;
    margin-bottom: 25px;
}

.tabs button {
    width: 50%;
    border: none;
    padding: 11px;
    cursor: pointer;
    color: white;
    background: transparent;
    border-radius: 8px;
    font-size: 15px;
    transition: 0.3s;
}

.tabs button.active {
    background: linear-gradient(90deg, #00c6ff, #7655ff);
    box-shadow: 0 4px 15px rgba(0,198,255,0.3);
}

.form {
    display: none;
    animation: slide 0.5s ease;
}

.form.active {
    display: block;
}

@keyframes slide {
    from { opacity: 0; transform: translateX(20px); }
    to { opacity: 1; transform: translateX(0); }
}

.input-box {
    margin-bottom: 17px;
}

.input-box label {
    display: block;
    color: white;
    margin-bottom: 7px;
    font-size: 13px;
}

.input-box input {
    width: 100%;
    padding: 13px;
    border: 1px solid rgba(255,255,255,0.25);
    border-radius: 9px;
    outline: none;
    background: rgba(255,255,255,0.1);
    color: white;
    font-size: 14px;
    transition: 0.3s;
}

.input-box input::placeholder {
    color: #c7c9e7;
}

.input-box input:focus {
    border-color: #42e8ff;
    box-shadow: 0 0 12px rgba(66,232,255,0.3);
}

.password-wrap {
    position: relative;
}

.password-wrap input {
    padding-right: 55px;
}

.toggle {
    position: absolute;
    right: 12px;
    top: 50%;
    transform: translateY(-50%);
    color: #42e8ff;
    cursor: pointer;
    font-size: 12px;
}

.options {
    display: flex;
    justify-content: space-between;
    color: white;
    font-size: 12px;
    margin: 5px 0 20px;
}

.options a {
    color: #42e8ff;
    text-decoration: none;
}

.submit-btn {
    width: 100%;
    padding: 13px;
    border: none;
    border-radius: 9px;
    background: linear-gradient(90deg,#00c6ff,#7655ff);
    color: white;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

.submit-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(0,198,255,0.4);
}

.footer {
    color: #d4d9ff;
    text-align: center;
    font-size: 12px;
    margin-top: 22px;
}

.footer span {
    color: #42e8ff;
}

@media(max-width:480px) {
    .container { padding: 25px 20px; }
}
</style>
</head>

<body>

<div class="circle one"></div>
<div class="circle two"></div>
<div class="circle three"></div>

<div class="container">

    <div class="logo">Ashok<span>Devops</span></div>
    <p class="subtitle">Welcome! Access your account securely.</p>

    <div class="tabs">
        <button class="active" onclick="showForm('login',this)">Sign In</button>
        <button onclick="showForm('signup',this)">Sign Up</button>
    </div>

    <!-- SIGN IN -->
    <form class="form active" id="login" onsubmit="handleSubmit(event,'Sign In')">

        <div class="input-box">
            <label>Email Address</label>
            <input type="email" placeholder="Enter your email" required>
        </div>

        <div class="input-box">
            <label>Password</label>
            <div class="password-wrap">
                <input type="password" id="loginPass" placeholder="Enter password" required minlength="6">
                <span class="toggle" onclick="togglePassword('loginPass',this)">SHOW</span>
            </div>
        </div>

        <div class="options">
            <label><input type="checkbox"> Remember me</label>
            <a href="#" onclick="alert('Please contact the administrator to reset your password.')">Forgot Password?</a>
        </div>

        <button class="submit-btn" type="submit">Sign In →</button>
    </form>

    <!-- SIGN UP -->
    <form class="form" id="signup" onsubmit="handleSubmit(event,'Sign Up')">

        <div class="input-box">
            <label>Full Name</label>
            <input type="text" placeholder="Enter your name" required>
        </div>

        <div class="input-box">
            <label>Email Address</label>
            <input type="email" placeholder="Enter your email" required>
        </div>

        <div class="input-box">
            <label>Password</label>
            <div class="password-wrap">
                <input type="password" id="signupPass" placeholder="Create password" minlength="6" required>
                <span class="toggle" onclick="togglePassword('signupPass',this)">SHOW</span>
            </div>
        </div>

        <div class="input-box">
            <label>Confirm Password</label>
            <input type="password" id="confirmPass" placeholder="Confirm password" minlength="6" required>
        </div>

        <button class="submit-btn" type="submit">Create Account →</button>
    </form>

    <div class="footer">
        © 2026 <span>AshokDevops</span> | All Rights Reserved
    </div>

</div>

<script>
function showForm(formId, button) {
    document.querySelectorAll('.form').forEach(form => {
        form.classList.remove('active');
    });

    document.querySelectorAll('.tabs button').forEach(btn => {
        btn.classList.remove('active');
    });

    document.getElementById(formId).classList.add('active');
    button.classList.add('active');
}

function togglePassword(id, element) {
    const input = document.getElementById(id);

    if (input.type === "password") {
        input.type = "text";
        element.textContent = "HIDE";
    } else {
        input.type = "password";
        element.textContent = "SHOW";
    }
}

function handleSubmit(event, type) {
    event.preventDefault();

    if (type === "Sign Up") {
        const password = document.getElementById("signupPass").value;
        const confirm = document.getElementById("confirmPass").value;

        if (password !== confirm) {
            alert("Passwords do not match!");
            return;
        }
    }

    alert(type + " form submitted successfully! Demo only.");
}
</script>

</body>
</html>
