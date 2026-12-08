<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>AshokDevops</title>
<meta name="claude:search" content="AshokDevops is a one-page DevOps hub. It shows an interactive CI/CD pipeline, a tool finder by category, a learning roadmap, copyable command cheatsheets for Git, Docker, kubectl, Terraform and Linux, DORA metrics and interview questions. Cool blue-ink look with light and dark themes. Similar to a DevOps handbook or engineer portfolio.">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:wght@500;700;800&family=IBM+Plex+Sans:wght@400;500&family=IBM+Plex+Mono:wght@400;500&display=swap">
<style>
:root{--bg:#EEF2F7;--surface:#FFFFFF;--ink:#0E2038;--muted:#51627A;--line:#CBD5E3;--accent:#2D5BFF;--accent-ink:#fff;--ok:#0A8F6E;--code:#0E2038;--codeink:#DCE7F7;--hd:rgba(238,242,247,.92);
--display:"Bricolage Grotesque","Segoe UI",system-ui,sans-serif;--body:"IBM Plex Sans","Segoe UI",system-ui,sans-serif;--mono:"IBM Plex Mono",ui-monospace,Menlo,Consolas,monospace;
box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}
@media (prefers-color-scheme:dark){:root:not([data-theme="light"]){--bg:#0A1424;--surface:#11213A;--ink:#E7EEF8;--muted:#9AABC3;--line:#22364F;--accent:#7C98FF;--accent-ink:#0A1424;--ok:#2ED3A5;--code:#060E1B;--codeink:#DCE7F7;--hd:rgba(10,20,36,.92)}}
:root[data-theme="dark"]{--bg:#0A1424;--surface:#11213A;--ink:#E7EEF8;--muted:#9AABC3;--line:#22364F;--accent:#7C98FF;--accent-ink:#0A1424;--ok:#2ED3A5;--code:#060E1B;--codeink:#DCE7F7;--hd:rgba(10,20,36,.92)}
html{scroll-padding-top:calc(env(safe-area-inset-top,0px) + 70px);scroll-behavior:smooth}
*,*::before,*::after{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--ink);font:400 17px/1.6 var(--body)}
body::before{content:"";position:fixed;inset:0 0 auto;height:env(safe-area-inset-top,0px);background:var(--hd);z-index:10}
a{color:inherit}
:focus-visible{outline:3px solid var(--accent);outline-offset:3px;border-radius:6px}
.wrap{max-width:1080px;margin:0 auto;padding:0 24px}
header{position:sticky;top:env(safe-area-inset-top,0px);z-index:9;background:var(--hd);backdrop-filter:blur(10px);border-bottom:1px solid var(--line)}
header .wrap{display:flex;align-items:center;gap:20px;height:60px}
.logo{font:800 20px var(--display);text-decoration:none;letter-spacing:-.02em;margin-right:auto}
.logo span{color:var(--accent)}
nav{display:flex;gap:18px;font-size:15px;overflow-x:auto}
nav a{text-decoration:none;color:var(--muted);white-space:nowrap}
nav a:hover{color:var(--ink)}
#theme{border:1px solid var(--line);background:var(--surface);color:var(--ink);border-radius:999px;padding:6px 14px;font:500 14px var(--body);cursor:pointer}
section{padding:84px 0 0}
h1{font:800 clamp(52px,11vw,132px)/.92 var(--display);letter-spacing:-.045em;margin:0 0 24px}
h1 span{color:var(--accent)}
h2{font:700 clamp(30px,5vw,46px)/1.05 var(--display);letter-spacing:-.03em;margin:0 0 12px}
.lead{font-size:clamp(18px,2.4vw,22px);color:var(--muted);max-width:56ch;margin:0 0 40px}
.sub{color:var(--muted);max-width:60ch;margin:0 0 32px}
.hero{padding-top:64px}
/* pipeline */
.pipe{background:var(--surface);border:1px solid var(--line);border-radius:18px;padding:28px 24px 24px}
.track{display:flex;overflow-x:auto;position:relative;padding-bottom:6px}
.track::before{content:"";position:absolute;left:28px;right:28px;top:19px;height:3px;background:var(--line)}
.stage{flex:1 0 110px;background:none;border:0;color:var(--muted);font:500 15px var(--body);cursor:pointer;display:flex;flex-direction:column;align-items:center;gap:10px;position:relative;padding:0 4px}
.stage i{width:40px;height:40px;border-radius:50%;background:var(--surface);border:3px solid var(--line);display:grid;place-items:center;font-style:normal;font-size:14px;transition:.3s}
.stage.done i{border-color:var(--ok);color:var(--ok)}
.stage.on i{background:var(--accent);border-color:var(--accent);color:var(--accent-ink);transform:scale(1.12)}
.stage.on{color:var(--ink)}
.detail{margin-top:24px;display:grid;grid-template-columns:1.1fr 1fr;gap:24px;align-items:start}
.detail h3{font:700 24px var(--display);margin:0 0 6px}
.detail p{margin:0 0 14px;color:var(--muted)}
.chips{display:flex;flex-wrap:wrap;gap:8px}
.chip{border:1px solid var(--line);border-radius:8px;padding:3px 11px;font:500 14px var(--mono);background:var(--bg)}
pre{margin:0;background:var(--code);color:var(--codeink);border-radius:12px;padding:16px 18px;font:400 14px/1.65 var(--mono);overflow-x:auto;white-space:pre}
.cmdbox{position:relative}
.copy{position:absolute;top:8px;right:8px;background:rgba(255,255,255,.12);color:var(--codeink);border:0;border-radius:6px;padding:3px 10px;font:500 12px var(--body);cursor:pointer}
.copy:hover{background:rgba(255,255,255,.22)}
/* tabs */
.tabs{display:flex;gap:8px;flex-wrap:wrap;margin-bottom:20px}
.tab{border:1px solid var(--line);background:var(--surface);color:var(--ink);border-radius:999px;padding:7px 16px;font:500 15px var(--body);cursor:pointer}
.tab[aria-selected="true"]{background:var(--ink);color:var(--bg);border-color:var(--ink)}
.panel{background:var(--surface);border:1px solid var(--line);border-radius:18px;padding:26px}
.panel p{margin:0 0 16px;color:var(--muted);max-width:62ch}
/* cheat */
.cheat{list-style:none;margin:0;padding:0;display:grid;gap:0}
.cheat li{display:grid;grid-template-columns:minmax(0,1.3fr) minmax(0,1fr);gap:16px;align-items:center;padding:12px 0;border-top:1px solid var(--line)}
.cheat li:first-child{border-top:0}
.cheat button{all:unset;cursor:pointer;font:400 14px var(--mono);overflow-x:auto;white-space:nowrap;padding:6px 10px;border-radius:8px;background:var(--bg)}
.cheat button:hover{outline:2px solid var(--accent)}
.cheat span{color:var(--muted);font-size:15px}
/* roadmap */
.road{list-style:none;margin:0;padding:0;counter-reset:s;border-left:3px solid var(--line);margin-left:16px}
.road li{counter-increment:s;position:relative;padding:0 0 26px 34px}
.road li::before{content:counter(s);position:absolute;left:-19px;top:0;width:35px;height:35px;border-radius:50%;background:var(--accent);color:var(--accent-ink);display:grid;place-items:center;font:700 15px var(--display)}
.road b{font:700 20px var(--display);display:block}
.road span{color:var(--muted)}
/* dora */
.dora{display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:16px}
.dora div{background:var(--surface);border:1px solid var(--line);border-radius:18px;padding:22px}
.dora b{display:block;font:700 22px var(--display);margin-bottom:4px}
.dora em{font-style:normal;color:var(--ok);font:500 15px var(--mono)}
.dora p{margin:8px 0 0;color:var(--muted);font-size:15px}
/* faq */
details{background:var(--surface);border:1px solid var(--line);border-radius:14px;padding:16px 20px;margin-bottom:10px}
summary{cursor:pointer;font:700 18px var(--display);list-style:none;display:flex;justify-content:space-between;gap:16px}
summary::after{content:"+";color:var(--accent);font-size:24px;line-height:1;transition:transform .25s}
details[open] summary::after{transform:rotate(45deg)}
details p{margin:12px 0 0;color:var(--muted)}
footer{margin-top:96px;border-top:1px solid var(--line);padding:32px 0 48px;color:var(--muted);font-size:15px}
footer .wrap{display:flex;justify-content:space-between;gap:16px;flex-wrap:wrap}
@media (max-width:760px){.detail{grid-template-columns:1fr}.cheat li{grid-template-columns:1fr;gap:6px}section{padding-top:64px}}
@media (prefers-reduced-motion:reduce){*{transition:none!important;scroll-behavior:auto!important}}
</style>
</head>
<body>
<header><div class="wrap">
<a class="logo" href="#top">Ashok<span>Devops</span></a>
<nav aria-label="Sections"><a href="#pipeline">Pipeline</a><a href="#tools">Tools</a><a href="#cheats">Cheatsheets</a><a href="#roadmap">Roadmap</a><a href="#metrics">Metrics</a><a href="#interview">Interview</a></nav>
<button id="theme" type="button" aria-label="Switch theme">Theme</button>
</div></header>

<main id="top">
<section class="hero"><div class="wrap">
<h1>Ashok<span>Devops</span></h1>
<p class="lead">Everything between a commit and production, in one page: pipelines, tools, commands, a learning path and the metrics that show it works.</p>
</div>
<div class="wrap" id="pipeline">
<div class="pipe">
<div class="track" id="track" role="tablist" aria-label="Delivery pipeline stages"></div>
<div class="detail" aria-live="polite">
<div><h3 id="sName"></h3><p id="sDesc"></p><div class="chips" id="sTools"></div></div>
<div class="cmdbox"><pre id="sCmd"></pre><button class="copy" type="button" data-copy="#sCmd">Copy</button></div>
</div>
</div>
</div></section>

<section id="tools"><div class="wrap">
<h2>Find the right tool</h2>
<p class="sub">Pick a category to see what it solves and the tools most teams reach for.</p>
<div class="tabs" id="toolTabs" role="tablist"></div>
<div class="panel" id="toolPanel"></div>
</div></section>

<section id="cheats"><div class="wrap">
<h2>Commands worth memorising</h2>
<p class="sub">Click any command to copy it.</p>
<div class="tabs" id="cheatTabs" role="tablist"></div>
<div class="panel"><ul class="cheat" id="cheatList"></ul></div>
</div></section>

<section id="pipelineas"><div class="wrap">
<h2>A pipeline as code</h2>
<p class="sub">A minimal GitHub Actions workflow that tests, builds an image and deploys on every push to main.</p>
<div class="cmdbox"><pre id="yml">name: ci-cd
on:
  push:
    branches: [main]
jobs:
  release:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Test
        run: make test
      - name: Build image
        run: docker build -t ghcr.io/${{ github.repository }}:${{ github.sha }} .
      - name: Scan image
        run: trivy image --exit-code 1 --severity HIGH,CRITICAL ghcr.io/${{ github.repository }}:${{ github.sha }}
      - name: Deploy
        run: kubectl set image deploy/app app=ghcr.io/${{ github.repository }}:${{ github.sha }}</pre><button class="copy" type="button" data-copy="#yml">Copy</button></div>
</div></section>

<section id="roadmap"><div class="wrap">
<h2>Learning roadmap</h2>
<p class="sub">Each step builds on the one before it.</p>
<ol class="road">
<li><b>Linux and networking</b><span>Shell, processes, permissions, systemd, DNS, TCP/IP, HTTP and TLS.</span></li>
<li><b>Git and scripting</b><span>Branching workflows, pull requests, Bash and Python for automation.</span></li>
<li><b>Cloud fundamentals</b><span>Compute, storage, VPC networking and IAM on AWS, Azure or GCP.</span></li>
<li><b>Containers</b><span>Write small, secure Dockerfiles and run them with Compose.</span></li>
<li><b>CI/CD</b><span>Automate test, build and release with Jenkins, GitHub Actions or GitLab CI.</span></li>
<li><b>Infrastructure as code</b><span>Terraform for provisioning, Ansible for configuration, remote state and modules.</span></li>
<li><b>Kubernetes</b><span>Deployments, services, ingress, Helm, autoscaling and GitOps with Argo CD.</span></li>
<li><b>Observability and SRE</b><span>Metrics, logs, traces, SLOs, alerting and incident reviews.</span></li>
</ol>
</div></section>

<section id="metrics"><div class="wrap">
<h2>Measure delivery with DORA</h2>
<p class="sub">Four metrics that show how fast and how safely a team ships. Targets are the commonly cited top-performer benchmarks.</p>
<div class="dora">
<div><b>Deployment frequency</b><em>On demand</em><p>How often code reaches production.</p></div>
<div><b>Lead time for changes</b><em>Under a day</em><p>Time from commit to running in production.</p></div>
<div><b>Change failure rate</b><em>0–15%</em><p>Share of deployments that need a fix or rollback.</p></div>
<div><b>Time to restore</b><em>Under an hour</em><p>How quickly service recovers after an incident.</p></div>
</div>
</div></section>

<section id="interview"><div class="wrap">
<h2>Interview questions</h2>
<p class="sub">Short answers you can expand on in your own words.</p>
<details><summary>What is the difference between continuous delivery and continuous deployment?</summary><p>Continuous delivery keeps every change ready to release, with a manual approval before production. Continuous deployment removes the approval, so every change that passes the pipeline ships automatically.</p></details>
<details><summary>How do you manage Terraform state safely in a team?</summary><p>Store it in a remote backend such as S3 with versioning, enable state locking (DynamoDB or the backend’s native lock), split state per environment, and never edit it by hand.</p></details>
<details><summary>A pod is stuck in CrashLoopBackOff. What do you check?</summary><p>Run kubectl describe pod for events and exit codes, kubectl logs --previous for the last crash, then check config, secrets, resource limits and liveness probes.</p></details>
<details><summary>What is the difference between a container and a virtual machine?</summary><p>A VM virtualises hardware and runs a full guest OS. A container shares the host kernel and isolates processes with namespaces and cgroups, so it starts faster and uses less memory.</p></details>
<details><summary>What is GitOps?</summary><p>Git is the single source of truth for the desired state of infrastructure and apps. An agent such as Argo CD or Flux continuously reconciles the cluster to match the repository.</p></details>
<details><summary>How do you roll out changes with no downtime?</summary><p>Use rolling updates with readiness probes, or blue-green and canary releases behind a load balancer, and keep a tested rollback path.</p></details>
</div></section>
</main>

<footer><div class="wrap"><span>© 2026 AshokDevops</span><span>Ship small. Automate everything. Measure the result.</span></div></footer>

<script>
const STAGES=[
{n:"Commit",d:"Every change starts as a small, reviewed commit on a short-lived branch, checked by hooks before it leaves your machine.",t:["Git","GitHub","GitLab","pre-commit"],c:"git switch -c feat/health-check\ngit commit -m \"feat: add health endpoint\"\ngit push -u origin HEAD"},
{n:"Build",d:"Compile the code and package it into an immutable, versioned artifact such as a container image.",t:["Docker","BuildKit","Maven","npm"],c:"docker build -t app:$(git rev-parse --short HEAD) ."},
{n:"Test",d:"Run unit, integration and security checks on every push so problems surface in minutes, not in production.",t:["Pytest","JUnit","SonarQube","Trivy"],c:"make test && trivy image --severity HIGH,CRITICAL app:latest"},
{n:"Release",d:"Tag the version, push the image to a registry and record what changed.",t:["ECR","GHCR","Harbor","Semantic versioning"],c:"docker push registry.example.com/app:1.4.0\ngit tag v1.4.0 && git push --tags"},
{n:"Deploy",d:"Roll the release out with Helm, Argo CD or Terraform using rolling, blue-green or canary strategies.",t:["Helm","Argo CD","Terraform","Ansible"],c:"helm upgrade --install app ./chart \\\n  --set image.tag=1.4.0 --atomic"},
{n:"Observe",d:"Watch metrics, logs and traces, alert on SLOs and feed what you learn back into the next change.",t:["Prometheus","Grafana","Loki","OpenTelemetry"],c:"kubectl top pods -n prod\nkubectl logs deploy/app -n prod --tail=100 -f"}];
const TOOLS={
"CI/CD":["Automate build, test and release on every change.","Jenkins|GitHub Actions|GitLab CI|CircleCI|Argo CD|Flux|Spinnaker"],
"Containers":["Package apps once and run them the same way everywhere.","Docker|Podman|containerd|Kubernetes|Helm|Kustomize|Docker Compose"],
"Infrastructure as code":["Describe servers, networks and permissions in version-controlled files.","Terraform|OpenTofu|Ansible|Pulumi|CloudFormation|Packer|Crossplane"],
"Cloud":["Rent compute, storage and managed services on demand.","AWS|Azure|Google Cloud|Cloudflare|DigitalOcean|Linode"],
"Observability":["Know what your systems are doing and be alerted when they misbehave.","Prometheus|Grafana|Loki|ELK Stack|Datadog|OpenTelemetry|Jaeger"],
"Security":["Catch vulnerabilities and leaked secrets before they ship.","Trivy|SonarQube|HashiCorp Vault|Snyk|OPA|Falco|Checkov"]};
const CHEATS={
"Git":[["git status -sb","Short status with branch"],["git switch -c name","Create and switch branch"],["git log --oneline --graph --all","Visual history"],["git stash push -m \"wip\"","Shelve changes"],["git rebase -i HEAD~3","Tidy the last 3 commits"],["git reset --soft HEAD~1","Undo commit, keep changes"]],
"Docker":[["docker ps -a","List all containers"],["docker run -d -p 8080:80 nginx","Run in background with a port"],["docker logs -f <container>","Follow logs"],["docker exec -it <container> sh","Open a shell inside"],["docker compose up -d --build","Rebuild and start the stack"],["docker system prune -af","Remove unused data"]],
"Kubernetes":[["kubectl get pods -A","Pods in all namespaces"],["kubectl describe pod <pod>","Events and status"],["kubectl logs <pod> --previous","Logs from last crash"],["kubectl rollout undo deploy/<name>","Roll back a release"],["kubectl port-forward svc/<svc> 8080:80","Reach a service locally"],["kubectl config use-context <ctx>","Switch cluster"]],
"Terraform":[["terraform init","Download providers and modules"],["terraform fmt -recursive","Format all files"],["terraform plan -out=tfplan","Preview changes"],["terraform apply tfplan","Apply the saved plan"],["terraform state list","Resources in state"],["terraform destroy","Tear everything down"]],
"Linux":[["journalctl -u <service> -f","Follow service logs"],["ss -tulpn","Listening ports and processes"],["df -h && du -sh * | sort -h","Disk usage"],["top -o %MEM","Sort processes by memory"],["curl -I https://example.com","Check response headers"],["chmod 640 file && chown user:group file","Permissions and ownership"]]};
const $=s=>document.querySelector(s);
const copy=async(text,btn)=>{let ok=false;try{await navigator.clipboard.writeText(text);ok=true}catch(e){try{const t=document.createElement("textarea");t.value=text;document.body.appendChild(t);t.select();ok=document.execCommand("copy");t.remove()}catch(_){}}
 if(btn){const o=btn.dataset.l||btn.textContent;btn.dataset.l=o;btn.textContent=ok?"Copied":"Press Ctrl+C";setTimeout(()=>btn.textContent=o,1400)}};
/* pipeline */
const track=$("#track");
STAGES.forEach((s,i)=>{const b=document.createElement("button");b.className="stage";b.type="button";b.setAttribute("role","tab");b.innerHTML="<i>"+(i+1)+"</i>"+s.n;b.onclick=()=>pick(i);track.appendChild(b)});
function pick(i){[...track.children].forEach((b,j)=>{b.classList.toggle("on",j===i);b.classList.toggle("done",j<i);b.setAttribute("aria-selected",j===i)});
 const s=STAGES[i];$("#sName").textContent=s.n;$("#sDesc").textContent=s.d;$("#sCmd").textContent=s.c;$("#sTools").innerHTML=s.t.map(x=>'<span class="chip">'+x+"</span>").join("")}
pick(0);
if(!matchMedia("(prefers-reduced-motion:reduce)").matches){STAGES.forEach((_,i)=>setTimeout(()=>pick(i),500+i*420));setTimeout(()=>pick(0),500+STAGES.length*420+500)}
/* tabs */
function tabs(host,keys,cb){const el=$(host);keys.forEach((k,i)=>{const b=document.createElement("button");b.className="tab";b.type="button";b.setAttribute("role","tab");b.textContent=k;b.onclick=()=>{[...el.children].forEach(x=>x.setAttribute("aria-selected",x===b));cb(k)};el.appendChild(b);if(!i)b.click()})}
tabs("#toolTabs",Object.keys(TOOLS),k=>{const[d,t]=TOOLS[k];$("#toolPanel").innerHTML="<p>"+d+'</p><div class="chips">'+t.split("|").map(x=>'<span class="chip">'+x+"</span>").join("")+"</div>"});
tabs("#cheatTabs",Object.keys(CHEATS),k=>{const ul=$("#cheatList");ul.innerHTML="";CHEATS[k].forEach(([c,d])=>{const li=document.createElement("li");const b=document.createElement("button");b.type="button";b.textContent=c;b.title="Copy";b.onclick=()=>copy(c);const sp=document.createElement("span");sp.textContent=d;li.append(b,sp);ul.appendChild(li)})});
document.querySelectorAll(".copy").forEach(b=>b.onclick=()=>copy($(b.dataset.copy).textContent,b));
/* theme */
const root=document.documentElement,tb=$("#theme");
const dark=()=>root.dataset.theme?root.dataset.theme==="dark":matchMedia("(prefers-color-scheme:dark)").matches;
const label=()=>tb.textContent=dark()?"Light mode":"Dark mode";label();
tb.onclick=()=>{root.dataset.theme=dark()?"light":"dark";label()};
</script>
</body>
</html>
