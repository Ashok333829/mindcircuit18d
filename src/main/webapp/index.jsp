
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>DevopsAshokWorld</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    scroll-behavior: smooth;
}

:root {
    --bg: #080d1b;
    --card: #111a30;
    --text: #f5f7ff;
    --muted: #aab6d0;
    --blue: #48a9ff;
    --cyan: #00e5ff;
}

body {
    font-family: 'Segoe UI', Arial, sans-serif;
    background: var(--bg);
    color: var(--text);
    overflow-x: hidden;
}

#particles {
    position: fixed;
    inset: 0;
    z-index: -1;
    pointer-events: none;
}

header {
    position: fixed;
    top: 0;
    width: 100%;
    padding: 19px 8%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: rgba(8,13,27,.82);
    backdrop-filter: blur(15px);
    border-bottom: 1px solid rgba(255,255,255,.08);
    z-index: 100;
}

.logo {
    font-size: 23px;
    font-weight: 800;
    color: white;
}

.logo span { color: var(--cyan); }

nav {
    display: flex;
    align-items: center;
    gap: 28px;
}

nav a {
    color: var(--muted);
    text-decoration: none;
    font-size: 14px;
    transition: .3s;
}

nav a:hover { color: var(--cyan); }

.menu-btn {
    display: none;
    background: none;
    color: white;
    border: none;
    font-size: 28px;
    cursor: pointer;
}

section {
    padding: 100px 8%;
}

.hero {
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 50px;
    padding-top: 140px;
}

.hero-content { max-width: 650px; }

.tag {
    display: inline-block;
    padding: 9px 16px;
    border: 1px solid rgba(0,229,255,.4);
    border-radius: 30px;
    color: var(--cyan);
    background: rgba(0,229,255,.07);
    margin-bottom: 25px;
    font-size: 13px;
}

.hero h1 {
    font-size: clamp(38px, 6vw, 72px);
    line-height: 1.12;
    margin-bottom: 20px;
}

.gradient {
    background: linear-gradient(90deg, #00e5ff, #5988ff, #c36bff);
    background-size: 200% auto;
    -webkit-background-clip: text;
    background-clip: text;
    color: transparent;
    animation: gradient 4s linear infinite;
}

@keyframes gradient {
    to { background-position: 200% center; }
}

.hero p {
    color: var(--muted);
    font-size: 17px;
    line-height: 1.8;
    margin-bottom: 30px;
}

.typing {
    color: var(--cyan);
    font-weight: bold;
}

.buttons {
    display: flex;
    gap: 15px;
    flex-wrap: wrap;
}

.btn {
    padding: 13px 25px;
    border-radius: 8px;
    text-decoration: none;
    font-weight: 700;
    transition: .3s;
}

.primary {
    color: #06101d;
    background: linear-gradient(90deg, var(--cyan), #75aaff);
    box-shadow: 0 0 25px rgba(0,229,255,.2);
}

.secondary {
    color: white;
    border: 1px solid #405575;
}

.btn:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 30px rgba(0,229,255,.2);
}

.orbit-area {
    position: relative;
    width: 370px;
    height: 370px;
    flex-shrink: 0;
    display: grid;
    place-items: center;
}

.orbit {
    position: absolute;
    border: 1px solid rgba(0,229,255,.3);
    border-radius: 50%;
    animation: rotate 18s linear infinite;
}

.orbit.one { width: 250px; height: 250px; }
.orbit.two {
    width: 350px;
    height: 350px;
    border-style: dashed;
    animation-duration: 28s;
}

@keyframes rotate { to { transform: rotate(360deg); } }

.core {
    width: 145px;
    height: 145px;
    border-radius: 50%;
    display: grid;
    place-items: center;
    text-align: center;
    font-size: 23px;
    font-weight: 800;
    background: radial-gradient(circle, #174b77, #10162d);
    border: 2px solid var(--cyan);
    box-shadow: 0 0 45px rgba(0,229,255,.45);
    animation: pulse 3s infinite;
}

@keyframes pulse {
    50% { box-shadow: 0 0 75px rgba(0,229,255,.7); transform: scale(1.05); }
}

.tech {
    position: absolute;
    padding: 10px 14px;
    border-radius: 10px;
    background: #15243b;
    border: 1px solid #31516f;
    color: white;
    font-weight: 700;
    box-shadow: 0 5px 25px #0008;
    animation: float 4s ease-in-out infinite;
}

.tech:nth-child(4) { top: 15px; left: 125px; }
.tech:nth-child(5) { right: -8px; top: 145px; animation-delay: 1s; }
.tech:nth-child(6) { bottom: 15px; left: 125px; animation-delay: 2s; }
.tech:nth-child(7) { left: -8px; top: 145px; animation-delay: 1.5s; }

@keyframes float {
    50% { transform: translateY(-13px); }
}

.section-title {
    text-align: center;
    margin-bottom: 50px;
}

.section-title h2 {
    font-size: clamp(29px, 4vw, 42px);
    margin-bottom: 12px;
}

.section-title p { color: var(--muted); }

.cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
    gap: 22px;
}

.card {
    padding: 28px 22px;
    background: linear-gradient(145deg, #16223c, #0d1528);
    border: 1px solid rgba(100,160,220,.17);
    border-radius: 15px;
    transition: .4s;
    min-height: 185px;
}

.card:hover {
    transform: translateY(-10px);
    border-color: var(--cyan);
    box-shadow: 0 12px 35px rgba(0,229,255,.11);
}

.card .icon {
    font-size: 32px;
    margin-bottom: 17px;
}

.card h3 { margin-bottom: 10px; }
.card p {
    color: var(--muted);
    line-height: 1.6;
    font-size: 14px;
}

.workflow {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 12px;
    flex-wrap: wrap;
}

.step {
    background: #14213a;
    border: 1px solid #31516f;
    padding: 18px 24px;
    border-radius: 12px;
    text-align: center;
    min-width: 105px;
    transition: .3s;
}

.step:hover {
    border-color: var(--cyan);
    transform: scale(1.08);
}

.step span { display: block; font-size: 25px; margin-bottom: 8px; }
.arrow { color: var(--cyan); font-size: 25px; }

.project-card {
    background: #121e35;
    padding: 28px;
    border-radius: 15px;
    border: 1px solid #263b5c;
    transition: .3s;
}

.project-card:hover {
    transform: translateY(-7px);
    border-color: var(--cyan);
}

.project-card h3 { margin-bottom: 12px; }
.project-card p {
    color: var(--muted);
    line-height: 1.7;
    margin-bottom: 15px;
}

.project-card span {
    color: var(--cyan);
    font-size: 13px;
}

.contact {
    text-align: center;
    padding-bottom: 110px;
}

.contact p {
    color: var(--muted);
    margin: 15px 0 28px;
}

footer {
    text-align: center;
    padding: 25px;
    color: #8c9bb7;
    border-top: 1px solid #22304a;
    font-size: 13px;
}

.reveal {
    opacity: 0;
    transform: translateY(35px);
    transition: opacity .8s ease, transform .8s ease;
}

.reveal.show {
    opacity: 1;
    transform: translateY(0);
}

@media(max-width: 850px) {
    .hero { flex-direction: column; text-align: center; }
    .hero-content { max-width: 700px; }
    .buttons { justify-content: center; }
    .orbit-area { margin: 20px auto 0; transform: scale(.85); }
    nav {
        display: none;
        position: absolute;
        top: 70px;
        right: 5%;
        width: 220px;
        padding: 22px;
        background: #111d34;
        border: 1px solid #29405f;
        border-radius: 12px;
        flex-direction: column;
        align-items: flex-start;
    }
    nav.open { display: flex; }
    .menu-btn { display: block; }
}

@media(max-width: 430px) {
    header { padding: 17px 5%; }
    .logo { font-size: 19px; }
    section { padding-left: 6%; padding-right: 6%; }
    .orbit-area { transform: scale(.72); margin: -20px auto; }
}
</style>
</head>

<body>
<canvas id="particles"></canvas>

<header>
    <div class="logo">Devops<span>AshokWorld</span></div>
    <button class="menu-btn" id="menuBtn" aria-label="Open navigation">☰</button>
    <nav id="nav">
        <a href="#home">Home</a>
        <a href="#tools">DevOps Tools</a>
        <a href="#workflow">Workflow</a>
        <a href="#projects">Projects</a>
        <a href="#contact">Contact</a>
    </nav>
</header>

<section class="hero" id="home">
    <div class="hero-content">
        <div class="tag">✦ Welcome to the Cloud & DevOps World</div>
        <h1>Build. Automate.<br><span class="gradient">Deploy & Scale.</span></h1>
        <p>
            Hi, welcome to <strong>DevopsAshokWorld</strong>!
            Explore the world of Cloud Computing, Linux, AWS,
            CI/CD automation, containers and modern DevOps engineering.
            <br><br>
            I am passionate about <span class="typing" id="typing">Cloud Computing</span>
        </p>
        <div class="buttons">
            <a href="#tools" class="btn primary">Explore DevOps</a>
            <a href="#projects" class="btn secondary">View Projects ↗</a>
        </div>
    </div>

    <div class="orbit-area">
        <div class="orbit one"></div>
        <div class="orbit two"></div>
        <div class="core">DEVOPS<br>WORLD</div>
        <div class="tech">AWS</div>
        <div class="tech">Docker</div>
        <div class="tech">Jenkins</div>
        <div class="tech">Linux</div>
    </div>
</section>

<section id="tools">
    <div class="section-title reveal">
        <h2>DevOps <span class="gradient">Technology Stack</span></h2>
        <p>Tools and technologies for real-world engineering.</p>
    </div>

    <div class="cards">
        <div class="card reveal"><div class="icon">☁️</div><h3>AWS Cloud</h3><p>EC2, S3, IAM, VPC, EBS, EFS, Load Balancer and Auto Scaling.</p></div>
        <div class="card reveal"><div class="icon">🐧</div><h3>Linux</h3><p>Linux administration, shell scripting, permissions and server management.</p></div>
        <div class="card reveal"><div class="icon">🔧</div><h3>Git & GitHub</h3><p>Version control, branches, merges, pull requests and collaboration.</p></div>
        <div class="card reveal"><div class="icon">🔄</div><h3>Jenkins</h3><p>CI/CD pipelines, automated builds, testing and application deployment.</p></div>
        <div class="card reveal"><div class="icon">🐳</div><h3>Docker</h3><p>Containerization, Docker images, containers and application delivery.</p></div>
        <div class="card reveal"><div class="icon">☸️</div><h3>Kubernetes</h3><p>Container orchestration, deployments, services and scaling.</p></div>
        <div class="card reveal"><div class="icon">🏗️</div><h3>Terraform</h3><p>Infrastructure as Code and automated cloud infrastructure provisioning.</p></div>
        <div class="card reveal"><div class="icon">📊</div><h3>Monitoring</h3><p>Prometheus, Grafana, logs and infrastructure health monitoring.</p></div>
    </div>
</section>

<section id="workflow">
    <div class="section-title reveal">
        <h2>Real-Time <span class="gradient">DevOps Workflow</span></h2>
        <p>From source code to production deployment.</p>
    </div>

    <div class="workflow reveal">
        <div class="step"><span>💻</span>Code</div>
        <div class="arrow">→</div>
        <div class="step"><span>🔧</span>Git</div>
        <div class="arrow">→</div>
        <div class="step"><span>⚙️</span>Build</div>
        <div class="arrow">→</div>
        <div class="step"><span>🧪</span>Test</div>
        <div class="arrow">→</div>
        <div class="step"><span>🐳</span>Deploy</div>
        <div class="arrow">→</div>
        <div class="step"><span>📈</span>Monitor</div>
    </div>
</section>

<section id="projects">
    <div class="section-title reveal">
        <h2>My <span class="gradient">Cloud Projects</span></h2>
        <p>Practical projects and hands-on DevOps learning.</p>
    </div>

    <div class="cards">
        <div class="project-card reveal">
            <h3>☁️ AWS Web Deployment</h3>
            <p>Deploying a static website on an AWS EC2 instance using Git, Linux and Apache HTTP Server.</p>
            <span>EC2 · Git · Linux · Apache</span>
        </div>
        <div class="project-card reveal">
            <h3>🔄 CI/CD Automation</h3>
            <p>Building an automated application delivery pipeline with source control and Jenkins.</p>
            <span>GitHub · Jenkins · Maven</span>
        </div>
        <div class="project-card reveal">
            <h3>🏗️ Cloud Infrastructure</h3>
            <p>Provisioning cloud resources using Infrastructure as Code and automated deployment workflows.</p>
            <span>AWS · Terraform · Linux</span>
        </div>
    </div>
</section>

<section class="contact" id="contact">
    <div class="reveal">
        <h2>Let's Build Something <span class="gradient">Amazing!</span></h2>
        <p>Learn, practice, automate and grow in the DevOps world.</p>
        <a href="mailto:your-email@example.com" class="btn primary">Contact Me ✉</a>
    </div>
</section>

<footer>
    © 2026 DevopsAshokWorld | Built with passion for Cloud & DevOps 🚀
</footer>

<script>
// Mobile navigation
const menuBtn = document.getElementById("menuBtn");
const nav = document.getElementById("nav");

menuBtn.addEventListener("click", () => {
    nav.classList.toggle("open");
    menuBtn.textContent = nav.classList.contains("open") ? "✕" : "☰";
});

nav.querySelectorAll("a").forEach(link => {
    link.addEventListener("click", () => {
        nav.classList.remove("open");
        menuBtn.textContent = "☰";
    });
});

// Typewriter animation
const words = ["Cloud Computing", "AWS Engineering", "CI/CD Automation", "DevOps Culture"];
let wordIndex = 0;
let charIndex = 0;
let deleting = false;
const typing = document.getElementById("typing");

function typeEffect() {
    const word = words[wordIndex];

    typing.textContent = word.substring(0, charIndex);

    if (!deleting && charIndex < word.length) {
        charIndex++;
        setTimeout(typeEffect, 100);
    } else if (deleting && charIndex > 0) {
        charIndex--;
        setTimeout(typeEffect, 55);
    } else {
        deleting = !deleting;

        if (!deleting) {
            wordIndex = (wordIndex + 1) % words.length;
        }

        setTimeout(typeEffect, 750);
    }
}
typeEffect();

// Scroll reveal animation
const revealObserver = new IntersectionObserver(entries => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.classList.add("show");
            revealObserver.unobserve(entry.target);
        }
    });
}, { threshold: 0.12 });

document.querySelectorAll(".reveal").forEach(item => {
    revealObserver.observe(item);
});

// Animated particle background
const canvas = document.getElementById("particles");
const ctx = canvas.getContext("2d");
let particles = [];

function resizeCanvas() {
    const ratio = Math.min(window.devicePixelRatio || 1, 2);
    canvas.width = window.innerWidth * ratio;
    canvas.height = window.innerHeight * ratio;
    canvas.style.width = window.innerWidth + "px";
    canvas.style.height = window.innerHeight + "px";
    ctx.setTransform(ratio, 0, 0, ratio, 0, 0);

    particles = Array.from({ length: Math.min(65, Math.floor(window.innerWidth / 18)) }, () => ({
        x: Math.random() * window.innerWidth,
        y: Math.random() * window.innerHeight,
        vx: (Math.random() - .5) * .5,
        vy: (Math.random() - .5) * .5,
        radius: Math.random() * 2 + 1
    }));
}

function animateParticles() {
    const w = window.innerWidth;
    const h = window.innerHeight;

    ctx.clearRect(0, 0, w, h);

    particles.forEach((p, i) => {
        p.x += p.vx;
        p.y += p.vy;

        if (p.x < 0 || p.x > w) p.vx *= -1;
        if (p.y < 0 || p.y > h) p.vy *= -1;

        ctx.beginPath();
        ctx.arc(p.x, p.y, p.radius, 0, Math.PI * 2);
        ctx.fillStyle = "rgba(0,229,255,.7)";
        ctx.fill();

        for (let j = i + 1; j < particles.length; j++) {
            const other = particles[j];
            const dx = p.x - other.x;
            const dy = p.y - other.y;
            const distance = Math.sqrt(dx * dx + dy * dy);

            if (distance < 115) {
                ctx.beginPath();
                ctx.moveTo(p.x, p.y);
                ctx.lineTo(other.x, other.y);
                ctx.strokeStyle = `rgba(0,180,255,${.16 * (1 - distance / 115)})`;
                ctx.stroke();
            }
        }
    });

    requestAnimationFrame(animateParticles);
}

window.addEventListener("resize", resizeCanvas);
resizeCanvas();
animateParticles();
</script>

</body>
</html>
