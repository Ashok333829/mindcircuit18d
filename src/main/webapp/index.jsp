<!DOCTYPE html>
<html lang="en" class="scroll-smooth">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>TESLA // MONOCHROME EDITION</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=JetBrains+Mono:wght@400;500;700&display=swap" rel="stylesheet" />
  <script>
    tailwind.config = {
      theme: {
        extend: {
          fontFamily: {
            sans: ['Inter', 'sans-serif'],
            mono: ['JetBrains Mono', 'monospace'],
          },
          colors: {
            mono: {
              black: '#000000',
              obsidian: '#0A0A0A',
              charcoal: '#141414',
              graphite: '#1F1F1F',
              slate: '#333333',
              silver: '#8E8E8E',
              mist: '#D4D4D4',
              offwhite: '#F5F5F5',
              white: '#FFFFFF',
            }
          }
        }
      }
    }
  </script>
  <style>
    /* Strict Monochrome & Custom Scrollbar */
    * {
      box-sizing: border-box;
    }
    body {
      background-color: #000000;
      color: #FFFFFF;
      font-family: 'Inter', sans-serif;
      overflow-x: hidden;
    }

    /* Enforce strict crisp monochrome contrast on all photography */
    .mono-photo {
      filter: grayscale(100%) contrast(120%) brightness(92%);
      transition: filter 0.7s cubic-bezier(0.16, 1, 0.3, 1), transform 0.9s cubic-bezier(0.16, 1, 0.3, 1);
    }
    .group:hover .mono-photo,
    .mono-photo-hover:hover {
      filter: grayscale(100%) contrast(130%) brightness(102%);
      transform: scale(1.04);
    }

    /* Subtle Hero Zoom Animation */
    @keyframes heroSlowZoom {
      0% { transform: scale(1.02); }
      50% { transform: scale(1.08); }
      100% { transform: scale(1.02); }
    }
    .animate-hero-zoom {
      animation: heroSlowZoom 24s ease-in-out infinite;
    }

    /* Infinite Marquee Banner */
    @keyframes marqueeScroll {
      0% { transform: translateX(0%); }
      100% { transform: translateX(-50%); }
    }
    .animate-marquee {
      display: flex;
      width: max-content;
      animation: marqueeScroll 32s linear infinite;
    }
    .animate-marquee:hover {
      animation-play-state: paused;
    }

    /* Scroll Reveal Animations */
    .reveal {
      opacity: 0;
      transform: translateY(28px);
      transition: opacity 0.8s cubic-bezier(0.16, 1, 0.3, 1), transform 0.8s cubic-bezier(0.16, 1, 0.3, 1);
    }
    .reveal.visible {
      opacity: 1;
      transform: translateY(0);
    }

    /* Custom Scrollbar */
    ::-webkit-scrollbar {
      width: 6px;
      height: 6px;
    }
    ::-webkit-scrollbar-track {
      background: #000000;
    }
    ::-webkit-scrollbar-thumb {
      background: #333333;
      border-radius: 9999px;
    }
    ::-webkit-scrollbar-thumb:hover {
      background: #FFFFFF;
    }

    /* Hide scrollbar for horizontal pill strip */
    .no-scrollbar::-webkit-scrollbar {
      display: none;
    }
    .no-scrollbar {
      -ms-overflow-style: none;
      scrollbar-width: none;
    }

    /* Glassmorphism Monochrome Panels */
    .glass-dark {
      background: rgba(10, 10, 10, 0.78);
      backdrop-filter: blur(18px);
      -webkit-backdrop-filter: blur(18px);
      border: 1px solid rgba(255, 255, 255, 0.12);
    }
    .glass-light {
      background: rgba(255, 255, 255, 0.94);
      backdrop-filter: blur(18px);
      -webkit-backdrop-filter: blur(18px);
      border: 1px solid rgba(0, 0, 0, 0.12);
    }
  </style>
</head>
<body class="bg-black text-white antialiased selection:bg-white selection:text-black">

  <!-- ==================== STICKY MONOCHROME NAVBAR ==================== -->
  <header id="navbar" class="fixed top-0 left-0 right-0 z-40 transition-all duration-300 bg-black/80 backdrop-blur-xl border-b border-white/10">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 h-16 sm:h-20 flex items-center justify-between">
      <!-- Tesla Wordmark SVG -->
      <a href="#hero" class="flex items-center gap-3 group focus:outline-none" aria-label="Tesla Home">
        <svg class="h-4 sm:h-5 w-auto text-white transition-transform duration-300 group-hover:scale-105" viewBox="0 0 342 35" fill="currentColor">
          <path d="M0 .1a9.7 9.7 0 0 0 7 7h11l.5.1v27.6h6.8V7.3L26 7h11a9.8 9.8 0 0 0 7-7H0zm238.6 0h-6.8v34.8H263a9.7 9.7 0 0 0 6-6.8h-30.3V0zm-52.3 6.8c3.6-1 6.6-3.8 7.4-6.9l-38.1.1v20.6h31.1v7.2h-24.4a13.6 13.6 0 0 0-8.7 7h39.9v-21h-31.2v-7h24zm116.2 28h6.7v-14h24.6v14h6.7v-21h-38zM85.3 7h26a9.6 9.6 0 0 0 7.1-7H78.3a9.6 9.6 0 0 0 7 7zm0 13.8h26a9.6 9.6 0 0 0 7.1-7H78.3a9.6 9.6 0 0 0 7 7zm0 14.1h26a9.6 9.6 0 0 0 7.1-7H78.3a9.6 9.6 0 0 0 7 7zM308.5 7h26a9.6 9.6 0 0 0 7-7h-40a9.6 9.6 0 0 0 7 7z"/>
        </svg>
        <span class="hidden md:inline-block text-[10px] font-mono uppercase tracking-[0.25em] text-neutral-400 border-l border-white/20 pl-3">
          Monochrome Studio
        </span>
      </a>

      <!-- Desktop Navigation -->
      <nav class="hidden lg:flex items-center gap-8 text-xs font-semibold uppercase tracking-[0.18em] text-neutral-300">
        <a href="#hero" class="hover:text-white transition-colors py-1">Showcase</a>
        <a href="#fleet" class="hover:text-white transition-colors py-1">All Vehicles</a>
        <a href="#gallery" class="hover:text-white transition-colors py-1">Visual Gallery</a>
        <a href="#accessories" class="hover:text-white transition-colors py-1">Charging & Gear</a>
      </nav>

      <!-- Right Action Controls -->
      <div class="flex items-center gap-2 sm:gap-3">
        <button onclick="openConfigurator('model-s')" class="hidden sm:inline-flex items-center gap-2 px-4 py-2 rounded-full text-xs font-semibold uppercase tracking-wider border border-white/25 hover:bg-white hover:text-black transition-all duration-300">
          <span>Studio Build</span>
        </button>

        <!-- Cart Button with Live Badge -->
        <button onclick="toggleCart(true)" class="relative inline-flex items-center gap-2 px-3.5 sm:px-4 py-2 rounded-full bg-white text-black text-xs font-bold uppercase tracking-wider hover:bg-neutral-200 transition-all duration-300 shadow-lg" aria-label="Open Shopping Cart">
          <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z" />
          </svg>
          <span class="hidden sm:inline">Cart</span>
          <span id="cart-badge" class="inline-flex items-center justify-center min-w-[20px] h-5 px-1.5 rounded-full bg-black text-white font-mono text-[11px] font-bold">
            0
          </span>
        </button>

        <!-- Mobile Menu Toggle -->
        <button id="mobile-menu-btn" onclick="toggleMobileMenu()" class="lg:hidden p-2.5 rounded-full border border-white/20 text-white hover:bg-white hover:text-black transition-colors" aria-label="Toggle Menu">
          <svg id="menu-icon-open" class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" d="M4 6h16M4 12h16M4 18h16" />
          </svg>
          <svg id="menu-icon-close" class="w-5 h-5 hidden" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12" />
          </svg>
        </button>
      </div>
    </div>

    <!-- Collapsible Mobile Menu -->
    <div id="mobile-menu" class="hidden lg:hidden bg-black/95 border-b border-white/15 px-6 py-6 space-y-4">
      <a href="#hero" onclick="toggleMobileMenu()" class="block text-sm font-semibold uppercase tracking-[0.2em] text-neutral-300 hover:text-white py-2 border-b border-white/10">Showcase</a>
      <a href="#fleet" onclick="toggleMobileMenu()" class="block text-sm font-semibold uppercase tracking-[0.2em] text-neutral-300 hover:text-white py-2 border-b border-white/10">All Vehicles</a>
      <a href="#gallery" onclick="toggleMobileMenu()" class="block text-sm font-semibold uppercase tracking-[0.2em] text-neutral-300 hover:text-white py-2 border-b border-white/10">Visual Gallery</a>
      <a href="#accessories" onclick="toggleMobileMenu()" class="block text-sm font-semibold uppercase tracking-[0.2em] text-neutral-300 hover:text-white py-2 border-b border-white/10">Charging & Gear</a>
      <button onclick="toggleMobileMenu(); openConfigurator('model-s')" class="w-full py-3 rounded-full bg-white text-black text-xs font-bold uppercase tracking-widest mt-2">
        Launch Custom Configurator
      </button>
    </div>
  </header>

  <!-- ==================== DYNAMIC HERO BANNER ==================== -->
  <section id="hero" class="relative min-h-screen flex flex-col justify-between pt-20 overflow-hidden bg-black">
    <!-- Background Visual Layer with Monochrome Filter & Fallback SVG -->
    <div class="absolute inset-0 z-0 overflow-hidden">
      <img
        id="hero-bg-image"
        src="https://images.unsplash.com/photo-1617788138017-80ad40651399?auto=format&fit=crop&w=2000&q=85"
        alt="Tesla Showcase Vehicle"
        class="w-full h-full object-cover object-center mono-photo animate-hero-zoom opacity-70"
        onerror="this.style.display='none'; document.getElementById('hero-fallback-svg').classList.remove('hidden');"
      />
      <!-- Architectural SVG Fallback if offline/blocked -->
      <div id="hero-fallback-svg" class="hidden w-full h-full flex items-center justify-center bg-neutral-950">
        <svg class="w-4/5 max-w-4xl text-white/20" viewBox="0 0 800 300" fill="none" stroke="currentColor" stroke-width="2">
          <path d="M60 210 C110 140, 240 95, 410 95 C560 95, 670 135, 745 195 L760 220 L45 220 Z" />
          <circle cx="195" cy="220" r="46" fill="#000" stroke="currentColor" stroke-width="4" />
          <circle cx="615" cy="220" r="46" fill="#000" stroke="currentColor" stroke-width="4" />
        </svg>
      </div>
      <!-- High-Contrast Vignette Overlays -->
      <div class="absolute inset-0 bg-gradient-to-b from-black/75 via-black/30 to-black"></div>
      <div class="absolute inset-0 bg-gradient-to-r from-black/85 via-transparent to-black/70"></div>
    </div>

    <!-- Top Model Switcher Pill Bar -->
    <div class="relative z-10 max-w-7xl w-full mx-auto px-4 sm:px-6 lg:px-8 pt-6">
      <div class="flex items-center justify-between flex-wrap gap-3">
        <div class="inline-flex items-center gap-2 px-3 py-1.5 rounded-full glass-dark text-[11px] font-mono uppercase tracking-widest text-neutral-300">
          <span class="w-2 h-2 rounded-full bg-white animate-pulse"></span>
          <span>2026 Monochrome Fleet // Live Telemetry</span>
        </div>

        <!-- Interactive Hero Vehicle Switcher -->
        <div id="hero-switcher" class="flex items-center gap-1.5 overflow-x-auto no-scrollbar max-w-full p-1.5 rounded-full glass-dark">
          <!-- Populated dynamically via JS -->
        </div>
      </div>
    </div>

    <!-- Main Hero Content & Animated Telemetry -->
    <div class="relative z-10 max-w-7xl w-full mx-auto px-4 sm:px-6 lg:px-8 my-auto py-12">
      <div class="max-w-3xl">
        <p id="hero-eyebrow" class="font-mono text-xs sm:text-sm uppercase tracking-[0.3em] text-neutral-400 mb-3 transition-all duration-500">
          TRI-MOTOR ALL-WHEEL DRIVE
        </p>
        <h1 id="hero-title" class="text-5xl sm:text-7xl lg:text-8xl font-black tracking-tight uppercase leading-[0.95] mb-5 transition-all duration-500">
          Model S Plaid
        </h1>
        <p id="hero-subtitle" class="text-base sm:text-lg text-neutral-300 font-light max-w-xl leading-relaxed mb-8">
          Beyond Ludicrous. Engineered for pure electric velocity with carbon-sleeved rotors, torque vectoring, and minimalist monochrome precision.
        </p>

        <!-- Primary & Secondary Hero CTAs -->
        <div class="flex flex-wrap items-center gap-4">
          <button id="hero-order-btn" onclick="openConfigurator('model-s')" class="px-8 py-4 rounded-full bg-white text-black text-xs sm:text-sm font-bold uppercase tracking-[0.18em] hover:bg-neutral-200 hover:scale-[1.02] active:scale-[0.99] transition-all duration-300 shadow-2xl">
            Configure & Order
          </button>
          <button id="hero-quick-cart-btn" onclick="quickAddHeroToCart()" class="px-8 py-4 rounded-full glass-dark text-white text-xs sm:text-sm font-bold uppercase tracking-[0.18em] hover:bg-white hover:text-black transition-all duration-300">
            Reserve Now — $250 Deposit
          </button>
        </div>
      </div>
    </div>

    <!-- Bottom Animated Telemetry Bar -->
    <div class="relative z-10 border-t border-white/15 bg-black/80 backdrop-blur-md">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6 grid grid-cols-2 md:grid-cols-4 gap-6">
        <div class="border-l border-white/20 pl-4">
          <div class="text-2xl sm:text-4xl font-black font-mono tracking-tight text-white">
            <span id="stat-accel">1.99</span><span class="text-base sm:text-lg font-normal text-neutral-400 ml-1">s</span>
          </div>
          <div class="text-[11px] uppercase tracking-[0.2em] text-neutral-400 mt-1">0-60 mph*</div>
        </div>
        <div class="border-l border-white/20 pl-4">
          <div class="text-2xl sm:text-4xl font-black font-mono tracking-tight text-white">
            <span id="stat-range">359</span><span class="text-base sm:text-lg font-normal text-neutral-400 ml-1">mi</span>
          </div>
          <div class="text-[11px] uppercase tracking-[0.2em] text-neutral-400 mt-1">Range (EPA est.)</div>
        </div>
        <div class="border-l border-white/20 pl-4">
          <div class="text-2xl sm:text-4xl font-black font-mono tracking-tight text-white">
            <span id="stat-speed">200</span><span class="text-base sm:text-lg font-normal text-neutral-400 ml-1">mph</span>
          </div>
          <div class="text-[11px] uppercase tracking-[0.2em] text-neutral-400 mt-1">Top Speed</div>
        </div>
        <div class="border-l border-white/20 pl-4">
          <div class="text-2xl sm:text-4xl font-black font-mono tracking-tight text-white">
            <span id="stat-power">1,020</span><span class="text-base sm:text-lg font-normal text-neutral-400 ml-1">hp</span>
          </div>
          <div class="text-[11px] uppercase tracking-[0.2em] text-neutral-400 mt-1">Peak Power</div>
        </div>
      </div>
    </div>
  </section>

  <!-- ==================== INFINITE PROMOTIONAL MARQUEE BANNER ==================== -->
  <div class="bg-white text-black py-3.5 border-y border-black overflow-hidden select-none">
    <div class="animate-marquee flex items-center gap-12 text-xs font-extrabold uppercase tracking-[0.25em]">
      <span>0% APR FINANCING AVAILABLE ON SELECT INVENTORY</span>
      <span>•</span>
      <span>GLOBAL SUPERCHARGER NETWORK — 80,000+ STALLS WORLDWIDE</span>
      <span>•</span>
      <span>FULL SELF-DRIVING (SUPERVISED) HARDWARE 4 INCLUDED</span>
      <span>•</span>
      <span>COMPLIMENTARY MONOCHROME STUDIO CONSULTATION</span>
      <span>•</span>
      <span>0% APR FINANCING AVAILABLE ON SELECT INVENTORY</span>
      <span>•</span>
      <span>GLOBAL SUPERCHARGER NETWORK — 80,000+ STALLS WORLDWIDE</span>
      <span>•</span>
      <span>FULL SELF-DRIVING (SUPERVISED) HARDWARE 4 INCLUDED</span>
      <span>•</span>
      <span>COMPLIMENTARY MONOCHROME STUDIO CONSULTATION</span>
      <span>•</span>
    </div>
  </div>

  <!-- ==================== FULL TESLA FLEET SHOWCASE ==================== -->
  <section id="fleet" class="py-20 sm:py-28 bg-neutral-950 border-b border-white/10">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <!-- Section Header & Category Filter -->
      <div class="flex flex-col md:flex-row md:items-end justify-between gap-6 mb-14 reveal">
        <div>
          <p class="font-mono text-xs uppercase tracking-[0.28em] text-neutral-400 mb-2">01 // Complete Lineup</p>
          <h2 class="text-3xl sm:text-5xl font-black uppercase tracking-tight">The Monochrome Fleet</h2>
        </div>

        <!-- Fleet Category Filter Buttons -->
        <div class="flex flex-wrap gap-2" id="fleet-filters">
          <button onclick="filterFleet('all')" data-filter="all" class="fleet-filter-btn px-4 py-2 rounded-full text-xs font-bold uppercase tracking-wider bg-white text-black transition-all">
            All Models (7)
          </button>
          <button onclick="filterFleet('sedan')" data-filter="sedan" class="fleet-filter-btn px-4 py-2 rounded-full text-xs font-bold uppercase tracking-wider border border-white/20 text-neutral-300 hover:border-white transition-all">
            Sedans
          </button>
          <button onclick="filterFleet('suv')" data-filter="suv" class="fleet-filter-btn px-4 py-2 rounded-full text-xs font-bold uppercase tracking-wider border border-white/20 text-neutral-300 hover:border-white transition-all">
            SUVs
          </button>
          <button onclick="filterFleet('performance')" data-filter="performance" class="fleet-filter-btn px-4 py-2 rounded-full text-xs font-bold uppercase tracking-wider border border-white/20 text-neutral-300 hover:border-white transition-all">
            Cyber & Roadster
          </button>
          <button onclick="filterFleet('commercial')" data-filter="commercial" class="fleet-filter-btn px-4 py-2 rounded-full text-xs font-bold uppercase tracking-wider border border-white/20 text-neutral-300 hover:border-white transition-all">
            Commercial
          </button>
        </div>
      </div>

      <!-- Fleet Grid -->
      <div id="fleet-grid" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
        <!-- Populated dynamically via JS -->
      </div>
    </div>
  </section>

  <!-- ==================== INTERACTIVE PROMO SPLIT BANNER ==================== -->
  <section class="py-20 bg-white text-black border-b border-black/15">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="grid grid-cols-1 lg:grid-cols-12 gap-10 items-center reveal">
        <div class="lg:col-span-7 overflow-hidden rounded-3xl border border-black/15 bg-black shadow-2xl group">
          <img
            src="https://images.unsplash.com/photo-1560958089-b8a1929cea89?auto=format&fit=crop&w=1600&q=85"
            alt="Tesla Cockpit & Autopilot Vision"
            class="w-full h-[340px] sm:h-[440px] object-cover mono-photo"
            onerror="this.src='https://placehold.co/1200x700/111111/FFFFFF?text=TESLA+AUTOPILOT+VISION'"
          />
        </div>
        <div class="lg:col-span-5 space-y-6">
          <span class="inline-block px-3 py-1 rounded-full bg-black text-white font-mono text-[11px] uppercase tracking-widest">
            Full Self-Driving (Supervised)
          </span>
          <h3 class="text-3xl sm:text-4xl font-black uppercase tracking-tight leading-tight">
            Pure Vision. Zero Compromise.
          </h3>
          <p class="text-neutral-700 text-sm sm:text-base leading-relaxed">
            Every Tesla in our monochrome collection ships with 360-degree high-contrast surround cameras, custom neural silicon, and over-the-air architectural upgrades that improve your vehicle while you sleep.
          </p>
          <div class="grid grid-cols-2 gap-4 pt-2 border-t border-black/15">
            <div>
              <div class="text-2xl font-black font-mono">360°</div>
              <div class="text-xs uppercase tracking-wider text-neutral-600">Camera Visibility</div>
            </div>
            <div>
              <div class="text-2xl font-black font-mono">250m</div>
              <div class="text-xs uppercase tracking-wider text-neutral-600">Forward Optical Range</div>
            </div>
          </div>
          <div class="pt-2">
            <button onclick="openConfigurator('cybertruck')" class="px-7 py-3.5 rounded-full bg-black text-white text-xs font-bold uppercase tracking-[0.18em] hover:bg-neutral-800 transition-all">
              Build Cybertruck Edition
            </button>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- ==================== ALL TESLA IMAGES & VISUAL GALLERY ==================== -->
  <section id="gallery" class="py-20 sm:py-28 bg-black border-b border-white/10">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="flex flex-col md:flex-row md:items-end justify-between gap-6 mb-12 reveal">
        <div>
          <p class="font-mono text-xs uppercase tracking-[0.28em] text-neutral-400 mb-2">02 // High-Contrast Archive</p>
          <h2 class="text-3xl sm:text-5xl font-black uppercase tracking-tight">All Tesla Visuals</h2>
        </div>

        <!-- Gallery Filter Tabs -->
        <div class="flex flex-wrap gap-2" id="gallery-filters">
          <button onclick="filterGallery('all')" data-gfilter="all" class="gallery-filter-btn px-4 py-2 rounded-full text-xs font-bold uppercase tracking-wider bg-white text-black transition-all">
            All Visuals
          </button>
          <button onclick="filterGallery('exterior')" data-gfilter="exterior" class="gallery-filter-btn px-4 py-2 rounded-full text-xs font-bold uppercase tracking-wider border border-white/20 text-neutral-300 hover:border-white transition-all">
            Exterior
          </button>
          <button onclick="filterGallery('interior')" data-gfilter="interior" class="gallery-filter-btn px-4 py-2 rounded-full text-xs font-bold uppercase tracking-wider border border-white/20 text-neutral-300 hover:border-white transition-all">
            Cockpit & Interior
          </button>
          <button onclick="filterGallery('charging')" data-gfilter="charging" class="gallery-filter-btn px-4 py-2 rounded-full text-xs font-bold uppercase tracking-wider border border-white/20 text-neutral-300 hover:border-white transition-all">
            Supercharging & Track
          </button>
        </div>
      </div>

      <!-- Masonry / Bento Image Grid -->
      <div id="gallery-grid" class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
        <!-- Populated dynamically via JS -->
      </div>
    </div>
  </section>

  <!-- ==================== CHARGING & MONOCHROME ACCESSORIES ==================== -->
  <section id="accessories" class="py-20 sm:py-28 bg-neutral-950">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="flex flex-col md:flex-row md:items-end justify-between gap-6 mb-14 reveal">
        <div>
          <p class="font-mono text-xs uppercase tracking-[0.28em] text-neutral-400 mb-2">03 // Ecosystem & Gear</p>
          <h2 class="text-3xl sm:text-5xl font-black uppercase tracking-tight">Charging & Lifestyle</h2>
        </div>
        <p class="text-sm text-neutral-400 max-w-md">
          Direct-to-door monochrome hardware, home energy connectors, and limited-run lifestyle gear. Add directly to your cart.
        </p>
      </div>

      <div id="accessories-grid" class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
        <!-- Populated dynamically via JS -->
      </div>
    </div>
  </section>

  <!-- ==================== FOOTER ==================== -->
  <footer class="bg-black border-t border-white/15 py-14 text-neutral-400 text-xs">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex flex-col md:flex-row items-center justify-between gap-6">
      <div class="flex items-center gap-4">
        <span class="font-black text-white tracking-[0.3em] uppercase text-sm">TESLA</span>
        <span class="text-neutral-600">|</span>
        <span>Monochrome Showcase & Interactive Store © 2026</span>
      </div>
      <div class="flex flex-wrap justify-center gap-6 uppercase tracking-wider">
        <a href="#hero" class="hover:text-white transition-colors">Showcase</a>
        <a href="#fleet" class="hover:text-white transition-colors">Fleet</a>
        <a href="#gallery" class="hover:text-white transition-colors">Gallery</a>
        <a href="#accessories" class="hover:text-white transition-colors">Gear</a>
        <button onclick="toggleCart(true)" class="hover:text-white transition-colors uppercase">Your Cart</button>
      </div>
    </div>
  </footer>

  <!-- ==================== VEHICLE CONFIGURATOR MODAL ==================== -->
  <div id="configurator-modal" class="fixed inset-0 z-50 hidden items-center justify-center p-3 sm:p-6 bg-black/85 backdrop-blur-xl">
    <div class="relative w-full max-w-5xl max-h-[92vh] overflow-y-auto rounded-3xl bg-neutral-950 border border-white/20 shadow-2xl grid grid-cols-1 lg:grid-cols-12">
      <!-- Close Button -->
      <button onclick="closeConfigurator()" class="absolute top-4 right-4 z-20 w-10 h-10 rounded-full bg-black/80 border border-white/25 text-white flex items-center justify-center hover:bg-white hover:text-black transition-all" aria-label="Close Configurator">
        <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12" />
        </svg>
      </button>

      <!-- Left Preview Stage -->
      <div class="lg:col-span-7 bg-black p-6 sm:p-8 flex flex-col justify-between border-b lg:border-b-0 lg:border-r border-white/15">
        <div>
          <span class="inline-block px-3 py-1 rounded-full border border-white/20 font-mono text-[10px] uppercase tracking-widest text-neutral-300 mb-3">
            Monochrome Design Studio
          </span>
          <h3 id="cfg-title" class="text-3xl sm:text-4xl font-black uppercase tracking-tight">Model S</h3>
          <p id="cfg-subtitle" class="text-xs text-neutral-400 mt-1">Custom Monochrome Specification</p>
        </div>

        <!-- Preview Image with Dynamic Tint/Contrast -->
        <div class="my-6 relative rounded-2xl overflow-hidden border border-white/15 bg-neutral-900 aspect-video flex items-center justify-center">
          <img id="cfg-image" src="" alt="Configured Tesla" class="w-full h-full object-cover mono-photo transition-all duration-500" />
          <div id="cfg-paint-badge" class="absolute bottom-3 left-3 px-3 py-1 rounded-full bg-black/85 border border-white/20 text-[11px] font-mono uppercase tracking-wider">
            Solid Black Finish
          </div>
        </div>

        <!-- Live Configured Specs -->
        <div class="grid grid-cols-3 gap-3 bg-neutral-900/90 p-4 rounded-2xl border border-white/10 text-center">
          <div>
            <div id="cfg-range" class="text-xl sm:text-2xl font-black font-mono">359 mi</div>
            <div class="text-[10px] uppercase tracking-widest text-neutral-400">Est. Range</div>
          </div>
          <div class="border-x border-white/10">
            <div id="cfg-speed" class="text-xl sm:text-2xl font-black font-mono">200 mph</div>
            <div class="text-[10px] uppercase tracking-widest text-neutral-400">Top Speed</div>
          </div>
          <div>
            <div id="cfg-accel" class="text-xl sm:text-2xl font-black font-mono">1.99s</div>
            <div class="text-[10px] uppercase tracking-widest text-neutral-400">0-60 mph</div>
          </div>
        </div>
      </div>

      <!-- Right Configuration Controls -->
      <div class="lg:col-span-5 p-6 sm:p-8 flex flex-col justify-between space-y-6">
        <div class="space-y-6">
          <!-- Trim Selector -->
          <div>
            <label class="block font-mono text-[11px] uppercase tracking-widest text-neutral-400 mb-2.5">1. Select Powertrain Trim</label>
            <div id="cfg-trims" class="space-y-2"></div>
          </div>

          <!-- Monochrome Exterior Finish -->
          <div>
            <label class="block font-mono text-[11px] uppercase tracking-widest text-neutral-400 mb-2.5">2. Monochrome Exterior Finish</label>
            <div id="cfg-paints" class="grid grid-cols-2 gap-2"></div>
          </div>

          <!-- Wheel Options -->
          <div>
            <label class="block font-mono text-[11px] uppercase tracking-widest text-neutral-400 mb-2.5">3. Forged Aero Wheels</label>
            <div id="cfg-wheels" class="grid grid-cols-2 gap-2"></div>
          </div>

          <!-- Interior Theme -->
          <div>
            <label class="block font-mono text-[11px] uppercase tracking-widest text-neutral-400 mb-2.5">4. Cabin Architecture</label>
            <div id="cfg-interiors" class="grid grid-cols-2 gap-2"></div>
          </div>

          <!-- FSD Toggle -->
          <div class="p-4 rounded-2xl border border-white/15 bg-neutral-900/70 flex items-center justify-between gap-4">
            <div>
              <div class="text-xs font-bold uppercase tracking-wider">Full Self-Driving (Supervised)</div>
              <div class="text-[11px] text-neutral-400 mt-0.5">Autosteer on city streets & auto park (+$8,000)</div>
            </div>
            <input type="checkbox" id="cfg-fsd" onchange="updateConfiguratorPrice()" class="w-5 h-5 accent-white rounded cursor-pointer" />
          </div>
        </div>

        <!-- Bottom Pricing & Add to Cart -->
        <div class="pt-4 border-t border-white/15 space-y-4">
          <div class="flex items-baseline justify-between">
            <div>
              <div class="text-[11px] font-mono uppercase tracking-wider text-neutral-400">Configured Vehicle Price</div>
              <div id="cfg-total-price" class="text-2xl sm:text-3xl font-black font-mono">$89,990</div>
            </div>
            <div class="text-right">
              <div class="text-[11px] font-mono uppercase tracking-wider text-neutral-400">Due Today</div>
              <div class="text-lg font-bold font-mono text-white">$250</div>
            </div>
          </div>
          <button onclick="addConfiguredVehicleToCart()" class="w-full py-4 rounded-full bg-white text-black text-xs font-black uppercase tracking-[0.2em] hover:bg-neutral-200 transition-all shadow-xl">
            Add Configuration to Cart
          </button>
        </div>
      </div>
    </div>
  </div>

  <!-- ==================== GALLERY LIGHTBOX MODAL ==================== -->
  <div id="lightbox-modal" class="fixed inset-0 z-50 hidden items-center justify-center p-4 bg-black/95 backdrop-blur-2xl" onclick="closeLightbox(event)">
    <div class="relative max-w-5xl w-full rounded-3xl overflow-hidden border border-white/20 bg-neutral-950 shadow-2xl" onclick="event.stopPropagation()">
      <button onclick="closeLightbox()" class="absolute top-4 right-4 z-10 w-10 h-10 rounded-full bg-black/80 border border-white/25 text-white flex items-center justify-center hover:bg-white hover:text-black transition-all" aria-label="Close Lightbox">
        <svg class="w-5 h-5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12" />
        </svg>
      </button>
      <img id="lightbox-img" src="" alt="Tesla Lightbox Visual" class="w-full max-h-[75vh] object-contain bg-black mono-photo" />
      <div class="p-6 flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-t border-white/15">
        <div>
          <span id="lightbox-tag" class="font-mono text-[10px] uppercase tracking-widest text-neutral-400">EXTERIOR</span>
          <h4 id="lightbox-title" class="text-xl font-bold uppercase tracking-tight mt-0.5">Model S Plaid</h4>
          <p id="lightbox-desc" class="text-xs text-neutral-400 mt-1">High-contrast monochrome studio capture.</p>
        </div>
        <button id="lightbox-cta" class="px-6 py-3 rounded-full bg-white text-black text-xs font-bold uppercase tracking-wider hover:bg-neutral-200 transition-all shrink-0">
          Configure Model
        </button>
      </div>
    </div>
  </div>

  <!-- ==================== SLIDE-OVER SHOPPING CART DRAWER ==================== -->
  <div id="cart-backdrop" onclick="toggleCart(false)" class="fixed inset-0 z-50 hidden bg-black/75 backdrop-blur-sm transition-opacity"></div>
  <aside id="cart-drawer" class="fixed top-0 right-0 bottom-0 z-50 w-full max-w-md bg-neutral-950 border-l border-white/15 transform translate-x-full transition-transform duration-300 ease-out flex flex-col shadow-2xl">
    <!-- Drawer Header -->
    <div class="p-6 border-b border-white/15 flex items-center justify-between">
      <div>
        <h3 class="text-lg font-black uppercase tracking-wider">Your Reservation Cart</h3>
        <p class="text-xs text-neutral-400 font-mono mt-0.5" id="cart-count-label">0 Items Selected</p>
      </div>
      <button onclick="toggleCart(false)" class="w-9 h-9 rounded-full border border-white/20 flex items-center justify-center hover:bg-white hover:text-black transition-all" aria-label="Close Cart">
        <svg class="w-4 h-4" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12" />
        </svg>
      </button>
    </div>

    <!-- Payment Mode Toggle (Cash vs Est. Finance) -->
    <div class="px-6 py-3 bg-black border-b border-white/10 flex items-center justify-between">
      <span class="text-[11px] font-mono uppercase tracking-wider text-neutral-400">Display Mode</span>
      <div class="inline-flex rounded-full p-1 bg-neutral-900 border border-white/15">
        <button id="pay-mode-deposit" onclick="setPaymentMode('deposit')" class="px-3 py-1 rounded-full text-[11px] font-bold uppercase tracking-wider bg-white text-black transition-all">
          Due Today
        </button>
        <button id="pay-mode-full" onclick="setPaymentMode('full')" class="px-3 py-1 rounded-full text-[11px] font-bold uppercase tracking-wider text-neutral-400 hover:text-white transition-all">
          Total Value
        </button>
      </div>
    </div>

    <!-- Cart Items Container -->
    <div id="cart-items-container" class="flex-1 overflow-y-auto p-6 space-y-4">
      <!-- Populated dynamically via JS -->
    </div>

    <!-- Cart Footer & Checkout -->
    <div class="p-6 border-t border-white/15 bg-black space-y-4">
      <div class="space-y-1.5 text-xs">
        <div class="flex justify-between text-neutral-400">
          <span>Order Reservation & Gear Subtotal</span>
          <span id="cart-subtotal" class="font-mono text-white">$0</span>
        </div>
        <div class="flex justify-between text-neutral-400">
          <span>Monochrome White-Glove Delivery</span>
          <span class="font-mono text-white">INCLUDED</span>
        </div>
        <div class="flex justify-between text-base font-black pt-2 border-t border-white/15">
          <span id="cart-total-label">Total Due Today</span>
          <span id="cart-total" class="font-mono">$0</span>
        </div>
      </div>

      <button id="checkout-btn" onclick="handleCheckout()" disabled class="w-full py-4 rounded-full bg-white text-black text-xs font-black uppercase tracking-[0.2em] hover:bg-neutral-200 disabled:opacity-30 disabled:cursor-not-allowed transition-all">
        Complete Reservation
      </button>
    </div>
  </aside>

  <!-- ==================== TOAST NOTIFICATION & CHECKOUT RECEIPT MODAL ==================== -->
  <div id="toast-container" class="fixed bottom-6 left-1/2 -translate-x-1/2 z-50 pointer-events-none"></div>

  <div id="receipt-modal" class="fixed inset-0 z-50 hidden items-center justify-center p-4 bg-black/90 backdrop-blur-xl">
    <div class="max-w-md w-full rounded-3xl bg-white text-black p-8 shadow-2xl text-center space-y-5">
      <div class="w-14 h-14 rounded-full bg-black text-white mx-auto flex items-center justify-center">
        <svg class="w-7 h-7" fill="none" stroke="currentColor" stroke-width="2.5" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" d="M5 13l4 4L19 7" />
        </svg>
      </div>
      <div>
        <p class="font-mono text-[11px] uppercase tracking-[0.25em] text-neutral-500">Order Confirmed</p>
        <h3 class="text-2xl font-black uppercase tracking-tight mt-1">Welcome to the Future</h3>
      </div>
      <p class="text-xs text-neutral-600 leading-relaxed">
        Your monochrome Tesla reservation and accessories have been locked in. Reference code:
        <span id="receipt-code" class="font-mono font-bold text-black block mt-1 text-sm">RN-884920-MONO</span>
      </p>
      <div id="receipt-summary" class="bg-neutral-100 rounded-2xl p-4 text-left text-xs font-mono space-y-1.5 border border-black/10"></div>
      <button onclick="closeReceiptModal()" class="w-full py-3.5 rounded-full bg-black text-white text-xs font-bold uppercase tracking-[0.2em] hover:bg-neutral-800 transition-all">
        Return to Showroom
      </button>
    </div>
  </div>

  <!-- ==================== JAVASCRIPT APPLICATION LOGIC ==================== -->
  <script>
    // -------------------- COMPLETE TESLA FLEET DATASET --------------------
    const TESLA_VEHICLES = [
      {
        id: 'model-s',
        name: 'Model S',
        heroName: 'Model S Plaid',
        eyebrow: 'TRI-MOTOR ALL-WHEEL DRIVE',
        category: 'sedan',
        tagline: 'Beyond Ludicrous. Engineered for pure electric velocity with carbon-sleeved rotors and torque vectoring.',
        image: 'https://images.unsplash.com/photo-1617788138017-80ad40651399?auto=format&fit=crop&w=1800&q=85',
        trims: [
          { name: 'Model S All-Wheel Drive', price: 74990, range: 402, speed: 130, accel: '3.1', power: '670' },
          { name: 'Model S Plaid', price: 89990, range: 359, speed: 200, accel: '1.99', power: '1,020' }
        ]
      },
      {
        id: 'model-3',
        name: 'Model 3',
        heroName: 'Model 3 Performance',
        eyebrow: 'DUAL MOTOR PERFORMANCE',
        category: 'sedan',
        tagline: 'Track-tuned adaptive damping, forged staggered wheels, and razor-sharp aerodynamics.',
        image: 'https://images.unsplash.com/photo-1536700503339-1e4b06520771?auto=format&fit=crop&w=1800&q=85',
        trims: [
          { name: 'Long Range AWD', price: 47490, range: 341, speed: 125, accel: '4.2', power: '394' },
          { name: 'Model 3 Performance', price: 54990, range: 303, speed: 163, accel: '2.9', power: '510' }
        ]
      },
      {
        id: 'model-x',
        name: 'Model X',
        heroName: 'Model X Plaid',
        eyebrow: 'FALCON WING UTILITY',
        category: 'suv',
        tagline: 'The highest-performing SUV ever built, featuring iconic Falcon Wing doors and panoramic glass.',
        image: 'https://images.unsplash.com/photo-1560958089-b8a1929cea89?auto=format&fit=crop&w=1800&q=85',
        trims: [
          { name: 'Model X All-Wheel Drive', price: 79990, range: 335, speed: 149, accel: '3.8', power: '670' },
          { name: 'Model X Plaid', price: 94990, range: 326, speed: 163, accel: '2.5', power: '1,020' }
        ]
      },
      {
        id: 'model-y',
        name: 'Model Y',
        heroName: 'Model Y Juniper',
        eyebrow: 'ULTRA-VERSATILE MIDSIZE SUV',
        category: 'suv',
        tagline: 'Maximum versatility with 76 cu ft of cargo volume, full-width lightbar signature, and 5-star safety.',
        image: 'https://images.unsplash.com/photo-1619767886558-efdc259cde1a?auto=format&fit=crop&w=1800&q=85',
        trims: [
          { name: 'Long Range AWD', price: 47990, range: 310, speed: 135, accel: '4.8', power: '384' },
          { name: 'Model Y Performance', price: 51490, range: 279, speed: 155, accel: '3.5', power: '456' }
        ]
      },
      {
        id: 'cybertruck',
        name: 'Cybertruck',
        heroName: 'Cyberbeast',
        eyebrow: 'ULTRA-HARD 30X COLD-ROLLED STEEL',
        category: 'performance',
        tagline: 'Built for any planet. Exoskeleton armor, steer-by-wire four-wheel steering, and 11,000 lbs towing.',
        image: 'https://images.unsplash.com/photo-1707407484864-48216c550843?auto=format&fit=crop&w=1800&q=85',
        trims: [
          { name: 'All-Wheel Drive', price: 79990, range: 340, speed: 112, accel: '4.1', power: '600' },
          { name: 'Cyberbeast Tri-Motor', price: 99990, range: 320, speed: 130, accel: '2.6', power: '845' }
        ]
      },
      {
        id: 'roadster',
        name: 'Roadster',
        heroName: 'Next-Gen Roadster',
        eyebrow: 'THE QUICKEST CAR IN THE WORLD',
        category: 'performance',
        tagline: 'An all-electric supercar with removable glass roof, 10,000 Nm wheel torque, and 620-mile range.',
        image: 'https://images.unsplash.com/photo-1554744512-d6c603f27c54?auto=format&fit=crop&w=1800&q=85',
        trims: [
          { name: 'Base Reservation', price: 200000, range: 620, speed: 250, accel: '1.9', power: '1,200+' },
          { name: 'Founders Series', price: 250000, range: 620, speed: 250, accel: '1.1', power: '1,400+' }
        ]
      },
      {
        id: 'semi',
        name: 'Tesla Semi',
        heroName: 'Tesla Semi 500',
        eyebrow: 'CLASS 8 ELECTRIC FREIGHT',
        category: 'commercial',
        tagline: '3 independent motors on rear axles deliver instant torque and 500 miles of fully loaded range.',
        image: 'https://images.unsplash.com/photo-1601584115197-04ecc0da31d7?auto=format&fit=crop&w=1800&q=85',
        trims: [
          { name: '300 Mile Range', price: 150000, range: 300, speed: 65, accel: '20.0', power: '1,000+' },
          { name: '500 Mile Range', price: 180000, range: 500, speed: 65, accel: '20.0', power: '1,000+' }
        ]
      }
    ];

    // -------------------- ALL TESLA VISUALS GALLERY DATASET --------------------
    const TESLA_GALLERY = [
      {
        id: 'gal-1',
        title: 'Model S Plaid // Aero Profile',
        category: 'exterior',
        modelId: 'model-s',
        desc: '0.208 Cd drag coefficient sculpted in obsidian monochrome.',
        image: 'https://images.unsplash.com/photo-1617788138017-80ad40651399?auto=format&fit=crop&w=1200&q=80',
        span: 'lg:col-span-2 lg:row-span-2'
      },
      {
        id: 'gal-2',
        title: 'Minimalist Glass Cockpit',
        category: 'interior',
        modelId: 'model-3',
        desc: '17-inch cinematic touchscreen with yoke steering architecture.',
        image: 'https://images.unsplash.com/photo-1560958089-b8a1929cea89?auto=format&fit=crop&w=1200&q=80',
        span: 'lg:col-span-1'
      },
      {
        id: 'gal-3',
        title: 'Cybertruck Exoskeleton',
        category: 'exterior',
        modelId: 'cybertruck',
        desc: 'Planar stainless steel geometry impervious to dents.',
        image: 'https://images.unsplash.com/photo-1707407484864-48216c550843?auto=format&fit=crop&w=1200&q=80',
        span: 'lg:col-span-1'
      },
      {
        id: 'gal-4',
        title: 'Supercharger V4 Night Stall',
        category: 'charging',
        modelId: 'model-y',
        desc: 'Up to 200 miles replenished in just 15 minutes.',
        image: 'https://images.unsplash.com/photo-1593941707882-a5bba14938c7?auto=format&fit=crop&w=1200&q=80',
        span: 'lg:col-span-2'
      },
      {
        id: 'gal-5',
        title: 'Model 3 Performance Stance',
        category: 'exterior',
        modelId: 'model-3',
        desc: 'Track Mode V3 with custom stability & regenerative balance.',
        image: 'https://images.unsplash.com/photo-1536700503339-1e4b06520771?auto=format&fit=crop&w=1200&q=80',
        span: 'lg:col-span-1'
      },
      {
        id: 'gal-6',
        title: 'Panoramic Acoustic Cabin',
        category: 'interior',
        modelId: 'model-y',
        desc: '360-degree acoustic glass for whisper-quiet highway cruising.',
        image: 'https://images.unsplash.com/photo-1619767886558-efdc259cde1a?auto=format&fit=crop&w=1200&q=80',
        span: 'lg:col-span-1'
      },
      {
        id: 'gal-7',
        title: 'Roadster Track Aerodynamics',
        category: 'charging',
        modelId: 'roadster',
        desc: 'Sub-2 second acceleration with active rear diffuser.',
        image: 'https://images.unsplash.com/photo-1554744512-d6c603f27c54?auto=format&fit=crop&w=1200&q=80',
        span: 'lg:col-span-2'
      }
    ];

    // -------------------- CHARGING & ACCESSORIES DATASET --------------------
    const TESLA_ACCESSORIES = [
      {
        id: 'acc-wall-connector',
        name: 'Universal Wall Connector',
        category: 'Home Charging',
        price: 580,
        desc: 'Up to 44 miles of range added per hour. Matte black tempered glass faceplate.',
        image: 'https://images.unsplash.com/photo-1593941707882-a5bba14938c7?auto=format&fit=crop&w=900&q=80'
      },
      {
        id: 'acc-cyberquad',
        name: 'Cyberquad for Kids // Matte',
        category: 'Lifestyle',
        price: 1900,
        desc: 'Full steel frame, cushioned seat, and adjustable suspension with rear disk braking.',
        image: 'https://images.unsplash.com/photo-1707407484864-48216c550843?auto=format&fit=crop&w=900&q=80'
      },
      {
        id: 'acc-mobile-connector',
        name: 'Mobile Charging Bundle',
        category: 'Travel Gear',
        price: 275,
        desc: 'NEMA 5-15 and 14-50 adapters in a ballistic monochrome nylon carrying case.',
        image: 'https://images.unsplash.com/photo-1617788138017-80ad40651399?auto=format&fit=crop&w=900&q=80'
      },
      {
        id: 'acc-desktop-supercharger',
        name: 'Desktop Supercharger Replica',
        category: 'Collectibles',
        price: 45,
        desc: 'Precision-cast 1:18 scale monochrome desk cable organizer.',
        image: 'https://images.unsplash.com/photo-1536700503339-1e4b06520771?auto=format&fit=crop&w=900&q=80'
      }
    ];

    // -------------------- CONFIGURATOR OPTIONS --------------------
    const PAINT_OPTIONS = [
      { id: 'solid-black', name: 'Solid Black', price: 0, swatch: '#0A0A0A' },
      { id: 'pearl-white', name: 'Pearl White Multi-Coat', price: 1000, swatch: '#F5F5F5' },
      { id: 'stealth-grey', name: 'Stealth Grey', price: 1500, swatch: '#3A3A3A' },
      { id: 'satin-wrap', name: 'Satin Monochrome Wrap', price: 4500, swatch: '#8E8E8E' }
    ];

    const WHEEL_OPTIONS = [
      { id: 'aero-19', name: '19" Tempest Aero', price: 0 },
      { id: 'arachnid-21', name: '21" Forged Arachnid', price: 4500 }
    ];

    const INTERIOR_OPTIONS = [
      { id: 'all-black', name: 'All Black Carbon', price: 0 },
      { id: 'black-white', name: 'Black & White Contrast', price: 2000 }
    ];

    // -------------------- APPLICATION STATE --------------------
    let currentHeroIndex = 0;
    let selectedCardTrims = {}; // tracks trim index per card
    let cart = [];
    let paymentMode = 'deposit'; // 'deposit' ($250 per car + full gear) or 'full' (full MSRP + gear)
    let activeCfgState = {
      vehicleId: 'model-s',
      trimIdx: 1,
      paintId: 'solid-black',
      wheelId: 'aero-19',
      interiorId: 'all-black',
      fsd: false
    };

    // -------------------- INITIALIZATION --------------------
    document.addEventListener('DOMContentLoaded', () => {
      TESLA_VEHICLES.forEach(v => {
        selectedCardTrims[v.id] = v.trims.length - 1; // Default to top trim
      });

      renderHeroSwitcher();
      selectHeroModel(0);
      renderFleet('all');
      renderGallery('all');
      renderAccessories();
      updateCartUI();
      initScrollReveal();
    });

    // -------------------- HERO BANNER LOGIC --------------------
    function renderHeroSwitcher() {
      const container = document.getElementById('hero-switcher');
      container.innerHTML = TESLA_VEHICLES.slice(0, 6).map((v, idx) => `
        <button
          onclick="selectHeroModel(${idx})"
          id="hero-pill-${idx}"
          class="px-3.5 py-1.5 rounded-full text-[11px] font-bold uppercase tracking-wider whitespace-nowrap transition-all duration-300 ${
            idx === currentHeroIndex ? 'bg-white text-black shadow-md' : 'text-neutral-300 hover:text-white'
          }"
        >
          ${v.name}
        </button>
      `).join('');
    }

    function selectHeroModel(index) {
      currentHeroIndex = index;
      const v = TESLA_VEHICLES[index];
      const topTrim = v.trims[v.trims.length - 1];

      // Update active pill styling
      TESLA_VEHICLES.slice(0, 6).forEach((_, i) => {
        const pill = document.getElementById(`hero-pill-${i}`);
        if (pill) {
          pill.className = `px-3.5 py-1.5 rounded-full text-[11px] font-bold uppercase tracking-wider whitespace-nowrap transition-all duration-300 ${
            i === index ? 'bg-white text-black shadow-md' : 'text-neutral-300 hover:text-white'
          }`;
        }
      });

      // Smooth fade transition on hero text & image
      const img = document.getElementById('hero-bg-image');
      img.style.opacity = '0.25';
      setTimeout(() => {
        img.src = v.image;
        img.style.opacity = '0.72';
      }, 180);

      document.getElementById('hero-eyebrow').textContent = v.eyebrow;
      document.getElementById('hero-title').textContent = v.heroName;
      document.getElementById('hero-subtitle').textContent = v.tagline;
      document.getElementById('hero-order-btn').setAttribute('onclick', `openConfigurator('${v.id}')`);

      // Animate telemetry stats
      animateValue('stat-accel', topTrim.accel);
      animateValue('stat-range', topTrim.range);
      animateValue('stat-speed', topTrim.speed);
      animateValue('stat-power', topTrim.power);
    }

    function animateValue(elementId, targetVal) {
      const el = document.getElementById(elementId);
      if (!el) return;
      el.style.opacity = '0.3';
      el.style.transform = 'translateY(4px)';
      setTimeout(() => {
        el.textContent = targetVal;
        el.style.transition = 'all 0.35s ease';
        el.style.opacity = '1';
        el.style.transform = 'translateY(0)';
      }, 120);
    }

    function quickAddHeroToCart() {
      const v = TESLA_VEHICLES[currentHeroIndex];
      const trim = v.trims[v.trims.length - 1];
      addToCart({
        uid: `${v.id}-${trim.name}-solid-black`,
        type: 'vehicle',
        name: `${v.name} — ${trim.name}`,
        subtitle: 'Solid Black • 19" Aero • All Black Interior',
        fullPrice: trim.price,
        depositPrice: 250,
        image: v.image,
        qty: 1
      });
    }

    // -------------------- FLEET SHOWCASE RENDERING --------------------
    function filterFleet(category) {
      document.querySelectorAll('.fleet-filter-btn').forEach(btn => {
        const isMatch = btn.getAttribute('data-filter') === category;
        btn.className = `fleet-filter-btn px-4 py-2 rounded-full text-xs font-bold uppercase tracking-wider transition-all ${
          isMatch
            ? 'bg-white text-black'
            : 'border border-white/20 text-neutral-300 hover:border-white'
        }`;
      });
      renderFleet(category);
    }

    function renderFleet(category) {
      const grid = document.getElementById('fleet-grid');
      const filtered = category === 'all'
        ? TESLA_VEHICLES
        : TESLA_VEHICLES.filter(v => v.category === category);

      grid.innerHTML = filtered.map(v => {
        const trimIdx = selectedCardTrims[v.id] ?? (v.trims.length - 1);
        const trim = v.trims[trimIdx];

        return `
          <article class="group rounded-3xl bg-black border border-white/15 overflow-hidden flex flex-col justify-between hover:border-white/50 transition-all duration-500 shadow-xl">
            <div>
              <!-- Image Header -->
              <div class="relative h-56 overflow-hidden bg-neutral-900">
                <img
                  src="${v.image}"
                  alt="${v.name}"
                  class="w-full h-full object-cover mono-photo"
                  onerror="this.src='https://placehold.co/800x500/141414/FFFFFF?text=${encodeURIComponent(v.name)}'"
                />
                <div class="absolute inset-0 bg-gradient-to-t from-black via-transparent to-black/30"></div>
                <span class="absolute top-4 left-4 px-3 py-1 rounded-full bg-black/80 backdrop-blur-md border border-white/15 font-mono text-[10px] uppercase tracking-widest text-neutral-300">
                  ${v.category}
                </span>
                <div class="absolute bottom-3 left-5 right-5 flex items-end justify-between">
                  <h3 class="text-2xl font-black uppercase tracking-tight">${v.name}</h3>
                  <span class="font-mono text-sm font-bold text-white">$${trim.price.toLocaleString()}</span>
                </div>
              </div>

              <!-- Card Body -->
              <div class="p-6 space-y-5">
                <!-- Interactive Trim Toggle -->
                <div class="grid grid-cols-2 gap-1.5 p-1 rounded-full bg-neutral-900 border border-white/10">
                  ${v.trims.map((t, i) => `
                    <button
                      onclick="switchCardTrim('${v.id}', ${i})"
                      class="py-1.5 px-2.5 rounded-full text-[10px] font-bold uppercase tracking-wider truncate transition-all ${
                        i === trimIdx ? 'bg-white text-black' : 'text-neutral-400 hover:text-white'
                      }"
                    >
                      ${t.name.replace(v.name, '').trim() || t.name}
                    </button>
                  `).join('')}
                </div>

                <!-- Live Specs Row -->
                <div class="grid grid-cols-3 gap-2 py-3 border-y border-white/10 text-center">
                  <div>
                    <div class="text-base font-black font-mono">${trim.range} mi</div>
                    <div class="text-[10px] uppercase tracking-wider text-neutral-500">Range</div>
                  </div>
                  <div class="border-x border-white/10">
                    <div class="text-base font-black font-mono">${trim.accel}s</div>
                    <div class="text-[10px] uppercase tracking-wider text-neutral-500">0-60 mph</div>
                  </div>
                  <div>
                    <div class="text-base font-black font-mono">${trim.speed} mph</div>
                    <div class="text-[10px] uppercase tracking-wider text-neutral-500">Top Speed</div>
                  </div>
                </div>

                <p class="text-xs text-neutral-400 leading-relaxed line-clamp-2">
                  ${v.tagline}
                </p>
              </div>
            </div>

            <!-- Card Action Footer -->
            <div class="px-6 pb-6 pt-1 grid grid-cols-2 gap-2.5">
              <button
                onclick="openConfigurator('${v.id}', ${trimIdx})"
                class="py-3 px-3 rounded-full border border-white/25 text-[11px] font-bold uppercase tracking-wider hover:bg-white hover:text-black transition-all"
              >
                Configure
              </button>
              <button
                onclick="quickAddCardVehicle('${v.id}')"
                class="py-3 px-3 rounded-full bg-white text-black text-[11px] font-bold uppercase tracking-wider hover:bg-neutral-200 transition-all"
              >
                + Add to Cart
              </button>
            </div>
          </article>
        `;
      }).join('');
    }

    function switchCardTrim(vehicleId, trimIndex) {
      selectedCardTrims[vehicleId] = trimIndex;
      const activeFilterBtn = document.querySelector('.fleet-filter-btn.bg-white');
      const currentCategory = activeFilterBtn ? activeFilterBtn.getAttribute('data-filter') : 'all';
      renderFleet(currentCategory);
    }

    function quickAddCardVehicle(vehicleId) {
      const v = TESLA_VEHICLES.find(item => item.id === vehicleId);
      const trimIdx = selectedCardTrims[vehicleId] ?? 0;
      const trim = v.trims[trimIdx];
      addToCart({
        uid: `${v.id}-${trim.name}-solid-black`,
        type: 'vehicle',
        name: `${v.name} — ${trim.name}`,
        subtitle: 'Solid Black • Standard Aero • All Black',
        fullPrice: trim.price,
        depositPrice: 250,
        image: v.image,
        qty: 1
      });
    }

    // -------------------- GALLERY & LIGHTBOX LOGIC --------------------
    function filterGallery(cat) {
      document.querySelectorAll('.gallery-filter-btn').forEach(btn => {
        const isMatch = btn.getAttribute('data-gfilter') === cat;
        btn.className = `gallery-filter-btn px-4 py-2 rounded-full text-xs font-bold uppercase tracking-wider transition-all ${
          isMatch
            ? 'bg-white text-black'
            : 'border border-white/20 text-neutral-300 hover:border-white'
        }`;
      });
      renderGallery(cat);
    }

    function renderGallery(cat) {
      const grid = document.getElementById('gallery-grid');
      const items = cat === 'all'
        ? TESLA_GALLERY
        : TESLA_GALLERY.filter(item => item.category === cat);

      grid.innerHTML = items.map(item => `
        <div
          onclick="openLightbox('${item.id}')"
          class="group relative rounded-3xl overflow-hidden border border-white/15 bg-neutral-900 cursor-pointer min-h-[260px] ${cat === 'all' ? item.span : ''}"
        >
          <img
            src="${item.image}"
            alt="${item.title}"
            class="w-full h-full object-cover mono-photo"
            onerror="this.src='https://placehold.co/900x700/111111/FFFFFF?text=TESLA+VISUAL'"
          />
          <div class="absolute inset-0 bg-gradient-to-t from-black/90 via-black/20 to-transparent opacity-80 group-hover:opacity-95 transition-opacity"></div>
          <div class="absolute top-4 right-4 w-9 h-9 rounded-full bg-black/70 border border-white/25 flex items-center justify-center opacity-0 group-hover:opacity-100 transition-all">
            <svg class="w-4 h-4 text-white" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0zM10 7v6m3-3H7" />
            </svg>
          </div>
          <div class="absolute bottom-5 left-5 right-5">
            <span class="font-mono text-[10px] uppercase tracking-widest text-neutral-400">${item.category}</span>
            <h4 class="text-lg font-bold uppercase tracking-tight mt-0.5">${item.title}</h4>
          </div>
        </div>
      `).join('');
    }

    function openLightbox(galId) {
      const item = TESLA_GALLERY.find(g => g.id === galId);
      if (!item) return;
      document.getElementById('lightbox-img').src = item.image;
      document.getElementById('lightbox-tag').textContent = item.category;
      document.getElementById('lightbox-title').textContent = item.title;
      document.getElementById('lightbox-desc').textContent = item.desc;
      document.getElementById('lightbox-cta').onclick = () => {
        closeLightbox();
        openConfigurator(item.modelId);
      };
      const modal = document.getElementById('lightbox-modal');
      modal.classList.remove('hidden');
      modal.classList.add('flex');
    }

    function closeLightbox(e) {
      if (e && e.target !== e.currentTarget) return;
      const modal = document.getElementById('lightbox-modal');
      modal.classList.add('hidden');
      modal.classList.remove('flex');
    }

    // -------------------- ACCESSORIES RENDERING --------------------
    function renderAccessories() {
      const grid = document.getElementById('accessories-grid');
      grid.innerHTML = TESLA_ACCESSORIES.map(acc => `
        <div class="group rounded-3xl bg-black border border-white/15 overflow-hidden flex flex-col justify-between hover:border-white/45 transition-all duration-300">
          <div>
            <div class="h-48 overflow-hidden bg-neutral-900 relative">
              <img
                src="${acc.image}"
                alt="${acc.name}"
                class="w-full h-full object-cover mono-photo"
                onerror="this.src='https://placehold.co/600x400/141414/FFFFFF?text=TESLA+GEAR'"
              />
              <span class="absolute top-3 left-3 px-2.5 py-1 rounded-full bg-black/80 border border-white/15 font-mono text-[10px] uppercase tracking-wider text-neutral-300">
                ${acc.category}
              </span>
            </div>
            <div class="p-5 space-y-2">
              <div class="flex items-start justify-between gap-2">
                <h4 class="text-base font-bold uppercase tracking-tight">${acc.name}</h4>
                <span class="font-mono text-sm font-bold">$${acc.price.toLocaleString()}</span>
              </div>
              <p class="text-xs text-neutral-400 leading-relaxed">${acc.desc}</p>
            </div>
          </div>
          <div class="p-5 pt-0">
            <button
              onclick="addAccessoryToCart('${acc.id}')"
              class="w-full py-3 rounded-full border border-white/25 text-xs font-bold uppercase tracking-wider hover:bg-white hover:text-black transition-all"
            >
              Add to Cart — $${acc.price}
            </button>
          </div>
        </div>
      `).join('');
    }

    function addAccessoryToCart(accId) {
      const acc = TESLA_ACCESSORIES.find(a => a.id === accId);
      if (!acc) return;
      addToCart({
        uid: acc.id,
        type: 'accessory',
        name: acc.name,
        subtitle: `${acc.category} • Direct Shipping`,
        fullPrice: acc.price,
        depositPrice: acc.price,
        image: acc.image,
        qty: 1
      });
    }

    // -------------------- VEHICLE CONFIGURATOR MODAL LOGIC --------------------
    function openConfigurator(vehicleId, initialTrimIdx = null) {
      const v = TESLA_VEHICLES.find(item => item.id === vehicleId) || TESLA_VEHICLES[0];
      activeCfgState = {
        vehicleId: v.id,
        trimIdx: initialTrimIdx !== null ? initialTrimIdx : (v.trims.length - 1),
        paintId: 'solid-black',
        wheelId: 'aero-19',
        interiorId: 'all-black',
        fsd: false
      };
      document.getElementById('cfg-fsd').checked = false;
      renderConfiguratorUI();

      const modal = document.getElementById('configurator-modal');
      modal.classList.remove('hidden');
      modal.classList.add('flex');
    }

    function closeConfigurator() {
      const modal = document.getElementById('configurator-modal');
      modal.classList.add('hidden');
      modal.classList.remove('flex');
    }

    function renderConfiguratorUI() {
      const v = TESLA_VEHICLES.find(item => item.id === activeCfgState.vehicleId);
      const trim = v.trims[activeCfgState.trimIdx];
      const paint = PAINT_OPTIONS.find(p => p.id === activeCfgState.paintId);

      document.getElementById('cfg-title').textContent = v.name;
      document.getElementById('cfg-subtitle').textContent = v.eyebrow;
      document.getElementById('cfg-image').src = v.image;
      document.getElementById('cfg-paint-badge').textContent = `${paint.name} Finish`;

      // Adjust brightness subtly based on paint choice
      const imgEl = document.getElementById('cfg-image');
      if (paint.id === 'pearl-white') {
        imgEl.style.filter = 'grayscale(100%) contrast(115%) brightness(112%)';
      } else if (paint.id === 'satin-wrap') {
        imgEl.style.filter = 'grayscale(100%) contrast(135%) brightness(85%)';
      } else {
        imgEl.style.filter = 'grayscale(100%) contrast(125%) brightness(95%)';
      }

      document.getElementById('cfg-range').textContent = `${trim.range} mi`;
      document.getElementById('cfg-speed').textContent = `${trim.speed} mph`;
      document.getElementById('cfg-accel').textContent = `${trim.accel}s`;

      // Render Trims
      document.getElementById('cfg-trims').innerHTML = v.trims.map((t, idx) => `
        <button
          onclick="setCfgOption('trimIdx', ${idx})"
          class="w-full p-3.5 rounded-2xl border text-left flex items-center justify-between transition-all ${
            idx === activeCfgState.trimIdx
              ? 'border-white bg-white text-black font-bold'
              : 'border-white/15 bg-neutral-900/60 text-white hover:border-white/40'
          }"
        >
          <span class="text-xs uppercase tracking-wider">${t.name}</span>
          <span class="font-mono text-xs">$${t.price.toLocaleString()}</span>
        </button>
      `).join('');

      // Render Paints
      document.getElementById('cfg-paints').innerHTML = PAINT_OPTIONS.map(p => `
        <button
          onclick="setCfgOption('paintId', '${p.id}')"
          class="p-3 rounded-2xl border text-left flex items-center gap-2.5 transition-all ${
            p.id === activeCfgState.paintId
              ? 'border-white bg-white text-black font-bold'
              : 'border-white/15 bg-neutral-900/60 text-white hover:border-white/40'
          }"
        >
          <span class="w-4 h-4 rounded-full border border-neutral-500 shrink-0" style="background:${p.swatch}"></span>
          <div class="overflow-hidden">
            <div class="text-[11px] truncate">${p.name}</div>
            <div class="font-mono text-[10px] opacity-75">${p.price === 0 ? 'Included' : '+$' + p.price.toLocaleString()}</div>
          </div>
        </button>
      `).join('');

      // Render Wheels
      document.getElementById('cfg-wheels').innerHTML = WHEEL_OPTIONS.map(w => `
        <button
          onclick="setCfgOption('wheelId', '${w.id}')"
          class="p-3 rounded-2xl border text-left transition-all ${
            w.id === activeCfgState.wheelId
              ? 'border-white bg-white text-black font-bold'
              : 'border-white/15 bg-neutral-900/60 text-white hover:border-white/40'
          }"
        >
          <div class="text-[11px]">${w.name}</div>
          <div class="font-mono text-[10px] opacity-75">${w.price === 0 ? 'Included' : '+$' + w.price.toLocaleString()}</div>
        </button>
      `).join('');

      // Render Interiors
      document.getElementById('cfg-interiors').innerHTML = INTERIOR_OPTIONS.map(i => `
        <button
          onclick="setCfgOption('interiorId', '${i.id}')"
          class="p-3 rounded-2xl border text-left transition-all ${
            i.id === activeCfgState.interiorId
              ? 'border-white bg-white text-black font-bold'
              : 'border-white/15 bg-neutral-900/60 text-white hover:border-white/40'
          }"
        >
          <div class="text-[11px]">${i.name}</div>
          <div class="font-mono text-[10px] opacity-75">${i.price === 0 ? 'Included' : '+$' + i.price.toLocaleString()}</div>
        </button>
      `).join('');

      updateConfiguratorPrice();
    }

    function setCfgOption(key, value) {
      activeCfgState[key] = value;
      renderConfiguratorUI();
    }

    function updateConfiguratorPrice() {
      const v = TESLA_VEHICLES.find(item => item.id === activeCfgState.vehicleId);
      const trim = v.trims[activeCfgState.trimIdx];
      const paint = PAINT_OPTIONS.find(p => p.id === activeCfgState.paintId);
      const wheel = WHEEL_OPTIONS.find(w => w.id === activeCfgState.wheelId);
      const interior = INTERIOR_OPTIONS.find(i => i.id === activeCfgState.interiorId);
      const fsdPrice = document.getElementById('cfg-fsd').checked ? 8000 : 0;

      const total = trim.price + paint.price + wheel.price + interior.price + fsdPrice;
      document.getElementById('cfg-total-price').textContent = `$${total.toLocaleString()}`;
      return total;
    }

    function addConfiguredVehicleToCart() {
      const v = TESLA_VEHICLES.find(item => item.id === activeCfgState.vehicleId);
      const trim = v.trims[activeCfgState.trimIdx];
      const paint = PAINT_OPTIONS.find(p => p.id === activeCfgState.paintId);
      const wheel = WHEEL_OPTIONS.find(w => w.id === activeCfgState.wheelId);
      const interior = INTERIOR_OPTIONS.find(i => i.id === activeCfgState.interiorId);
      const hasFsd = document.getElementById('cfg-fsd').checked;
      const total = updateConfiguratorPrice();

      const subtitle = `${paint.name} • ${wheel.name} • ${interior.name}${hasFsd ? ' • FSD' : ''}`;
      const uid = `${v.id}-${trim.name}-${paint.id}-${wheel.id}-${interior.id}-${hasFsd}`;

      addToCart({
        uid,
        type: 'vehicle',
        name: `${v.name} — ${trim.name}`,
        subtitle,
        fullPrice: total,
        depositPrice: 250,
        image: v.image,
        qty: 1
      });

      closeConfigurator();
      toggleCart(true);
    }

    // -------------------- SHOPPING CART LOGIC --------------------
    function toggleCart(open) {
      const drawer = document.getElementById('cart-drawer');
      const backdrop = document.getElementById('cart-backdrop');
      if (open) {
        backdrop.classList.remove('hidden');
        drawer.classList.remove('translate-x-full');
      } else {
        backdrop.classList.add('hidden');
        drawer.classList.add('translate-x-full');
      }
    }

    function setPaymentMode(mode) {
      paymentMode = mode;
      const depBtn = document.getElementById('pay-mode-deposit');
      const fullBtn = document.getElementById('pay-mode-full');

      if (mode === 'deposit') {
        depBtn.className = 'px-3 py-1 rounded-full text-[11px] font-bold uppercase tracking-wider bg-white text-black transition-all';
        fullBtn.className = 'px-3 py-1 rounded-full text-[11px] font-bold uppercase tracking-wider text-neutral-400 hover:text-white transition-all';
        document.getElementById('cart-total-label').textContent = 'Total Due Today';
      } else {
        fullBtn.className = 'px-3 py-1 rounded-full text-[11px] font-bold uppercase tracking-wider bg-white text-black transition-all';
        depBtn.className = 'px-3 py-1 rounded-full text-[11px] font-bold uppercase tracking-wider text-neutral-400 hover:text-white transition-all';
        document.getElementById('cart-total-label').textContent = 'Total Vehicle & Gear MSRP';
      }
      updateCartUI();
    }

    function addToCart(item) {
      const existing = cart.find(c => c.uid === item.uid);
      if (existing) {
        existing.qty += 1;
      } else {
        cart.push({ ...item });
      }
      updateCartUI();
      showToast(`Added ${item.name} to cart`);
    }

    function updateCartQty(uid, delta) {
      const idx = cart.findIndex(c => c.uid === uid);
      if (idx === -1) return;
      cart[idx].qty += delta;
      if (cart[idx].qty <= 0) {
        cart.splice(idx, 1);
      }
      updateCartUI();
    }

    function removeCartItem(uid) {
      cart = cart.filter(c => c.uid !== uid);
      updateCartUI();
    }

    function updateCartUI() {
      const totalItems = cart.reduce((sum, item) => sum + item.qty, 0);
      document.getElementById('cart-badge').textContent = totalItems;
      document.getElementById('cart-count-label').textContent = `${totalItems} ${totalItems === 1 ? 'Item' : 'Items'} Selected`;

      const container = document.getElementById('cart-items-container');
      const checkoutBtn = document.getElementById('checkout-btn');

      if (cart.length === 0) {
        container.innerHTML = `
          <div class="h-full flex flex-col items-center justify-center text-center py-12 space-y-4">
            <div class="w-16 h-16 rounded-full border border-white/15 flex items-center justify-center text-neutral-500">
              <svg class="w-7 h-7" fill="none" stroke="currentColor" stroke-width="1.5" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z" />
              </svg>
            </div>
            <div>
              <p class="text-sm font-bold uppercase tracking-wider">Your Cart is Empty</p>
              <p class="text-xs text-neutral-500 mt-1 max-w-xs">Configure any vehicle from the monochrome fleet or add charging gear to begin.</p>
            </div>
            <button onclick="toggleCart(false); openConfigurator('model-s')" class="px-5 py-2.5 rounded-full bg-white text-black text-xs font-bold uppercase tracking-wider hover:bg-neutral-200 transition-all">
              Configure a Tesla
            </button>
          </div>
        `;
        document.getElementById('cart-subtotal').textContent = '$0';
        document.getElementById('cart-total').textContent = '$0';
        checkoutBtn.disabled = true;
        return;
      }

      checkoutBtn.disabled = false;
      let subtotal = 0;

      container.innerHTML = cart.map(item => {
        const unitPrice = paymentMode === 'deposit' ? item.depositPrice : item.fullPrice;
        const lineTotal = unitPrice * item.qty;
        subtotal += lineTotal;

        return `
          <div class="p-4 rounded-2xl bg-black border border-white/15 flex gap-4 items-center">
            <img src="${item.image}" alt="${item.name}" class="w-20 h-16 rounded-xl object-cover mono-photo bg-neutral-900 shrink-0" />
            <div class="flex-1 min-w-0">
              <div class="flex items-start justify-between gap-2">
                <h4 class="text-xs font-bold uppercase tracking-tight truncate">${item.name}</h4>
                <button onclick="removeCartItem('${item.uid}')" class="text-neutral-500 hover:text-white text-xs" aria-label="Remove item">✕</button>
              </div>
              <p class="text-[11px] text-neutral-400 truncate mt-0.5">${item.subtitle}</p>
              <div class="flex items-center justify-between mt-3">
                <div class="inline-flex items-center rounded-full border border-white/20 bg-neutral-900">
                  <button onclick="updateCartQty('${item.uid}', -1)" class="w-6 h-6 flex items-center justify-center text-xs hover:bg-white hover:text-black rounded-l-full transition-colors">-</button>
                  <span class="px-2.5 font-mono text-xs">${item.qty}</span>
                  <button onclick="updateCartQty('${item.uid}', 1)" class="w-6 h-6 flex items-center justify-center text-xs hover:bg-white hover:text-black rounded-r-full transition-colors">+</button>
                </div>
                <div class="text-right">
                  <div class="font-mono text-xs font-bold">$${lineTotal.toLocaleString()}</div>
                  ${item.type === 'vehicle' && paymentMode === 'deposit'
                    ? `<div class="font-mono text-[9px] text-neutral-500">MSRP $${(item.fullPrice * item.qty).toLocaleString()}</div>`
                    : ''}
                </div>
              </div>
            </div>
          </div>
        `;
      }).join('');

      document.getElementById('cart-subtotal').textContent = `$${subtotal.toLocaleString()}`;
      document.getElementById('cart-total').textContent = `$${subtotal.toLocaleString()}`;
    }

    function handleCheckout() {
      if (cart.length === 0) return;

      const summaryEl = document.getElementById('receipt-summary');
      const totalStr = document.getElementById('cart-total').textContent;
      const randomCode = `RN-${Math.floor(100000 + Math.random() * 900000)}-MONO`;
      document.getElementById('receipt-code').textContent = randomCode;

      summaryEl.innerHTML = cart.map(item => `
        <div class="flex justify-between gap-2">
          <span class="truncate">${item.qty}x ${item.name}</span>
          <span class="font-bold shrink-0">$${((paymentMode === 'deposit' ? item.depositPrice : item.fullPrice) * item.qty).toLocaleString()}</span>
        </div>
      `).join('') + `
        <div class="pt-2 mt-2 border-t border-black/15 flex justify-between font-bold text-sm">
          <span>TOTAL PAID</span>
          <span>${totalStr}</span>
        </div>
      `;

      cart = [];
      updateCartUI();
      toggleCart(false);

      const modal = document.getElementById('receipt-modal');
      modal.classList.remove('hidden');
      modal.classList.add('flex');
    }

    function closeReceiptModal() {
      const modal = document.getElementById('receipt-modal');
      modal.classList.add('hidden');
      modal.classList.remove('flex');
    }

    // -------------------- MOBILE MENU & TOAST UTILITIES --------------------
    function toggleMobileMenu() {
      const menu = document.getElementById('mobile-menu');
      const openIcon = document.getElementById('menu-icon-open');
      const closeIcon = document.getElementById('menu-icon-close');
      menu.classList.toggle('hidden');
      openIcon.classList.toggle('hidden');
      closeIcon.classList.toggle('hidden');
    }

    function showToast(message) {
      const container = document.getElementById('toast-container');
      const toast = document.createElement('div');
      toast.className = 'px-5 py-3 rounded-full bg-white text-black text-xs font-bold uppercase tracking-wider shadow-2xl border border-black/10 flex items-center gap-2.5 transition-all duration-300 transform translate-y-4 opacity-0';
      toast.innerHTML = `
        <span class="w-2 h-2 rounded-full bg-black"></span>
        <span>${message}</span>
      `;
      container.appendChild(toast);

      requestAnimationFrame(() => {
        toast.classList.remove('translate-y-4', 'opacity-0');
      });

      setTimeout(() => {
        toast.classList.add('translate-y-4', 'opacity-0');
        setTimeout(() => toast.remove(), 300);
      }, 2600);
    }

    // -------------------- SCROLL REVEAL OBSERVER --------------------
    function initScrollReveal() {
      const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
          if (entry.isIntersecting) {
            entry.target.classList.add('visible');
          }
        });
      }, { threshold: 0.12 });

      document.querySelectorAll('.reveal').forEach(el => observer.observe(el));
    }
  </script>
</body>
</html>
