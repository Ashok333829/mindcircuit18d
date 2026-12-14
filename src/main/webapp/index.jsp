
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AshokDevOpsB18</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f0f4ff;
            color: #222;
        }

        header {
            background: #101d3a;
            color: white;
            padding: 20px 8%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
        }

        header h2 {
            color: #38bdf8;
        }

        nav a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
        }

        nav a:hover {
            color: #38bdf8;
        }

        .hero {
            text-align: center;
            padding: 100px 20px;
            background: linear-gradient(135deg, #101d3a, #2563eb);
            color: white;
        }

        .hero h1 {
            font-size: 42px;
            margin-bottom: 20px;
        }

        .hero p {
            font-size: 18px;
            margin-bottom: 30px;
        }

        button {
            background: #38bdf8;
            color: #101d3a;
            border: none;
            padding: 13px 28px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        button:hover {
            background: white;
        }

        .services {
            padding: 60px 8%;
            text-align: center;
        }

        .services h2 {
            margin-bottom: 30px;
            font-size: 30px;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 25px;
        }

        .card {
            background: white;
            padding: 30px 20px;
            border-radius: 12px;
            box-shadow: 0 4px 15px #00000015;
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-8px);
        }

        .card h3 {
            color: #2563eb;
            margin-bottom: 12px;
        }

        footer {
            background: #101d3a;
            color: white;
            text-align: center;
            padding: 22px;
        }

        @media(max-width: 600px) {
            header {
                flex-direction: column;
                gap: 15px;
            }

            nav a {
                margin: 0 7px;
            }

            .hero h1 {
                font-size: 30px;
            }
        }
    </style>
</head>

<body>

<header>
    <h2>AshokDevOpsB18</h2>
    <nav>
        <a href="#home">Home</a>
        <a href="#services">Services</a>
        <a href="#about">About</a>
    </nav>
</header>

<section class="hero" id="home">
    <h1>Welcome to AshokDevOpsB18</h1>
    <p>Learn Cloud Computing, DevOps Tools & Real-Time Projects.</p>
    <button onclick="showMessage()">Explore More</button>
</section>

<section class="services" id="services">
    <h2>Our Technologies</h2>

    <div class="cards">
        <div class="card">
            <h3>AWS Cloud</h3>
            <p>EC2, S3, IAM, VPC and Load Balancer.</p>
        </div>

        <div class="card">
            <h3>Git & GitHub</h3>
            <p>Version control and source code management.</p>
        </div>

        <div class="card">
            <h3>Jenkins</h3>
            <p>Continuous Integration and Deployment.</p>
        </div>

        <div class="card">
            <h3>Docker</h3>
            <p>Containerization and application deployment.</p>
        </div>

        <div class="card">
            <h3>Kubernetes</h3>
            <p>Container orchestration and management.</p>
        </div>

        <div class="card">
            <h3>Terraform</h3>
            <p>Infrastructure as Code automation.</p>
        </div>
    </div>
</section>

<section class="services" id="about">
    <h2>About Us</h2>
    <p>Welcome to AshokDevOpsB18. Explore technology,
       practice real-time projects and build your IT career.</p>
</section>

<footer>
    <p>© 2026 AshokDevOpsB18 | All Rights Reserved</p>
</footer>

<script>
    function showMessage() {
        alert("Welcome to AshokDevOpsB18! Start Learning DevOps Today.");
    }
</script>

</body>
</html>
