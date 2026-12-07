<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>DevopsAshok | Cloud & DevOps Engineer</title>
  <style>
    :root {
      --bg: #0d1117;
      --surface: #161b22;
      --border: #30363d;
      --text: #c9d1d9;
      --heading: #f0f6fc;
      --accent: #58a6ff;
      --accent-green: #3fb950;
      --muted: #8b949e;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif;
      background-color: var(--bg);
      color: var(--text);
      line-height: 1.6;
    }

    header {
      border-bottom: 1px solid var(--border);
      background: rgba(13, 17, 23, 0.9);
      position: sticky;
      top: 0;
      backdrop-filter: blur(8px);
    }

    .nav {
      max-width: 960px;
      margin: 0 auto;
      padding: 1rem 1.5rem;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }

    .brand {
      font-family: "Courier New", Courier, monospace;
      font-size: 1.25rem;
      font-weight: bold;
      color: var(--heading);
      text-decoration: none;
    }

    .brand span {
      color: var(--accent-green);
    }

    .nav-links a {
      color: var(--text);
      text-decoration: none;
      margin-left: 1.5rem;
      font-size: 0.95rem;
      transition: color 0.2s;
    }

    .nav-links a:hover {
      color: var(--accent);
    }

    .container {
      max-width: 960px;
      margin: 0 auto;
      padding: 0 1.5rem;
    }

    .hero {
      padding: 5rem 0 4rem;
      text-align: center;
    }

    .badge {
      display: inline-block;
      font-family: "Courier New", Courier, monospace;
      font-size: 0.85rem;
      color: var(--accent-green);
      background: rgba(63, 185, 80, 0.1);
      border: 1px solid rgba(63, 185, 80, 0.4);
      padding: 0.25rem 0.75rem;
      border-radius: 999px;
      margin-bottom: 1.25rem;
    }

    .hero h1 {
      font-size: 2.75rem;
      color: var(--heading);
      margin-bottom: 1rem;
      letter-spacing: -0.02em;
    }

    .hero p {
      max-width: 600px;
      margin: 0 auto 2rem;
      color: var(--muted);
      font-size: 1.1rem;
    }

    .btn {
      display: inline-block;
      background-color: var(--accent);
      color: #0d1117;
      font-weight: 600;
      padding: 0.7rem 1.5rem;
      border-radius: 6px;
      text-decoration: none;
      transition: opacity 0.2s;
    }

    .btn:hover {
      opacity: 0.9;
    }

    section {
      padding: 3rem 0;
      border-top: 1px solid var(--border);
    }

    h2 {
      color: var(--heading);
      font-size: 1.5rem;
      margin-bottom: 1.5rem;
    }

    .grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
      gap: 1.25rem;
    }

    .card {
      background: var(--surface);
      border: 1px solid var(--border);
      border-radius: 8px;
      padding: 1.5rem;
    }

    .card h3 {
      color: var(--heading);
      font-size: 1.1rem;
      margin-bottom: 0.5rem;
    }

    .card p {
      color: var(--muted);
      font-size: 0.95rem;
    }

    .tags {
      display: flex;
      flex-wrap: wrap;
      gap: 0.6rem;
    }

    .tag {
      font-family: "Courier New", Courier, monospace;
      font-size: 0.85rem;
      background: var(--surface);
      border: 1px solid var(--border);
      padding: 0.35rem 0.75rem;
      border-radius: 6px;
      color: var(--accent);
    }

    footer {
      border-top: 1px solid var(--border);
      text-align: center;
      padding: 2rem 1.5rem;
      color: var(--muted);
      font-size: 0.9rem;
      margin-top: 2rem;
    }

    @media (max-width: 600px) {
      .hero h1 { font-size: 2rem; }
      .nav-links { display: none; }
    }
  </style>
</head>
<body>

  <header>
    <div class="nav">
      <a href="#" class="brand"><span>&gt;_</span> DevopsAshok</a>
      <nav class="nav-links">
        <a href="#services">Focus</a>
        <a href="#stack">Tech Stack</a>
        <a href="#contact">Contact</a>
      </nav>
    </div>
  </header>

  <main class="container">
    <div class="hero">
      <div class="badge">$ status: online &amp; automating</div>
      <h1>Hi, I'm DevopsAshok</h1>
      <p>Building resilient cloud infrastructure, automated CI/CD pipelines, and scalable container orchestration.</p>
      <a href="#contact" class="btn">Get in Touch</a>
    </div>

    <section id="services">
      <h2>Core Focus</h2>
      <div class="grid">
        <div class="card">
          <h3>CI/CD Automation</h3>
          <p>Streamlining build, test, and deployment workflows for faster, zero-downtime releases.</p>
        </div>
        <div class="card">
          <h3>Cloud Infrastructure</h3>
          <p>Designing secure, high-availability architectures using Infrastructure as Code.</p>
        </div>
        <div class="card">
          <h3>Containers &amp; Kubernetes</h3>
          <p>Orchestrating microservices with automated scaling, monitoring, and self-healing.</p>
        </div>
      </div>
    </section>

    <section id="stack">
      <h2>Tech Stack</h2>
      <div class="tags">
        <span class="tag">Linux</span>
        <span class="tag">Docker</span>
        <span class="tag">Kubernetes</span>
        <span class="tag">AWS</span>
        <span class="tag">Terraform</span>
        <span class="tag">GitHub Actions</span>
        <span class="tag">Jenkins</span>
        <span class="tag">Ansible</span>
        <span class="tag">Prometheus &amp; Grafana</span>
      </div>
    </section>

    <section id="contact">
      <h2>Connect</h2>
      <div class="card">
        <p>Interested in collaborating or discussing DevOps architecture? Reach out via email at <strong>contact@devopsashok.example.com</strong> or connect on GitHub and LinkedIn.</p>
      </div>
    </section>
  </main>

  <footer>
    &copy; 2026 DevopsAshok. Built with clean HTML &amp; CSS.
  </footer>

</body>
</html>
