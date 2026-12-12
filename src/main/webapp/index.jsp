<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>AshokDevopsb18 | Gourmet Cloud Kitchen & Fast Delivery</title>
  
  <!-- Tailwind CSS -->
  <script src="https://cdn.tailwindcss.com"></script>
  
  <!-- Google Fonts: Inter & Plus Jakarta Sans -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=Plus+Jakarta+Sans:wght@700;800&display=swap" rel="stylesheet">
  
  <!-- Lucide Icons -->
  <script src="https://unpkg.com/lucide@latest"></script>

  <script>
    tailwind.config = {
      theme: {
        extend: {
          fontFamily: {
            sans: ['Inter', 'sans-serif'],
            display: ['Plus Jakarta Sans', 'sans-serif'],
          },
          colors: {
            brand: {
              orange: '#FF5A1F',
              amber: '#FFB020',
              charcoal: '#14151A',
              slate: '#1E2028',
              cream: '#FFF9F5',
            }
          }
        }
      }
    }
  </script>

  <style>
    /* Custom Animations for Ticker, Floating Illustrations, and Interactive Feedback */
    @keyframes marquee {
      0% { transform: translateX(0%); }
      100% { transform: translateX(-50%); }
    }

    .animate-ticker {
      display: flex;
      width: max-content;
      animation: marquee 28s linear infinite;
    }

    .animate-ticker:hover {
      animation-play-state: paused;
    }

    @keyframes marqueeReverse {
      0% { transform: translateX(-50%); }
      100% { transform: translateX(0%); }
    }

    .animate-ticker-slow {
      display: flex;
      width: max-content;
      animation: marqueeReverse 34s linear infinite;
    }

    .animate-ticker-slow:hover {
      animation-play-state: paused;
    }

    @keyframes shimmer {
      0% { background-position: -200% 0; }
      100% { background-position: 200% 0; }
    }

    .img-shimmer {
      background: linear-gradient(90deg, #ffedd5 25%, #fff7ed 50%, #ffedd5 75%);
      background-size: 200% 100%;
      animation: shimmer 1.6s infinite;
    }

    @keyframes floatSlow {
      0%, 100% { transform: translateY(0px) rotate(0deg); }
      50% { transform: translateY(-14px) rotate(4deg); }
    }

    @keyframes floatDelayed {
      0%, 100% { transform: translateY(0px) rotate(0deg); }
      50% { transform: translateY(-10px) rotate(-5deg); }
    }

    @keyframes spinSlow {
      0% { transform: rotate(0deg); }
      100% { transform: rotate(360deg); }
    }

    @keyframes steamRise {
      0% { opacity: 0; transform: translateY(4px) scale(0.9); }
      50% { opacity: 0.7; }
      100% { opacity: 0; transform: translateY(-14px) scale(1.15); }
    }

    @keyframes cartBounce {
      0%, 100% { transform: scale(1); }
      35% { transform: scale(1.28) rotate(-6deg); }
      70% { transform: scale(0.92) rotate(4deg); }
    }

    .float-1 { animation: floatSlow 4.5s ease-in-out infinite; }
    .float-2 { animation: floatDelayed 5.2s ease-in-out infinite 0.8s; }
    .float-3 { animation: floatSlow 6s ease-in-out infinite 1.4s; }
    .spin-slow { animation: spinSlow 24s linear infinite; }
    .steam-1 { animation: steamRise 2.4s ease-out infinite; }
    .steam-2 { animation: steamRise 2.4s ease-out infinite 0.8s; }
    .cart-bump { animation: cartBounce 0.45s cubic-bezier(0.34, 1.56, 0.64, 1); }

    /* Card 3D Tilt & Hover Zoom */
    .food-card {
      transition: transform 0.35s cubic-bezier(0.22, 1, 0.36, 1), box-shadow 0.35s ease;
    }
    .food-card:hover {
      transform: translateY(-6px);
    }
    .food-card:hover .food-visual {
      transform: scale(1.09) rotate(1.5deg);
    }
    .food-visual {
      transition: transform 0.55s cubic-bezier(0.22, 1, 0.36, 1);
    }

    /* Hide scrollbar for category bar */
    .no-scrollbar::-webkit-scrollbar { display: none; }
    .no-scrollbar { -ms-overflow-style: none; scrollbar-width: none; }

    /* Flying particle animation */
    .fly-particle {
      position: fixed;
      z-index: 9999;
      pointer-events: none;
      transition: all 0.65s cubic-bezier(0.22, 1, 0.36, 1);
    }
  </style>
</head>
<body class="bg-brand-cream text-brand-charcoal antialiased selection:bg-brand-orange selection:text-white overflow-x-hidden">

  <!-- 1. TOP SCROLLING PROMOTIONAL & LIVE STATUS TICKER BANNER -->
  <div class="bg-brand-charcoal text-white text-xs sm:text-sm py-2.5 overflow-hidden border-b border-white/10 relative z-40">
    <div class="animate-ticker flex items-center space-x-10 whitespace-nowrap font-medium">
      <!-- Track Segment 1 -->
      <div class="flex items-center space-x-10">
        <span class="inline-flex items-center gap-2">
          <span class="w-2 h-2 rounded-full bg-emerald-400 animate-ping"></span>
          <span class="text-emerald-300 font-semibold">LIVE KITCHEN STATUS:</span> Avg. Delivery 25 Mins in HITEC City &amp; Banjara Hills
        </span>
        <button onclick="copyPromoCode('DEVOPS50')" class="text-brand-amber font-bold hover:underline cursor-pointer">
          FLAT 50% OFF ON FIRST ORDER — CODE: <span class="bg-white/15 px-2 py-0.5 rounded text-white font-mono">DEVOPS50</span>
        </button>
        <span>25-MIN EXPRESS DELIVERY on all gourmet bowls &amp; wood-fired pizzas</span>
        <span class="text-orange-300 font-semibold">HYDERABADI DUM BIRYANI FEST — Code <span class="font-mono underline cursor-pointer" onclick="copyPromoCode('BIRYANI20')">BIRYANI20</span></span>
        <span>BUY 1 GET 1 FREE SMASH BURGERS on orders above ₹499</span>
      </div>
      <!-- Track Segment 2 (Seamless Loop Duplicate) -->
      <div class="flex items-center space-x-10" aria-hidden="true">
        <span class="inline-flex items-center gap-2">
          <span class="w-2 h-2 rounded-full bg-emerald-400 animate-ping"></span>
          <span class="text-emerald-300 font-semibold">LIVE KITCHEN STATUS:</span> Avg. Delivery 25 Mins in HITEC City &amp; Banjara Hills
        </span>
        <button onclick="copyPromoCode('DEVOPS50')" class="text-brand-amber font-bold hover:underline cursor-pointer">
          FLAT 50% OFF ON FIRST ORDER — CODE: <span class="bg-white/15 px-2 py-0.5 rounded text-white font-mono">DEVOPS50</span>
        </button>
        <span>25-MIN EXPRESS DELIVERY on all gourmet bowls &amp; wood-fired pizzas</span>
        <span class="text-orange-300 font-semibold">HYDERABADI DUM BIRYANI FEST — Code <span class="font-mono underline cursor-pointer" onclick="copyPromoCode('BIRYANI20')">BIRYANI20</span></span>
        <span>BUY 1 GET 1 FREE SMASH BURGERS on orders above ₹499</span>
      </div>
    </div>
  </div>

  <!-- STICKY GLASSMORPHIC HEADER -->
  <header class="sticky top-0 z-30 bg-white/85 backdrop-blur-md border-b border-orange-100 shadow-sm">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 h-16 sm:h-20 flex items-center justify-between gap-4">
      <!-- Brand Logo -->
      <a href="#" class="flex items-center gap-3 group">
        <div class="w-10 h-10 sm:w-11 sm:h-11 rounded-2xl bg-gradient-to-br from-brand-orange to-amber-500 flex items-center justify-center text-white shadow-lg shadow-orange-500/30 group-hover:scale-105 transition-transform">
          <svg class="w-6 h-6" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round">
            <path d="M12 2c1 3 2.5 3.5 3.5 4.5A5 5 0 0 1 17 10a5 5 0 1 1-10 0c0-.3 0-.6.1-.9a2 2 0 1 0 3.3-2C8 4.5 11 2 12 2Z"/>
            <path d="M5 19h14"/>
          </svg>
        </div>
        <div>
          <span class="font-display font-extrabold text-xl sm:text-2xl tracking-tight text-brand-charcoal">
            Ashok<span class="text-brand-orange">Devops</span><span class="text-xs align-top bg-brand-charcoal text-white px-1.5 py-0.5 rounded-md ml-0.5 font-mono">b18</span>
          </span>
          <p class="text-[11px] text-gray-500 hidden sm:block leading-none mt-0.5">CI/CD Pipeline of Piping Hot Flavors</p>
        </div>
      </a>

      <!-- Desktop Search Bar -->
      <div class="hidden md:flex flex-1 max-w-md relative">
        <i data-lucide="search" class="w-4 h-4 text-gray-400 absolute left-3.5 top-1/2 -translate-y-1/2"></i>
        <input 
          type="text" 
          id="searchInputDesktop"
          placeholder="Search burgers, dum biryani, wood-fired pizza..." 
          class="w-full pl-10 pr-4 py-2.5 rounded-2xl bg-orange-50/70 border border-orange-200/70 focus:bg-white focus:border-brand-orange focus:ring-2 focus:ring-brand-orange/20 outline-none text-sm transition-all"
        />
      </div>

      <!-- Right Actions: Live Status Pill & Cart Button -->
      <div class="flex items-center gap-2 sm:gap-3">
        <button 
          onclick="copyPromoCode('DEVOPS50')"
          class="hidden xl:inline-flex items-center gap-1.5 px-3 py-1.5 rounded-2xl bg-amber-50 border border-amber-200 text-amber-800 text-xs font-bold hover:bg-amber-100 transition-colors"
          title="Click to copy promo code"
        >
          <span class="w-2 h-2 rounded-full bg-brand-orange animate-pulse"></span>
          <span>50% OFF: <span class="font-mono">DEVOPS50</span></span>
        </button>

        <button 
          id="activeOrderNavBtn"
          onclick="openTrackingModal()"
          class="hidden items-center gap-2 px-3 py-2 rounded-2xl bg-emerald-50 border border-emerald-200 text-emerald-700 text-xs font-bold hover:bg-emerald-100 transition-colors"
        >
          <span class="w-2 h-2 rounded-full bg-emerald-500 animate-ping"></span>
          <span>Live Order</span>
        </button>

        <button 
          id="cartToggleBtn"
          onclick="toggleCart(true)"
          class="relative flex items-center gap-2.5 bg-brand-charcoal hover:bg-brand-orange text-white px-4 py-2.5 rounded-2xl font-semibold text-sm shadow-md transition-all duration-300 active:scale-95"
        >
          <i data-lucide="shopping-bag" class="w-4 h-4 sm:w-5 sm:h-5"></i>
          <span class="hidden sm:inline">My Cart</span>
          <span id="cartBadge" class="bg-brand-amber text-brand-charcoal font-extrabold text-xs px-2 py-0.5 rounded-full min-w-[22px] text-center">
            0
          </span>
        </button>
      </div>
    </div>

    <!-- Mobile Search Bar -->
    <div class="md:hidden px-4 pb-3">
      <div class="relative">
        <i data-lucide="search" class="w-4 h-4 text-gray-400 absolute left-3.5 top-1/2 -translate-y-1/2"></i>
        <input 
          type="text" 
          id="searchInputMobile"
          placeholder="Search dishes, combos, drinks..." 
          class="w-full pl-10 pr-4 py-2 rounded-xl bg-orange-50/80 border border-orange-200/70 focus:bg-white focus:border-brand-orange outline-none text-sm"
        />
      </div>
    </div>
  </header>

  <!-- 2. HERO SECTION WITH ANIMATED FLOATING FOOD ILLUSTRATIONS -->
  <section class="relative overflow-hidden bg-gradient-to-br from-brand-charcoal via-brand-slate to-[#281A14] text-white py-10 sm:py-16 lg:py-20">
    <!-- Decorative Ambient Glows -->
    <div class="absolute -top-24 -left-24 w-72 h-72 bg-brand-orange/25 rounded-full blur-3xl pointer-events-none"></div>
    <div class="absolute -bottom-24 right-10 w-80 h-80 bg-amber-500/20 rounded-full blur-3xl pointer-events-none"></div>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 relative z-10">
      <div class="grid grid-cols-1 lg:grid-cols-12 gap-10 items-center">
        
        <!-- Hero Copy -->
        <div class="lg:col-span-7 space-y-6 text-center lg:text-left">
          <div class="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-full bg-white/10 border border-white/15 text-amber-300 text-xs sm:text-sm font-semibold backdrop-blur-sm">
            <span class="animate-bounce">🚀</span>
            <span>Zero-Downtime Cravings • Deployed Hot in 25 Mins</span>
          </div>

          <h1 class="font-display font-extrabold text-3xl sm:text-5xl lg:text-6xl leading-tight tracking-tight">
            Gourmet Feast, <br class="hidden sm:block" />
            <span class="text-transparent bg-clip-text bg-gradient-to-r from-brand-orange via-amber-400 to-yellow-300">
              Engineered for Flavor.
            </span>
          </h1>

          <p class="text-gray-300 text-sm sm:text-lg max-w-xl mx-auto lg:mx-0 leading-relaxed">
            Welcome to <strong class="text-white">AshokDevopsb18</strong> — where artisanal wood-fired pizzas, double-stacked smash burgers, and royal Hyderabadi dum biryani meet lightning-fast delivery.
          </p>

          <!-- Quick Promo Chips & CTA -->
          <div class="flex flex-wrap items-center justify-center lg:justify-start gap-3 pt-2">
            <a href="#menuSection" class="px-6 py-3.5 rounded-2xl bg-gradient-to-r from-brand-orange to-amber-500 hover:from-orange-600 hover:to-amber-600 text-white font-bold text-sm sm:text-base shadow-lg shadow-orange-600/30 transition-all hover:-translate-y-0.5 flex items-center gap-2">
              <span>Explore Full Menu</span>
              <i data-lucide="arrow-down-right" class="w-4 h-4"></i>
            </a>

            <button onclick="copyPromoCode('DEVOPS50')" class="px-4 py-3.5 rounded-2xl bg-white/10 hover:bg-white/15 border border-dashed border-amber-400/60 text-amber-300 font-mono text-xs sm:text-sm font-bold flex items-center gap-2 transition-all active:scale-95">
              <i data-lucide="ticket" class="w-4 h-4"></i>
              <span>Copy Code: DEVOPS50</span>
            </button>
          </div>

          <!-- Trust Metrics -->
          <div class="grid grid-cols-3 gap-4 pt-4 max-w-md mx-auto lg:mx-0 border-t border-white/10">
            <div>
              <p class="font-display font-extrabold text-xl sm:text-2xl text-white">4.9 ★</p>
              <p class="text-xs text-gray-400">12k+ Foodie Ratings</p>
            </div>
            <div>
              <p class="font-display font-extrabold text-xl sm:text-2xl text-amber-400">25 Mins</p>
              <p class="text-xs text-gray-400">Express Delivery</p>
            </div>
            <div>
              <p class="font-display font-extrabold text-xl sm:text-2xl text-emerald-400">100%</p>
              <p class="text-xs text-gray-400">Freshly Cooked</p>
            </div>
          </div>
        </div>

        <!-- Animated Interactive Floating Real Food Photography Stage -->
        <div class="lg:col-span-5 relative flex items-center justify-center min-h-[300px] sm:min-h-[360px]">
          <!-- Rotating Dashed Orbit Ring -->
          <div class="w-64 h-64 sm:w-80 sm:h-80 rounded-full border-2 border-dashed border-orange-400/35 spin-slow absolute"></div>
          <div class="w-52 h-52 sm:w-64 sm:h-64 rounded-full bg-gradient-to-tr from-brand-orange/35 to-amber-400/25 blur-2xl absolute"></div>

          <!-- Centerpiece Floating Real Gourmet Burger Photograph -->
          <div class="relative z-10 float-1 cursor-pointer group" onclick="quickAddHeroItem()" title="Click to add DevOps Double Smash Burger!">
            <!-- Rising Steam Wisps -->
            <div class="flex justify-center gap-3 mb-1.5">
              <span class="w-1.5 h-5 rounded-full bg-white/45 steam-1"></span>
              <span class="w-1.5 h-7 rounded-full bg-amber-200/55 steam-2"></span>
              <span class="w-1.5 h-5 rounded-full bg-white/45 steam-1"></span>
            </div>

            <div class="w-48 h-48 sm:w-60 sm:h-60 rounded-full p-2 bg-gradient-to-br from-brand-orange via-amber-400 to-orange-600 shadow-[0_24px_40px_rgba(255,90,31,0.45)] group-hover:scale-105 transition-transform duration-300">
              <img 
                src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=900&q=85" 
                alt="DevOps Double Smash Burger"
                onerror="handleImageError(this, 'Smash Burger')"
                class="w-full h-full object-cover rounded-full border-4 border-brand-charcoal/80"
              />
            </div>

            <!-- Floating Interactive Tag -->
            <div class="absolute -bottom-3 left-1/2 -translate-x-1/2 bg-white text-brand-charcoal px-4 py-1.5 rounded-full shadow-xl text-xs font-extrabold whitespace-nowrap flex items-center gap-1.5 border border-orange-200 group-hover:bg-brand-orange group-hover:text-white transition-colors">
              <span class="w-2 h-2 rounded-full bg-brand-orange group-hover:bg-white"></span>
              <span>DevOps Double Smash • ₹249</span>
            </div>
          </div>

          <!-- Orbiting Wood-Fired Pizza Real Photo Badge (Top Left) -->
          <div onclick="selectCategory('Pizza')" class="float-2 cursor-pointer absolute top-1 left-1 sm:left-3 bg-white/15 hover:bg-white/25 backdrop-blur-md border border-white/25 p-2.5 rounded-2xl shadow-xl flex items-center gap-2.5 transition-colors">
            <img 
              src="https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=200&q=80" 
              alt="Wood-Fired Pizza"
              onerror="handleImageError(this, 'Pizza')"
              class="w-10 h-10 rounded-xl object-cover border border-white/40 shrink-0"
            />
            <div class="text-left pr-1">
              <p class="text-xs font-bold text-white leading-tight">Wood-Fired</p>
              <p class="text-[11px] text-amber-300 font-semibold">4.9 ★ Rated</p>
            </div>
          </div>

          <!-- Orbiting Royal Dum Biryani Real Photo Badge (Bottom Right) -->
          <div onclick="selectCategory('Biryani')" class="float-3 cursor-pointer absolute bottom-2 right-0 sm:right-2 bg-white/15 hover:bg-white/25 backdrop-blur-md border border-white/25 p-2.5 rounded-2xl shadow-xl flex items-center gap-2.5 transition-colors">
            <img 
              src="https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?auto=format&fit=crop&w=200&q=80" 
              alt="Royal Hyderabadi Biryani"
              onerror="handleImageError(this, 'Biryani')"
              class="w-10 h-10 rounded-xl object-cover border border-white/40 shrink-0"
            />
            <div class="text-left pr-1">
              <p class="text-xs font-bold text-white leading-tight">Royal Dum</p>
              <p class="text-[11px] text-emerald-300 font-semibold">25 Mins Hot</p>
            </div>
          </div>

          <!-- Orbiting Iced Cold Brew Real Photo Thumbnail (Top Right) -->
          <div onclick="selectCategory('Drinks')" class="float-1 cursor-pointer absolute top-3 right-3 sm:right-6 bg-white/15 hover:bg-white/25 backdrop-blur-md border border-white/25 p-1.5 rounded-2xl shadow-xl transition-colors" title="Explore Chilled Drinks">
            <img 
              src="https://images.unsplash.com/photo-1461023058943-07fcbe16d735?auto=format&fit=crop&w=200&q=80" 
              alt="Roasted Hazelnut Cold Brew"
              onerror="handleImageError(this, 'Drink')"
              class="w-11 h-11 rounded-xl object-cover border border-white/40"
            />
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- SECONDARY SCROLLING LIVE ORDER & TRENDING TICKER STRIP -->
  <div class="bg-amber-100/90 border-b border-amber-200 py-2 overflow-hidden text-xs sm:text-sm text-amber-950 font-medium">
    <div class="animate-ticker-slow flex items-center space-x-10 whitespace-nowrap">
      <div class="flex items-center space-x-10">
        <span class="inline-flex items-center gap-2 font-bold text-red-700">
          <span class="w-2 h-2 rounded-full bg-red-600 animate-ping"></span>
          LIVE: Rahul just ordered Royal Hyderabadi Dum Biryani
        </span>
        <span>• Priya unlocked <strong>FREE Express Delivery</strong> in Madhapur</span>
        <span>• Chef Special <strong>DevOps Double Smash Burger</strong> trending #1 today</span>
        <span>• Deal of the Hour: <strong>20% OFF</strong> Family Combos with <span class="font-mono font-bold underline cursor-pointer" onclick="copyPromoCode('BIRYANI20')">BIRYANI20</span></span>
      </div>
      <div class="flex items-center space-x-10" aria-hidden="true">
        <span class="inline-flex items-center gap-2 font-bold text-red-700">
          <span class="w-2 h-2 rounded-full bg-red-600 animate-ping"></span>
          LIVE: Rahul just ordered Royal Hyderabadi Dum Biryani
        </span>
        <span>• Priya unlocked <strong>FREE Express Delivery</strong> in Madhapur</span>
        <span>• Chef Special <strong>DevOps Double Smash Burger</strong> trending #1 today</span>
        <span>• Deal of the Hour: <strong>20% OFF</strong> Family Combos with <span class="font-mono font-bold underline cursor-pointer" onclick="copyPromoCode('BIRYANI20')">BIRYANI20</span></span>
      </div>
    </div>
  </div>

  <!-- 3. CATEGORY FILTERS, VEG TOGGLE & SORT BAR -->
  <main id="menuSection" class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 sm:py-12">
    <div class="flex flex-col md:flex-row md:items-end justify-between gap-4 mb-6">
      <div>
        <h2 class="font-display font-extrabold text-2xl sm:text-3xl text-brand-charcoal">
          Curated Cravings Menu
        </h2>
        <p class="text-sm text-gray-500 mt-1">Click any dish photo to inspect ingredients &amp; add-ons, or tap <span class="font-semibold text-brand-orange">+ Add</span>.</p>
      </div>

      <!-- Veg Toggle & Sort Dropdown -->
      <div class="flex flex-wrap items-center gap-3 self-start md:self-auto">
        <button 
          id="vegToggleBtn"
          onclick="toggleVegOnly()"
          class="flex items-center gap-2 px-3.5 py-2 rounded-xl bg-white border border-orange-200 text-xs sm:text-sm font-bold text-gray-700 hover:border-emerald-500 transition-all shadow-sm"
        >
          <span class="w-3.5 h-3.5 rounded-xs border border-emerald-600 flex items-center justify-center">
            <span class="w-2 h-2 rounded-full bg-emerald-600"></span>
          </span>
          <span>Pure Veg Only</span>
          <span id="vegToggleDot" class="w-2 h-2 rounded-full bg-gray-300"></span>
        </button>

        <div class="flex items-center gap-2">
          <label for="sortSelect" class="text-xs font-semibold text-gray-500 uppercase tracking-wider">Sort by:</label>
          <select id="sortSelect" onchange="renderMenu()" class="bg-white border border-orange-200 rounded-xl px-3 py-2 text-sm font-semibold text-brand-charcoal focus:border-brand-orange outline-none shadow-sm cursor-pointer">
            <option value="featured">Recommended</option>
            <option value="rating">Highest Rated ★</option>
            <option value="priceLow">Price: Low to High</option>
            <option value="priceHigh">Price: High to Low</option>
            <option value="fast">Fastest Prep Time</option>
          </select>
        </div>
      </div>
    </div>

    <!-- Horizontal Category Pills with Real Food Thumbnails -->
    <div id="categoryBar" class="flex items-center gap-2.5 overflow-x-auto no-scrollbar pb-4 mb-6">
      <!-- Populated dynamically via JS -->
    </div>

    <!-- 4. INTERACTIVE FOOD MENU CARDS GRID -->
    <div id="menuGrid" class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
      <!-- Populated dynamically via JS -->
    </div>

    <!-- Empty Search State -->
    <div id="emptyState" class="hidden text-center py-16 bg-white rounded-3xl border border-orange-100 shadow-sm">
      <div class="w-16 h-16 rounded-2xl bg-orange-100 text-brand-orange flex items-center justify-center mx-auto mb-3">
        <i data-lucide="search-x" class="w-8 h-8"></i>
      </div>
      <h3 class="font-display font-bold text-xl text-brand-charcoal">No matching dishes found</h3>
      <p class="text-sm text-gray-500 mt-1 mb-4">Try clearing your search or switching back to All Categories.</p>
      <button onclick="resetFilters()" class="px-5 py-2.5 rounded-xl bg-brand-orange text-white font-semibold text-sm hover:bg-orange-600 transition-colors">
        Reset Filters
      </button>
    </div>
  </main>

  <!-- FOOTER -->
  <footer class="bg-brand-charcoal text-gray-400 py-10 border-t border-white/10 mt-12">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex flex-col sm:flex-row items-center justify-between gap-4 text-sm">
      <div class="flex items-center gap-2.5">
        <span class="w-8 h-8 rounded-xl bg-brand-orange text-white flex items-center justify-center font-bold">A</span>
        <span class="font-display font-bold text-white text-lg">AshokDevopsb18</span>
      </div>
      <p class="text-xs sm:text-sm text-center">Freshly compiled & delivered hot. Built with ♥ for foodies everywhere.</p>
      <div class="flex items-center gap-4 text-xs">
        <span class="text-emerald-400 font-semibold">● Kitchens Open Now</span>
        <span>FSSAI Certified</span>
      </div>
    </div>
  </footer>

  <!-- FLOATING MOBILE BOTTOM CART BAR (Visible when cart has items) -->
  <div id="mobileCartBar" class="fixed bottom-4 left-4 right-4 z-30 md:hidden hidden">
    <button onclick="toggleCart(true)" class="w-full bg-brand-charcoal text-white px-5 py-3.5 rounded-2xl shadow-2xl border border-white/10 flex items-center justify-between font-bold text-sm">
      <div class="flex items-center gap-2.5">
        <span id="mobileBarCount" class="bg-brand-orange text-white px-2.5 py-0.5 rounded-lg text-xs font-extrabold">0 Items</span>
        <span class="text-gray-300 font-normal">|</span>
        <span id="mobileBarTotal">₹0</span>
      </div>
      <span class="flex items-center gap-1 text-amber-400">
        View Cart <i data-lucide="chevron-right" class="w-4 h-4"></i>
      </span>
    </button>
  </div>

  <!-- 5. SLIDE-OUT SHOPPING CART DRAWER -->
  <div id="cartBackdrop" onclick="toggleCart(false)" class="fixed inset-0 bg-black/60 backdrop-blur-xs z-40 hidden transition-opacity"></div>
  
  <aside id="cartDrawer" class="fixed top-0 right-0 h-full w-full sm:w-[430px] bg-white z-50 shadow-2xl transform translate-x-full transition-transform duration-300 ease-out flex flex-col">
    <!-- Drawer Header -->
    <div class="px-6 py-5 bg-brand-charcoal text-white flex items-center justify-between">
      <div class="flex items-center gap-2.5">
        <i data-lucide="shopping-bag" class="w-5 h-5 text-brand-amber"></i>
        <h3 class="font-display font-bold text-lg">Your Order Cart</h3>
        <span id="drawerCountBadge" class="bg-brand-orange text-white text-xs font-bold px-2 py-0.5 rounded-full">0</span>
      </div>
      <button onclick="toggleCart(false)" class="p-2 rounded-xl bg-white/10 hover:bg-white/20 text-white transition-colors" aria-label="Close Cart">
        <i data-lucide="x" class="w-5 h-5"></i>
      </button>
    </div>

    <!-- Free Delivery Progress Bar -->
    <div class="bg-orange-50 px-6 py-3 border-b border-orange-100">
      <div class="flex items-center justify-between text-xs font-semibold mb-1.5">
        <span id="freeDeliveryText" class="text-brand-charcoal">Add ₹299 more for FREE Express Delivery!</span>
        <span id="freeDeliveryPercent" class="text-brand-orange font-bold">0%</span>
      </div>
      <div class="w-full h-2 bg-orange-200/70 rounded-full overflow-hidden">
        <div id="freeDeliveryBar" class="h-full bg-gradient-to-r from-brand-orange to-amber-500 rounded-full transition-all duration-500" style="width: 0%"></div>
      </div>
    </div>

    <!-- Cart Items List -->
    <div id="cartItemsContainer" class="flex-1 overflow-y-auto px-6 py-4 space-y-4">
      <!-- Populated dynamically -->
    </div>

    <!-- Cart Footer: Promo Code + Totals + Checkout -->
    <div id="cartFooter" class="border-t border-gray-200 bg-gray-50/90 px-6 py-5 space-y-4">
      <!-- Promo Code Input -->
      <div>
        <div class="flex gap-2">
          <div class="relative flex-1">
            <i data-lucide="tag" class="w-4 h-4 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2"></i>
            <input 
              type="text" 
              id="promoInput" 
              placeholder="Promo code (e.g. DEVOPS50)" 
              class="w-full pl-9 pr-3 py-2 rounded-xl bg-white border border-gray-300 focus:border-brand-orange outline-none text-xs font-mono uppercase"
            />
          </div>
          <button onclick="applyPromoCode()" class="px-4 py-2 rounded-xl bg-brand-charcoal hover:bg-brand-orange text-white text-xs font-bold transition-colors">
            Apply
          </button>
        </div>
        <p id="promoFeedback" class="text-xs mt-1.5 hidden"></p>
      </div>

      <!-- Bill Breakdown -->
      <div class="space-y-1.5 text-sm border-t border-gray-200 pt-3">
        <div class="flex justify-between text-gray-600">
          <span>Item Subtotal</span>
          <span id="billSubtotal" class="font-semibold text-brand-charcoal">₹0</span>
        </div>
        <div id="discountRow" class="flex justify-between text-emerald-600 hidden">
          <span>Promo Discount (<span id="appliedPromoLabel"></span>)</span>
          <span id="billDiscount" class="font-semibold">-₹0</span>
        </div>
        <div class="flex justify-between text-gray-600">
          <span>GST & Packaging (5%)</span>
          <span id="billTax" class="font-semibold text-brand-charcoal">₹0</span>
        </div>
        <div class="flex justify-between text-gray-600">
          <span>Delivery Partner Fee</span>
          <span id="billDelivery" class="font-semibold text-brand-charcoal">₹35</span>
        </div>
        <div class="flex justify-between text-base font-extrabold text-brand-charcoal pt-2 border-t border-dashed border-gray-300">
          <span>Grand Total</span>
          <span id="billGrandTotal" class="text-brand-orange text-lg">₹0</span>
        </div>
      </div>

      <!-- Place Order CTA -->
      <button 
        id="checkoutBtn"
        onclick="placeOrder()"
        class="w-full py-3.5 rounded-2xl bg-gradient-to-r from-brand-orange to-amber-500 hover:from-orange-600 hover:to-amber-600 text-white font-extrabold text-sm sm:text-base shadow-lg shadow-orange-500/30 transition-all active:scale-[0.98] flex items-center justify-center gap-2"
      >
        <span>Place Express Order</span>
        <i data-lucide="arrow-right" class="w-4 h-4"></i>
      </button>
    </div>
  </aside>

  <!-- 6. ANIMATED ORDER CONFIRMATION & LIVE TRACKING MODAL -->
  <div id="trackingModal" class="fixed inset-0 bg-black/70 backdrop-blur-sm z-50 hidden flex items-center justify-center p-4">
    <div class="bg-white rounded-3xl max-w-lg w-full overflow-hidden shadow-2xl border border-orange-100 animate-[fadeIn_0.25s_ease-out]">
      <!-- Modal Top Banner -->
      <div class="bg-gradient-to-r from-brand-charcoal via-brand-slate to-brand-charcoal text-white p-6 text-center relative">
        <button onclick="closeTrackingModal()" class="absolute top-4 right-4 p-2 rounded-xl bg-white/10 hover:bg-white/20 text-white transition-colors">
          <i data-lucide="x" class="w-4 h-4"></i>
        </button>

        <div class="w-16 h-16 rounded-2xl bg-emerald-500/20 border border-emerald-400/40 text-emerald-400 flex items-center justify-center mx-auto mb-3 animate-bounce">
          <i data-lucide="bike" class="w-8 h-8"></i>
        </div>
        <span class="inline-block px-3 py-1 rounded-full bg-brand-orange/20 border border-brand-orange/40 text-amber-300 text-xs font-mono font-bold mb-1">
          ORDER #<span id="orderIdDisplay">ADB18-8492</span>
        </span>
        <h3 class="font-display font-extrabold text-2xl">Order Deployed to Kitchen!</h3>
        <p class="text-xs text-gray-300 mt-1">Estimated arrival at your doorstep in <strong class="text-amber-400">25 minutes</strong></p>
      </div>

      <!-- Live Progress Stepper -->
      <div class="p-6 space-y-6">
        <!-- Animated Progress Bar -->
        <div>
          <div class="flex justify-between text-xs font-bold text-gray-500 mb-2">
            <span id="trackingStatusHeadline" class="text-brand-orange">Step 1/4: Order Confirmed</span>
            <span id="trackingEtaBadge" class="text-emerald-600">On Schedule</span>
          </div>
          <div class="w-full h-2.5 bg-gray-100 rounded-full overflow-hidden">
            <div id="trackingProgressBar" class="h-full bg-gradient-to-r from-brand-orange via-amber-500 to-emerald-500 rounded-full transition-all duration-700" style="width: 25%"></div>
          </div>
        </div>

        <!-- 4 Live Milestones -->
        <div class="space-y-4">
          <div id="step-1" class="flex items-center gap-3.5">
            <div class="w-9 h-9 rounded-xl bg-emerald-500 text-white flex items-center justify-center font-bold shadow-sm shrink-0">✓</div>
            <div class="flex-1">
              <p class="text-sm font-bold text-brand-charcoal">Order Confirmed & Payment Verified</p>
              <p class="text-xs text-gray-500">Ticket assigned to AshokDevopsb18 Cloud Kitchen</p>
            </div>
            <span class="text-[11px] font-mono text-emerald-600 font-bold">DONE</span>
          </div>

          <div id="step-2" class="flex items-center gap-3.5 opacity-50 transition-opacity">
            <div class="step-icon w-9 h-9 rounded-xl bg-gray-200 text-gray-600 flex items-center justify-center font-bold shrink-0">
              <i data-lucide="chef-hat" class="w-4 h-4"></i>
            </div>
            <div class="flex-1">
              <p class="text-sm font-bold text-brand-charcoal">Chef Preparing Your Feast</p>
              <p class="text-xs text-gray-500">Fresh ingredients sizzling on the grill</p>
            </div>
            <span class="step-tag text-[11px] font-mono text-gray-400 font-bold">NEXT</span>
          </div>

          <div id="step-3" class="flex items-center gap-3.5 opacity-50 transition-opacity">
            <div class="step-icon w-9 h-9 rounded-xl bg-gray-200 text-gray-600 flex items-center justify-center font-bold shrink-0">
              <i data-lucide="navigation" class="w-4 h-4"></i>
            </div>
            <div class="flex-1">
              <p class="text-sm font-bold text-brand-charcoal">Out for Express Delivery</p>
              <p class="text-xs text-gray-500">Rider <strong class="text-brand-charcoal">Vikram R.</strong> picked up your hot bag</p>
            </div>
            <span class="step-tag text-[11px] font-mono text-gray-400 font-bold">PENDING</span>
          </div>

          <div id="step-4" class="flex items-center gap-3.5 opacity-50 transition-opacity">
            <div class="step-icon w-9 h-9 rounded-xl bg-gray-200 text-gray-600 flex items-center justify-center font-bold shrink-0">
              <i data-lucide="package-check" class="w-4 h-4"></i>
            </div>
            <div class="flex-1">
              <p class="text-sm font-bold text-brand-charcoal">Delivered Hot &amp; Fresh!</p>
              <p class="text-xs text-gray-500">Enjoy your meal from AshokDevopsb18</p>
            </div>
            <span class="step-tag text-[11px] font-mono text-gray-400 font-bold">PENDING</span>
          </div>
        </div>

        <!-- Order Summary Pill & Action -->
        <div class="bg-orange-50 rounded-2xl p-3.5 flex items-center justify-between border border-orange-100">
          <div>
            <p class="text-xs text-gray-500">Total Paid</p>
            <p id="modalPaidAmount" class="font-display font-extrabold text-lg text-brand-charcoal">₹0</p>
          </div>
          <button onclick="closeTrackingModal()" class="px-5 py-2.5 rounded-xl bg-brand-charcoal hover:bg-brand-orange text-white text-xs font-bold transition-colors">
            Continue Browsing
          </button>
        </div>
      </div>
    </div>
  </div>

  <!-- DISH QUICK-VIEW MODAL (High-Res Photo, Nutrition, Spice Level & Add-ons) -->
  <div id="quickViewModal" class="fixed inset-0 bg-black/70 backdrop-blur-sm z-50 hidden flex items-center justify-center p-4" onclick="if(event.target === this) closeQuickView()">
    <div id="quickViewContent" class="bg-white rounded-3xl max-w-xl w-full overflow-hidden shadow-2xl border border-orange-100">
      <!-- Populated dynamically via JS -->
    </div>
  </div>

  <!-- TOAST NOTIFICATION CONTAINER -->
  <div id="toastContainer" class="fixed bottom-5 right-5 z-50 flex flex-col gap-2 pointer-events-none"></div>

  <!-- APPLICATION LOGIC -->
  <script>
    // =========================================================================
    // 1. MENU DATASET (Real High-Resolution Unsplash Food Photography)
    // =========================================================================
    function handleImageError(imgEl, label) {
      imgEl.onerror = null;
      const safeText = encodeURIComponent(label || 'AshokDevopsb18');
      imgEl.src = `https://placehold.co/600x450/FF5A1F/FFFFFF?text=${safeText}`;
    }

    const CATEGORIES = [
      { id: 'All', label: 'All Cravings', thumb: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=160&q=80' },
      { id: 'Burgers', label: 'Burgers', thumb: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=160&q=80' },
      { id: 'Pizza', label: 'Pizza', thumb: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=160&q=80' },
      { id: 'Biryani', label: 'Biryani', thumb: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?auto=format&fit=crop&w=160&q=80' },
      { id: 'Desserts', label: 'Desserts', thumb: 'https://images.unsplash.com/photo-1624353365286-3f8d62daad51?auto=format&fit=crop&w=160&q=80' },
      { id: 'Drinks', label: 'Drinks', thumb: 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?auto=format&fit=crop&w=160&q=80' },
      { id: 'Combos', label: 'Combos', thumb: 'https://images.unsplash.com/photo-1594212699903-ec8a3eca50f5?auto=format&fit=crop&w=160&q=80' }
    ];

    const MENU_ITEMS = [
      {
        id: 1,
        name: 'DevOps Double Smash Burger',
        category: 'Burgers',
        price: 249,
        rating: 4.9,
        reviews: 420,
        prepTime: 15,
        isVeg: false,
        calories: '680 kcal',
        spiceLevel: 'Medium',
        badge: 'Bestseller',
        badgeColor: 'bg-brand-orange text-white',
        image: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=800&q=85',
        addons: ['Extra Aged Cheddar (+₹40)', 'Crispy Jalapeños (+₹25)', 'Truffle Mayo Dip (+₹35)'],
        description: 'Double seared patties, molten aged cheddar, caramelized onions & smoky chipotle aioli on toasted brioche.'
      },
      {
        id: 2,
        name: 'Crispy Paneer Tikka Burger',
        category: 'Burgers',
        price: 219,
        rating: 4.8,
        reviews: 310,
        prepTime: 14,
        isVeg: true,
        calories: '560 kcal',
        spiceLevel: 'Medium-Hot',
        badge: 'Chef Special',
        badgeColor: 'bg-emerald-600 text-white',
        image: 'https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=800&q=85',
        addons: ['Extra Cheese Slice (+₹30)', 'Mint Chutney Mayo (+₹20)', 'Peri-Peri Fries (+₹79)'],
        description: 'Tandoori spiced crunchy cottage cheese steak, mint mayo, pickled jalapeños & crisp iceberg lettuce.'
      },
      {
        id: 3,
        name: 'Inferno Pepperoni Wood-Fired Pizza',
        category: 'Pizza',
        price: 399,
        rating: 4.9,
        reviews: 540,
        prepTime: 20,
        isVeg: false,
        calories: '840 kcal',
        spiceLevel: 'Hot',
        badge: 'Hot & Spicy',
        badgeColor: 'bg-red-600 text-white',
        image: 'https://images.unsplash.com/photo-1628840042765-356cda07504e?auto=format&fit=crop&w=800&q=85',
        addons: ['Cheese Burst Crust (+₹80)', 'Hot Honey Drizzle (+₹35)', 'Chili Oregano Pack (+₹15)'],
        description: 'Hand-stretched 11-inch sourdough crust, San Marzano tomato sauce, mozzarella fior di latte & crispy pepperoni.'
      },
      {
        id: 4,
        name: 'Truffle Mushroom Margherita',
        category: 'Pizza',
        price: 359,
        rating: 4.7,
        reviews: 215,
        prepTime: 18,
        isVeg: true,
        calories: '720 kcal',
        spiceLevel: 'Mild',
        badge: 'Artisanal',
        badgeColor: 'bg-amber-500 text-brand-charcoal',
        image: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?auto=format&fit=crop&w=800&q=85',
        addons: ['Extra Bocconcini (+₹60)', 'Roasted Garlic Cloves (+₹25)', 'Pesto Swirl (+₹40)'],
        description: 'Roasted wild mushrooms, fresh basil leaves, bocconcini cheese & aromatic white truffle oil drizzle.'
      },
      {
        id: 5,
        name: 'Royal Hyderabadi Chicken Dum Biryani',
        category: 'Biryani',
        price: 329,
        rating: 5.0,
        reviews: 890,
        prepTime: 22,
        isVeg: false,
        calories: '790 kcal',
        spiceLevel: 'Spicy',
        badge: '#1 Ordered',
        badgeColor: 'bg-brand-charcoal text-amber-400',
        image: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?auto=format&fit=crop&w=800&q=85',
        addons: ['Extra Mirchi Ka Salan (+₹30)', 'Boiled Masala Egg (+₹25)', 'Double Roasted Cashews (+₹45)'],
        description: 'Aged long-grain basmati slow-cooked on dum with saffron, caramelized birista, tender chicken, mirchi salan & raita.'
      },
      {
        id: 6,
        name: 'Subz Nizami Paneer & Jackfruit Biryani',
        category: 'Biryani',
        price: 289,
        rating: 4.8,
        reviews: 275,
        prepTime: 20,
        isVeg: true,
        calories: '650 kcal',
        spiceLevel: 'Medium',
        badge: 'Aromatic',
        badgeColor: 'bg-emerald-600 text-white',
        image: 'https://images.unsplash.com/photo-1589302168068-964664d93dc0?auto=format&fit=crop&w=800&q=85',
        addons: ['Burani Garlic Raita (+₹30)', 'Extra Paneer Cubes (+₹55)', 'Gulab Jamun (1 Pc) (+₹40)'],
        description: 'Fragrant saffron basmati layered with spiced paneer cubes, tender jackfruit, roasted cashews & mint.'
      },
      {
        id: 7,
        name: 'Belgian Dark Chocolate Lava Cake',
        category: 'Desserts',
        price: 159,
        rating: 4.9,
        reviews: 460,
        prepTime: 10,
        isVeg: true,
        calories: '430 kcal',
        spiceLevel: 'Sweet',
        badge: 'Warm & Gooey',
        badgeColor: 'bg-purple-600 text-white',
        image: 'https://images.unsplash.com/photo-1624353365286-3f8d62daad51?auto=format&fit=crop&w=800&q=85',
        addons: ['Vanilla Bean Scoop (+₹45)', 'Roasted Hazelnut Crunch (+₹30)'],
        description: '70% single-origin Belgian dark chocolate cake with an oozing molten fudge center & vanilla bean dust.'
      },
      {
        id: 8,
        name: 'Berry Pistachio Tres Leches Pastry',
        category: 'Desserts',
        price: 189,
        rating: 4.8,
        reviews: 195,
        prepTime: 8,
        isVeg: true,
        calories: '390 kcal',
        spiceLevel: 'Sweet',
        badge: 'Fusion Hit',
        badgeColor: 'bg-brand-orange text-white',
        image: 'https://images.unsplash.com/photo-1565958011703-44f9829ba187?auto=format&fit=crop&w=800&q=85',
        addons: ['Extra Saffron Milk (+₹25)', 'Iranian Pistachio Dust (+₹35)'],
        description: 'Ultra-soft sponge soaked in cardamom-saffron reduced milk, topped with whipped cream & Iranian pistachios.'
      },
      {
        id: 9,
        name: 'Mango Alphonso Citrus Cooler',
        category: 'Drinks',
        price: 119,
        rating: 4.7,
        reviews: 180,
        prepTime: 5,
        isVeg: true,
        calories: '165 kcal',
        spiceLevel: 'Refreshing',
        badge: 'Chilled',
        badgeColor: 'bg-sky-600 text-white',
        image: 'https://images.unsplash.com/photo-1546173159-315724a31696?auto=format&fit=crop&w=800&q=85',
        addons: ['Popping Boba Pearls (+₹35)', 'Extra Fresh Mint (+₹10)'],
        description: 'Ratnagiri Alphonso mango puree shaken with fresh lime, mint leaves, sparkling soda & a subtle chili-salt rim.'
      },
      {
        id: 10,
        name: 'Roasted Hazelnut Iced Cold Brew',
        category: 'Drinks',
        price: 149,
        rating: 4.9,
        reviews: 340,
        prepTime: 5,
        isVeg: true,
        calories: '140 kcal',
        spiceLevel: 'Bold',
        badge: 'Energy Boost',
        badgeColor: 'bg-brand-charcoal text-white',
        image: 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?auto=format&fit=crop&w=800&q=85',
        addons: ['Oat Milk Upgrade (+₹30)', 'Extra Espresso Shot (+₹40)'],
        description: '18-hour steeped Chikmagalur Arabica cold brew over crystal ice with velvety roasted hazelnut cream.'
      },
      {
        id: 11,
        name: 'Full-Stack Feast Combo (For 2)',
        category: 'Combos',
        price: 549,
        rating: 4.9,
        reviews: 512,
        prepTime: 22,
        isVeg: false,
        calories: '1420 kcal',
        spiceLevel: 'Medium',
        badge: 'Save ₹140',
        badgeColor: 'bg-emerald-600 text-white',
        image: 'https://images.unsplash.com/photo-1594212699903-ec8a3eca50f5?auto=format&fit=crop&w=800&q=85',
        addons: ['Upgrade to Large Fries (+₹49)', 'Add Extra Lava Cake (+₹129)'],
        description: '2 DevOps Smash Burgers + Peri-Peri Loaded Fries + 2 Chilled Cold Brews + 1 Choco Lava Cake.'
      },
      {
        id: 12,
        name: 'Weekend Pizza & Wings Party Box',
        category: 'Combos',
        price: 649,
        rating: 4.8,
        reviews: 290,
        prepTime: 25,
        isVeg: false,
        calories: '1680 kcal',
        spiceLevel: 'Medium-Hot',
        badge: 'Value Pack',
        badgeColor: 'bg-brand-orange text-white',
        image: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=800&q=85',
        addons: ['Cheesy Jalapeño Dip (+₹35)', 'Extra 4 BBQ Wings (+₹139)'],
        description: '1 Large Wood-Fired Pizza + 6 Honey BBQ Chicken Wings + Garlic Breadsticks + 2 Mango Coolers.'
      }
    ];

    // =========================================================================
    // 2. APPLICATION STATE
    // =========================================================================
    let selectedCategory = 'All';
    let vegOnly = false;
    let searchQuery = '';
    let cart = []; // Array of { ...item, qty }
    let appliedPromo = null; // { code, type: 'percent'|'flat', value, maxDiscount }
    let trackingTimer = null;
    let lastPaidTotal = 0;

    const PROMO_CODES = {
      'DEVOPS50': { code: 'DEVOPS50', type: 'percent', value: 50, maxDiscount: 150, desc: '50% OFF up to ₹150' },
      'BIRYANI20': { code: 'BIRYANI20', type: 'percent', value: 20, maxDiscount: 120, desc: '20% OFF up to ₹120' },
      'ASHOK100': { code: 'ASHOK100', type: 'flat', value: 100, maxDiscount: 100, desc: 'Flat ₹100 OFF' }
    };

    // =========================================================================
    // 3. INITIALIZATION & EVENT LISTENERS
    // =========================================================================
    document.addEventListener('DOMContentLoaded', () => {
      renderCategories();
      renderMenu();
      updateCartUI();
      lucide.createIcons();

      // Search Listeners (Desktop & Mobile Synced)
      const desktopSearch = document.getElementById('searchInputDesktop');
      const mobileSearch = document.getElementById('searchInputMobile');

      const handleSearch = (e) => {
        searchQuery = e.target.value.trim().toLowerCase();
        desktopSearch.value = e.target.value;
        mobileSearch.value = e.target.value;
        renderMenu();
      };

      desktopSearch.addEventListener('input', handleSearch);
      mobileSearch.addEventListener('input', handleSearch);
    });

    // =========================================================================
    // 4. RENDER CATEGORIES & MENU CARDS
    // =========================================================================
    function renderCategories() {
      const bar = document.getElementById('categoryBar');
      bar.innerHTML = CATEGORIES.map(cat => {
        const isActive = selectedCategory === cat.id;
        return `
          <button 
            onclick="selectCategory('${cat.id}')"
            class="flex items-center gap-2.5 pl-2 pr-4 py-1.5 rounded-2xl text-sm font-bold whitespace-nowrap transition-all duration-200 shrink-0 ${
              isActive 
                ? 'bg-brand-charcoal text-white shadow-md scale-[1.02]' 
                : 'bg-white text-gray-700 hover:bg-orange-100/70 border border-orange-100'
            }"
          >
            <img 
              src="${cat.thumb}" 
              alt="${cat.label}" 
              onerror="handleImageError(this, '${cat.label}')"
              class="w-7 h-7 rounded-xl object-cover border ${isActive ? 'border-brand-orange' : 'border-orange-100'}"
            />
            <span>${cat.label}</span>
          </button>
        `;
      }).join('');
    }

    function selectCategory(catId) {
      selectedCategory = catId;
      renderCategories();
      renderMenu();
    }

    function toggleVegOnly() {
      vegOnly = !vegOnly;
      const btn = document.getElementById('vegToggleBtn');
      const dot = document.getElementById('vegToggleDot');
      if (vegOnly) {
        btn.classList.add('border-emerald-600', 'bg-emerald-50', 'text-emerald-800');
        dot.classList.remove('bg-gray-300');
        dot.classList.add('bg-emerald-600', 'animate-pulse');
      } else {
        btn.classList.remove('border-emerald-600', 'bg-emerald-50', 'text-emerald-800');
        dot.classList.remove('bg-emerald-600', 'animate-pulse');
        dot.classList.add('bg-gray-300');
      }
      renderMenu();
    }

    function resetFilters() {
      selectedCategory = 'All';
      vegOnly = false;
      searchQuery = '';
      document.getElementById('searchInputDesktop').value = '';
      document.getElementById('searchInputMobile').value = '';
      document.getElementById('sortSelect').value = 'featured';
      const btn = document.getElementById('vegToggleBtn');
      const dot = document.getElementById('vegToggleDot');
      btn.classList.remove('border-emerald-600', 'bg-emerald-50', 'text-emerald-800');
      dot.classList.remove('bg-emerald-600', 'animate-pulse');
      dot.classList.add('bg-gray-300');
      renderCategories();
      renderMenu();
    }

    function renderMenu() {
      const grid = document.getElementById('menuGrid');
      const emptyState = document.getElementById('emptyState');
      const sortBy = document.getElementById('sortSelect').value;

      // Filter
      let filtered = MENU_ITEMS.filter(item => {
        const matchesCat = selectedCategory === 'All' || item.category === selectedCategory;
        const matchesVeg = !vegOnly || item.isVeg;
        const matchesQuery = !searchQuery || 
          item.name.toLowerCase().includes(searchQuery) || 
          item.description.toLowerCase().includes(searchQuery) ||
          item.category.toLowerCase().includes(searchQuery);
        return matchesCat && matchesVeg && matchesQuery;
      });

      // Sort
      if (sortBy === 'rating') filtered.sort((a, b) => b.rating - a.rating);
      if (sortBy === 'priceLow') filtered.sort((a, b) => a.price - b.price);
      if (sortBy === 'priceHigh') filtered.sort((a, b) => b.price - a.price);
      if (sortBy === 'fast') filtered.sort((a, b) => a.prepTime - b.prepTime);

      if (filtered.length === 0) {
        grid.innerHTML = '';
        emptyState.classList.remove('hidden');
        return;
      }

      emptyState.classList.add('hidden');

      grid.innerHTML = filtered.map(item => {
        const inCart = cart.find(c => c.id === item.id);
        return `
          <article class="food-card bg-white rounded-3xl border border-orange-100/90 shadow-sm hover:shadow-xl hover:shadow-orange-500/10 overflow-hidden flex flex-col justify-between">
            <div>
              <!-- Real High-Resolution Food Photography Stage -->
              <div class="relative h-48 img-shimmer overflow-hidden cursor-pointer group" onclick="openQuickView(${item.id})">
                <img 
                  src="${item.image}" 
                  alt="${item.name}"
                  loading="lazy"
                  onerror="handleImageError(this, '${item.name}')"
                  class="food-visual w-full h-full object-cover"
                />
                <!-- Subtle Bottom Vignette for Pill Readability -->
                <div class="absolute inset-0 bg-gradient-to-t from-black/55 via-transparent to-black/15 pointer-events-none"></div>

                <!-- Top Left Badge -->
                <span class="absolute top-3 left-3 px-2.5 py-1 rounded-xl text-[11px] font-extrabold shadow-sm ${item.badgeColor}">
                  ${item.badge}
                </span>

                <!-- Top Right Veg/Non-Veg Indicator -->
                <span class="absolute top-3 right-3 w-6 h-6 rounded-lg bg-white/95 backdrop-blur-xs flex items-center justify-center shadow-sm" title="${item.isVeg ? 'Pure Veg' : 'Non-Veg'}">
                  <span class="w-3 h-3 rounded-xs border ${item.isVeg ? 'border-emerald-600' : 'border-red-600'} flex items-center justify-center">
                    <span class="w-1.5 h-1.5 rounded-full ${item.isVeg ? 'bg-emerald-600' : 'bg-red-600'}"></span>
                  </span>
                </span>

                <!-- Bottom Left Prep Time Pill -->
                <div class="absolute bottom-2.5 left-3 bg-white/95 backdrop-blur-xs px-2.5 py-1 rounded-lg text-[11px] font-bold text-gray-800 flex items-center gap-1 shadow-xs">
                  <i data-lucide="clock" class="w-3 h-3 text-brand-orange"></i>
                  <span>${item.prepTime} mins</span>
                </div>

                <!-- Bottom Right Rating Pill -->
                <div class="absolute bottom-2.5 right-3 bg-brand-charcoal/90 backdrop-blur-xs text-white px-2.5 py-1 rounded-lg text-[11px] font-bold flex items-center gap-1 shadow-xs">
                  <span class="text-amber-400">★</span>
                  <span>${item.rating.toFixed(1)}</span>
                  <span class="text-gray-300 font-normal">(${item.reviews})</span>
                </div>
              </div>

              <!-- Card Content -->
              <div class="p-5 pb-3">
                <div class="flex items-center justify-between text-[11px] font-bold uppercase tracking-wider text-brand-orange mb-1">
                  <span>${item.category}</span>
                  <span class="text-gray-400 font-medium normal-case">${item.calories}</span>
                </div>
                <h3 onclick="openQuickView(${item.id})" class="font-display font-bold text-lg text-brand-charcoal hover:text-brand-orange cursor-pointer transition-colors leading-snug line-clamp-1">${item.name}</h3>
                <p class="text-xs text-gray-500 mt-1.5 line-clamp-2 leading-relaxed">${item.description}</p>
              </div>
            </div>

            <!-- Price & Add to Cart Action -->
            <div class="px-5 pb-5 pt-2 flex items-center justify-between gap-3">
              <div>
                <span class="text-[11px] text-gray-400 block leading-none">Price</span>
                <span class="font-display font-extrabold text-xl text-brand-charcoal">₹${item.price}</span>
              </div>

              ${inCart ? `
                <div class="flex items-center gap-2 bg-orange-50 border border-brand-orange/30 rounded-2xl p-1">
                  <button onclick="updateQty(${item.id}, -1)" class="w-8 h-8 rounded-xl bg-white hover:bg-brand-orange hover:text-white text-brand-charcoal font-extrabold flex items-center justify-center shadow-xs transition-colors">−</button>
                  <span class="w-6 text-center font-extrabold text-sm text-brand-charcoal">${inCart.qty}</span>
                  <button onclick="updateQty(${item.id}, 1)" class="w-8 h-8 rounded-xl bg-brand-orange text-white font-extrabold flex items-center justify-center shadow-xs hover:bg-orange-600 transition-colors">+</button>
                </div>
              ` : `
                <button 
                  onclick="addToCart(${item.id}, event)"
                  class="px-4 py-2.5 rounded-2xl bg-brand-charcoal hover:bg-brand-orange text-white font-bold text-xs sm:text-sm shadow-sm transition-all duration-200 active:scale-90 flex items-center gap-1.5"
                >
                  <span>+ Add</span>
                </button>
              `}
            </div>
          </article>
        `;
      }).join('');

      if (window.lucide) lucide.createIcons();
    }

    // =========================================================================
    // 4B. DISH QUICK-VIEW MODAL
    // =========================================================================
    function openQuickView(itemId) {
      const item = MENU_ITEMS.find(m => m.id === itemId);
      if (!item) return;

      const modal = document.getElementById('quickViewModal');
      const content = document.getElementById('quickViewContent');

      content.innerHTML = `
        <div class="relative h-60 sm:h-72 img-shimmer">
          <img 
            src="${item.image}" 
            alt="${item.name}"
            onerror="handleImageError(this, '${item.name}')"
            class="w-full h-full object-cover"
          />
          <div class="absolute inset-0 bg-gradient-to-t from-black/75 via-black/20 to-transparent"></div>
          <button onclick="closeQuickView()" class="absolute top-4 right-4 w-9 h-9 rounded-xl bg-black/50 hover:bg-black/80 text-white flex items-center justify-center backdrop-blur-xs transition-colors">
            <i data-lucide="x" class="w-5 h-5"></i>
          </button>
          <div class="absolute bottom-4 left-6 right-6 text-white">
            <div class="flex items-center gap-2 mb-1.5">
              <span class="px-2.5 py-0.5 rounded-lg text-[11px] font-extrabold ${item.badgeColor}">${item.badge}</span>
              <span class="px-2.5 py-0.5 rounded-lg bg-white/20 backdrop-blur-xs text-[11px] font-bold">★ ${item.rating.toFixed(1)} (${item.reviews} reviews)</span>
            </div>
            <h3 class="font-display font-extrabold text-2xl sm:text-3xl leading-tight">${item.name}</h3>
          </div>
        </div>

        <div class="p-6 space-y-5">
          <p class="text-sm text-gray-600 leading-relaxed">${item.description}</p>

          <!-- Nutritional & Prep Highlights -->
          <div class="grid grid-cols-3 gap-3 bg-orange-50/80 p-3.5 rounded-2xl border border-orange-100 text-center">
            <div>
              <p class="text-[11px] text-gray-500 uppercase font-semibold">Prep Time</p>
              <p class="text-sm font-extrabold text-brand-charcoal mt-0.5">${item.prepTime} Mins</p>
            </div>
            <div class="border-x border-orange-200/70">
              <p class="text-[11px] text-gray-500 uppercase font-semibold">Energy</p>
              <p class="text-sm font-extrabold text-brand-charcoal mt-0.5">${item.calories}</p>
            </div>
            <div>
              <p class="text-[11px] text-gray-500 uppercase font-semibold">Flavor Profile</p>
              <p class="text-sm font-extrabold text-brand-orange mt-0.5">${item.spiceLevel}</p>
            </div>
          </div>

          <!-- Chef Recommended Add-ons -->
          <div>
            <p class="text-xs font-bold uppercase tracking-wider text-gray-400 mb-2">Popular Customizations (Included on Request)</p>
            <div class="flex flex-wrap gap-2">
              ${item.addons.map(addon => `
                <span class="px-3 py-1.5 rounded-xl bg-gray-100 text-gray-700 text-xs font-semibold border border-gray-200">
                  + ${addon}
                </span>
              `).join('')}
            </div>
          </div>

          <div class="pt-3 border-t border-gray-100 flex items-center justify-between gap-4">
            <div>
              <span class="text-xs text-gray-400 block">Total Price</span>
              <span class="font-display font-extrabold text-2xl text-brand-charcoal">₹${item.price}</span>
            </div>
            <button 
              onclick="addToCart(${item.id}, event); closeQuickView();"
              class="px-6 py-3.5 rounded-2xl bg-gradient-to-r from-brand-orange to-amber-500 hover:from-orange-600 hover:to-amber-600 text-white font-extrabold text-sm shadow-lg shadow-orange-500/30 transition-all active:scale-95 flex items-center gap-2"
            >
              <i data-lucide="shopping-bag" class="w-4 h-4"></i>
              <span>Add to Cart • ₹${item.price}</span>
            </button>
          </div>
        </div>
      `;

      modal.classList.remove('hidden');
      if (window.lucide) lucide.createIcons();
    }

    function closeQuickView() {
      document.getElementById('quickViewModal').classList.add('hidden');
    }

    // =========================================================================
    // 5. CART MANAGEMENT & FLY-TO-CART REAL THUMBNAIL ANIMATION
    // =========================================================================
    function quickAddHeroItem() {
      addToCart(1, null);
    }

    function addToCart(itemId, event) {
      const item = MENU_ITEMS.find(m => m.id === itemId);
      if (!item) return;

      const existing = cart.find(c => c.id === itemId);
      if (existing) {
        existing.qty += 1;
      } else {
        cart.push({ ...item, qty: 1 });
      }

      // Trigger fly-to-cart circular real food thumbnail if click coordinates exist
      if (event && event.clientX && event.clientY) {
        spawnFlyParticle(item.image, event.clientX, event.clientY);
      }

      // Bounce header cart button
      const cartBtn = document.getElementById('cartToggleBtn');
      cartBtn.classList.remove('cart-bump');
      void cartBtn.offsetWidth; // trigger reflow
      cartBtn.classList.add('cart-bump');

      renderMenu();
      updateCartUI();
      showToast(`Added <strong>${item.name}</strong> to cart!`);
    }

    function spawnFlyParticle(imageUrl, startX, startY) {
      const targetBtn = document.getElementById('cartToggleBtn');
      const targetRect = targetBtn.getBoundingClientRect();

      const particle = document.createElement('img');
      particle.src = imageUrl;
      particle.className = 'fly-particle w-12 h-12 rounded-full object-cover border-2 border-brand-orange shadow-xl';
      particle.style.left = `${startX - 24}px`;
      particle.style.top = `${startY - 24}px`;
      particle.style.transform = 'scale(1.1)';
      particle.style.opacity = '1';

      document.body.appendChild(particle);

      requestAnimationFrame(() => {
        particle.style.left = `${targetRect.left + targetRect.width / 2 - 12}px`;
        particle.style.top = `${targetRect.top + targetRect.height / 2 - 12}px`;
        particle.style.transform = 'scale(0.25) rotate(360deg)';
        particle.style.opacity = '0.2';
      });

      setTimeout(() => {
        particle.remove();
      }, 660);
    }

    function updateQty(itemId, delta) {
      const index = cart.findIndex(c => c.id === itemId);
      if (index === -1) return;

      cart[index].qty += delta;
      if (cart[index].qty <= 0) {
        cart.splice(index, 1);
      }

      renderMenu();
      updateCartUI();
    }

    function clearCart() {
      cart = [];
      appliedPromo = null;
      document.getElementById('promoInput').value = '';
      document.getElementById('promoFeedback').classList.add('hidden');
      renderMenu();
      updateCartUI();
    }

    function toggleCart(open) {
      const drawer = document.getElementById('cartDrawer');
      const backdrop = document.getElementById('cartBackdrop');

      if (open) {
        backdrop.classList.remove('hidden');
        requestAnimationFrame(() => {
          drawer.classList.remove('translate-x-full');
        });
      } else {
        drawer.classList.add('translate-x-full');
        setTimeout(() => {
          backdrop.classList.add('hidden');
        }, 300);
      }
    }

    function calculateTotals() {
      const subtotal = cart.reduce((sum, item) => sum + item.price * item.qty, 0);
      
      let discount = 0;
      if (appliedPromo && subtotal > 0) {
        if (appliedPromo.type === 'percent') {
          discount = Math.min(Math.round((subtotal * appliedPromo.value) / 100), appliedPromo.maxDiscount);
        } else {
          discount = Math.min(appliedPromo.value, subtotal);
        }
      }

      const taxableAmount = Math.max(0, subtotal - discount);
      const tax = Math.round(taxableAmount * 0.05);
      const deliveryFee = subtotal === 0 ? 0 : (subtotal >= 299 ? 0 : 35);
      const grandTotal = taxableAmount + tax + deliveryFee;

      return { subtotal, discount, tax, deliveryFee, grandTotal };
    }

    function updateCartUI() {
      const totalItems = cart.reduce((sum, item) => sum + item.qty, 0);
      const { subtotal, discount, tax, deliveryFee, grandTotal } = calculateTotals();

      // Update Badges
      document.getElementById('cartBadge').textContent = totalItems;
      document.getElementById('drawerCountBadge').textContent = totalItems;

      // Update Mobile Bottom Bar
      const mobileBar = document.getElementById('mobileCartBar');
      if (totalItems > 0) {
        mobileBar.classList.remove('hidden');
        document.getElementById('mobileBarCount').textContent = `${totalItems} Item${totalItems > 1 ? 's' : ''}`;
        document.getElementById('mobileBarTotal').textContent = `₹${grandTotal}`;
      } else {
        mobileBar.classList.add('hidden');
      }

      // Free Delivery Progress Bar (Threshold: ₹299)
      const threshold = 299;
      const pct = Math.min(100, Math.round((subtotal / threshold) * 100));
      document.getElementById('freeDeliveryBar').style.width = `${pct}%`;
      document.getElementById('freeDeliveryPercent').textContent = `${pct}%`;
      
      const freeText = document.getElementById('freeDeliveryText');
      if (subtotal >= threshold) {
        freeText.innerHTML = 'Yay! You unlocked <strong class="text-emerald-600">FREE Express Delivery!</strong>';
      } else {
        freeText.innerHTML = `Add <strong class="text-brand-orange">₹${threshold - subtotal}</strong> more for FREE Delivery!`;
      }

      // Render Cart Items
      const container = document.getElementById('cartItemsContainer');
      const footer = document.getElementById('cartFooter');

      if (cart.length === 0) {
        footer.classList.add('hidden');
        container.innerHTML = `
          <div class="h-full flex flex-col items-center justify-center text-center py-12">
            <div class="w-16 h-16 rounded-2xl bg-orange-100 text-brand-orange flex items-center justify-center mb-4 animate-bounce">
              <i data-lucide="shopping-bag" class="w-8 h-8"></i>
            </div>
            <h4 class="font-display font-bold text-lg text-brand-charcoal">Your cart feels light!</h4>
            <p class="text-xs text-gray-500 max-w-xs mt-1 mb-6">Add delicious burgers, wood-fired pizzas, or royal biryani from the menu to get started.</p>
            <button onclick="toggleCart(false)" class="px-5 py-2.5 rounded-xl bg-brand-orange text-white text-xs font-bold hover:bg-orange-600 transition-colors">
              Browse Menu
            </button>
          </div>
        `;
        if (window.lucide) lucide.createIcons();
        return;
      }

      footer.classList.remove('hidden');
      container.innerHTML = cart.map(item => `
        <div class="flex items-center gap-3.5 bg-white p-3 rounded-2xl border border-gray-100 shadow-xs">
          <img 
            src="${item.image}" 
            alt="${item.name}"
            onerror="handleImageError(this, '${item.name}')"
            class="w-14 h-14 rounded-xl object-cover border border-orange-100 shrink-0"
          />
          <div class="flex-1 min-w-0">
            <h4 class="font-bold text-sm text-brand-charcoal truncate">${item.name}</h4>
            <p class="text-xs text-gray-500">₹${item.price} × ${item.qty}</p>
            <p class="text-xs font-extrabold text-brand-orange mt-0.5">₹${item.price * item.qty}</p>
          </div>
          <div class="flex items-center gap-1.5 bg-gray-100 rounded-xl p-1">
            <button onclick="updateQty(${item.id}, -1)" class="w-7 h-7 rounded-lg bg-white hover:bg-brand-orange hover:text-white text-brand-charcoal font-bold text-sm flex items-center justify-center transition-colors">−</button>
            <span class="w-5 text-center text-xs font-extrabold">${item.qty}</span>
            <button onclick="updateQty(${item.id}, 1)" class="w-7 h-7 rounded-lg bg-brand-charcoal hover:bg-brand-orange text-white font-bold text-sm flex items-center justify-center transition-colors">+</button>
          </div>
        </div>
      `).join('');

      // Update Bill Summary
      document.getElementById('billSubtotal').textContent = `₹${subtotal}`;
      document.getElementById('billTax').textContent = `₹${tax}`;
      document.getElementById('billDelivery').innerHTML = deliveryFee === 0 
        ? '<span class="text-emerald-600 font-bold">FREE</span>' 
        : `₹${deliveryFee}`;
      document.getElementById('billGrandTotal').textContent = `₹${grandTotal}`;

      const discountRow = document.getElementById('discountRow');
      if (discount > 0 && appliedPromo) {
        discountRow.classList.remove('hidden');
        document.getElementById('appliedPromoLabel').textContent = appliedPromo.code;
        document.getElementById('billDiscount').textContent = `-₹${discount}`;
      } else {
        discountRow.classList.add('hidden');
      }
    }

    // =========================================================================
    // 6. PROMO CODES & CLIPBOARD HELPER
    // =========================================================================
    function applyPromoCode() {
      const input = document.getElementById('promoInput');
      const feedback = document.getElementById('promoFeedback');
      const code = input.value.trim().toUpperCase();

      if (!code) return;

      if (PROMO_CODES[code]) {
        appliedPromo = PROMO_CODES[code];
        feedback.textContent = `Promo "${code}" applied! (${appliedPromo.desc})`;
        feedback.className = 'text-xs mt-1.5 text-emerald-600 font-semibold block';
        updateCartUI();
        showToast(`Promo code <strong>${code}</strong> applied!`);
      } else {
        appliedPromo = null;
        feedback.textContent = 'Invalid code. Try DEVOPS50, BIRYANI20, or ASHOK100.';
        feedback.className = 'text-xs mt-1.5 text-red-500 font-semibold block';
        updateCartUI();
      }
    }

    function copyPromoCode(code) {
      // Safe clipboard copy using document.execCommand fallback for iframe compatibility
      const tempInput = document.createElement('input');
      tempInput.value = code;
      document.body.appendChild(tempInput);
      tempInput.select();
      try {
        document.execCommand('copy');
      } catch (err) {
        // Fallback ignored cleanly
      }
      document.body.removeChild(tempInput);

      // Also prefill promo input
      document.getElementById('promoInput').value = code;
      showToast(`Copied <strong>${code}</strong>! Paste or click Apply in your cart.`);
    }

    // =========================================================================
    // 7. CHECKOUT & LIVE ORDER TRACKING SIMULATION
    // =========================================================================
    function placeOrder() {
      if (cart.length === 0) return;

      const { grandTotal } = calculateTotals();
      lastPaidTotal = grandTotal;

      // Generate Random DevOps Order ID
      const randomNum = Math.floor(1000 + Math.random() * 9000);
      document.getElementById('orderIdDisplay').textContent = `ADB18-${randomNum}`;
      document.getElementById('modalPaidAmount').textContent = `₹${lastPaidTotal}`;

      // Close Cart & Clear State
      toggleCart(false);
      clearCart();

      // Show Header Live Order Button
      const navTrackingBtn = document.getElementById('activeOrderNavBtn');
      navTrackingBtn.classList.remove('hidden');
      navTrackingBtn.classList.add('inline-flex');

      // Reset & Launch Live Tracking Modal
      resetTrackingSteps();
      openTrackingModal();
      startLiveTrackingSimulation();
    }

    function openTrackingModal() {
      document.getElementById('trackingModal').classList.remove('hidden');
      if (window.lucide) lucide.createIcons();
    }

    function closeTrackingModal() {
      document.getElementById('trackingModal').classList.add('hidden');
    }

    function resetTrackingSteps() {
      if (trackingTimer) clearInterval(trackingTimer);
      document.getElementById('trackingProgressBar').style.width = '25%';
      document.getElementById('trackingStatusHeadline').textContent = 'Step 1/4: Order Confirmed';
      document.getElementById('trackingEtaBadge').textContent = '25 mins left';

      [2, 3, 4].forEach(num => {
        const stepEl = document.getElementById(`step-${num}`);
        stepEl.classList.add('opacity-50');
        const icon = stepEl.querySelector('.step-icon');
        icon.classList.remove('bg-emerald-500', 'text-white', 'bg-brand-orange');
        icon.classList.add('bg-gray-200', 'text-gray-600');
        const tag = stepEl.querySelector('.step-tag');
        tag.textContent = num === 2 ? 'NEXT' : 'PENDING';
        tag.className = 'step-tag text-[11px] font-mono text-gray-400 font-bold';
      });
    }

    function startLiveTrackingSimulation() {
      let currentStep = 1;

      const stages = [
        { step: 2, pct: '52%', headline: 'Step 2/4: Chef Preparing Your Feast', eta: '18 mins left', delay: 3000 },
        { step: 3, pct: '80%', headline: 'Step 3/4: Out for Express Delivery', eta: '8 mins left', delay: 6500 },
        { step: 4, pct: '100%', headline: 'Step 4/4: Delivered Hot & Fresh!', eta: 'Arrived!', delay: 10500 }
      ];

      stages.forEach(stage => {
        setTimeout(() => {
          currentStep = stage.step;
          document.getElementById('trackingProgressBar').style.width = stage.pct;
          document.getElementById('trackingStatusHeadline').textContent = stage.headline;
          document.getElementById('trackingEtaBadge').textContent = stage.eta;

          const stepEl = document.getElementById(`step-${stage.step}`);
          stepEl.classList.remove('opacity-50');
          const icon = stepEl.querySelector('.step-icon');
          icon.classList.remove('bg-gray-200', 'text-gray-600');
          icon.classList.add('bg-emerald-500', 'text-white');
          icon.textContent = '✓';

          const tag = stepEl.querySelector('.step-tag');
          tag.textContent = 'DONE';
          tag.className = 'step-tag text-[11px] font-mono text-emerald-600 font-bold';

          if (stage.step === 4) {
            showToast('Your <strong>AshokDevopsb18</strong> order has arrived! Bon Appétit!');
          }
        }, stage.delay);
      });
    }

    // =========================================================================
    // 8. CUSTOM NON-BLOCKING TOAST NOTIFICATIONS
    // =========================================================================
    function showToast(htmlMessage) {
      const container = document.getElementById('toastContainer');
      const toast = document.createElement('div');
      toast.className = 'bg-brand-charcoal text-white text-xs sm:text-sm px-4 py-3 rounded-2xl shadow-xl border border-white/10 flex items-center gap-2 transform translate-y-4 opacity-0 transition-all duration-300';
      toast.innerHTML = htmlMessage;

      container.appendChild(toast);

      requestAnimationFrame(() => {
        toast.classList.remove('translate-y-4', 'opacity-0');
      });

      setTimeout(() => {
        toast.classList.add('translate-y-2', 'opacity-0');
        setTimeout(() => toast.remove(), 300);
      }, 2600);
    }
  </script>
</body>
</html>
