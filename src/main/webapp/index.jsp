
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>DevopsAshokWorld | Cloud & DevOps</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    scroll-behavior: smooth;
}

:root {
    --bg: #070b18;
    --card: #101a30;
    --card2: #14233d;
    --cyan: #00e5ff;
    --blue: #438cff;
    --purple: #a76cff;
    --white: #f5f7ff;
    --muted: #a6b2cc;
}

body {
    font-family: "Segoe UI", Arial, sans-serif;
    background: var(--bg);
    color: var(--white);
    overflow-x: hidden;
}

a { text-decoration: none; }

::selection {
    background: var(--cyan);
    color: #06101b;
}

/* SCROLL PROGRESS */

#progress {
    position: fixed;
    top: 0;
    left: 0;
    height: 3px;
    width: 0;
    background: linear-gradient(90deg, var(--cyan), var(--purple));
    z-index: 9999;
}

/* LOADER */

#loader {
    position: fixed;
    inset: 0;
    display: grid;
    place-items: center;
    background: #070b18;
    z-index: 9998;
    transition: opacity .6s, visibility .6s;
}

#loader.hide {
    opacity: 0;
    visibility: hidden;
}

.loader-circle {
    width: 65px;
    height: 65px;
    border: 4px solid #24334d;
    border-top-color: var(--cyan);
    border-radius: 50%;
    animation: spin 1s linear infinite;
}

@keyframes spin {
    to { transform: rotate(360deg); }
}

/* BACKGROUND */

#particles {
    position: fixed;
    inset: 0;
    z-index: -2;
    pointer-events: none;
}

.glow {
    position: fixed;
    width: 350px;
    height: 350px;
    background: #1258ff;
    filter: blur(150px);
    opacity: .13;
    border-radius: 50%;
    z-index: -1;
    pointer-events: none;
    top: 10%;
    right: -100px;
}

.glow.two {
    top: 60%;
    left: -150px;
    background: #00d9ff;
}

/* NAVBAR */

header {
    width: 100%;
    position: fixed;
    top: 0;
    z-index: 1000;
    padding: 17px 8%;
    background: rgba(7,11,24,.85);
    border-bottom: 1px solid rgba(255,255,255,.07);
    backdrop-filter: blur(18px);
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-size: 23px;
    font-weight: 900;
    color: white;
}

.logo span {
    color: var(--cyan);
}

nav {
    display: flex;
    gap: 25px;
}

nav a {
    color: var(--muted);
    font-size: 14px;
    transition: .3s;
}

nav a:hover {
    color: var(--cyan);
}

.menu {
    display: none;
    color: white;
    background: none;
    border: 0;
    font-size: 28px;
    cursor: pointer;
}

/* COMMON */

section {
    padding: 100px 8%;
    scroll-margin-top: 75px;
}

.section-title {
    text-align: center;
    margin-bottom: 50px;
}

.section-title h2 {
    font-size: clamp(29px, 4vw, 43px);
    margin-bottom: 12px;
}

.section-title p {
    color: var(--muted);
    line-height: 1.7;
}

.gradient {
    background: linear-gradient(
        90deg, #00e5ff, #5d8fff, #ba78ff
    );
    background-size: 200% auto;
    background-clip: text;
    -webkit-background-clip: text;
    color: transparent;
    animation: gradient 4s linear infinite;
}

@keyframes gradient {
    to { background-position: 200% center; }
}

.reveal {
    opacity: 0;
    transform: translateY(35px);
    transition: .8s ease;
}

.reveal.show {
    opacity: 1;
    transform: translateY(0);
}

.grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 22px;
}

/* HERO */

.hero {
    min-height: 100vh;
    padding-top: 150px;
    display: grid;
    grid-template-columns: 1.2fr .8fr;
    align-items: center;
    gap: 50px;
}

.hero-content {
    max-width: 720px;
}

.badge {
    display: inline-block;
    padding: 10px 18px;
    border: 1px solid #176c81;
    background: #092438;
    color: var(--cyan);
    border-radius: 30px;
    font-size: 13px;
    margin-bottom: 25px;
    animation: float 4s infinite ease-in-out;
}

.hero h1 {
    font-size: clamp(40px, 6vw, 72px);
    line-height: 1.12;
    margin-bottom: 25px;
}

.hero p {
    color: var(--muted);
    line-height: 1.9;
    font-size: 16px;
}

.typed {
    color: var(--cyan);
    font-weight: 700;
    border-right: 2px solid var(--cyan);
    padding-right: 4px;
}

.hero-buttons {
    display: flex;
    gap: 15px;
    margin-top: 30px;
    flex-wrap: wrap;
}

.btn {
    padding: 14px 25px;
    border-radius: 9px;
    display: inline-block;
    font-weight: 700;
    transition: .3s;
}

.btn-primary {
    color: #06101c;
    background: linear-gradient(90deg, var(--cyan), #84b7ff);
    box-shadow: 0 0 25px #00e5ff30;
}

.btn-outline {
    border: 1px solid #416080;
    color: white;
}

.btn:hover {
    transform: translateY(-5px) scale(1.03);
    box-shadow: 0 8px 30px #00e5ff30;
}

/* DASHBOARD ANIMATION */

.dashboard {
    position: relative;
    padding: 25px;
    border: 1px solid #284565;
    background: linear-gradient(145deg, #14243f, #0b1225);
    border-radius: 20px;
    box-shadow: 0 20px 70px #0008;
    animation: float 5s ease-in-out infinite;
}

.dash-top {
    display: flex;
    justify-content: space-between;
    color: var(--muted);
    padding-bottom: 20px;
    border-bottom: 1px solid #263a58;
    font-size: 13px;
}

.online {
    color: #42e9a5;
}

.terminal {
    background: #050a14;
    border: 1px solid #263a58;
    padding: 23px;
    border-radius: 12px;
    margin: 20px 0;
    line-height: 2.1;
    font-family: Consolas, monospace;
    font-size: 13px;
    color: #8ce8c7;
    min-height: 190px;
}

.terminal .command {
    color: var(--cyan);
}

.terminal .success {
    color: #55e8a8;
}

.dashboard-stats {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 12px;
}

.mini-stat {
    padding: 15px;
    border-radius: 10px;
    background: #1a2c49;
}

.mini-stat strong {
    display: block;
    color: var(--cyan);
    font-size: 22px;
}

.mini-stat small {
    color: var(--muted);
}

@keyframes float {
    50% { transform: translateY(-12px); }
}

/* RUNNING TECH STRIP */

.marquee {
    overflow: hidden;
    padding: 22px 0;
    border-top: 1px solid #1c2a43;
    border-bottom: 1px solid #1c2a43;
    background: #0c1427;
}

.marquee-inner {
    display: flex;
    width: max-content;
    gap: 55px;
    animation: marquee 25s linear infinite;
}

.marquee span {
    color: #b5c4e1;
    font-weight: 700;
    font-size: 16px;
}

@keyframes marquee {
    to { transform: translateX(-50%); }
}

/* ABOUT */

.about-content {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 40px;
    align-items: center;
}

.about-box {
    padding: 30px;
    background: var(--card);
    border: 1px solid #293f5c;
    border-radius: 18px;
}

.about-box h3 {
    margin-bottom: 18px;
    font-size: 25px;
}

.about-box p {
    color: var(--muted);
    line-height: 1.9;
    margin-bottom: 15px;
}

.skill {
    margin: 21px 0;
}

.skill-info {
    display: flex;
    justify-content: space-between;
    margin-bottom: 10px;
    font-size: 14px;
}

.bar {
    height: 8px;
    border-radius: 20px;
    background: #273750;
    overflow: hidden;
}

.bar span {
    display: block;
    width: 0;
    height: 100%;
    background: linear-gradient(90deg, var(--cyan), var(--purple));
    border-radius: 20px;
    transition: width 1.5s ease;
}

/* COUNTERS */

.counters {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
    margin-top: 35px;
}

.counter-box {
    text-align: center;
    padding: 25px 10px;
    background: #111d33;
    border: 1px solid #283d5c;
    border-radius: 14px;
}

.counter-box h3 {
    color: var(--cyan);
    font-size: 34px;
}

.counter-box p {
    color: var(--muted);
    font-size: 13px;
}

/* CARDS */

.card {
    position: relative;
    padding: 27px;
    background: linear-gradient(145deg, #152440, #0b1428);
    border: 1px solid #263d5d;
    border-radius: 16px;
    transition: transform .25s, border-color .3s, box-shadow .3s;
    overflow: hidden;
    transform-style: preserve-3d;
}

.card::before {
    content: "";
    position: absolute;
    width: 160px;
    height: 160px;
    right: -90px;
    top: -90px;
    background: var(--cyan);
    opacity: 0;
    filter: blur(80px);
    transition: .4s;
}

.card:hover::before {
    opacity: .35;
}

.card:hover {
    border-color: var(--cyan);
    box-shadow: 0 15px 40px #00e5ff16;
}

.card-icon {
    font-size: 38px;
    margin-bottom: 18px;
    display: inline-block;
    transition: .4s;
}

.card:hover .card-icon {
    transform: scale(1.2) rotate(10deg);
}

.card h3 {
    font-size: 19px;
    margin-bottom: 12px;
}

.card p {
    color: var(--muted);
    line-height: 1.7;
    font-size: 14px;
}

.card .tag-list {
    margin-top: 17px;
    color: var(--cyan);
    font-size: 12px;
}

/* WORKFLOW */

.pipeline {
    display: flex;
    align-items: center;
    justify-content: center;
    flex-wrap: wrap;
    gap: 13px;
}

.pipeline-step {
    padding: 20px;
    background: #14233e;
    border: 1px solid #2e4b6b;
    border-radius: 13px;
    text-align: center;
    min-width: 110px;
    transition: .3s;
}

.pipeline-step:hover {
    transform: translateY(-10px);
    border-color: var(--cyan);
    box-shadow: 0 0 20px #00e5ff25;
}

.pipeline-step strong {
    font-size: 28px;
    display: block;
    margin-bottom: 9px;
}

.pipeline-step small {
    color: var(--muted);
}

.pipeline-arrow {
    font-size: 25px;
    color: var(--cyan);
    animation: arrow 1.5s infinite alternate;
}

@keyframes arrow {
    to { transform: translateX(7px); }
}

/* PROJECTS */

.project {
    padding: 30px;
    background: #111d32;
    border: 1px solid #293c58;
    border-radius: 16px;
    transition: .3s;
}

.project:hover {
    transform: translateY(-10px);
    border-color: var(--cyan);
}

.project-image {
    height: 145px;
    display: grid;
    place-items: center;
    font-size: 65px;
    border-radius: 12px;
    margin-bottom: 20px;
    background: linear-gradient(135deg, #164a69, #20265d);
}

.project h3 {
    margin-bottom: 13px;
}

.project p {
    color: var(--muted);
    line-height: 1.7;
    font-size: 14px;
}

.project .tags {
    display: block;
    color: var(--cyan);
    margin-top: 18px;
    font-size: 12px;
}

/* ROADMAP */

.timeline {
    max-width: 750px;
    margin: auto;
    border-left: 2px solid #1e6882;
    padding-left: 35px;
}

.timeline-item {
    position: relative;
    margin-bottom: 35px;
    padding: 23px;
    background: #101d33;
    border: 1px solid #263e5c;
    border-radius: 12px;
    transition: .3s;
}

.timeline-item:hover {
    transform: translateX(9px);
    border-color: var(--cyan);
}

.timeline-item::before {
    content: "";
    position: absolute;
    left: -44px;
    top: 27px;
    width: 15px;
    height: 15px;
    background: var(--cyan);
    border-radius: 50%;
    box-shadow: 0 0 20px var(--cyan);
}

.timeline-item h3 {
    margin-bottom: 9px;
}

.timeline-item p {
    color: var(--muted);
    line-height: 1.7;
}

/* FAQ */

.faq {
    max-width: 800px;
    margin: auto;
}

.faq-item {
    background: #121e34;
    border: 1px solid #293e5b;
    border-radius: 12px;
    margin-bottom: 13px;
    overflow: hidden;
}

.faq-question {
    width: 100%;
    padding: 20px;
    display: flex;
    justify-content: space-between;
    background: none;
    border: 0;
    color: white;
    font-size: 16px;
    font-weight: 700;
    text-align: left;
    cursor: pointer;
}

.faq-answer {
    max-height: 0;
    overflow: hidden;
    color: var(--muted);
    padding: 0 20px;
    line-height: 1.8;
    transition: max-height .4s, padding .4s;
}

.faq-item.active .faq-answer {
    max-height: 180px;
    padding: 0 20px 20px;
}

.faq-question b {
    color: var(--cyan);
}

/* CONTACT */

.contact-box {
    max-width: 850px;
    margin: auto;
    padding: 55px 30px;
    text-align: center;
    background: linear-gradient(135deg, #122d49, #201a47);
    border: 1px solid #41668a;
    border-radius: 22px;
    position: relative;
    overflow: hidden;
}

.contact-box h2 {
    font-size: clamp(29px, 4vw, 43px);
    margin-bottom: 15px;
}

.contact-box p {
    color: #b6c6e2;
    line-height: 1.8;
    margin-bottom: 25px;
}

/* FOOTER */

footer {
    text-align: center;
    padding: 28px 8%;
    background: #080e1d;
    border-top: 1px solid #23344e;
    color: var(--muted);
    font-size: 13px;
}

.top-btn {
    position: fixed;
    bottom: 25px;
    right: 25px;
    width: 45px;
    height: 45px;
    border: 1px solid #2d7894;
    border-radius: 50%;
    background: #112b42;
    color: var(--cyan);
    font-size: 22px;
    cursor: pointer;
    opacity: 0;
    pointer-events: none;
    transition: .3s;
    z-index: 100;
}

.top-btn.show {
    opacity: 1;
    pointer-events: auto;
}

.top-btn:hover {
    transform: translateY(-5px);
    background: #1c4564;
}

/* MOBILE */

@media(max-width: 900px) {
    .hero {
        grid-template-columns: 1fr;
        text-align: center;
    }

    .hero-buttons {
        justify-content: center;
    }

    .about-content {
        grid-template-columns: 1fr;
    }
}

@media(max-width: 750px) {
    header { padding: 17px 5%; }

    .menu { display: block; }

    nav {
        display: none;
        position: absolute;
        right: 5%;
        top: 72px;
        width: 220px;
        padding: 25px;
        flex-direction: column;
        background: #101d34;
        border: 1px solid #2c4562;
        border-radius: 12px;
        gap: 20px;
    }

    nav.open { display: flex; }

    section { padding: 80px 6%; }

    .pipeline-arrow { font-size: 18px; }
}

@media(max-width: 480px) {
    .logo { font-size: 18px; }

    .hero h1 { font-size: 40px; }

    .counters { grid-template-columns: 1fr; }

    .dashboard { padding: 16px; }

    .terminal { font-size: 11px; padding: 15px; }

    .hero { padding-top: 125px; }
}

@media(prefers-reduced-motion: reduce) {
    *, *::before, *::after {
        animation-duration: .01ms !important;
        animation-iteration-count: 1 !important;
        scroll-behavior: auto !important;
        transition-duration: .01ms !important;
    }
}
</style>
</head>

<body>

<div id="loader"><div class="loader-circle"></div></div>
<div id="progress"></div>
<div class="glow"></div>
<div class="glow two"></div>
<canvas id="particles"></canvas>

<!-- NAVIGATION -->

<header>
    <a href="#home" class="logo">
        Devops<span>AshokWorld</span>
    </a>

    <button class="menu" id="menuBtn" aria-label="Toggle menu"
    aria-expanded="false">☰</button>

    <nav id="nav">
        <a href="#home">Home</a>
        <a href="#about">About</a>
        <a href="#tools">Technologies</a>
        <a href="#workflow">Workflow</a>
        <a href="#projects">Projects</a>
        <a href="#roadmap">Roadmap</a>
        <a href="#contact">Contact</a>
    </nav>
</header>

<!-- HERO -->

<section class="hero" id="home">

    <div class="hero-content reveal">
        <div class="badge">🚀 CLOUD & DEVOPS ENGINEERING WORLD</div>

        <h1>
            Welcome to<br>
            <span class="gradient">DevopsAshokWorld</span>
        </h1>

        <p>
            Explore the next generation of Cloud Computing and DevOps.
            Discover automation, infrastructure management,
            continuous integration, application deployment
            and modern cloud technologies.
            <br><br>
            Specializing in:
            <span class="typed" id="typed">AWS Cloud</span>
        </p>

        <div class="hero-buttons">
            <a class="btn btn-primary" href="#tools">
                Explore Technologies →
            </a>

            <a class="btn btn-outline" href="#projects">
                View My Projects ↗
            </a>
        </div>
    </div>

    <!-- DASHBOARD -->

    <div class="dashboard reveal">
        <div class="dash-top">
            <span>⚡ ASHOK CLOUD DASHBOARD</span>
            <span class="online">● SYSTEM ACTIVE</span>
        </div>

        <div class="terminal">
            <div class="command">$ git clone project.git</div>
            <div class="success">✓ Repository cloned</div>
            <div class="command">$ docker build -t app .</div>
            <div class="success">✓ Image created</div>
            <div class="command">$ terraform apply</div>
            <div class="success">✓ Infrastructure ready</div>
            <div class="command">$ kubectl get pods</div>
            <div class="success">✓ Deployment running</div>
        </div>

        <div class="dashboard-stats">
            <div class="mini-stat">
                <strong>CI/CD</strong>
                <small>Automation</small>
            </div>

            <div class="mini-stat">
                <strong>AWS</strong>
                <small>Cloud Infrastructure</small>
            </div>
        </div>
    </div>

</section>

<!-- TECHNOLOGY MARQUEE -->

<div class="marquee">
    <div class="marquee-inner">
        <span>☁️ AWS</span><span>🐧 LINUX</span>
        <span>🔧 GIT</span><span>🐳 DOCKER</span>
        <span>⚙️ JENKINS</span><span>☸️ KUBERNETES</span>
        <span>🏗️ TERRAFORM</span><span>📊 GRAFANA</span>
        <span>☁️ AWS</span><span>🐧 LINUX</span>
        <span>🔧 GIT</span><span>🐳 DOCKER</span>
        <span>⚙️ JENKINS</span><span>☸️ KUBERNETES</span>
        <span>🏗️ TERRAFORM</span><span>📊 GRAFANA</span>
    </div>
</div>

<!-- ABOUT -->

<section id="about">

    <div class="section-title reveal">
        <h2>About <span class="gradient">DevopsAshokWorld</span></h2>
        <p>A platform for learning cloud computing, automation and deployment.</p>
    </div>

    <div class="about-content">

        <div class="about-box reveal">
            <h3>👨‍💻 Cloud & DevOps Engineering</h3>

            <p>
                Welcome to DevopsAshokWorld, a technology platform
                showcasing practical DevOps concepts and cloud
                infrastructure workflows.
            </p>

            <p>
                Explore Linux administration, AWS services,
                source code management, CI/CD pipelines,
                containerization, infrastructure as code
                and application monitoring.
            </p>

            <p>
                Our goal is to connect theoretical knowledge
                with hands-on project development.
            </p>
        </div>

        <div class="about-box reveal">
            <h3>Technical Skills</h3>

            <div class="skill">
                <div class="skill-info"><span>Linux</span><span>Learning</span></div>
                <div class="bar"><span data-width="85%"></span></div>
            </div>

            <div class="skill">
                <div class="skill-info"><span>AWS Cloud</span><span>Learning</span></div>
                <div class="bar"><span data-width="80%"></span></div>
            </div>

            <div class="skill">
                <div class="skill-info"><span>Git & GitHub</span><span>Learning</span></div>
                <div class="bar"><span data-width="90%"></span></div>
            </div>

            <div class="skill">
                <div class="skill-info"><span>Jenkins CI/CD</span><span>Learning</span></div>
                <div class="bar"><span data-width="75%"></span></div>
            </div>

            <div class="skill">
                <div class="skill-info"><span>Docker</span><span>Learning</span></div>
                <div class="bar"><span data-width="70%"></span></div>
            </div>
        </div>

    </div>

    <div class="counters reveal">
        <div class="counter-box">
            <h3 data-count="8">0</h3>
            <p>Technology Areas</p>
        </div>

        <div class="counter-box">
            <h3 data-count="3">0</h3>
            <p>Project Showcases</p>
        </div>

        <div class="counter-box">
            <h3 data-count="6">0</h3>
            <p>Deployment Stages</p>
        </div>
    </div>

</section>

<!-- TECHNOLOGIES -->

<section id="tools">

    <div class="section-title reveal">
        <h2>Explore <span class="gradient">DevOps Technologies</span></h2>
        <p>The essential tools used in modern DevOps engineering.</p>
    </div>

    <div class="grid">

        <div class="card reveal">
            <div class="card-icon">☁️</div>
            <h3>AWS Cloud</h3>
            <p>Manage scalable cloud infrastructure and application hosting.</p>
            <div class="tag-list">EC2 · S3 · IAM · VPC · EBS · EFS</div>
        </div>

        <div class="card reveal">
            <div class="card-icon">🐧</div>
            <h3>Linux Administration</h3>
            <p>Manage servers, users, files, services and shell automation.</p>
            <div class="tag-list">Ubuntu · Amazon Linux · Bash</div>
        </div>

        <div class="card reveal">
            <div class="card-icon">🔧</div>
            <h3>Git & GitHub</h3>
            <p>Track code changes and collaborate through repositories.</p>
            <div class="tag-list">Git · Branch · Merge · Push</div>
        </div>

        <div class="card reveal">
            <div class="card-icon">⚙️</div>
            <h3>Jenkins</h3>
            <p>Automate software builds, testing and deployment pipelines.</p>
            <div class="tag-list">Pipeline · Plugins · CI/CD</div>
        </div>

        <div class="card reveal">
            <div class="card-icon">🐳</div>
            <h3>Docker</h3>
            <p>Build images and run portable applications using containers.</p>
            <div class="tag-list">Images · Containers · Volumes</div>
        </div>

        <div class="card reveal">
            <div class="card-icon">☸️</div>
            <h3>Kubernetes</h3>
            <p>Deploy, orchestrate and scale containerized applications.</p>
            <div class="tag-list">Pods · Services · Deployments</div>
        </div>

        <div class="card reveal">
            <div class="card-icon">🏗️</div>
            <h3>Terraform</h3>
            <p>Provision and manage cloud infrastructure as code.</p>
            <div class="tag-list">Providers · Modules · State</div>
        </div>

        <div class="card reveal">
            <div class="card-icon">📊</div>
            <h3>Monitoring</h3>
            <p>Observe performance, metrics, logs and system health.</p>
            <div class="tag-list">Prometheus · Grafana</div>
        </div>

        <div class="card reveal">
            <div class="card-icon">🌐</div>
            <h3>Web Servers</h3>
            <p>Host static and dynamic applications on cloud servers.</p>
            <div class="tag-list">Apache · Nginx · Tomcat</div>
        </div>

        <div class="card reveal">
            <div class="card-icon">📦</div>
            <h3>Maven</h3>
            <p>Manage Java application builds and project dependencies.</p>
            <div class="tag-list">POM · Build · Package</div>
        </div>

    </div>
</section>

<!-- WORKFLOW -->

<section id="workflow">

    <div class="section-title reveal">
        <h2>Real-Time <span class="gradient">DevOps Workflow</span></h2>
        <p>Understand the journey from source code to production.</p>
    </div>

    <div class="pipeline reveal">

        <div class="pipeline-step">
            <strong>💻</strong>
            <small>Development</small>
        </div>
        <div class="pipeline-arrow">→</div>

        <div class="pipeline-step">
            <strong>🔧</strong>
            <small>Git Push</small>
        </div>
        <div class="pipeline-arrow">→</div>

        <div class="pipeline-step">
            <strong>⚙️</strong>
            <small>Build</small>
        </div>
        <div class="pipeline-arrow">→</div>

        <div class="pipeline-step">
            <strong>🧪</strong>
            <small>Testing</small>
        </div>
        <div class="pipeline-arrow">→</div>

        <div class="pipeline-step">
            <strong>🚀</strong>
            <small>Deployment</small>
        </div>
        <div class="pipeline-arrow">→</div>

        <div class="pipeline-step">
            <strong>📊</strong>
            <small>Monitoring</small>
        </div>

    </div>
</section>

<!-- PROJECTS -->

<section id="projects">

    <div class="section-title reveal">
        <h2>Featured <span class="gradient">Projects</span></h2>
        <p>Example project showcases for practical cloud engineering.</p>
    </div>

    <div class="grid">

        <div class="project reveal">
            <div class="project-image">☁️</div>
            <h3>AWS EC2 Website Deployment</h3>
            <p>
                Deploy a static website using Git CLI, Linux,
                Apache HTTP Server and AWS EC2.
            </p>
            <span class="tags">AWS · Git · Apache · Linux</span>
        </div>

        <div class="project reveal">
            <div class="project-image">🔄</div>
            <h3>Jenkins CI/CD Pipeline</h3>
            <p>
                Create automated application build and deployment
                pipelines using Jenkins and Maven.
            </p>
            <span class="tags">Jenkins · GitHub · Maven</span>
        </div>

        <div class="project reveal">
            <div class="project-image">🏗️</div>
            <h3>Infrastructure Automation</h3>
            <p>
                Provision infrastructure resources using Terraform
                and deploy applications to cloud servers.
            </p>
            <span class="tags">Terraform · AWS · Bash</span>
        </div>

        <div class="project reveal">
            <div class="project-image">🐳</div>
            <h3>Containerized Application</h3>
            <p>
                Package application dependencies and deploy
                an application using Docker containers.
            </p>
            <span class="tags">Docker · Linux · Containers</span>
        </div>

        <div class="project reveal">
            <div class="project-image">☸️</div>
            <h3>Kubernetes Deployment</h3>
            <p>
                Practice container orchestration with deployments,
                services and application scaling.
            </p>
            <span class="tags">Kubernetes · Docker</span>
        </div>

        <div class="project reveal">
            <div class="project-image">📈</div>
            <h3>Monitoring Dashboard</h3>
            <p>
                Visualize infrastructure metrics and application
                health using monitoring platforms.
            </p>
            <span class="tags">Prometheus · Grafana</span>
        </div>

    </div>
</section>

<!-- ROADMAP -->

<section id="roadmap">

    <div class="section-title reveal">
        <h2>DevOps <span class="gradient">Learning Roadmap</span></h2>
        <p>A practical path to understanding modern DevOps engineering.</p>
    </div>

    <div class="timeline">

        <div class="timeline-item reveal">
            <h3>01. Linux & Networking</h3>
            <p>Learn Linux commands, shell scripting, SSH, networking
            and server administration.</p>
        </div>

        <div class="timeline-item reveal">
            <h3>02. Git & GitHub</h3>
            <p>Understand repository management, branching,
            merging and version control.</p>
        </div>

        <div class="timeline-item reveal">
            <h3>03. AWS Cloud Services</h3>
            <p>Explore EC2, S3, IAM, VPC, Load Balancers
            and Auto Scaling.</p>
        </div>

        <div class="timeline-item reveal">
            <h3>04. Jenkins & CI/CD</h3>
            <p>Build pipelines, automate builds, test applications
            and deploy software.</p>
        </div>

        <div class="timeline-item reveal">
            <h3>05. Docker & Kubernetes</h3>
            <p>Learn containerization, image management,
            orchestration and scaling.</p>
        </div>

        <div class="timeline-item reveal">
            <h3>06. Terraform & Monitoring</h3>
            <p>Automate infrastructure and monitor cloud
            application performance.</p>
        </div>

    </div>
</section>

<!-- FAQ -->

<section id="faq">

    <div class="section-title reveal">
        <h2>Frequently Asked <span class="gradient">Questions</span></h2>
        <p>Understand the fundamentals of cloud and DevOps.</p>
    </div>

    <div class="faq">

        <div class="faq-item reveal">
            <button class="faq-question">
                What is DevOps? <b>+</b>
            </button>
            <div class="faq-answer">
                DevOps is a combination of practices and tools
                that help development and operations teams
                collaborate, automate and deliver software reliably.
            </div>
        </div>

        <div class="faq-item reveal">
            <button class="faq-question">
                What is AWS EC2? <b>+</b>
            </button>
            <div class="faq-answer">
                Amazon EC2 provides virtual servers in the AWS cloud
                for hosting applications and workloads.
            </div>
        </div>

        <div class="faq-item reveal">
            <button class="faq-question">
                What is a CI/CD pipeline? <b>+</b>
            </button>
            <div class="faq-answer">
                A CI/CD pipeline automates stages such as code
                integration, building, testing and software deployment.
            </div>
        </div>

        <div class="faq-item reveal">
            <button class="faq-question">
                Why do we use Docker? <b>+</b>
            </button>
            <div class="faq-answer">
                Docker packages applications and their dependencies
                into containers for consistent execution.
            </div>
        </div>

        <div class="faq-item reveal">
            <button class="faq-question">
                What is Terraform? <b>+</b>
            </button>
            <div class="faq-answer">
                Terraform is an Infrastructure as Code tool
                used to create and manage infrastructure.
            </div>
        </div>

    </div>
</section>

<!-- CONTACT -->

<section id="contact">

    <div class="contact-box reveal">

        <h2>Let's Build the <span class="gradient">Future Together!</span></h2>

        <p>
            Explore cloud technologies. Practice real-world projects.
            Learn automation. Build your DevOps career.
            <br>
            Welcome to DevopsAshokWorld!
        </p>

        <!-- Change this email address -->
        <a class="btn btn-primary"
           href="mailto:your-email@example.com">
           Get In Touch ✉
        </a>

        <br><br>

        <span style="color:#00e5ff">
            ✦ Learn | Build | Automate | Deploy | Grow ✦
        </span>

    </div>

</section>

<!-- FOOTER -->

<footer>
    <h3>Devops<span style="color:#00e5ff">AshokWorld</span></h3>
    <br>
    Cloud Computing | DevOps | Automation | Technology
    <br><br>
    © <span id="year"></span> DevopsAshokWorld. All Rights Reserved.
    <br>
    Designed with ❤️ for Cloud & DevOps Engineering.
</footer>

<button class="top-btn" id="topBtn" aria-label="Back to top">↑</button>

<script>

// PAGE LOADER

window.addEventListener("load", () => {
    document.getElementById("loader").classList.add("hide");
});

// MOBILE NAVIGATION

const menuBtn = document.getElementById("menuBtn");
const nav = document.getElementById("nav");

menuBtn.addEventListener("click", () => {
    const isOpen = nav.classList.toggle("open");
    menuBtn.textContent = isOpen ? "✕" : "☰";
    menuBtn.setAttribute("aria-expanded", isOpen);
});

nav.querySelectorAll("a").forEach(link => {
    link.addEventListener("click", () => {
        nav.classList.remove("open");
        menuBtn.textContent = "☰";
        menuBtn.setAttribute("aria-expanded", "false");
    });
});

// TYPING ANIMATION

const words = [
    "AWS Cloud",
    "Linux Administration",
    "CI/CD Automation",
    "Docker Containers",
    "Kubernetes",
    "Infrastructure as Code"
];

let word = 0;
let letter = 0;
let deleting = false;

const typed = document.getElementById("typed");

function typingEffect() {
    const current = words[word];

    typed.textContent = current.substring(0, letter);

    if (!deleting && letter < current.length) {
        letter++;
        setTimeout(typingEffect, 95);
    } else if (deleting && letter > 0) {
        letter--;
        setTimeout(typingEffect, 45);
    } else {
        deleting = !deleting;

        if (!deleting) {
            word = (word + 1) % words.length;
        }

        setTimeout(typingEffect, 750);
    }
}

typingEffect();

// SCROLL REVEAL

const observer = new IntersectionObserver(entries => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.classList.add("show");
            observer.unobserve(entry.target);
        }
    });
}, { threshold: 0.12 });

document.querySelectorAll(".reveal").forEach(element => {
    observer.observe(element);
});

// SKILL BAR ANIMATION

const skillObserver = new IntersectionObserver(entries => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.querySelectorAll(".bar span").forEach(bar => {
                bar.style.width = bar.dataset.width;
            });
            skillObserver.unobserve(entry.target);
        }
    });
}, { threshold: 0.3 });

document.querySelectorAll(".about-box").forEach(box => {
    skillObserver.observe(box);
});

// COUNTER ANIMATION

const counterObserver = new IntersectionObserver(entries => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            const counter = entry.target;
            const target = Number(counter.dataset.count);
            let value = 0;
            const increment = Math.max(1, Math.ceil(target / 40));

            const update = () => {
                value = Math.min(value + increment, target);
                counter.textContent = value + "+";

                if (value < target) {
                    requestAnimationFrame(update);
                }
            };

            update();
            counterObserver.unobserve(counter);
        }
    });
}, { threshold: 0.5 });

document.querySelectorAll("[data-count]").forEach(item => {
    counterObserver.observe(item);
});

// FAQ ACCORDION

document.querySelectorAll(".faq-question").forEach(button => {
    button.addEventListener("click", () => {
        const item = button.parentElement;
        const isOpen = item.classList.contains("active");

        document.querySelectorAll(".faq-item").forEach(faq => {
            faq.classList.remove("active");
            faq.querySelector("b").textContent = "+";
        });

        if (!isOpen) {
            item.classList.add("active");
            button.querySelector("b").textContent = "−";
        }
    });
});

// SCROLL PROGRESS AND BACK TO TOP

const progress = document.getElementById("progress");
const topBtn = document.getElementById("topBtn");

window.addEventListener("scroll", () => {
    const maxScroll =
        document.documentElement.scrollHeight - window.innerHeight;

    const percent = maxScroll > 0
        ? (window.scrollY / maxScroll) * 100
        : 0;

    progress.style.width = percent + "%";

    topBtn.classList.toggle("show", window.scrollY > 500);
});

topBtn.addEventListener("click", () => {
    window.scrollTo({ top: 0, behavior: "smooth" });
});

// CURRENT YEAR

document.getElementById("year").textContent =
    new Date().getFullYear();

// ANIMATED PARTICLE NETWORK

const canvas = document.getElementById("particles");
const ctx = canvas.getContext("2d");

let particles = [];
let width = window.innerWidth;
let height = window.innerHeight;
let animationFrame;

const reduceMotion = window.matchMedia(
    "(prefers-reduced-motion: reduce)"
).matches;

function resize() {
    const ratio = Math.min(window.devicePixelRatio || 1, 2);

    width = window.innerWidth;
    height = window.innerHeight;

    canvas.width = width * ratio;
    canvas.height = height * ratio;
    canvas.style.width = width + "px";
    canvas.style.height = height + "px";

    ctx.setTransform(ratio, 0, 0, ratio, 0, 0);

    const total = Math.min(65, Math.floor(width / 16));

    particles = Array.from({ length: total }, () => ({
        x: Math.random() * width,
        y: Math.random() * height,
        dx: (Math.random() - 0.5) * 0.5,
        dy: (Math.random() - 0.5) * 0.5,
        r: Math.random() * 2 + 1
    }));
}

function animateParticles() {
    if (document.hidden) {
        animationFrame = requestAnimationFrame(animateParticles);
        return;
    }

    ctx.clearRect(0, 0, width, height);

    particles.forEach((p, i) => {
        p.x += p.dx;
        p.y += p.dy;

        if (p.x < 0 || p.x > width) p.dx *= -1;
        if (p.y < 0 || p.y > height) p.dy *= -1;

        ctx.beginPath();
        ctx.arc(p.x, p.y, p.r, 0, Math.PI * 2);
        ctx.fillStyle = "#00e5ff";
        ctx.fill();

        for (let j = i + 1; j < particles.length; j++) {
            const other = particles[j];
            const dx = p.x - other.x;
            const dy = p.y - other.y;
            const distance = Math.hypot(dx, dy);

            if (distance < 120) {
                ctx.beginPath();
                ctx.moveTo(p.x, p.y);
                ctx.lineTo(other.x, other.y);
                ctx.strokeStyle =
                    "rgba(0,180,255," + (0.15 * (1 - distance / 120)) + ")";
                ctx.stroke();
            }
        }
    });

    animationFrame = requestAnimationFrame(animateParticles);
}

resize();

if (!reduceMotion) {
    animateParticles();
}

window.addEventListener("resize", resize);

// 3D CARD TILT EFFECT

if (window.matchMedia("(hover: hover) and (pointer: fine)").matches
    && !reduceMotion) {

    document.querySelectorAll(".card").forEach(card => {

        card.addEventListener("mousemove", event => {
            const rect = card.getBoundingClientRect();

            const x = event.clientX - rect.left;
            const y = event.clientY - rect.top;

            const rotateY = (x / rect.width - 0.5) * 9;
            const rotateX = (0.5 - y / rect.height) * 9;

            card.style.transform =
                `perspective(800px) rotateX(${rotateX}deg) rotateY(${rotateY}deg) translateY(-5px)`;
        });

        card.addEventListener("mouseleave", () => {
            card.style.transform = "";
        });

    });
}

</script>

</body>
</html>
