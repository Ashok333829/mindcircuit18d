<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Static Sign-In & Sign-Out App</title>
    <style>
        /* CSS Reset & Base Styles */
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
        }

        body {
            background-color: #f0f2f5;
            color: #1c1e21;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        /* Navigation Bar */
        header {
            background-color: #ffffff;
            padding: 1rem 2rem;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.08);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 1.5rem;
            font-weight: 700;
            color: #2563eb;
            text-decoration: none;
        }

        .nav-actions {
            display: flex;
            align-items: center;
            gap: 1rem;
        }

        .user-greeting {
            font-weight: 500;
            color: #4b5563;
        }

        /* Main Container */
        main {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 2rem;
        }

        /* Card Component */
        .card {
            background: #ffffff;
            width: 100%;
            max-width: 420px;
            padding: 2.5rem;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        .card h1 {
            font-size: 1.75rem;
            margin-bottom: 0.5rem;
            color: #111827;
        }

        .card p {
            color: #6b7280;
            margin-bottom: 1.5rem;
            font-size: 0.95rem;
            line-height: 1.5;
        }

        /* Form Styles */
        .form-group {
            text-align: left;
            margin-bottom: 1.25rem;
        }

        .form-group label {
            display: block;
            font-size: 0.875rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
            color: #374151;
        }

        .form-group input {
            width: 100%;
            padding: 0.75rem;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            font-size: 1rem;
            transition: border-color 0.2s;
        }

        .form-group input:focus {
            outline: none;
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        /* Buttons */
        .btn {
            width: 100%;
            padding: 0.75rem 1.5rem;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.2s;
        }

        .btn-primary {
            background-color: #2563eb;
            color: #ffffff;
        }

        .btn-primary:hover {
            background-color: #1d4ed8;
        }

        .btn-danger {
            background-color: #ef4444;
            color: #ffffff;
            width: auto;
            padding: 0.5rem 1rem;
            font-size: 0.9rem;
        }

        .btn-danger:hover {
            background-color: #dc2626;
        }

        /* Error Message */
        .error-message {
            color: #dc2626;
            background-color: #fef2f2;
            border: 1px solid #fecaca;
            padding: 0.75rem;
            border-radius: 8px;
            font-size: 0.875rem;
            margin-bottom: 1rem;
            display: none;
        }

        /* Dashboard Content (Signed-In View) */
        .dashboard-box {
            background-color: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            padding: 1.25rem;
            margin-bottom: 1.5rem;
            text-align: left;
        }

        .dashboard-box h3 {
            font-size: 1rem;
            color: #1e293b;
            margin-bottom: 0.5rem;
        }

        .dashboard-box ul {
            list-style-position: inside;
            color: #475569;
            font-size: 0.9rem;
            line-height: 1.6;
        }

        /* Utility Class to Hide Views */
        .hidden {
            display: none !important;
        }

        /* Demo Credentials Hint */
        .demo-hint {
            margin-top: 1.5rem;
            padding-top: 1rem;
            border-top: 1px solid #e5e7eb;
            font-size: 0.85rem;
            color: #6b7280;
        }
    </style>
</head>
<body>

    <!-- Top Navigation Bar -->
    <header>
        <a href="#" class="logo">MyPortal</a>
        <div id="nav-user-section" class="nav-actions hidden">
            <span id="nav-username" class="user-greeting"></span>
            <button id="nav-signout-btn" class="btn btn-danger">Sign Out</button>
        </div>
    </header>

    <!-- Main Content Area -->
    <main>
        <!-- VIEW 1: Sign-In Form -->
        <section id="signin-view" class="card">
            <h1>Welcome Back</h1>
            <p>Please sign in to access your dashboard.</p>

            <div id="error-box" class="error-message">
                Invalid email or password. Please try again.
            </div>

            <form id="signin-form">
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" placeholder="user@example.com" required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" placeholder="••••••••" required>
                </div>

                <button type="submit" class="btn btn-primary">Sign In</button>
            </form>

            <div class="demo-hint">
                <strong>Demo Login:</strong><br>
                Email: <code>user@example.com</code> | Password: <code>password123</code>
            </div>
        </section>

        <!-- VIEW 2: Signed-In Dashboard -->
        <section id="dashboard-view" class="card hidden">
            <h1>Dashboard</h1>
            <p>You have successfully signed in to the protected static page.</p>

            <div class="dashboard-box">
                <h3>Account Details</h3>
                <ul>
                    <li><strong>Status:</strong> Active Session</li>
                    <li><strong>Email:</strong> <span id="display-email"></span></li>
                    <li><strong>Role:</strong> Standard Member</li>
                </ul>
            </div>

            <button id="main-signout-btn" class="btn btn-danger" style="width: 100%; padding: 0.75rem;">
                Sign Out
            </button>
        </section>
    </main>

    <script>
        // Hardcoded credentials for static demonstration
        const VALID_EMAIL = "user@example.com";
        const VALID_PASSWORD = "password123";

        // DOM Elements
        const signinView = document.getElementById("signin-view");
        const dashboardView = document.getElementById("dashboard-view");
        const navUserSection = document.getElementById("nav-user-section");
        
        const signinForm = document.getElementById("signin-form");
        const emailInput = document.getElementById("email");
        const passwordInput = document.getElementById("password");
        const errorBox = document.getElementById("error-box");

        const navUsername = document.getElementById("nav-username");
        const displayEmail = document.getElementById("display-email");
        const navSignoutBtn = document.getElementById("nav-signout-btn");
        const mainSignoutBtn = document.getElementById("main-signout-btn");

        // Function to update UI based on authentication state
        function checkAuthState() {
            const loggedInUser = localStorage.getItem("staticAppUser");

            if (loggedInUser) {
                // User is signed in
                signinView.classList.add("hidden");
                dashboardView.classList.remove("hidden");
                navUserSection.classList.remove("hidden");

                navUsername.textContent = loggedInUser;
                displayEmail.textContent = loggedInUser;
            } else {
                // User is signed out
                signinView.classList.remove("hidden");
                dashboardView.classList.add("hidden");
                navUserSection.classList.add("hidden");
            }
        }

        // Handle Sign-In Form Submission
        signinForm.addEventListener("submit", function (event) {
            event.preventDefault(); // Prevent page reload

            const enteredEmail = emailInput.value.trim();
            const enteredPassword = passwordInput.value;

            if (enteredEmail === VALID_EMAIL && enteredPassword === VALID_PASSWORD) {
                // Hide error if previously shown
                errorBox.style.display = "none";

                // Save session in localStorage
                localStorage.setItem("staticAppUser", enteredEmail);

                // Clear form fields
                signinForm.reset();

                // Update UI
                checkAuthState();
            } else {
                // Show error message
                errorBox.style.display = "block";
            }
        });

        // Handle Sign-Out
        function handleSignOut() {
            localStorage.removeItem("staticAppUser");
            checkAuthState();
        }

        navSignoutBtn.addEventListener("click", handleSignOut);
        mainSignoutBtn.addEventListener("click", handleSignOut);

        // Initialize app state on page load
        checkAuthState();
    </script>
</body>
</html>
