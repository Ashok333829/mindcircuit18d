
Conversation with Gemini
hey give me a static webpage html css code in a file apperance should be blue and red theam haveing a animated devops emojis and tickkerings .

Your HTML file is ready

HTML icon
devops_hub
 HTML 
Here is what is included in devops_hub.html (all pure HTML and CSS, no JavaScript required):

Blue & Red Theme: Dark navy background with radial blue and red glows, alternating blue/red accented cards, and gradient borders.

Animated DevOps Emojis:

⚙️ Spinning continuously (CI/CD Automation)

🚀 Floating/rocketing (Fast Deployments)

🐳 Bouncing gently (Containers)

⏱️ Ticking back and forth in steps (Live Monitoring)

Tickers & Ticking Effects: Dual scrolling top and bottom marquee tickers with DevOps status updates, a ticking red status pulse dot, blinking SYNCING... indicator, and an animated blue-to-red progress bar.

Open the file directly in any web browser to view it.


Convert to PDF






Gemini is AI and can make mistakes.

Convert chat to PDF
Convert chat to PDF
Open this chat in Acrobat
Analyzing
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>DevOps Pulse — Blue & Red Edition</title>
  <style>
    :root {
      --bg-dark: #070b18;
      --bg-panel: #0f172a;
      --blue-primary: #2563eb;
      --blue-glow: #3b82f6;
      --red-primary: #dc2626;
      --red-glow: #ef4444;
      --text-main: #f8fafc;
      --text-muted: #94a3b8;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
      background:
        radial-gradient(circle at 15% 20%, rgba(37, 99, 235, 0.25), transparent 40%),
        radial-gradient(circle at 85% 80%, rgba(220, 38, 38, 0.22), transparent 40%),
        var(--bg-dark);
      color: var(--text-main);
      min-height: 100vh;
      overflow-x: hidden;
      display: flex;
      flex-direction: column;
    }

    /* Top & Bottom Scrolling Ticker */
    .ticker-wrap {
      width: 100%;
      overflow: hidden;
      background: linear-gradient(90deg, var(--blue-primary), #1e1b4b, var(--red-primary));
      border-top: 1px solid rgba(255, 255, 255, 0.15);
      border-bottom: 1px solid rgba(255, 255, 255, 0.15);
      padding: 10px 0;
      white-space: nowrap;
      position: relative;
      z-index: 10;
    }

    .ticker-wrap.bottom {
      margin-top: auto;
      background: linear-gradient(90deg, var(--red-primary), #1e1b4b, var(--blue-primary));
    }

    .ticker {
      display: inline-block;
      animation: ticker-scroll 22s linear infinite;
      font-weight: 600;
      letter-spacing: 0.5px;
      font-size: 0.95rem;
    }

    .ticker.reverse {
      animation: ticker-scroll-reverse 26s linear infinite;
    }

    .ticker span {
      display: inline-block;
      margin: 0 28px;
    }

    @keyframes ticker-scroll {
      0% { transform: translateX(0); }
      100% { transform: translateX(-50%); }
    }

    @keyframes ticker-scroll-reverse {
      0% { transform: translateX(-50%); }
      100% { transform: translateX(0); }
    }

    /* Main Container */
    .container {
      max-width: 1100px;
      width: 100%;
      margin: 0 auto;
      padding: 50px 24px 60px;
      text-align: center;
    }

    .badge {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      padding: 6px 16px;
      border-radius: 999px;
      font-size: 0.85rem;
      font-weight: 600;
      background: rgba(37, 99, 235, 0.15);
      border: 1px solid rgba(59, 130, 246, 0.5);
      color: #93c5fd;
      margin-bottom: 20px;
    }

    .pulse-dot {
      width: 10px;
      height: 10px;
      border-radius: 50%;
      background: var(--red-glow);
      box-shadow: 0 0 12px var(--red-glow);
      animation: tick-pulse 1s steps(2, start) infinite;
    }

    @keyframes tick-pulse {
      0%, 100% { opacity: 1; transform: scale(1.15); }
      50% { opacity: 0.35; transform: scale(0.85); }
    }

    h1 {
      font-size: clamp(2.2rem, 5vw, 3.6rem);
      font-weight: 800;
      line-height: 1.15;
      margin-bottom: 16px;
      background: linear-gradient(90deg, #60a5fa, #ffffff, #f87171);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
    }

    .subtitle {
      color: var(--text-muted);
      font-size: 1.1rem;
      max-width: 640px;
      margin: 0 auto 44px;
      line-height: 1.6;
    }

    /* Animated Emoji Cards Grid */
    .grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
      gap: 22px;
      margin-bottom: 48px;
    }

    .card {
      background: rgba(15, 23, 42, 0.85);
      border-radius: 16px;
      padding: 28px 20px;
      border: 1px solid rgba(59, 130, 246, 0.35);
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.35);
      transition: transform 0.25s ease, border-color 0.25s ease, box-shadow 0.25s ease;
      position: relative;
      overflow: hidden;
    }

    .card.red-accent {
      border-color: rgba(239, 68, 68, 0.35);
    }

    .card:hover {
      transform: translateY(-6px);
      border-color: var(--blue-glow);
      box-shadow: 0 14px 36px rgba(37, 99, 235, 0.25);
    }

    .card.red-accent:hover {
      border-color: var(--red-glow);
      box-shadow: 0 14px 36px rgba(220, 38, 38, 0.25);
    }

    .emoji {
      font-size: 3rem;
      display: inline-block;
      margin-bottom: 14px;
    }

    /* Individual DevOps Emoji Animations */
    .anim-spin {
      animation: spin 4s linear infinite;
    }
    .anim-rocket {
      animation: float-rocket 2.2s ease-in-out infinite;
    }
    .anim-tick {
      animation: tick-tock 1s steps(2, start) infinite;
    }
    .anim-bounce {
      animation: bounce 1.8s ease-in-out infinite;
    }

    @keyframes spin {
      from { transform: rotate(0deg); }
      to { transform: rotate(360deg); }
    }

    @keyframes float-rocket {
      0%, 100% { transform: translateY(0) rotate(-6deg); }
      50% { transform: translateY(-12px) rotate(6deg); }
    }

    @keyframes tick-tock {
      0% { transform: rotate(-12deg) scale(1); }
      50% { transform: rotate(12deg) scale(1.1); }
      100% { transform: rotate(-12deg) scale(1); }
    }

    @keyframes bounce {
      0%, 100% { transform: translateY(0) scale(1); }
      50% { transform: translateY(-10px) scale(1.08); }
    }

    .card h3 {
      font-size: 1.15rem;
      margin-bottom: 8px;
      color: var(--text-main);
    }

    .card p {
      font-size: 0.92rem;
      color: var(--text-muted);
      line-height: 1.5;
    }

    .status-pill {
      display: inline-block;
      margin-top: 14px;
      font-size: 0.78rem;
      font-weight: 700;
      padding: 4px 10px;
      border-radius: 6px;
      background: rgba(59, 130, 246, 0.15);
      color: #60a5fa;
      letter-spacing: 0.6px;
    }

    .card.red-accent .status-pill {
      background: rgba(239, 68, 68, 0.15);
      color: #f87171;
    }

    /* Animated Pipeline Progress Bar */
    .pipeline-box {
      background: rgba(15, 23, 42, 0.9);
      border: 1px solid rgba(255, 255, 255, 0.12);
      border-radius: 14px;
      padding: 22px 24px;
      text-align: left;
    }

    .pipeline-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 12px;
      font-weight: 600;
      font-size: 0.95rem;
    }

    .blink-text {
      color: #f87171;
      animation: blink 1.2s steps(2, start) infinite;
    }

    @keyframes blink {
      0%, 100% { opacity: 1; }
      50% { opacity: 0.25; }
    }

    .progress-track {
      width: 100%;
      height: 12px;
      background: #1e293b;
      border-radius: 999px;
      overflow: hidden;
    }

    .progress-bar {
      height: 100%;
      width: 45%;
      background: linear-gradient(90deg, var(--blue-primary), var(--red-primary), var(--blue-glow));
      background-size: 200% 100%;
      border-radius: 999px;
      animation: progress-slide 3.2s ease-in-out infinite;
    }

    @keyframes progress-slide {
      0% { width: 15%; background-position: 0% 50%; }
      50% { width: 88%; background-position: 100% 50%; }
      100% { width: 15%; background-position: 0% 50%; }
    }
  </style>
</head>
<body>

  <!-- Top Scrolling Ticker -->
  <div class="ticker-wrap">
    <div class="ticker">
      <span>🚀 BUILD #402 PASSED</span>
      <span>🐳 DOCKER IMAGE PUSHED</span>
      <span>☸️ K8S PODS HEALTHY</span>
      <span>⚙️ CI/CD PIPELINE TICKING</span>
      <span>🔥 ZERO DOWNTIME DEPLOY</span>
      <span>🛡️ SECURITY SCAN: OK</span>
      <span>🚀 BUILD #402 PASSED</span>
      <span>🐳 DOCKER IMAGE PUSHED</span>
      <span>☸️ K8S PODS HEALTHY</span>
      <span>⚙️ CI/CD PIPELINE TICKING</span>
      <span>🔥 ZERO DOWNTIME DEPLOY</span>
      <span>🛡️ SECURITY SCAN: OK</span>
    </div>
  </div>

  <!-- Main Content -->
  <main class="container">
    <div class="badge">
      <span class="pulse-dot"></span>
      <span>DEVOPS STATUS: LIVE &amp; TICKING</span>
    </div>

    <h1>Blue &amp; Red DevOps Hub</h1>
    <p class="subtitle">
      A static HTML &amp; CSS showcase featuring a dual-tone blue and red theme,
      animated DevOps emojis, ticking status indicators, and smooth scrolling tickers.
    </p>

    <section class="grid">
      <div class="card">
        <span class="emoji anim-spin">⚙️</span>
        <h3>CI/CD Automation</h3>
        <p>Continuous integration and delivery pipelines running smoothly around the clock.</p>
        <span class="status-pill">RUNNING</span>
      </div>

      <div class="card red-accent">
        <span class="emoji anim-rocket">🚀</span>
        <h3>Fast Deployments</h3>
        <p>Automated rollouts shipping updates to production with rapid blue-green switching.</p>
        <span class="status-pill">DEPLOYED</span>
      </div>

      <div class="card">
        <span class="emoji anim-bounce">🐳</span>
        <h3>Containers</h3>
        <p>Lightweight, reproducible Docker images orchestrated across cluster nodes.</p>
        <span class="status-pill">HEALTHY</span>
      </div>

      <div class="card red-accent">
        <span class="emoji anim-tick">⏱️</span>
        <h3>Live Monitoring</h3>
        <p>Real-time health checks and ticking heartbeats keeping alerts sharp and visible.</p>
        <span class="status-pill">TICKING</span>
      </div>
    </section>

    <section class="pipeline-box">
      <div class="pipeline-header">
        <span>☸️ Cluster Sync Progress</span>
        <span class="blink-text">● SYNCING...</span>
      </div>
      <div class="progress-track">
        <div class="progress-bar"></div>
      </div>
    </section>
  </main>

  <!-- Bottom Scrolling Ticker -->
  <div class="ticker-wrap bottom">
    <div class="ticker reverse">
      <span>⏱️ UPTIME: 99.99%</span>
      <span>🔧 TERRAFORM APPLIED</span>
      <span>📦 ARTIFACTS CACHED</span>
      <span>🚨 ALERTS: 0 CRITICAL</span>
      <span>🔄 AUTO-SCALING ACTIVE</span>
      <span>⚡ LATENCY: 18ms</span>
      <span>⏱️ UPTIME: 99.99%</span>
      <span>🔧 TERRAFORM APPLIED</span>
      <span>📦 ARTIFACTS CACHED</span>
      <span>🚨 ALERTS: 0 CRITICAL</span>
      <span>🔄 AUTO-SCALING ACTIVE</span>
      <span>⚡ LATENCY: 18ms</span>
    </div>
  </div>

</body>
</html>
devops_hub.html
Displaying devops_hub.html.
