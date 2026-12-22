<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>DevOps Control Room</title>
<style>
  :root { --bg:#050b1f; --blue:#2f6bff; --red:#ff3355; --text:#e8eeff; --mute:#8d9cc8; --ok:#35e08a; }
  * { margin:0; padding:0; box-sizing:border-box; }
  body { font-family:"Segoe UI",system-ui,sans-serif; color:var(--text); min-height:100vh; background:
    radial-gradient(circle at 10% 0,#163a9c66,transparent 45%),
    radial-gradient(circle at 90% 20%,#a3102f55,transparent 40%), var(--bg); }
  .ticker { overflow:hidden; white-space:nowrap; padding:9px 0; font-size:.9rem;
    background:linear-gradient(90deg,var(--red),#7a1a6b,var(--blue)); }
  .track { display:inline-block; animation:scroll 25s linear infinite; }
  .track span { padding:0 26px; }
  @keyframes scroll { to { transform:translateX(-50%); } }
  main { max-width:1100px; margin:auto; padding:28px 18px; }
  header { display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:12px; margin-bottom:22px; }
  h1 { font-size:clamp(1.6rem,5vw,2.6rem); }
  .rocket { display:inline-block; animation:float 1.8s ease-in-out infinite; }
  @keyframes float { 50% { transform:translateY(-10px); } }
  .live { border:1px solid var(--ok); color:var(--ok); border-radius:99px; padding:6px 14px; }
  .live i, .dot { display:inline-block; width:9px; height:9px; border-radius:50%; background:var(--ok); margin-right:8px; animation:blink 1.4s infinite; }
  @keyframes blink { 50% { opacity:.25; } }
  .grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(300px,1fr)); gap:18px; }
  .panel { background:linear-gradient(160deg,#111e47e6,#0a1230e6); border:1px solid #ffffff1a;
    border-radius:14px; padding:18px; box-shadow:0 18px 40px #0008, inset 0 1px #ffffff14; }
  .wide { grid-column:1/-1; }
  h2 { font-size:1.05rem; margin-bottom:14px; }

  .pipe { display:flex; flex-wrap:wrap; gap:10px; }
  .step { flex:1 1 130px; text-align:center; padding:14px 8px; border-radius:10px; background:#ffffff0a; }
  .step b { display:block; margin:6px 0 10px; }
  .emo { display:inline-block; font-size:2.2rem; animation:float 2s ease-in-out infinite; }
  .spin { animation:spin 4s linear infinite; }
  @keyframes spin { to { transform:rotate(360deg); } }
  .bar { height:6px; border-radius:9px; background:#ffffff18; overflow:hidden; }
  .bar u { display:block; height:100%; background:linear-gradient(90deg,var(--blue),var(--red));
    transform-origin:left; transform:scaleX(0); animation:fill 8s infinite; }
  @keyframes fill { 20%,95% { transform:scaleX(1); } 100% { transform:scaleX(0); } }
  .step:nth-child(2) u { animation-delay:1.3s; } .step:nth-child(3) u { animation-delay:2.6s; }
  .step:nth-child(4) u { animation-delay:3.9s; } .step:nth-child(5) u { animation-delay:5.2s; }

  .term { font-family:Consolas,monospace; font-size:.83rem; line-height:1.9; background:#02050f; }
  .dots { color:var(--red); letter-spacing:4px; margin-bottom:8px; }
  .term p { overflow:hidden; white-space:nowrap; width:0; animation:type 12s steps(40) infinite; }
  .term p:nth-of-type(2) { animation-delay:1.5s; } .term p:nth-of-type(3) { animation-delay:3s; }
  .term p:nth-of-type(4) { animation-delay:4.5s; } .term p:nth-of-type(5) { animation-delay:6s; }
  @keyframes type { 12%,100% { width:100%; } }
  .ok { color:var(--ok); }

  .chart { display:flex; align-items:flex-end; gap:6px; height:150px; border-bottom:1px solid #ffffff30; }
  .chart i { flex:1; height:100%; border-radius:4px 4px 0 0; transform-origin:bottom;
    background:linear-gradient(var(--red),var(--blue)); animation:wave 2.4s ease-in-out infinite alternate; }
  .chart i:nth-child(3n) { animation-delay:-.8s; } .chart i:nth-child(3n+1) { animation-delay:-1.7s; }
  @keyframes wave { from { transform:scaleY(.25); } to { transform:scaleY(.9); } }

  li { list-style:none; display:flex; justify-content:space-between; padding:10px 0; border-bottom:1px solid #ffffff12; }
  li small { color:var(--mute); }
  .warn .dot { background:var(--red); }
  @media (prefers-reduced-motion:reduce) { * { animation:none !important; }
    .term p { width:auto; white-space:normal; } .bar u { transform:none; } .chart i { transform:scaleY(.6); } .ticker { white-space:normal; } }
</style>
</head>
<body>
<div class="ticker"><div class="track">
  <span>🚀 v2.4.1 deployed to production</span><span>🐳 Image pushed to registry</span><span>☸️ 12 pods running</span><span>🧪 248 tests passed</span><span>⚠️ High memory on worker-3</span><span>🛡️ Security scan clean</span>
  <span>🚀 v2.4.1 deployed to production</span><span>🐳 Image pushed to registry</span><span>☸️ 12 pods running</span><span>🧪 248 tests passed</span><span>⚠️ High memory on worker-3</span><span>🛡️ Security scan clean</span>
</div></div>

<main>
  <header>
    <h1><span class="rocket">🚀</span> DevOps Control Room</h1>
    <div class="live"><i></i>Production is healthy</div>
  </header>
  <div class="grid">
    <section class="panel wide">
      <h2>Release pipeline</h2>
      <div class="pipe">
        <div class="step"><span class="emo">👨‍💻</span><b>Code</b><div class="bar"><u></u></div></div>
        <div class="step"><span class="emo spin">⚙️</span><b>Build</b><div class="bar"><u></u></div></div>
        <div class="step"><span class="emo">🧪</span><b>Test</b><div class="bar"><u></u></div></div>
        <div class="step"><span class="emo">🚢</span><b>Deploy</b><div class="bar"><u></u></div></div>
        <div class="step"><span class="emo">📡</span><b>Monitor</b><div class="bar"><u></u></div></div>
      </div>
    </section>
    <section class="panel term">
      <div class="dots">●●●</div>
      <p>$ git push origin main</p>
      <p>$ docker build -t app:2.4.1 .</p>
      <p class="ok">✔ 248 tests passed</p>
      <p>$ kubectl apply -f deploy.yaml</p>
      <p class="ok">✔ rollout complete 🎉</p>
    </section>
    <section class="panel">
      <h2>📈 CPU load</h2>
      <div class="chart"><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i><i></i></div>
    </section>
    <section class="panel wide">
      <h2>🖥️ Servers</h2>
      <ul>
        <li><span><span class="dot"></span>web-1</span><small>Mumbai, CPU 34%</small></li>
        <li><span><span class="dot"></span>db-primary</span><small>Hyderabad, CPU 51%</small></li>
        <li class="warn"><span><span class="dot"></span>worker-3</span><small>Singapore, memory 87%</small></li>
      </ul>
    </section>
  </div>
</main>
</body>
</html>
