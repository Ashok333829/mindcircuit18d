
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>DevopsAshok | DevOps World</title>

  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: Arial, sans-serif;
      scroll-behavior: smooth;
    }

    body {
      background: #f4f7fb;
      color: #202b3c;
    }

    header {
      background: #101c35;
      color: white;
      padding: 20px 8%;
      display: flex;
      justify-content: space-between;
      align-items: center;
      flex-wrap: wrap;
      gap: 15px;
    }

    .logo {
      font-size: 25px;
      font-weight: bold;
      color: #36d6bd;
    }

    nav a {
      color: white;
      text-decoration: none;
      margin-left: 20px;
      font-size: 15px;
    }

    nav a:hover {
      color: #36d6bd;
    }

    .hero {
      min-height: 390px;
      background: linear-gradient(120deg, #101c35, #174d68);
      color: white;
      display: flex;
      flex-direction: column;
      justify-content: center;
      align-items: center;
      text-align: center;
      padding: 60px 20px;
    }

    .hero h1 {
      font-size: 44px;
      margin-bottom: 15px;
    }

    .hero h1 span {
      color: #36d6bd;
    }

    .hero p {
      max-width: 650px;
      line-height: 1.7;
      color: #dce8f3;
    }

    .hero button {
      margin-top: 25px;
      padding: 13px 28px;
      background: #36d6bd;
      border: none;
      border-radius: 6px;
      font-weight: bold;
      cursor: pointer;
      font-size: 15px;
    }

    .hero button:hover {
      background: white;
      transform: translateY(-2px);
    }

    .section {
      padding: 55px 8%;
      text-align: center;
    }

    .section h2 {
      font-size: 30px;
      margin-bottom: 12px;
    }

    .section > p {
      color: #657187;
      margin-bottom: 30px;
    }

    .cards {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 20px;
    }

    .card {
      background: white;
      padding: 28px 20px;
      border-radius: 12px;
      box-shadow: 0 5px 18px #14243a12;
      transition: 0.3s;
    }

    .card:hover {
      transform: translateY(-7px);
      box-shadow: 0 10px 25px #14243a20;
    }

    .card .icon {
      font-size: 35px;
      margin-bottom: 15px;
    }

    .card h3 {
      margin-bottom: 10px;
      color: #174d68;
    }

    .card p {
      color: #657187;
      line-height: 1.5;
      font-size: 14px;
    }

    .workflow {
      background: #e7f1f5;
    }

    .contact {
      background: #101c35;
      color: white;
    }

    .contact p {
      color: #dce8f3;
      margin: 12px 0;
    }

    footer {
      text-align: center;
      background: #0a1428;
      color: white;
      padding: 18px;
      font-size: 14px;
    }

    @media (max-width: 600px) {
      header {
        justify-content: center;
      }

      nav {
        text-align: center;
      }

      nav a {
        display: inline-block;
        margin: 7px;
      }

      .hero h1 {
        font-size: 34px;
      }

      .section {
        padding: 40px 6%;
      }
    }
  </style>
</head>

<body>

  <header>
    <div class="logo">⚙ DevopsAshok</div>

    <nav>
      <a href="#home">Home</a>
      <a href="#tools">Tools</a>
      <a href="#workflow">Workflow</a>
      <a href="#contact">Contact</a>
    </nav>
  </header>

  <section class="hero" id="home">
    <h1>Welcome to <span>DevopsAshok</span></h1>
    <p>
      Explore the world of DevOps, Cloud Computing, Automation
      and Continuous Integration & Continuous Deployment.
      Learn tools and understand real-time DevOps workflows.
    </p>
    <button onclick="showMessage()">Explore DevOps</button>
  </section>

  <section class="section" id="tools">
    <h2>Popular DevOps Tools</h2>
    <p>Explore the tools used in modern DevOps environments.</p>

    <div class="cards">
      <div class="card">
        <div class="icon">🐧</div>
        <h3>Linux</h3>
        <p>Learn Linux commands, shell scripting and server management.</p>
      </div>

      <div class="card">
        <div class="icon">🔧</div>
        <h3>Git & GitHub</h3>
        <p>Manage source code and collaborate with development teams.</p>
      </div>

      <div class="card">
        <div class="icon">☁️</div>
        <h3>AWS</h3>
        <p>Build and manage cloud infrastructure using AWS services.</p>
      </div>

      <div class="card">
        <div class="icon">🔄</div>
        <h3>Jenkins</h3>
        <p>Automate application builds and CI/CD pipelines.</p>
      </div>

      <div class="card">
        <div class="icon">🐳</div>
        <h3>Docker</h3>
        <p>Build, package and run applications inside containers.</p>
      </div>

      <div class="card">
        <div class="icon">☸️</div>
        <h3>Kubernetes</h3>
        <p>Deploy, manage and scale containerized applications.</p>
      </div>
    </div>
  </section>

  <section class="section workflow" id="workflow">
    <h2>DevOps Workflow</h2>
    <p>A simple overview of the software delivery process.</p>

    <div class="cards">
      <div class="card">
        <div class="icon">💻</div>
        <h3>1. Develop</h3>
        <p>Developers write application code.</p>
      </div>

      <div class="card">
        <div class="icon">📦</div>
        <h3>2. Build</h3>
        <p>Build and package the application.</p>
      </div>

      <div class="card">
        <div class="icon">🧪</div>
        <h3>3. Test</h3>
        <p>Run automated tests and validate changes.</p>
      </div>

      <div class="card">
        <div class="icon">🚀</div>
        <h3>4. Deploy</h3>
        <p>Release the application to the server or cloud.</p>
      </div>
    </div>
  </section>

  <section class="section contact" id="contact">
    <h2>Welcome to My DevOps World!</h2>
    <p>Learn. Practice. Automate. Deploy.</p>
    <p>DevopsAshok | Cloud & DevOps Learning Platform</p>
  </section>

  <footer>
    <p>© <span id="year"></span> DevopsAshok. All Rights Reserved.</p>
  </footer>

  <script>
    function showMessage() {
      alert("Welcome to DevopsAshok! Start exploring DevOps tools.");
      document.getElementById("tools").scrollIntoView({
        behavior: "smooth"
      });
    }

    document.getElementById("year").textContent =
      new Date().getFullYear();
  </script>

</body>
</html>
