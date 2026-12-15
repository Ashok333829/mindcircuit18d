<!DOCTYPE html>
<html lang="en" class="scroll-smooth">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Aetheris | Spatial & Neural Interfaces</title>
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Google Fonts: Inter & Space Grotesk -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=Space+Grotesk:wght@500;700&display=swap" rel="stylesheet">
    
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        sans: ['Inter', 'sans-serif'],
                        display: ['Space Grotesk', 'sans-serif'],
                    },
                    colors: {
                        obsidian: '#06070a',
                        charcoal: '#0d1017',
                        neonCyan: '#00f0ff',
                        neonPurple: '#8a2be2',
                        neonPink: '#ff007f'
                    }
                }
            }
        }
    </script>

    <style>
        /* Custom Base Styles & Animations */
        body {
            background-color: #06070a;
            color: #f8fafc;
            overflow-x: hidden;
            selection-background-color: #00f0ff;
            selection-color: #06070a;
        }

        /* Animated Gradient Text */
        .animate-gradient-text {
            background: linear-gradient(270deg, #00f0ff, #8a2be2, #ff007f, #00f0ff);
            background-size: 300% 300%;
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            animation: gradientFlow 6s ease infinite;
        }

        @keyframes gradientFlow {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Floating Animation */
        @keyframes floatSlow {
            0%, 100% { transform: translateY(0px) rotate(0deg); }
            50% { transform: translateY(-14px) rotate(1deg); }
        }
        .animate-float {
            animation: floatSlow 6s ease-in-out infinite;
        }
        .animate-float-delayed {
            animation: floatSlow 7s ease-in-out 2s infinite;
        }

        /* Glassmorphism Utilities */
        .glass-nav {
            background: rgba(6, 7, 10, 0.72);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.08);
        }

        .glass-card {
            background: linear-gradient(145deg, rgba(255, 255, 255, 0.05) 0%, rgba(255, 255, 255, 0.01) 100%);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.08);
            box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.45);
            transform-style: preserve-3d;
            transition: transform 0.15s ease-out, border-color 0.3s ease, box-shadow 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .glass-card::before {
            content: "";
            position: absolute;
            inset: 0;
            background: radial-gradient(
                600px circle at var(--mouse-x, 50%) var(--mouse-y, 50%),
                rgba(0, 240, 255, 0.12),
                transparent 40%
            );
            opacity: 0;
            transition: opacity 0.3s ease;
            pointer-events: none;
        }

        .glass-card:hover::before {
            opacity: 1;
        }

        .glass-card:hover {
            border-color: rgba(0, 240, 255, 0.35);
            box-shadow: 0 15px 40px -10px rgba(0, 240, 255, 0.15);
        }

        /* Scroll Reveal Transitions */
        .reveal {
            opacity: 0;
            transform: translateY(35px);
            transition: opacity 0.8s cubic-bezier(0.16, 1, 0.3, 1), transform 0.8s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .reveal.active {
            opacity: 1;
            transform: translateY(0);
        }

        /* Interactive CTA Glow Button */
        .btn-glow {
            position: relative;
            background: linear-gradient(90deg, #00f0ff, #8a2be2);
            z-index: 1;
            transition: transform 0.2s ease, box-shadow 0.3s ease;
        }
        .btn-glow::after {
            content: '';
            position: absolute;
            inset: -2px;
            background: linear-gradient(90deg, #00f0ff, #ff007f, #8a2be2);
            border-radius: inherit;
            z-index: -1;
            filter: blur(12px);
            opacity: 0.65;
            transition: opacity 0.3s ease, filter 0.3s ease;
        }
        .btn-glow:hover {
            transform: translateY(-2px) scale(1.02);
        }
        .btn-glow:hover::after {
            opacity: 1;
            filter: blur(18px);
        }

        /* Custom Scrollbar */
        ::-webkit-scrollbar {
            width: 8px;
        }
        ::-webkit-scrollbar-track {
            background: #06070a;
        }
        ::-webkit-scrollbar-thumb {
            background: #1e293b;
            border-radius: 4px;
        }
        ::-webkit-scrollbar-thumb:hover {
            background: #00f0ff;
        }
    </style>
</head>
<body class="antialiased selection:bg-cyan-400 selection:text-slate-950">

    <!-- Sticky Glass Navbar -->
    <header id="navbar" class="fixed top-0 left-0 right-0 z-50 glass-nav transition-all duration-300">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex items-center justify-between h-20">
                <!-- Logo -->
                <a href="#" class="flex items-center space-x-3 group">
                    <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-cyan-400 to-purple-600 flex items-center justify-center shadow-lg shadow-cyan-500/20 group-hover:rotate-12 transition-transform duration-300">
                        <svg class="w-6 h-6 text-slate-950" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M12 2L2 7l10 5 10-5-10-5zM2 17l10 5 10-5M2 12l10 5 10-5"></path>
                        </svg>
                    </div>
                    <span class="font-display font-bold text-xl tracking-tight text-white">AETHERIS</span>
                </a>

                <!-- Desktop Navigation -->
                <nav class="hidden md:flex items-center space-x-8">
                    <a href="#features" class="text-sm font-medium text-slate-300 hover:text-cyan-400 transition-colors">Capabilities</a>
                    <a href="#architecture" class="text-sm font-medium text-slate-300 hover:text-cyan-400 transition-colors">Architecture</a>
                    <a href="#metrics" class="text-sm font-medium text-slate-300 hover:text-cyan-400 transition-colors">Telemetry</a>
                    <button onclick="openModal()" class="px-5 py-2.5 rounded-full text-sm font-semibold text-white bg-white/10 hover:bg-white/15 border border-white/15 backdrop-blur-md transition-all hover:border-cyan-400/50">
                        Request Access
                    </button>
                </nav>

                <!-- Mobile Menu Button -->
                <div class="md:hidden">
                    <button id="mobile-menu-btn" aria-label="Toggle Menu" class="p-2.5 rounded-xl text-slate-300 hover:text-white hover:bg-white/10 transition">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
                        </svg>
                    </button>
                </div>
            </div>
        </div>

        <!-- Mobile Dropdown Drawer -->
        <div id="mobile-menu" class="hidden md:hidden bg-obsidian/95 backdrop-blur-xl border-b border-white/10 px-4 pt-2 pb-6 space-y-3">
            <a href="#features" class="block px-3 py-2.5 rounded-xl text-base font-medium text-slate-300 hover:text-white hover:bg-white/5">Capabilities</a>
            <a href="#architecture" class="block px-3 py-2.5 rounded-xl text-base font-medium text-slate-300 hover:text-white hover:bg-white/5">Architecture</a>
            <a href="#metrics" class="block px-3 py-2.5 rounded-xl text-base font-medium text-slate-300 hover:text-white hover:bg-white/5">Telemetry</a>
            <button onclick="openModal()" class="w-full mt-2 px-5 py-3 rounded-xl text-center font-semibold text-slate-950 bg-cyan-400 hover:bg-cyan-300 transition">
                Request Access
            </button>
        </div>
    </header>

    <!-- Hero Section with Interactive Particle Mesh Canvas -->
    <section class="relative min-h-screen flex items-center justify-center pt-20 overflow-hidden">
        <!-- Interactive Canvas Background -->
        <canvas id="hero-canvas" class="absolute inset-0 w-full h-full pointer-events-auto z-0"></canvas>
        
        <!-- Ambient Radial Glow Orbs -->
        <div class="absolute top-1/4 -left-24 w-96 h-96 bg-purple-600/20 rounded-full blur-[128px] pointer-events-none"></div>
        <div class="absolute bottom-1/4 -right-24 w-96 h-96 bg-cyan-500/20 rounded-full blur-[128px] pointer-events-none"></div>

        <!-- Hero Content -->
        <div class="relative z-10 max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-20 text-center">
            <!-- Status Pill -->
            <div class="inline-flex items-center space-x-2 px-4 py-2 rounded-full bg-white/5 border border-white/10 backdrop-blur-md mb-8 animate-float">
                <span class="w-2 h-2 rounded-full bg-cyan-400 animate-ping"></span>
                <span class="text-xs sm:text-sm font-medium text-cyan-300 tracking-wide uppercase">Aetheris Core v4.2 Live</span>
            </div>

            <!-- Animated Headline -->
            <h1 class="font-display text-4xl sm:text-6xl md:text-7xl font-bold tracking-tight text-white max-w-4xl mx-auto leading-[1.1] mb-6">
                Architecting the Future of <br class="hidden sm:block" />
                <span id="typewriter-text" class="animate-gradient-text">Spatial Intelligence</span><span class="text-cyan-400 animate-pulse">|</span>
            </h1>

            <!-- Subtitle -->
            <p class="text-base sm:text-xl text-slate-400 max-w-2xl mx-auto mb-10 leading-relaxed font-light">
                Deploy ultra-low-latency neural meshes, real-time volumetric rendering, and autonomous edge synthesis in a unified dark-mode environment.
            </p>

            <!-- CTA Button Group -->
            <div class="flex flex-col sm:flex-row items-center justify-center gap-4 sm:gap-6">
                <button onclick="openModal()" class="btn-glow w-full sm:w-auto px-8 py-4 rounded-2xl font-semibold text-slate-950 text-base tracking-wide flex items-center justify-center space-x-2 cursor-pointer">
                    <span>Launch Interactive Sandbox</span>
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M13 7l5 5m0 0l-5 5m5-5H6"></path>
                    </svg>
                </button>
                <a href="#features" class="w-full sm:w-auto px-8 py-4 rounded-2xl font-medium text-slate-200 bg-white/5 hover:bg-white/10 border border-white/10 backdrop-blur-md transition-all flex items-center justify-center space-x-2">
                    <span>Explore Telemetry</span>
                </a>
            </div>

            <!-- Floating Interactive Preview Cards -->
            <div class="mt-20 grid grid-cols-1 md:grid-cols-3 gap-6 max-w-5xl mx-auto text-left">
                <div class="glass-card tilt-card rounded-2xl p-5 animate-float">
                    <div class="flex items-center justify-between mb-3">
                        <span class="text-xs font-mono text-cyan-400">NODE // 01</span>
                        <span class="px-2 py-0.5 text-[10px] rounded-full bg-emerald-500/20 text-emerald-300 border border-emerald-500/30">OPTIMAL</span>
                    </div>
                    <div class="text-lg font-display font-semibold text-white">0.42ms Synaptic Sync</div>
                    <div class="mt-3 w-full bg-white/10 h-1.5 rounded-full overflow-hidden">
                        <div class="bg-gradient-to-r from-cyan-400 to-purple-500 h-full w-[92%]"></div>
                    </div>
                </div>

                <div class="glass-card tilt-card rounded-2xl p-5 animate-float-delayed">
                    <div class="flex items-center justify-between mb-3">
                        <span class="text-xs font-mono text-purple-400">MESH // TENSOR</span>
                        <span class="px-2 py-0.5 text-[10px] rounded-full bg-purple-500/20 text-purple-300 border border-purple-500/30">ACTIVE</span>
                    </div>
                    <div class="text-lg font-display font-semibold text-white">128-Bit Volumetric Flow</div>
                    <div class="mt-3 w-full bg-white/10 h-1.5 rounded-full overflow-hidden">
                        <div class="bg-gradient-to-r from-purple-500 to-pink-500 h-full w-[86%]"></div>
                    </div>
                </div>

                <div class="glass-card tilt-card rounded-2xl p-5 animate-float">
                    <div class="flex items-center justify-between mb-3">
                        <span class="text-xs font-mono text-pink-400">SHIELD // ZERO-TRUST</span>
                        <span class="px-2 py-0.5 text-[10px] rounded-full bg-cyan-500/20 text-cyan-300 border border-cyan-500/30">VERIFIED</span>
                    </div>
                    <div class="text-lg font-display font-semibold text-white">Quantum Key Encryption</div>
                    <div class="mt-3 w-full bg-white/10 h-1.5 rounded-full overflow-hidden">
                        <div class="bg-gradient-to-r from-pink-500 to-cyan-400 h-full w-[99%]"></div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Showcase Grid with 3D Tilt Glassmorphism Cards -->
    <section id="features" class="relative py-24 sm:py-32 border-t border-white/5">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="text-center max-w-3xl mx-auto mb-20 reveal">
                <h2 class="text-sm font-mono uppercase tracking-widest text-cyan-400 mb-3">Core Capabilities</h2>
                <p class="font-display text-3xl sm:text-5xl font-bold text-white mb-5">Engineered for Hyper-Scale Realism</p>
                <p class="text-slate-400 text-base sm:text-lg">Hover over any module to inspect live spatial acceleration layers and distributed compute pipelines.</p>
            </div>

            <!-- 6-Card Grid -->
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
                <!-- Card 1 -->
                <div class="glass-card tilt-card rounded-3xl p-8 reveal">
                    <div class="w-12 h-12 rounded-2xl bg-cyan-500/10 border border-cyan-500/30 flex items-center justify-center text-cyan-400 mb-6">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M13 10V3L4 14h7v7l9-11h-7z"></path>
                        </svg>
                    </div>
                    <h3 class="font-display text-xl font-bold text-white mb-3">Photon Pipeline</h3>
                    <p class="text-slate-400 text-sm leading-relaxed">
                        Sub-millisecond shader compilation with hardware-accelerated ray-marching for seamless 120fps browser experiences.
                    </p>
                </div>

                <!-- Card 2 -->
                <div class="glass-card tilt-card rounded-3xl p-8 reveal">
                    <div class="w-12 h-12 rounded-2xl bg-purple-500/10 border border-purple-500/30 flex items-center justify-center text-purple-400 mb-6">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M21 12a9 9 0 01-9 9m9-9a9 9 0 00-9-9m9 9H3m9 9a9 9 0 01-9-9m9 9c1.657 0 3-4.03 3-9s-1.343-9-3-9m0 18c-1.657 0-3-4.03-3-9s1.343-9 3-9m-9 9a9 9 0 019-9"></path>
                        </svg>
                    </div>
                    <h3 class="font-display text-xl font-bold text-white mb-3">Global Edge Mesh</h3>
                    <p class="text-slate-400 text-sm leading-relaxed">
                        Automatically replicates spatial state across 310+ sovereign edge nodes with conflict-free CRDT synchronization.
                    </p>
                </div>

                <!-- Card 3 -->
                <div class="glass-card tilt-card rounded-3xl p-8 reveal">
                    <div class="w-12 h-12 rounded-2xl bg-pink-500/10 border border-pink-500/30 flex items-center justify-center text-pink-400 mb-6">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M9 3v2m6-2v2M9 19v2m6-2v2M5 9H3m2 6H3m18-6h-2m2 6h-2M7 19h10a2 2 0 002-2V7a2 2 0 00-2-2H7a2 2 0 00-2 2v10a2 2 0 002 2zM9 9h6v6H9V9z"></path>
                        </svg>
                    </div>
                    <h3 class="font-display text-xl font-bold text-white mb-3">Neural Synthesis</h3>
                    <p class="text-slate-400 text-sm leading-relaxed">
                        On-device WebGPU inference engines generate procedural textures, physics, and adaptive audio in real time.
                    </p>
                </div>

                <!-- Card 4 -->
                <div class="glass-card tilt-card rounded-3xl p-8 reveal">
                    <div class="w-12 h-12 rounded-2xl bg-emerald-500/10 border border-emerald-500/30 flex items-center justify-center text-emerald-400 mb-6">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z"></path>
                        </svg>
                    </div>
                    <h3 class="font-display text-xl font-bold text-white mb-3">Zero-Knowledge Vault</h3>
                    <p class="text-slate-400 text-sm leading-relaxed">
                        End-to-end cryptographic telemetry verification ensures raw user biometrics never leave local hardware enclaves.
                    </p>
                </div>

                <!-- Card 5 -->
                <div class="glass-card tilt-card rounded-3xl p-8 reveal">
                    <div class="w-12 h-12 rounded-2xl bg-amber-500/10 border border-amber-500/30 flex items-center justify-center text-amber-400 mb-6">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M4 5a1 1 0 011-1h14a1 1 0 011 1v2a1 1 0 01-1 1H5a1 1 0 01-1-1V5zM4 13a1 1 0 011-1h6a1 1 0 011 1v6a1 1 0 01-1 1H5a1 1 0 01-1-1v-6zM16 13a1 1 0 011-1h2a1 1 0 011 1v6a1 1 0 01-1 1h-2a1 1 0 01-1-1v-6z"></path>
                        </svg>
                    </div>
                    <h3 class="font-display text-xl font-bold text-white mb-3">Fluid Layout Grid</h3>
                    <p class="text-slate-400 text-sm leading-relaxed">
                        Responsive spatial containers dynamically adapt to ultrawide monitors, tablets, and mobile viewports effortlessly.
                    </p>
                </div>

                <!-- Card 6 -->
                <div class="glass-card tilt-card rounded-3xl p-8 reveal">
                    <div class="w-12 h-12 rounded-2xl bg-indigo-500/10 border border-indigo-500/30 flex items-center justify-center text-indigo-400 mb-6">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M7 12l3-3 3 3 4-4M8 21l4-4 4 4M3 4h18M4 4h16v12a1 1 0 01-1 1H5a1 1 0 01-1-1V4z"></path>
                        </svg>
                    </div>
                    <h3 class="font-display text-xl font-bold text-white mb-3">Live Observability</h3>
                    <p class="text-slate-400 text-sm leading-relaxed">
                        Inspect frame budgets, memory allocation, and shader draw calls through a non-intrusive holographic HUD.
                    </p>
                </div>
            </div>
        </div>
    </section>

    <!-- Interactive Architecture Showcase Section -->
    <section id="architecture" class="relative py-24 bg-charcoal/50 border-t border-b border-white/5">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="grid grid-cols-1 lg:grid-cols-2 gap-12 items-center">
                <div class="reveal">
                    <span class="text-xs font-mono uppercase tracking-widest text-purple-400">Interactive Pipeline</span>
                    <h2 class="font-display text-3xl sm:text-4xl font-bold text-white mt-2 mb-6">Switch Compute Modes in Real Time</h2>
                    <p class="text-slate-400 mb-8 leading-relaxed">
                        Toggle between rendering pipelines below to inspect how Aetheris balances throughput, visual fidelity, and power efficiency across devices.
                    </p>

                    <!-- Interactive Tab Buttons -->
                    <div class="flex flex-wrap gap-3 mb-8">
                        <button onclick="switchMode('hyper')" id="tab-hyper" class="mode-btn px-5 py-2.5 rounded-xl text-sm font-semibold bg-cyan-400 text-slate-950 transition-all cursor-pointer">
                            Hyper-Render
                        </button>
                        <button onclick="switchMode('neural')" id="tab-neural" class="mode-btn px-5 py-2.5 rounded-xl text-sm font-semibold bg-white/5 text-slate-300 hover:bg-white/10 border border-white/10 transition-all cursor-pointer">
                            Neural Sync
                        </button>
                        <button onclick="switchMode('eco')" id="tab-eco" class="mode-btn px-5 py-2.5 rounded-xl text-sm font-semibold bg-white/5 text-slate-300 hover:bg-white/10 border border-white/10 transition-all cursor-pointer">
                            Stealth Low-Power
                        </button>
                    </div>

                    <!-- Dynamic Mode Description Box -->
                    <div id="mode-display" class="glass-card rounded-2xl p-6 border-l-4 border-l-cyan-400">
                        <h4 id="mode-title" class="font-display text-lg font-bold text-white mb-2">Hyper-Render Pipeline Active</h4>
                        <p id="mode-desc" class="text-sm text-slate-300 leading-relaxed">
                            Unlocks full GPU compute shaders, volumetric particle physics, and 120Hz frame pacing with zero main-thread blocking.
                        </p>
                    </div>
                </div>

                <!-- Interactive Code/Telemetry Visualizer -->
                <div class="reveal">
                    <div class="glass-card rounded-3xl p-6 sm:p-8 font-mono text-xs sm:text-sm">
                        <div class="flex items-center justify-between pb-4 mb-4 border-b border-white/10">
                            <div class="flex space-x-2">
                                <span class="w-3 h-3 rounded-full bg-rose-500"></span>
                                <span class="w-3 h-3 rounded-full bg-amber-400"></span>
                                <span class="w-3 h-3 rounded-full bg-emerald-400"></span>
                            </div>
                            <span class="text-slate-500">aetheris.config.ts</span>
                        </div>
                        <pre id="code-preview" class="text-cyan-300 overflow-x-auto leading-relaxed"><code>export const engine = createSpatialCore({
  mode: "HYPER_RENDER",
  targetFPS: 120,
  particleDensity: 1.0,
  shaderPrecision: "highp",
  edgeSync: true
});

// Status: Ready in 0.42ms</code></pre>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Interactive Stats Counter Section -->
    <section id="metrics" class="relative py-24 sm:py-32">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="glass-card rounded-3xl p-8 sm:p-14 reveal">
                <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-8 text-center">
                    <div class="p-4">
                        <div class="font-display text-4xl sm:text-5xl font-bold text-white mb-2">
                            <span class="counter" data-target="99.99">0</span><span class="text-cyan-400">%</span>
                        </div>
                        <p class="text-sm text-slate-400 uppercase tracking-wider font-medium">Mesh Uptime SLA</p>
                    </div>

                    <div class="p-4">
                        <div class="font-display text-4xl sm:text-5xl font-bold text-white mb-2">
                            <span class="counter" data-target="310">0</span><span class="text-purple-400">+</span>
                        </div>
                        <p class="text-sm text-slate-400 uppercase tracking-wider font-medium">Global Edge Nodes</p>
                    </div>

                    <div class="p-4">
                        <div class="font-display text-4xl sm:text-5xl font-bold text-white mb-2">
                            <span class="counter" data-target="14">0</span><span class="text-pink-400">M</span>
                        </div>
                        <p class="text-sm text-slate-400 uppercase tracking-wider font-medium">Frames Rendered / Sec</p>
                    </div>

                    <div class="p-4">
                        <div class="font-display text-4xl sm:text-5xl font-bold text-white mb-2">
                            <span class="counter" data-target="0.4">0</span><span class="text-emerald-400">ms</span>
                        </div>
                        <p class="text-sm text-slate-400 uppercase tracking-wider font-medium">Median Sync Latency</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Stylish Footer -->
    <footer class="border-t border-white/10 bg-obsidian pt-16 pb-12">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
            <div class="flex flex-col md:flex-row items-center justify-between gap-8 pb-12 border-b border-white/5">
                <div class="flex items-center space-x-3">
                    <div class="w-9 h-9 rounded-xl bg-gradient-to-tr from-cyan-400 to-purple-600 flex items-center justify-center">
                        <svg class="w-5 h-5 text-slate-950" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" d="M12 2L2 7l10 5 10-5-10-5zM2 17l10 5 10-5M2 12l10 5 10-5"></path>
                        </svg>
                    </div>
                    <span class="font-display font-bold text-lg tracking-tight text-white">AETHERIS</span>
                </div>

                <div class="flex flex-wrap justify-center gap-6 text-sm text-slate-400">
                    <a href="#features" class="hover:text-cyan-400 transition-colors">Capabilities</a>
                    <a href="#architecture" class="hover:text-cyan-400 transition-colors">Architecture</a>
                    <a href="#metrics" class="hover:text-cyan-400 transition-colors">Telemetry</a>
                    <button onclick="openModal()" class="hover:text-cyan-400 transition-colors">Sandbox Access</button>
                </div>
            </div>

            <div class="mt-8 flex flex-col sm:flex-row items-center justify-between text-xs text-slate-500 gap-4">
                <p>&copy; 2026 Aetheris Spatial Systems. All rights reserved.</p>
                <p>Crafted with precision dark-mode engineering.</p>
            </div>
        </div>
    </footer>

    <!-- Custom Interactive Modal (Replaces alert() for clean UX) -->
    <div id="access-modal" class="fixed inset-0 z-50 hidden items-center justify-center p-4 bg-black/75 backdrop-blur-md">
        <div class="glass-card rounded-3xl max-w-md w-full p-8 relative border border-cyan-400/30 shadow-2xl">
            <button onclick="closeModal()" aria-label="Close Modal" class="absolute top-5 right-5 text-slate-400 hover:text-white p-2 rounded-xl hover:bg-white/10 transition">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                </svg>
            </button>
            <div class="w-12 h-12 rounded-2xl bg-cyan-400/15 border border-cyan-400/30 flex items-center justify-center text-cyan-400 mb-5">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M5 3v4M3 5h4M6 17v4m-2-2h4m5-16l2.286 6.857L21 12l-5.714 2.143L13 21l-2.286-6.857L5 12l5.714-2.143L13 3z"></path>
                </svg>
            </div>
            <h3 class="font-display text-2xl font-bold text-white mb-2">Initialize Sandbox</h3>
            <p class="text-sm text-slate-400 mb-6">Enter your developer email to provision an instant API key and WebGPU spatial workspace.</p>
            <form onsubmit="handleSandboxSubmit(event)" class="space-y-4">
                <input type="email" id="dev-email" required placeholder="you@domain.dev" class="w-full px-4 py-3 rounded-xl bg-white/5 border border-white/15 text-white placeholder-slate-500 focus:outline-none focus:border-cyan-400 transition">
                <button type="submit" class="btn-glow w-full py-3.5 rounded-xl font-semibold text-slate-950 cursor-pointer">
                    Generate Workspace Key
                </button>
            </form>
            <div id="modal-feedback" class="hidden mt-4 p-3 rounded-xl bg-emerald-500/15 border border-emerald-500/30 text-emerald-300 text-xs text-center">
                Workspace provisioned! Key <span class="font-mono font-bold">AETH-9942-X8</span> copied to session.
            </div>
        </div>
    </div>

    <!-- Vanilla JavaScript for Canvas Particles, 3D Tilt, Scroll Reveal & Counters -->
    <script>
        // 1. Mobile Menu Toggle
        const mobileMenuBtn = document.getElementById('mobile-menu-btn');
        const mobileMenu = document.getElementById('mobile-menu');
        mobileMenuBtn.addEventListener('click', () => {
            mobileMenu.classList.toggle('hidden');
        });

        // Close mobile menu when clicking a link
        mobileMenu.querySelectorAll('a').forEach(link => {
            link.addEventListener('click', () => mobileMenu.classList.add('hidden'));
        });

        // 2. Animated Typewriter Headline Cycling
        const phrases = [
            "Spatial Intelligence",
            "Neural Interfaces",
            "Volumetric WebGPU",
            "Autonomous Meshes"
        ];
        let phraseIndex = 0;
        let charIndex = phrases[0].length;
        let isDeleting = false;
        const typewriterEl = document.getElementById('typewriter-text');

        function typeLoop() {
            const currentPhrase = phrases[phraseIndex];
            if (isDeleting) {
                charIndex--;
            } else {
                charIndex++;
            }

            typewriterEl.textContent = currentPhrase.substring(0, charIndex);

            let speed = isDeleting ? 45 : 95;

            if (!isDeleting && charIndex === currentPhrase.length) {
                speed = 2200; // Pause at full word
                isDeleting = true;
            } else if (isDeleting && charIndex === 0) {
                isDeleting = false;
                phraseIndex = (phraseIndex + 1) % phrases.length;
                speed = 400;
            }

            setTimeout(typeLoop, speed);
        }
        setTimeout(typeLoop, 2000);

        // 3. Interactive Particle Constellation Canvas
        const canvas = document.getElementById('hero-canvas');
        const ctx = canvas.getContext('2d');
        let particles = [];
        let mouse = { x: null, y: null, radius: 150 };

        function resizeCanvas() {
            canvas.width = canvas.offsetWidth;
            canvas.height = canvas.offsetHeight;
            initParticles();
        }

        window.addEventListener('resize', resizeCanvas);
        canvas.addEventListener('mousemove', (e) => {
            const rect = canvas.getBoundingClientRect();
            mouse.x = e.clientX - rect.left;
            mouse.y = e.clientY - rect.top;
        });
        canvas.addEventListener('mouseleave', () => {
            mouse.x = null;
            mouse.y = null;
        });

        // Touch support for canvas interaction
        canvas.addEventListener('touchmove', (e) => {
            if (e.touches.length > 0) {
                const rect = canvas.getBoundingClientRect();
                mouse.x = e.touches[0].clientX - rect.left;
                mouse.y = e.touches[0].clientY - rect.top;
            }
        }, { passive: true });

        class Particle {
            constructor() {
                this.x = Math.random() * canvas.width;
                this.y = Math.random() * canvas.height;
                this.vx = (Math.random() - 0.5) * 0.65;
                this.vy = (Math.random() - 0.5) * 0.65;
                this.size = Math.random() * 2 + 1;
                this.color = Math.random() > 0.5 ? 'rgba(0, 240, 255, 0.75)' : 'rgba(138, 43, 226, 0.75)';
            }

            update() {
                this.x += this.vx;
                this.y += this.vy;

                if (this.x < 0 || this.x > canvas.width) this.vx *= -1;
                if (this.y < 0 || this.y > canvas.height) this.vy *= -1;

                // Subtle repulsion from cursor
                if (mouse.x !== null && mouse.y !== null) {
                    const dx = this.x - mouse.x;
                    const dy = this.y - mouse.y;
                    const dist = Math.sqrt(dx * dx + dy * dy);
                    if (dist < mouse.radius) {
                        const force = (mouse.radius - dist) / mouse.radius;
                        this.x += (dx / dist) * force * 2.2;
                        this.y += (dy / dist) * force * 2.2;
                    }
                }
            }

            draw() {
                ctx.beginPath();
                ctx.arc(this.x, this.y, this.size, 0, Math.PI * 2);
                ctx.fillStyle = this.color;
                ctx.fill();
            }
        }

        function initParticles() {
            particles = [];
            const count = Math.min(Math.floor((canvas.width * canvas.height) / 11000), 110);
            for (let i = 0; i < count; i++) {
                particles.push(new Particle());
            }
        }

        function animateCanvas() {
            ctx.clearRect(0, 0, canvas.width, canvas.height);

            for (let i = 0; i < particles.length; i++) {
                particles[i].update();
                particles[i].draw();

                for (let j = i + 1; j < particles.length; j++) {
                    const dx = particles[i].x - particles[j].x;
                    const dy = particles[i].y - particles[j].y;
                    const dist = Math.sqrt(dx * dx + dy * dy);

                    if (dist < 130) {
                        ctx.beginPath();
                        ctx.strokeStyle = `rgba(0, 240, 255, ${0.18 * (1 - dist / 130)})`;
                        ctx.lineWidth = 0.8;
                        ctx.moveTo(particles[i].x, particles[i].y);
                        ctx.lineTo(particles[j].x, particles[j].y);
                        ctx.stroke();
                    }
                }
            }
            requestAnimationFrame(animateCanvas);
        }

        // 4. 3D Hover Tilt & Spotlight Glow for Glass Cards
        document.querySelectorAll('.tilt-card').forEach(card => {
            card.addEventListener('mousemove', (e) => {
                const rect = card.getBoundingClientRect();
                const x = e.clientX - rect.left;
                const y = e.clientY - rect.top;

                // Update radial glow position
                card.style.setProperty('--mouse-x', `${x}px`);
                card.style.setProperty('--mouse-y', `${y}px`);

                // Calculate subtle 3D rotation
                const centerX = rect.width / 2;
                const centerY = rect.height / 2;
                const rotateX = ((y - centerY) / centerY) * -6;
                const rotateY = ((x - centerX) / centerX) * 6;

                card.style.transform = `perspective(1000px) rotateX(${rotateX}deg) rotateY(${rotateY}deg) scale3d(1.01, 1.01, 1.01)`;
            });

            card.addEventListener('mouseleave', () => {
                card.style.transform = `perspective(1000px) rotateX(0deg) rotateY(0deg) scale3d(1, 1, 1)`;
            });
        });

        // 5. Scroll Reveal Intersection Observer
        const revealObserver = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('active');
                }
            });
        }, { threshold: 0.12 });

        document.querySelectorAll('.reveal').forEach(el => revealObserver.observe(el));

        // 6. Animated Stats Counters
        let countersStarted = false;
        const counterObserver = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting && !countersStarted) {
                    countersStarted = true;
                    document.querySelectorAll('.counter').forEach(counter => {
                        const target = parseFloat(counter.getAttribute('data-target'));
                        const isDecimal = target % 1 !== 0;
                        const duration = 1800;
                        const startTime = performance.now();

                        function updateCounter(currentTime) {
                            const elapsed = currentTime - startTime;
                            const progress = Math.min(elapsed / duration, 1);
                            // Ease-out cubic
                            const ease = 1 - Math.pow(1 - progress, 3);
                            const currentVal = target * ease;

                            counter.textContent = isDecimal ? currentVal.toFixed(2) : Math.floor(currentVal);

                            if (progress < 1) {
                                requestAnimationFrame(updateCounter);
                            } else {
                                counter.textContent = target;
                            }
                        }
                        requestAnimationFrame(updateCounter);
                    });
                }
            });
        }, { threshold: 0.3 });

        const metricsSection = document.getElementById('metrics');
        if (metricsSection) counterObserver.observe(metricsSection);

        // 7. Interactive Architecture Mode Switcher
        const modeData = {
            hyper: {
                title: "Hyper-Render Pipeline Active",
                desc: "Unlocks full GPU compute shaders, volumetric particle physics, and 120Hz frame pacing with zero main-thread blocking.",
                borderColor: "border-l-cyan-400",
                code: `export const engine = createSpatialCore({
  mode: "HYPER_RENDER",
  targetFPS: 120,
  particleDensity: 1.0,
  shaderPrecision: "highp",
  edgeSync: true
});

// Status: Ready in 0.42ms`
            },
            neural: {
                title: "Neural Sync Engine Active",
                desc: "Prioritizes predictive state interpolation and WebGPU tensor inference for multi-user collaborative spatial environments.",
                borderColor: "border-l-purple-500",
                code: `export const engine = createSpatialCore({
  mode: "NEURAL_SYNC",
  tensorCores: "AUTO",
  crdtReplication: "STREAMING",
  latencyCompensation: true
});

// Status: 310 Edge Nodes Locked`
            },
            eco: {
                title: "Stealth Low-Power Mode Active",
                desc: "Dynamically scales canvas resolution and throttles background physics to extend mobile battery life by up to 48%.",
                borderColor: "border-l-emerald-400",
                code: `export const engine = createSpatialCore({
  mode: "STEALTH_ECO",
  targetFPS: 60,
  particleDensity: 0.35,
  adaptiveThermalGuard: true
});

// Status: Power Draw -48%`
            }
        };

        function switchMode(modeKey) {
            const data = modeData[modeKey];
            document.getElementById('mode-title').textContent = data.title;
            document.getElementById('mode-desc').textContent = data.desc;
            document.getElementById('code-preview').innerHTML = `<code>${data.code}</code>`;

            const displayBox = document.getElementById('mode-display');
            displayBox.className = `glass-card rounded-2xl p-6 border-l-4 ${data.borderColor}`;

            document.querySelectorAll('.mode-btn').forEach(btn => {
                btn.className = "mode-btn px-5 py-2.5 rounded-xl text-sm font-semibold bg-white/5 text-slate-300 hover:bg-white/10 border border-white/10 transition-all cursor-pointer";
            });
            const activeBtn = document.getElementById(`tab-${modeKey}`);
            activeBtn.className = "mode-btn px-5 py-2.5 rounded-xl text-sm font-semibold bg-cyan-400 text-slate-950 transition-all cursor-pointer";
        }

        // 8. Modal Controls
        const modal = document.getElementById('access-modal');
        function openModal() {
            modal.classList.remove('hidden');
            modal.classList.add('flex');
        }
        function closeModal() {
            modal.classList.add('hidden');
            modal.classList.remove('flex');
            document.getElementById('modal-feedback').classList.add('hidden');
        }
        function handleSandboxSubmit(e) {
            e.preventDefault();
            document.getElementById('modal-feedback').classList.remove('hidden');
            document.getElementById('dev-email').value = '';
        }

        // Start animations on window load
        window.onload = function () {
            resizeCanvas();
            animateCanvas();
        };
    </script>
</body>
</html>
