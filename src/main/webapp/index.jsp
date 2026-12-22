
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AshokDevops | Engineering World</title>

<style>
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: Arial, sans-serif;
  scroll-behavior: smooth;
}

body {
  background: #061326;
  color: white;
  overflow-x: hidden;
}

header {
  position: sticky;
  top: 0;
  z-index: 100;
  padding: 18px 7%;
  background: rgba(3,15,35,.95);
  display: flex;
  justify-content: space-between;
  align-items: center;
  border-bottom: 1px solid #164b85;
}

.logo {
  font-size: 27px;
  font-weight: bold;
  color: #36a9ff;
}

.logo span { color: #ff4545; }

nav a {
  color: white;
  text-decoration: none;
  margin-left: 22px;
  font-size: 14px;
  transition: .3s;
}

nav a:hover { color: #36a9ff; }

.hero {
  min-height: 570px;
  padding: 100px 8%;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 30px;
  background:
    radial-gradient(circle at 80% 40%, #123f78 0%, transparent 35%),
    linear-gradient(120deg,#061326,#0a2850);
}

.hero-content { max-width: 650px; }

.hero h1 {
  font-size: clamp(42px,6vw,70px);
  line-height: 1.15;
}

.hero h1 span { color: #36a9ff; }

.hero p {
  margin: 25px 0;
  color: #b8cce5;
  line-height: 1.8;
}

.btn {
  display: inline-block;
  padding: 14px 25px;
  background: #0879e8;
  color: white;
  text-decoration: none;
  border-radius: 7px;
  margin: 5px;
  transition: .3s;
}

.btn:hover {
  background: #ff4545;
  transform: translateY(-5px);
}

.hero-art {
  font-size: 130px;
  animation: float 3s ease-in-out infinite;
  filter: drop-shadow(0 0 25px #168cff);
}

@keyframes float {
  50% { transform: translateY(-25px) rotate(5deg); }
}

section { padding: 75px 7%; }

.heading {
  text-align: center;
  font-size: 35px;
  margin-bottom: 40px;
}

.heading span { color: #36a9ff; }

.tools {
  display: grid;
  grid-template-columns: repeat(auto-fit,minmax(170px,1fr));
  gap: 20px;
}

.tool {
  background: linear-gradient(145deg,#102a4c,#07172d);
  padding: 27px 15px;
  text-align: center;
  border: 1px solid #164b85;
  border-radius: 14px;
  transition: .4s;
  cursor: pointer;
}

.tool:hover {
  transform: translateY(-12px) scale(1.04);
  border-color: #36a9ff;
  box-shadow: 0 0 25px #0879e855;
}

.tool .emoji {
  display: block;
  font-size: 48px;
  margin-bottom: 15px;
  animation: bounce 2s infinite;
}

.tool:nth-child(even) .emoji {
  animation-delay: .5s;
}

@keyframes bounce {
  50% { transform: translateY(-8px) rotate(5deg); }
}

.tool h3 { color: #42b4ff; }
.tool p { color: #b9c9df; font-size: 13px; margin-top: 10px; }

.pipeline {
  background: #091d38;
  border-radius: 15px;
  padding: 35px 15px;
  border: 1px solid #164b85;
}

.flow {
  display: flex;
  align-items: center;
  justify-content: center;
  flex-wrap: wrap;
  gap: 13px;
}

.step {
  background: #102f55;
  border: 1px solid #299aff;
  padding: 18px;
  min-width: 115px;
  border-radius: 10px;
  text-align: center;
  animation: glow 2s infinite alternate;
}

@keyframes glow {
  to { box-shadow: 0 0 18px #168cff; }
}

.arrow { color: #ff5555; font-size: 25px; }

.about {
  text-align: center;
  max-width: 850px;
  margin: auto;
  color: #c1d1e6;
  line-height: 1.9;
}

.cards {
  display: grid;
  grid-template-columns: repeat(auto-fit,minmax(230px,1fr));
  gap: 20px;
}

.card {
  padding: 25px;
  background: #102746;
  border-radius: 12px;
  border-left: 4px solid #168cff;
  transition: .3s;
}

.card:hover { transform: translateY(-8px); }
.card h3 { color: #42b4ff; margin-bottom: 12px; }
.card p { color: #bdcde0; line-height: 1.7; }

.terminal {
  background: #020a13;
  border: 1px solid #1479c9;
  border-radius: 12px;
  padding: 25px;
  color: #4bff9b;
  max-width: 800px;
  margin: auto;
  line-height: 2;
  box-shadow: 0 0 20px #168cff33;
}

.terminal span { color: #36a9ff; }

.contact {
  text-align: center;
  background: linear-gradient(120deg,#0a2850,#061326);
}

footer {
  background: #020a13;
  text-align: center;
  padding: 25px;
  color: #8caacb;
}

.ticker {
  overflow: hidden;
  background: #0879e8;
  padding: 13px;
  white-space: nowrap;
}

.ticker div {
  display: inline-block;
  animation: ticker 24s linear infinite;
}

@keyframes ticker {
  from { transform: translateX(100%); }
  to { transform: translateX(-100%); }
}

#clock {
  color: #42b4ff;
  font-size: 13px;
}

@media(max-width:700px) {
  header { flex-direction: column; gap: 15px; }
  nav { display: flex; flex-wrap: wrap; justify-content: center; gap: 12px; }
  nav a { margin: 0; }
  .hero { flex-direction: column; text-align: center; padding: 75px 6%; }
  .hero-art { font-size: 95px; }
}
</style>
</head>

<body>

<header>
  <div class="logo">⚡ Ashok<span>Devops</span></div>
  <nav>
    <a href="#home">Home</a>
    <a href="#tools">Tools</a>
    <a href="#pipeline">Pipeline</a>
    <a href="#about">About</a>
    <a href="#contact">Contact</a>
  </nav>
</header>

<div class="ticker">
  <div>
    🚀 DEVOPS ENGINEERING &nbsp; ⚙️ CI/CD AUTOMATION &nbsp;
    ☁️ AWS CLOUD &nbsp; 🐳 DOCKER &nbsp; ☸️ KUBERNETES &nbsp;
    🔥 JENKINS &nbsp; 📊 MONITORING &nbsp; 🚀 CONTINUOUS DEPLOYMENT
  </div>
</div>

<div id="home" class="hero">
  <div class="hero-content">
    <h1>Welcome to <span>AshokDevops</span></h1>
    <p>
      Explore the world of DevOps Engineering.
      Automate deployments, manage cloud infrastructure,
      build CI/CD pipelines and transform development
      into production with modern DevOps technologies.
    </p>
    <a href="#tools" class="btn">Explore DevOps Tools</a>
    <a href="#pipeline" class="btn">View Workflow</a>
    <p id="clock"></p>
  </div>
  <div class="hero-art">⚙️</div>
</div>

<section id="tools">
  <h2 class="heading">🚀 DevOps <span>Tools & Technologies</span></h2>
  <div class="tools">

    <div class="tool"><span class="emoji">🐧</span><h3>Linux</h3><p>OS administration and shell scripting</p></div>
    <div class="tool"><span class="emoji">🔀</span><h3>Git</h3><p>Version control and source management</p></div>
    <div class="tool"><span class="emoji">🐙</span><h3>GitHub</h3><p>Repository and collaboration</p></div>
    <div class="tool"><span class="emoji">☁️</span><h3>AWS</h3><p>Cloud infrastructure and services</p></div>
    <div class="tool"><span class="emoji">🔧</span><h3>Jenkins</h3><p>CI/CD pipeline automation</p></div>
    <div class="tool"><span class="emoji">📦</span><h3>Maven</h3><p>Build and dependency management</p></div>
    <div class="tool"><span class="emoji">🐳</span><h3>Docker</h3><p>Containerization technology</p></div>
    <div class="tool"><span class="emoji">☸️</span><h3>Kubernetes</h3><p>Container orchestration</p></div>
    <div class="tool"><span class="emoji">🏗️</span><h3>Terraform</h3><p>Infrastructure as Code</p></div>
    <div class="tool"><span class="emoji">📊</span><h3>Prometheus</h3><p>Monitoring and metrics</p></div>
    <div class="tool"><span class="emoji">📈</span><h3>Grafana</h3><p>Dashboards and visualization</p></div>
    <div class="tool"><span class="emoji">🔍</span><h3>SonarQube</h3><p>Code quality analysis</p></div>
    <div class="tool"><span class="emoji">🗂️</span><h3>JFrog</h3><p>Artifact management</p></div>
    <div class="tool"><span class="emoji">🌐</span><h3>Apache</h3><p>Web server deployment</p></div>
    <div class="tool"><span class="emoji">🔒</span><h3>Security</h3><p>DevSecOps practices</p></div>
    <div class="tool"><span class="emoji">📜</span><h3>Ansible</h3><p>Configuration automation</p></div>

  </div>
</section>

<section id="pipeline">
  <h2 class="heading">⚡ CI/CD <span>Pipeline Workflow</span></h2>
  <div class="pipeline">
    <div class="flow">
      <div class="step">👨‍💻<br>Developer</div>
      <div class="arrow">➜</div>
      <div class="step">🐙<br>GitHub</div>
      <div class="arrow">➜</div>
      <div class="step">🔧<br>Jenkins</div>
      <div class="arrow">➜</div>
      <div class="step">📦<br>Maven</div>
      <div class="arrow">➜</div>
      <div class="step">🔍<br>SonarQube</div>
      <div class="arrow">➜</div>
      <div class="step">🐳<br>Docker</div>
      <div class="arrow">➜</div>
      <div class="step">☸️<br>Kubernetes</div>
      <div class="arrow">➜</div>
      <div class="step">🚀<br>Production</div>
    </div>
  </div>
</section>

<section id="about">
  <h2 class="heading">About <span>DevOps Engineering</span></h2>
  <div class="about">
    DevOps is a combination of Development and Operations
    that improves collaboration, automation, deployment speed
    and software reliability.

    <br><br>
    <b>Core DevOps Practices</b>
    <br>
    ✔ Continuous Integration<br>
    ✔ Continuous Delivery and Deployment<br>
    ✔ Infrastructure as Code<br>
    ✔ Configuration Management<br>
    ✔ Containerization and Orchestration<br>
    ✔ Monitoring and Logging<br>
    ✔ Cloud Computing and DevSecOps
  </div>
</section>

<section>
  <h2 class="heading">💻 DevOps <span>Command Terminal</span></h2>
  <div class="terminal">
    <span>ashok@devops:~$</span> git --version<br>
    git version 2.x<br>
    <span>ashok@devops:~$</span> docker --version<br>
    Docker version installed<br>
    <span>ashok@devops:~$</span> kubectl version --client<br>
    Kubernetes CLI ready<br>
    <span>ashok@devops:~$</span> terraform --version<br>
    Terraform installed<br>
    <span>ashok@devops:~$</span> echo "Welcome to AshokDevops!"<br>
    Welcome to AshokDevops! 🚀
  </div>
</section>

<section>
  <h2 class="heading">🌟 DevOps <span>Learning Areas</span></h2>
  <div class="cards">
    <div class="card"><h3>Linux Administration</h3><p>Commands, users, permissions, networking, shell scripting and troubleshooting.</p></div>
    <div class="card"><h3>Cloud Computing</h3><p>EC2, S3, IAM, VPC, Load Balancer, Auto Scaling and Route 53.</p></div>
    <div class="card"><h3>CI/CD Automation</h3><p>GitHub integration, Jenkins jobs, Maven builds and automated deployments.</p></div>
    <div class="card"><h3>Container Technology</h3><p>Docker images, containers, registries, Kubernetes pods and services.</p></div>
    <div class="card"><h3>Infrastructure as Code</h3><p>Terraform provisioning, reusable configurations and infrastructure automation.</p></div>
    <div class="card"><h3>Monitoring</h3><p>Metrics, dashboards, alerts, logs and application performance monitoring.</p></div>
  </div>
</section>

<section class="contact" id="contact">
  <h2 class="heading">Build. Automate. <span>Deploy.</span></h2>
  <p>Welcome to the future of DevOps Engineering.</p>
  <a href="#home" class="btn">Back to Top ↑</a>
</section>

<footer>
  <p>⚡ AshokDevops | DevOps Engineering Platform</p>
  <p>Designed for Learning • Building • Automating • Deploying</p>
  <p>© 2026 AshokDevops. All Rights Reserved.</p>
</footer>

<script>
function updateClock() {
  const now = new Date();
  document.getElementById("clock").textContent =
    "⚡ Live System Time: " + now.toLocaleTimeString();
}
updateClock();
setInterval(updateClock, 1000);

document.querySelectorAll(".tool").forEach(tool => {
  tool.addEventListener("click", () => {
    const name = tool.querySelector("h3").textContent;
    alert("Welcome to " + name + " | AshokDevops Learning Hub 🚀");
  });
});
</script>

</body>
</html>
