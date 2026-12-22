<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>DevOpsAshokWorld</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #07152f;
    color: white;
    overflow-x: hidden;
}

/* Navbar */
header {
    padding: 20px 8%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: #091d40;
    border-bottom: 2px solid #ff304f;
}

.logo {
    font-size: 25px;
    font-weight: bold;
    color: #ff405d;
}

.logo span {
    color: #36aaff;
}

nav a {
    color: white;
    text-decoration: none;
    margin-left: 22px;
    transition: .3s;
}

nav a:hover {
    color: #ff405d;
}

/* Hero */
.hero {
    min-height: 480px;
    display: flex;
    flex-direction: column;
    justify-content: center;
    align-items: center;
    text-align: center;
    padding: 50px 20px;
    background: linear-gradient(135deg,#07152f,#123f83,#7b102c);
}

.hero h1 {
    font-size: clamp(35px, 6vw, 65px);
    margin-bottom: 20px;
    animation: glow 2s infinite alternate;
}

.hero h1 span {
    color: #ff405d;
}

.hero p {
    font-size: 18px;
    max-width: 650px;
    line-height: 1.7;
}

.hero button {
    margin-top: 30px;
    padding: 14px 30px;
    background: #ff304f;
    color: white;
    border: none;
    border-radius: 30px;
    font-size: 16px;
    cursor: pointer;
    transition: .3s;
}

.hero button:hover {
    background: #167bff;
    transform: scale(1.08);
}

@keyframes glow {
    from { text-shadow: 0 0 5px #168bff; }
    to { text-shadow: 0 0 25px #ff304f; }
}

/* Moving ticker */
.ticker {
    background: #ff304f;
    padding: 15px 0;
    overflow: hidden;
    white-space: nowrap;
}

.ticker-content {
    display: inline-block;
    animation: ticker 22s linear infinite;
    font-size: 17px;
    font-weight: bold;
}

@keyframes ticker {
    from { transform: translateX(100%); }
    to { transform: translateX(-100%); }
}

/* Floating emojis */
.floating {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 30px;
    padding: 35px 10px;
    background: #091d40;
}

.emoji {
    font-size: 42px;
    animation: float 3s ease-in-out infinite;
}

.emoji:nth-child(even) {
    animation-delay: 1s;
}

@keyframes float {
    0%,100% { transform: translateY(0); }
    50% { transform: translateY(-18px); }
}

/* Tools */
.tools {
    padding: 60px 8%;
    text-align: center;
}

.tools h2 {
    font-size: 35px;
    margin-bottom: 35px;
}

.tools h2 span {
    color: #ff405d;
}

.cards {
    display: grid;
    grid-template-columns: repeat(auto-fit,minmax(210px,1fr));
    gap: 25px;
}

.card {
    background: linear-gradient(145deg,#102d5b,#39172e);
    padding: 30px 20px;
    border: 1px solid #287dff;
    border-radius: 15px;
    transition: .4s;
}

.card:hover {
    transform: translateY(-12px);
    border-color: #ff304f;
    box-shadow: 0 0 25px #ff304f66;
}

.card h3 {
    color: #48aaff;
    margin: 15px 0;
}

.card p {
    color: #d2d9eb;
    line-height: 1.6;
}

.card .icon {
    font-size: 45px;
}

/* DevOps workflow */
.workflow {
    background: #0b2045;
    padding: 55px 15px;
    text-align: center;
}

.workflow h2 {
    margin-bottom: 30px;
}

.steps {
    display: flex;
    justify-content: center;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
}

.step {
    padding: 17px 22px;
    background: #152f60;
    border: 1px solid #ff405d;
    border-radius: 10px;
    animation: pulse 2s infinite;
}

@keyframes pulse {
    50% { box-shadow: 0 0 15px #168bff; }
}

/* Footer */
footer {
    text-align: center;
    padding: 25px;
    background: #050e20;
    color: #aaa;
}

footer span {
    color: #ff405d;
}

@media(max-width:600px) {
    header {
        flex-direction: column;
        gap: 15px;
    }

    nav a {
        margin: 0 7px;
        font-size: 13px;
    }
}
</style>
</head>

<body>

<header>
    <div class="logo">🚀 DevOps<span>Ashok</span></div>
    <nav>
        <a href="#home">Home</a>
        <a href="#tools">Tools</a>
        <a href="#workflow">Workflow</a>
    </nav>
</header>

<section class="hero" id="home">
    <h1>Welcome To <span>DevOps World</span> 🚀</h1>
    <p>
        Automate Everything. Deploy Anything.
        Build the Future with AWS, Linux, Docker,
        Kubernetes, Jenkins and DevOps Technologies.
    </p>
    <button onclick="document.getElementById('tools').scrollIntoView({behavior:'smooth'})">
        Explore DevOps ⚡
    </button>
</section>

<div class="ticker">
    <div class="ticker-content">
        🚀 DEVOPS ENGINEERING &nbsp; | &nbsp;
        ☁️ AWS CLOUD &nbsp; | &nbsp;
        🐳 DOCKER &nbsp; | &nbsp;
        ☸️ KUBERNETES &nbsp; | &nbsp;
        🔧 JENKINS CI/CD &nbsp; | &nbsp;
        🐧 LINUX &nbsp; | &nbsp;
        💻 GIT & GITHUB &nbsp; | &nbsp;
        🏗️ TERRAFORM &nbsp; | &nbsp;
        🔥 AUTOMATION IS THE FUTURE!
    </div>
</div>

<div class="floating">
    <div class="emoji">🚀</div>
    <div class="emoji">☁️</div>
    <div class="emoji">🐳</div>
    <div class="emoji">⚙️</div>
    <div class="emoji">🐧</div>
    <div class="emoji">☸️</div>
    <div class="emoji">🔥</div>
    <div class="emoji">💻</div>
</div>

<section class="tools" id="tools">
    <h2>My DevOps <span>Technologies</span></h2>

    <div class="cards">

        <div class="card">
            <div class="icon">☁️</div>
            <h3>AWS Cloud</h3>
            <p>EC2, S3, IAM, VPC, Load Balancer and CloudFront.</p>
        </div>

        <div class="card">
            <div class="icon">🐧</div>
            <h3>Linux</h3>
            <p>Linux administration, shell scripting and server management.</p>
        </div>

        <div class="card">
            <div class="icon">🐳</div>
            <h3>Docker</h3>
            <p>Containerization, Docker images and container management.</p>
        </div>

        <div class="card">
            <div class="icon">☸️</div>
            <h3>Kubernetes</h3>
            <p>Container orchestration, deployments and scaling.</p>
        </div>

        <div class="card">
            <div class="icon">🔧</div>
            <h3>Jenkins</h3>
            <p>CI/CD pipelines and automated application deployment.</p>
        </div>

        <div class="card">
            <div class="icon">🏗️</div>
            <h3>Terraform</h3>
            <p>Infrastructure as Code and cloud provisioning.</p>
        </div>

    </div>
</section>

<section class="workflow" id="workflow">
    <h2>⚡ DevOps CI/CD Workflow ⚡</h2>

    <div class="steps">
        <div class="step">👨‍💻 Developer</div>
        ➜
        <div class="step">🐙 GitHub</div>
        ➜
        <div class="step">🔧 Jenkins</div>
        ➜
        <div class="step">🐳 Docker</div>
        ➜
        <div class="step">☸️ Kubernetes</div>
        ➜
        <div class="step">🚀 Production</div>
    </div>
</section>

<footer>
    <p>🚀 Built with ❤️ by <span>DevOpsAshok</span></p>
    <p>© 2026 DevOps World | Learn • Automate • Deploy</p>
</footer>

</body>
</html>
