<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Ashok_jenkins-project | Full-Stack E-Commerce Storefront</title>
  <!-- Tailwind CSS -->
  <script src="https://cdn.tailwindcss.com"></script>
  <!-- Inter Font -->
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=JetBrains+Mono:wght@400;500;600&display=swap" rel="stylesheet" />
  <!-- Lucide Icons -->
  <script src="https://unpkg.com/lucide@latest"></script>
  <script>
    tailwind.config = {
      theme: {
        extend: {
          fontFamily: {
            sans: ['Inter', 'sans-serif'],
            mono: ['JetBrains Mono', 'monospace'],
          },
          colors: {
            brand: {
              50: '#eef2ff',
              100: '#e0e7ff',
              500: '#6366f1',
              600: '#4f46e5',
              700: '#4338ca',
              900: '#312e81',
            }
          }
        }
      }
    }
  </script>
</head>
<body class="bg-slate-50 text-slate-900 font-sans antialiased selection:bg-brand-600 selection:text-white min-h-screen flex flex-col">

  <!-- Toast Notification Container -->
  <div id="toast-container" class="fixed bottom-5 right-5 z-50 flex flex-col gap-2.5 pointer-events-none max-w-sm w-full px-4 sm:px-0"></div>

  <!-- Top CI/CD Status Bar -->
  <div class="bg-slate-900 text-slate-300 text-xs py-2 px-4 border-b border-slate-800">
    <div class="max-w-7xl mx-auto flex flex-wrap items-center justify-between gap-2">
      <div class="flex items-center gap-2">
        <span class="inline-flex h-2 w-2 rounded-full bg-emerald-400 animate-pulse"></span>
        <span class="font-mono text-emerald-400 font-medium">Jenkins Pipeline #418: PASSED</span>
        <span class="hidden sm:inline text-slate-500">|</span>
        <span class="hidden sm:inline text-slate-400">Docker Container: <code class="text-slate-200">ashok-storefront:v2.4.0</code></span>
      </div>
      <div class="flex items-center gap-4">
        <span>Free Express Shipping on orders over $75</span>
        <span class="hidden md:inline font-mono text-brand-400">Promo: ASHOK10</span>
      </div>
    </div>
  </div>

  <!-- Main Sticky Header -->
  <header class="sticky top-0 z-30 bg-white/90 backdrop-blur-md border-b border-slate-200 shadow-sm">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="flex items-center justify-between h-16 sm:h-20 gap-4">
        
        <!-- Brand Logo & Exact Title -->
        <div class="flex items-center gap-3 shrink-0 cursor-pointer" onclick="switchView('store')">
          <div class="w-10 h-10 rounded-xl bg-gradient-to-br from-brand-600 to-indigo-800 flex items-center justify-center text-white shadow-md shadow-brand-600/20">
            <i data-lucide="layers" class="w-5 h-5"></i>
          </div>
          <div>
            <h1 class="text-base sm:text-xl font-extrabold tracking-tight text-slate-900 leading-none">
              Ashok_jenkins-project
            </h1>
            <p class="text-[11px] font-mono text-slate-500 mt-1 hidden sm:block">Full-Stack CI/CD E-Commerce</p>
          </div>
        </div>

        <!-- Search Bar (Desktop & Tablet) -->
        <div class="hidden md:flex flex-1 max-w-lg mx-4">
          <div class="relative w-full">
            <i data-lucide="search" class="w-4 h-4 text-slate-400 absolute left-3.5 top-1/2 -translate-y-1/2"></i>
            <input
              type="text"
              id="search-input"
              placeholder="Search products, categories, SKUs..."
              oninput="handleSearch(this.value)"
              class="w-full pl-10 pr-10 py-2.5 bg-slate-100 border border-transparent focus:border-brand-500 focus:bg-white rounded-xl text-sm transition-all outline-none"
            />
            <button
              id="clear-search-btn"
              onclick="clearSearch()"
              class="hidden absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600"
              title="Clear search"
            >
              <i data-lucide="x" class="w-4 h-4"></i>
            </button>
          </div>
        </div>

        <!-- Action Controls -->
        <div class="flex items-center gap-2 sm:gap-3">
          <!-- Storefront / Admin API Simulator Toggle -->
          <div class="bg-slate-100 p-1 rounded-xl flex items-center border border-slate-200/80">
            <button
              id="nav-store-btn"
              onclick="switchView('store')"
              class="px-3 py-1.5 rounded-lg text-xs sm:text-sm font-semibold transition-all bg-white text-slate-900 shadow-sm flex items-center gap-1.5"
            >
              <i data-lucide="store" class="w-4 h-4 text-brand-600"></i>
              <span class="hidden sm:inline">Storefront</span>
            </button>
            <button
              id="nav-admin-btn"
              onclick="switchView('admin')"
              class="px-3 py-1.5 rounded-lg text-xs sm:text-sm font-semibold transition-all text-slate-600 hover:text-slate-900 flex items-center gap-1.5"
            >
              <i data-lucide="terminal" class="w-4 h-4 text-emerald-600"></i>
              <span>Admin / API</span>
            </button>
          </div>

          <!-- Orders History Button -->
          <button
            onclick="openOrdersModal()"
            class="p-2.5 rounded-xl text-slate-600 hover:text-slate-900 hover:bg-slate-100 transition-colors relative"
            title="Order History"
          >
            <i data-lucide="package" class="w-5 h-5"></i>
            <span id="orders-badge" class="hidden absolute -top-1 -right-1 w-4 h-4 rounded-full bg-slate-800 text-white text-[10px] font-bold flex items-center justify-center">0</span>
          </button>

          <!-- Shopping Cart Button -->
          <button
            onclick="toggleCart(true)"
            class="relative flex items-center gap-2 px-3.5 py-2.5 rounded-xl bg-brand-600 hover:bg-brand-700 text-white font-semibold text-sm shadow-sm shadow-brand-600/20 transition-all active:scale-95"
          >
            <i data-lucide="shopping-bag" class="w-4 h-4"></i>
            <span class="hidden sm:inline">Cart</span>
            <span
              id="cart-count-badge"
              class="inline-flex items-center justify-center min-w-[20px] h-5 px-1.5 text-xs font-bold bg-white text-brand-700 rounded-full"
            >
              0
            </span>
          </button>
        </div>
      </div>

      <!-- Mobile Search Bar -->
      <div class="pb-3 md:hidden">
        <div class="relative w-full">
          <i data-lucide="search" class="w-4 h-4 text-slate-400 absolute left-3.5 top-1/2 -translate-y-1/2"></i>
          <input
            type="text"
            id="mobile-search-input"
            placeholder="Search products..."
            oninput="handleSearch(this.value)"
            class="w-full pl-10 pr-4 py-2 bg-slate-100 border border-transparent focus:border-brand-500 focus:bg-white rounded-xl text-sm outline-none"
          />
        </div>
      </div>
    </div>
  </header>

  <!-- ==================== STOREFRONT VIEW ==================== -->
  <main id="storefront-view" class="flex-1">
    
    <!-- Hero Banner -->
    <section class="relative overflow-hidden bg-slate-900 text-white border-b border-slate-800">
      <div class="absolute inset-0 bg-[radial-gradient(circle_at_top_right,_var(--tw-gradient-stops))] from-brand-600/30 via-slate-900 to-slate-950"></div>
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12 sm:py-16 lg:py-20 relative z-10">
        <div class="grid grid-cols-1 lg:grid-cols-12 gap-8 lg:gap-12 items-center">
          <div class="lg:col-span-7 space-y-6">
            <div class="inline-flex flex-wrap items-center gap-2 px-3 py-1.5 rounded-full bg-white/10 border border-white/15 backdrop-blur-sm text-xs font-medium text-brand-100">
              <span class="px-2 py-0.5 rounded-full bg-emerald-500/20 text-emerald-300 font-mono font-semibold">CI/CD READY</span>
              <span>Full-Stack Storefront • REST API Simulated • Persistent State</span>
            </div>
            
            <h2 class="text-3xl sm:text-5xl font-extrabold tracking-tight leading-tight">
              Next-Gen Gear & Essentials on <span class="text-transparent bg-clip-text bg-gradient-to-r from-indigo-400 to-cyan-300">Ashok_jenkins-project</span>
            </h2>
            
            <p class="text-slate-300 text-base sm:text-lg max-w-2xl leading-relaxed">
              Explore curated electronics, modern apparel, minimalist home goods, and everyday accessories. Built with automated deployment architecture, instant cart state, and live backend API simulation.
            </p>
            
            <div class="flex flex-wrap items-center gap-4 pt-2">
              <a href="#catalog-section" class="px-6 py-3.5 rounded-xl bg-brand-600 hover:bg-brand-500 text-white font-semibold text-sm shadow-lg shadow-brand-600/30 transition-all flex items-center gap-2">
                <span>Shop Featured Catalog</span>
                <i data-lucide="arrow-right" class="w-4 h-4"></i>
              </a>
              <button onclick="switchView('admin')" class="px-6 py-3.5 rounded-xl bg-white/10 hover:bg-white/15 text-white border border-white/15 font-semibold text-sm transition-all flex items-center gap-2">
                <i data-lucide="server" class="w-4 h-4 text-emerald-400"></i>
                <span>Inspect Backend API</span>
              </button>
            </div>

            <div class="grid grid-cols-3 gap-4 pt-4 border-t border-white/10 max-w-lg">
              <div>
                <p class="text-xl sm:text-2xl font-bold text-white">99.98%</p>
                <p class="text-xs text-slate-400">Pipeline Uptime</p>
              </div>
              <div>
                <p class="text-xl sm:text-2xl font-bold text-white">&lt; 45ms</p>
                <p class="text-xs text-slate-400">API Latency</p>
              </div>
              <div>
                <p class="text-xl sm:text-2xl font-bold text-emerald-400">ASHOK10</p>
                <p class="text-xs text-slate-400">10% Checkout Code</p>
              </div>
            </div>
          </div>

          <!-- Featured Hero Showcase Card -->
          <div class="lg:col-span-5">
            <div class="relative rounded-2xl overflow-hidden bg-slate-800/80 border border-white/15 p-4 shadow-2xl backdrop-blur-md">
              <div class="relative rounded-xl overflow-hidden aspect-[4/3] bg-slate-900">
                <img
                  src="https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=900&q=80"
                  alt="Studio Wireless ANC Headphones"
                  onerror="this.src='https://placehold.co/800x600/1e293b/ffffff?text=Featured+Tech+Drop'"
                  class="w-full h-full object-cover"
                />
                <div class="absolute top-3 left-3 px-3 py-1 rounded-lg bg-slate-900/85 backdrop-blur-md text-xs font-semibold text-amber-300 border border-amber-400/30 flex items-center gap-1.5">
                  <i data-lucide="zap" class="w-3.5 h-3.5"></i>
                  <span>Deal of the Build</span>
                </div>
              </div>
              <div class="mt-4 flex items-center justify-between gap-4">
                <div>
                  <p class="text-xs font-mono text-indigo-300">SKU: AJP-EL-001</p>
                  <h3 class="text-lg font-bold text-white">Studio Pro ANC Headphones</h3>
                  <p class="text-sm text-slate-400">40h Battery • Lossless Spatial Audio</p>
                </div>
                <div class="text-right">
                  <span class="text-xs text-slate-400 line-through block">$249.00</span>
                  <span class="text-xl font-extrabold text-emerald-400">$189.00</span>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Category Filters & Sorting Bar -->
    <section id="catalog-section" class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 sm:py-10">
      <div class="flex flex-col md:flex-row md:items-center justify-between gap-4 pb-6 border-b border-slate-200">
        <!-- Category Pills -->
        <div id="category-filters" class="flex items-center gap-2 overflow-x-auto pb-2 md:pb-0 no-scrollbar">
          <!-- Populated dynamically via JS -->
        </div>

        <!-- Sort & Count -->
        <div class="flex items-center justify-between md:justify-end gap-3 shrink-0">
          <span id="product-count-label" class="text-sm text-slate-500 font-medium">Showing 8 products</span>
          <select
            id="sort-select"
            onchange="handleSort(this.value)"
            class="px-3.5 py-2 rounded-xl bg-white border border-slate-200 text-sm font-medium text-slate-700 focus:border-brand-500 outline-none cursor-pointer"
          >
            <option value="featured">Sort: Featured</option>
            <option value="price-asc">Price: Low to High</option>
            <option value="price-desc">Price: High to Low</option>
            <option value="rating">Top Rated</option>
          </select>
        </div>
      </div>

      <!-- Product Catalog Grid -->
      <div id="product-grid" class="mt-8 grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
        <!-- Product cards injected via JS -->
      </div>

      <!-- Empty Search State -->
      <div id="empty-catalog" class="hidden py-16 text-center max-w-md mx-auto">
        <div class="w-16 h-16 rounded-2xl bg-slate-100 text-slate-400 flex items-center justify-center mx-auto mb-4">
          <i data-lucide="search-x" class="w-8 h-8"></i>
        </div>
        <h3 class="text-lg font-bold text-slate-900">No matching products found</h3>
        <p class="text-sm text-slate-500 mt-1">Try adjusting your search query or switching back to all categories.</p>
        <button onclick="resetFilters()" class="mt-5 px-5 py-2.5 rounded-xl bg-brand-600 text-white text-sm font-semibold hover:bg-brand-700 transition-colors">
          Reset All Filters
        </button>
      </div>
    </section>
  </main>

  <!-- ==================== ADMIN / BACKEND API SIMULATOR VIEW ==================== -->
  <main id="admin-view" class="hidden flex-1 max-w-7xl w-full mx-auto px-4 sm:px-6 lg:px-8 py-8 sm:py-10">
    <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-4 pb-6 border-b border-slate-200">
      <div>
        <div class="inline-flex items-center gap-2 px-2.5 py-1 rounded-lg bg-emerald-50 text-emerald-700 border border-emerald-200 text-xs font-mono font-semibold mb-2">
          <span class="w-2 h-2 rounded-full bg-emerald-500"></span>
          <span>NODE_ENV=production • DB: localStorage</span>
        </div>
        <h2 class="text-2xl sm:text-3xl font-extrabold text-slate-900">Admin Console & REST API Simulator</h2>
        <p class="text-sm text-slate-500 mt-1">Manage catalog inventory, inspect simulated backend HTTP logs, or reset database state.</p>
      </div>
      <div class="flex items-center gap-3">
        <button onclick="resetDatabase()" class="px-4 py-2.5 rounded-xl border border-rose-200 bg-rose-50 hover:bg-rose-100 text-rose-700 text-xs sm:text-sm font-semibold transition-colors flex items-center gap-2">
          <i data-lucide="rotate-ccw" class="w-4 h-4"></i>
          <span>Seed Default DB</span>
        </button>
        <button onclick="switchView('store')" class="px-4 py-2.5 rounded-xl bg-slate-900 hover:bg-slate-800 text-white text-xs sm:text-sm font-semibold transition-colors">
          Back to Storefront
        </button>
      </div>
    </div>

    <!-- Admin Dashboard Metrics -->
    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4 mt-6">
      <div class="bg-white p-5 rounded-2xl border border-slate-200 shadow-sm">
        <div class="flex items-center justify-between text-slate-500 text-xs font-semibold uppercase tracking-wider">
          <span>Active Products</span>
          <i data-lucide="box" class="w-4 h-4 text-brand-600"></i>
        </div>
        <p id="stat-total-products" class="text-2xl font-extrabold text-slate-900 mt-2">0</p>
        <p class="text-xs text-emerald-600 mt-1 font-medium">GET /api/products • 200 OK</p>
      </div>
      <div class="bg-white p-5 rounded-2xl border border-slate-200 shadow-sm">
        <div class="flex items-center justify-between text-slate-500 text-xs font-semibold uppercase tracking-wider">
          <span>Total Orders</span>
          <i data-lucide="shopping-bag" class="w-4 h-4 text-emerald-600"></i>
        </div>
        <p id="stat-total-orders" class="text-2xl font-extrabold text-slate-900 mt-2">0</p>
        <p class="text-xs text-slate-500 mt-1">POST /api/orders persisted</p>
      </div>
      <div class="bg-white p-5 rounded-2xl border border-slate-200 shadow-sm">
        <div class="flex items-center justify-between text-slate-500 text-xs font-semibold uppercase tracking-wider">
          <span>Gross Revenue</span>
          <i data-lucide="dollar-sign" class="w-4 h-4 text-amber-500"></i>
        </div>
        <p id="stat-total-revenue" class="text-2xl font-extrabold text-slate-900 mt-2">$0.00</p>
        <p class="text-xs text-slate-500 mt-1">Includes simulated tax & promos</p>
      </div>
      <div class="bg-white p-5 rounded-2xl border border-slate-200 shadow-sm">
        <div class="flex items-center justify-between text-slate-500 text-xs font-semibold uppercase tracking-wider">
          <span>API Requests Logged</span>
          <i data-lucide="activity" class="w-4 h-4 text-indigo-600"></i>
        </div>
        <p id="stat-api-calls" class="text-2xl font-extrabold text-slate-900 mt-2">0</p>
        <p class="text-xs text-indigo-600 mt-1 font-mono">Avg Latency: 24ms</p>
      </div>
    </div>

    <!-- Admin Main Grid: Add Product Form + Live API Logs -->
    <div class="grid grid-cols-1 lg:grid-cols-12 gap-8 mt-8">
      
      <!-- Left: POST /api/products Form -->
      <div class="lg:col-span-5 bg-white p-6 rounded-2xl border border-slate-200 shadow-sm">
        <div class="flex items-center justify-between mb-4">
          <h3 class="text-lg font-bold text-slate-900">Create New Product</h3>
          <span class="px-2.5 py-1 rounded-md bg-indigo-50 text-brand-700 font-mono text-xs font-semibold">POST /api/products</span>
        </div>

        <form id="add-product-form" onsubmit="handleCreateProduct(event)" class="space-y-4">
          <div>
            <label class="block text-xs font-semibold text-slate-700 uppercase tracking-wider mb-1">Product Title *</label>
            <input
              type="text"
              id="new-prod-title"
              required
              placeholder="e.g., Mechanical Keycap Set"
              class="w-full px-3.5 py-2.5 rounded-xl border border-slate-300 text-sm focus:border-brand-500 outline-none"
            />
          </div>

          <div class="grid grid-cols-2 gap-3">
            <div>
              <label class="block text-xs font-semibold text-slate-700 uppercase tracking-wider mb-1">Category *</label>
              <select
                id="new-prod-category"
                class="w-full px-3.5 py-2.5 rounded-xl border border-slate-300 text-sm focus:border-brand-500 outline-none bg-white"
              >
                <option value="Electronics">Electronics</option>
                <option value="Fashion">Fashion</option>
                <option value="Home & Living">Home & Living</option>
                <option value="Accessories">Accessories</option>
              </select>
            </div>
            <div>
              <label class="block text-xs font-semibold text-slate-700 uppercase tracking-wider mb-1">Price (USD) *</label>
              <input
                type="number"
                id="new-prod-price"
                step="0.01"
                min="1"
                required
                placeholder="79.99"
                class="w-full px-3.5 py-2.5 rounded-xl border border-slate-300 text-sm focus:border-brand-500 outline-none"
              />
            </div>
          </div>

          <div class="grid grid-cols-2 gap-3">
            <div>
              <label class="block text-xs font-semibold text-slate-700 uppercase tracking-wider mb-1">Initial Stock *</label>
              <input
                type="number"
                id="new-prod-stock"
                min="1"
                value="15"
                required
                class="w-full px-3.5 py-2.5 rounded-xl border border-slate-300 text-sm focus:border-brand-500 outline-none"
              />
            </div>
            <div>
              <label class="block text-xs font-semibold text-slate-700 uppercase tracking-wider mb-1">Rating (1-5)</label>
              <input
                type="number"
                id="new-prod-rating"
                step="0.1"
                min="1"
                max="5"
                value="4.8"
                class="w-full px-3.5 py-2.5 rounded-xl border border-slate-300 text-sm focus:border-brand-500 outline-none"
              />
            </div>
          </div>

          <div>
            <label class="block text-xs font-semibold text-slate-700 uppercase tracking-wider mb-1">Image URL (Unsplash or direct link)</label>
            <input
              type="url"
              id="new-prod-image"
              placeholder="https://images.unsplash.com/photo-..."
              class="w-full px-3.5 py-2.5 rounded-xl border border-slate-300 text-sm focus:border-brand-500 outline-none"
            />
            <p class="text-[11px] text-slate-400 mt-1">Leave blank for an automatic high-res fallback image.</p>
          </div>

          <div>
            <label class="block text-xs font-semibold text-slate-700 uppercase tracking-wider mb-1">Description *</label>
            <textarea
              id="new-prod-desc"
              rows="2"
              required
              placeholder="Short product highlights and specs..."
              class="w-full px-3.5 py-2.5 rounded-xl border border-slate-300 text-sm focus:border-brand-500 outline-none"
            ></textarea>
          </div>

          <button
            type="submit"
            class="w-full py-3 rounded-xl bg-brand-600 hover:bg-brand-700 text-white font-semibold text-sm shadow-sm transition-all flex items-center justify-center gap-2"
          >
            <i data-lucide="plus-circle" class="w-4 h-4"></i>
            <span>Dispatch POST /api/products</span>
          </button>
        </form>
      </div>

      <!-- Right: Simulated REST API Terminal Logs & Inventory Table -->
      <div class="lg:col-span-7 flex flex-col gap-6">
        
        <!-- Live API Logs Terminal -->
        <div class="bg-slate-950 text-slate-200 rounded-2xl border border-slate-800 overflow-hidden shadow-lg">
          <div class="px-4 py-3 bg-slate-900 border-b border-slate-800 flex items-center justify-between">
            <div class="flex items-center gap-2">
              <span class="w-3 h-3 rounded-full bg-rose-500"></span>
              <span class="w-3 h-3 rounded-full bg-amber-500"></span>
              <span class="w-3 h-3 rounded-full bg-emerald-500"></span>
              <span class="ml-2 font-mono text-xs text-slate-400">ashok-jenkins-api-gateway — server.log</span>
            </div>
            <button onclick="clearApiLogs()" class="text-xs font-mono text-slate-400 hover:text-white">Clear Logs</button>
          </div>
          <div id="api-logs-container" class="p-4 font-mono text-xs h-64 overflow-y-auto space-y-2">
            <!-- Logs populated dynamically -->
          </div>
        </div>

        <!-- Current Database Products Table -->
        <div class="bg-white rounded-2xl border border-slate-200 shadow-sm overflow-hidden">
          <div class="px-5 py-4 border-b border-slate-200 flex items-center justify-between">
            <h3 class="font-bold text-slate-900 text-sm">Database Records (`products` collection)</h3>
            <span class="text-xs font-mono text-slate-500">GET /api/products</span>
          </div>
          <div class="overflow-x-auto max-h-64">
            <table class="w-full text-left text-sm">
              <thead class="bg-slate-50 text-slate-500 text-xs uppercase border-b border-slate-200">
                <tr>
                  <th class="px-4 py-3">Product</th>
                  <th class="px-4 py-3">Category</th>
                  <th class="px-4 py-3">Price</th>
                  <th class="px-4 py-3">Stock</th>
                  <th class="px-4 py-3 text-right">Action</th>
                </tr>
              </thead>
              <tbody id="admin-products-table" class="divide-y divide-slate-100">
                <!-- Rows injected via JS -->
              </tbody>
            </table>
          </div>
        </div>

      </div>
    </div>
  </main>

  <!-- ==================== FOOTER ==================== -->
  <footer class="bg-white border-t border-slate-200 mt-16">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10">
      <div class="flex flex-col md:flex-row items-center justify-between gap-6">
        <div class="flex items-center gap-3">
          <div class="w-9 h-9 rounded-xl bg-slate-900 text-white flex items-center justify-center">
            <i data-lucide="layers" class="w-4 h-4"></i>
          </div>
          <div>
            <span class="font-extrabold text-slate-900">Ashok_jenkins-project</span>
            <p class="text-xs text-slate-500">Automated CI/CD Full-Stack E-Commerce Architecture</p>
          </div>
        </div>
        <div class="flex flex-wrap items-center justify-center gap-6 text-xs text-slate-500 font-medium">
          <button onclick="switchView('store')" class="hover:text-brand-600">Catalog</button>
          <button onclick="switchView('admin')" class="hover:text-brand-600">API Simulator</button>
          <button onclick="openOrdersModal()" class="hover:text-brand-600">Order History</button>
          <span class="font-mono text-slate-400">Build: v2.4.0-stable</span>
        </div>
      </div>
    </div>
  </footer>

  <!-- ==================== QUICK VIEW MODAL ==================== -->
  <div id="quick-view-modal" class="hidden fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-900/60 backdrop-blur-sm">
    <div class="bg-white rounded-3xl max-w-2xl w-full overflow-hidden shadow-2xl border border-slate-200 animate-fadeIn">
      <div id="quick-view-content">
        <!-- Populated dynamically -->
      </div>
    </div>
  </div>

  <!-- ==================== SHOPPING CART SLIDE-OVER DRAWER ==================== -->
  <div id="cart-drawer-overlay" class="hidden fixed inset-0 z-50 bg-slate-900/50 backdrop-blur-xs transition-opacity" onclick="toggleCart(false)"></div>
  <aside id="cart-drawer" class="fixed top-0 right-0 z-50 h-full w-full max-w-md bg-white shadow-2xl border-l border-slate-200 transform translate-x-full transition-transform duration-300 ease-in-out flex flex-col">
    
    <!-- Drawer Header -->
    <div class="px-6 py-5 border-b border-slate-200 flex items-center justify-between">
      <div class="flex items-center gap-2.5">
        <i data-lucide="shopping-bag" class="w-5 h-5 text-brand-600"></i>
        <h3 class="text-lg font-extrabold text-slate-900">Your Cart</h3>
        <span id="drawer-item-count" class="px-2 py-0.5 rounded-full bg-brand-50 text-brand-700 text-xs font-bold">0</span>
      </div>
      <button onclick="toggleCart(false)" class="p-2 rounded-xl text-slate-400 hover:text-slate-700 hover:bg-slate-100">
        <i data-lucide="x" class="w-5 h-5"></i>
      </button>
    </div>

    <!-- Drawer Body (Cart Items) -->
    <div id="cart-items-container" class="flex-1 overflow-y-auto p-6 space-y-4">
      <!-- Cart items injected via JS -->
    </div>

    <!-- Drawer Footer (Promo + Totals + Checkout Button) -->
    <div id="cart-footer" class="p-6 bg-slate-50 border-t border-slate-200 space-y-4">
      <!-- Promo Code -->
      <div>
        <div class="flex gap-2">
          <input
            type="text"
            id="promo-input"
            placeholder="Promo code (try ASHOK10)"
            class="flex-1 px-3.5 py-2 rounded-xl bg-white border border-slate-300 text-sm uppercase font-mono focus:border-brand-500 outline-none"
          />
          <button
            onclick="applyPromoCode()"
            class="px-4 py-2 rounded-xl bg-slate-900 hover:bg-slate-800 text-white text-xs font-semibold transition-colors"
          >
            Apply
          </button>
        </div>
        <p id="promo-status" class="text-xs mt-1.5 hidden"></p>
      </div>

      <!-- Summary Breakdown -->
      <div class="space-y-1.5 text-sm border-t border-slate-200 pt-3">
        <div class="flex justify-between text-slate-600">
          <span>Subtotal</span>
          <span id="cart-subtotal" class="font-medium text-slate-900">$0.00</span>
        </div>
        <div id="cart-discount-row" class="hidden flex justify-between text-emerald-600 font-medium">
          <span>Promo Discount (10%)</span>
          <span id="cart-discount">-$0.00</span>
        </div>
        <div class="flex justify-between text-slate-600">
          <span>Estimated Tax (8%)</span>
          <span id="cart-tax" class="font-medium text-slate-900">$0.00</span>
        </div>
        <div class="flex justify-between text-base font-extrabold text-slate-900 pt-2 border-t border-slate-200">
          <span>Total</span>
          <span id="cart-total">$0.00</span>
        </div>
      </div>

      <button
        onclick="openCheckoutModal()"
        class="w-full py-3.5 rounded-xl bg-brand-600 hover:bg-brand-700 text-white font-bold text-sm shadow-lg shadow-brand-600/25 transition-all flex items-center justify-center gap-2"
      >
        <span>Proceed to Checkout</span>
        <i data-lucide="arrow-right" class="w-4 h-4"></i>
      </button>
    </div>
  </aside>

  <!-- ==================== MULTI-STEP CHECKOUT MODAL ==================== -->
  <div id="checkout-modal" class="hidden fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-900/60 backdrop-blur-sm">
    <div class="bg-white rounded-3xl max-w-lg w-full overflow-hidden shadow-2xl border border-slate-200">
      <div class="px-6 py-4 bg-slate-900 text-white flex items-center justify-between">
        <div class="flex items-center gap-2">
          <i data-lucide="lock" class="w-4 h-4 text-emerald-400"></i>
          <h3 class="font-bold text-base">Secure Checkout • Ashok_jenkins-project</h3>
        </div>
        <button onclick="closeCheckoutModal()" class="text-slate-400 hover:text-white">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>

      <!-- Step Indicator -->
      <div id="checkout-steps-bar" class="px-6 py-3 bg-slate-50 border-b border-slate-200 flex items-center justify-between text-xs font-semibold">
        <span id="step-badge-1" class="text-brand-600">1. Shipping Details</span>
        <span class="text-slate-300">→</span>
        <span id="step-badge-2" class="text-slate-400">2. Payment</span>
        <span class="text-slate-300">→</span>
        <span id="step-badge-3" class="text-slate-400">3. Confirmation</span>
      </div>

      <div id="checkout-body" class="p-6">
        <!-- Multi-step forms rendered via JS -->
      </div>
    </div>
  </div>

  <!-- ==================== ORDER HISTORY MODAL ==================== -->
  <div id="orders-modal" class="hidden fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-900/60 backdrop-blur-sm">
    <div class="bg-white rounded-3xl max-w-2xl w-full max-h-[85vh] flex flex-col overflow-hidden shadow-2xl border border-slate-200">
      <div class="px-6 py-5 border-b border-slate-200 flex items-center justify-between">
        <div>
          <h3 class="text-lg font-extrabold text-slate-900">Order History</h3>
          <p class="text-xs text-slate-500 font-mono">GET /api/orders • Persisted in localStorage</p>
        </div>
        <button onclick="closeOrdersModal()" class="p-2 rounded-xl text-slate-400 hover:text-slate-700 hover:bg-slate-100">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>
      <div id="orders-list-container" class="p-6 overflow-y-auto space-y-4 flex-1">
        <!-- Orders injected via JS -->
      </div>
    </div>
  </div>

  <!-- ==================== APPLICATION JAVASCRIPT ==================== -->
  <script>
    // 1. INITIAL SEED DATABASE (Full-Stack Product Catalog with High-Res Images)
    const DEFAULT_PRODUCTS = [
      {
        id: 'AJP-EL-001',
        title: 'Studio Pro ANC Wireless Headphones',
        category: 'Electronics',
        price: 189.00,
        rating: 4.9,
        reviews: 342,
        stock: 18,
        badge: 'Best Seller',
        image: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=800&q=80',
        description: 'Active noise-canceling over-ear headphones with 40-hour battery life, custom 40mm drivers, and plush memory foam earcups.'
      },
      {
        id: 'AJP-EL-002',
        title: 'Keychron K2 Mechanical Keyboard',
        category: 'Electronics',
        price: 119.50,
        rating: 4.8,
        reviews: 215,
        stock: 12,
        badge: 'Dev Favorite',
        image: 'https://images.unsplash.com/photo-1595225476474-87563907a212?auto=format&fit=crop&w=800&q=80',
        description: 'Compact 75% wireless mechanical keyboard with hot-swappable tactile switches, aluminum frame, and Mac/Windows keycaps.'
      },
      {
        id: 'AJP-FA-003',
        title: 'Urban Techwear Weatherproof Jacket',
        category: 'Fashion',
        price: 145.00,
        rating: 4.7,
        reviews: 128,
        stock: 9,
        badge: 'Limited',
        image: 'https://images.unsplash.com/photo-1551028719-00167b16eac5?auto=format&fit=crop&w=800&q=80',
        description: '3-layer breathable waterproof shell engineered for all-weather commuting with concealed magnetic storm pockets.'
      },
      {
        id: 'AJP-HL-004',
        title: 'Minimalist Ceramic Pour-Over Set',
        category: 'Home & Living',
        price: 54.00,
        rating: 4.9,
        reviews: 189,
        stock: 24,
        badge: 'Top Rated',
        image: 'https://images.unsplash.com/photo-1517256064527-09c73fc73e38?auto=format&fit=crop&w=800&q=80',
        description: 'Hand-glazed stoneware coffee dripper and server carafe designed for precision extraction and clean morning brews.'
      },
      {
        id: 'AJP-AC-005',
        title: 'Chronograph Minimalist Watch',
        category: 'Accessories',
        price: 165.00,
        rating: 4.8,
        reviews: 94,
        stock: 7,
        badge: 'Low Stock',
        image: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=800&q=80',
        description: 'Sapphire crystal glass, brushed surgical-grade stainless steel casing, and Italian vegetable-tanned leather strap.'
      },
      {
        id: 'AJP-EL-006',
        title: 'UltraSharp 4K USB-C Webcam',
        category: 'Electronics',
        price: 129.00,
        rating: 4.6,
        reviews: 156,
        stock: 15,
        badge: 'New',
        image: 'https://images.unsplash.com/photo-1587826080692-f439cd0b70da?auto=format&fit=crop&w=800&q=80',
        description: 'Sony STARVIS 4K sensor with AI auto-framing, dual noise-reducing microphones, and magnetic privacy shutter.'
      },
      {
        id: 'AJP-FA-007',
        title: 'Aeroknit Everyday Runner Sneakers',
        category: 'Fashion',
        price: 110.00,
        rating: 4.7,
        reviews: 310,
        stock: 21,
        badge: 'Trending',
        image: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=800&q=80',
        description: 'Featherweight recycled-yarn knit upper paired with responsive nitrogen-infused midsole cushioning for all-day comfort.'
      },
      {
        id: 'AJP-HL-008',
        title: 'Architectural LED Desk Lamp',
        category: 'Home & Living',
        price: 78.00,
        rating: 4.8,
        reviews: 142,
        stock: 14,
        badge: 'Editor Pick',
        image: 'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=800&q=80',
        description: 'Stepless color temperature dimming (2700K–6500K) with zero-flicker eye-care illumination and integrated Qi wireless charger.'
      }
    ];

    const CATEGORIES = ['All', 'Electronics', 'Fashion', 'Home & Living', 'Accessories'];

    // 2. APPLICATION STATE WITH LOCALSTORAGE PERSISTENCE
    const STORAGE_KEYS = {
      PRODUCTS: 'ashok_jenkins_products_v1',
      CART: 'ashok_jenkins_cart_v1',
      ORDERS: 'ashok_jenkins_orders_v1',
      LOGS: 'ashok_jenkins_api_logs_v1'
    };

    let state = {
      products: [],
      cart: [],
      orders: [],
      apiLogs: [],
      selectedCategory: 'All',
      searchQuery: '',
      sortBy: 'featured',
      promoApplied: false,
      checkoutStep: 1,
      shippingData: {}
    };

    // 3. SIMULATED BACKEND API ENGINE
    function logApiRequest(method, endpoint, status, payloadSummary = '') {
      const entry = {
        id: Date.now() + Math.random(),
        timestamp: new Date().toLocaleTimeString(),
        method,
        endpoint,
        status,
        latency: Math.floor(Math.random() * 28) + 12 + 'ms',
        payloadSummary
      };
      state.apiLogs.unshift(entry);
      if (state.apiLogs.length > 50) state.apiLogs.pop();
      try {
        localStorage.setItem(STORAGE_KEYS.LOGS, JSON.stringify(state.apiLogs));
      } catch (e) {}
      renderApiLogs();
      updateAdminStats();
    }

    function initApp() {
      try {
        const savedProducts = localStorage.getItem(STORAGE_KEYS.PRODUCTS);
        const savedCart = localStorage.getItem(STORAGE_KEYS.CART);
        const savedOrders = localStorage.getItem(STORAGE_KEYS.ORDERS);
        const savedLogs = localStorage.getItem(STORAGE_KEYS.LOGS);

        state.products = savedProducts ? JSON.parse(savedProducts) : [...DEFAULT_PRODUCTS];
        state.cart = savedCart ? JSON.parse(savedCart) : [];
        state.orders = savedOrders ? JSON.parse(savedOrders) : [];
        state.apiLogs = savedLogs ? JSON.parse(savedLogs) : [];

        if (!savedProducts) {
          localStorage.setItem(STORAGE_KEYS.PRODUCTS, JSON.stringify(state.products));
        }
      } catch (err) {
        state.products = [...DEFAULT_PRODUCTS];
      }

      logApiRequest('GET', '/api/products', 200, `Loaded ${state.products.length} items from storage`);
      renderCategories();
      renderProducts();
      updateCartUI();
      updateOrdersBadge();
      renderAdminTable();
      updateAdminStats();
      lucide.createIcons();
    }

    function saveProducts() {
      localStorage.setItem(STORAGE_KEYS.PRODUCTS, JSON.stringify(state.products));
    }

    function saveCart() {
      localStorage.setItem(STORAGE_KEYS.CART, JSON.stringify(state.cart));
    }

    function saveOrders() {
      localStorage.setItem(STORAGE_KEYS.ORDERS, JSON.stringify(state.orders));
    }

    // 4. VIEW SWITCHING (STOREFRONT VS ADMIN API SIMULATOR)
    function switchView(view) {
      const storeView = document.getElementById('storefront-view');
      const adminView = document.getElementById('admin-view');
      const storeBtn = document.getElementById('nav-store-btn');
      const adminBtn = document.getElementById('nav-admin-btn');

      if (view === 'admin') {
        storeView.classList.add('hidden');
        adminView.classList.remove('hidden');
        adminBtn.className = 'px-3 py-1.5 rounded-lg text-xs sm:text-sm font-semibold transition-all bg-white text-slate-900 shadow-sm flex items-center gap-1.5';
        storeBtn.className = 'px-3 py-1.5 rounded-lg text-xs sm:text-sm font-semibold transition-all text-slate-600 hover:text-slate-900 flex items-center gap-1.5';
        logApiRequest('GET', '/api/admin/metrics', 200, 'Fetched dashboard telemetry');
        renderAdminTable();
        updateAdminStats();
      } else {
        adminView.classList.add('hidden');
        storeView.classList.remove('hidden');
        storeBtn.className = 'px-3 py-1.5 rounded-lg text-xs sm:text-sm font-semibold transition-all bg-white text-slate-900 shadow-sm flex items-center gap-1.5';
        adminBtn.className = 'px-3 py-1.5 rounded-lg text-xs sm:text-sm font-semibold transition-all text-slate-600 hover:text-slate-900 flex items-center gap-1.5';
      }
      lucide.createIcons();
    }

    // 5. CATALOG RENDERING, FILTERING & SEARCH
    function renderCategories() {
      const container = document.getElementById('category-filters');
      container.innerHTML = CATEGORIES.map(cat => {
        const active = state.selectedCategory === cat;
        return `
          <button
            onclick="selectCategory('${cat}')"
            class="px-4 py-2 rounded-xl text-sm font-semibold whitespace-nowrap transition-all ${
              active
                ? 'bg-slate-900 text-white shadow-sm'
                : 'bg-white text-slate-600 hover:bg-slate-100 border border-slate-200'
            }"
          >
            ${cat}
          </button>
        `;
      }).join('');
    }

    function selectCategory(category) {
      state.selectedCategory = category;
      renderCategories();
      renderProducts();
      logApiRequest('GET', `/api/products?category=${encodeURIComponent(category)}`, 200);
    }

    function handleSearch(query) {
      state.searchQuery = query.trim().toLowerCase();
      document.getElementById('search-input').value = query;
      document.getElementById('mobile-search-input').value = query;
      const clearBtn = document.getElementById('clear-search-btn');
      if (state.searchQuery) {
        clearBtn.classList.remove('hidden');
      } else {
        clearBtn.classList.add('hidden');
      }
      renderProducts();
    }

    function clearSearch() {
      handleSearch('');
    }

    function handleSort(value) {
      state.sortBy = value;
      renderProducts();
    }

    function resetFilters() {
      state.selectedCategory = 'All';
      state.sortBy = 'featured';
      document.getElementById('sort-select').value = 'featured';
      clearSearch();
      renderCategories();
      renderProducts();
    }

    function renderProducts() {
      let filtered = state.products.filter(p => {
        const matchesCat = state.selectedCategory === 'All' || p.category === state.selectedCategory;
        const matchesQuery =
          !state.searchQuery ||
          p.title.toLowerCase().includes(state.searchQuery) ||
          p.category.toLowerCase().includes(state.searchQuery) ||
          p.id.toLowerCase().includes(state.searchQuery);
        return matchesCat && matchesQuery;
      });

      if (state.sortBy === 'price-asc') {
        filtered.sort((a, b) => a.price - b.price);
      } else if (state.sortBy === 'price-desc') {
        filtered.sort((a, b) => b.price - a.price);
      } else if (state.sortBy === 'rating') {
        filtered.sort((a, b) => b.rating - a.rating);
      }

      const grid = document.getElementById('product-grid');
      const emptyState = document.getElementById('empty-catalog');
      const countLabel = document.getElementById('product-count-label');

      countLabel.textContent = `Showing ${filtered.length} product${filtered.length === 1 ? '' : 's'}`;

      if (filtered.length === 0) {
        grid.innerHTML = '';
        emptyState.classList.remove('hidden');
        lucide.createIcons();
        return;
      }

      emptyState.classList.add('hidden');
      grid.innerHTML = filtered.map(product => {
        const outOfStock = product.stock <= 0;
        const lowStock = product.stock > 0 && product.stock <= 5;
        return `
          <article class="group bg-white rounded-2xl border border-slate-200/90 overflow-hidden shadow-xs hover:shadow-xl hover:border-slate-300 transition-all duration-300 flex flex-col">
            <!-- Image Container -->
            <div class="relative aspect-[4/3] bg-slate-100 overflow-hidden">
              <img
                src="${product.image}"
                alt="${product.title}"
                onerror="this.src='https://placehold.co/600x450/e2e8f0/475569?text=${encodeURIComponent(product.title)}'"
                class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500"
              />
              <!-- Top Badges -->
              <div class="absolute top-3 left-3 flex flex-wrap gap-1.5">
                <span class="px-2.5 py-1 rounded-lg bg-slate-900/80 backdrop-blur-md text-white text-[11px] font-semibold">
                  ${product.category}
                </span>
                ${product.badge ? `
                  <span class="px-2.5 py-1 rounded-lg bg-brand-600/90 backdrop-blur-md text-white text-[11px] font-semibold">
                    ${product.badge}
                  </span>
                ` : ''}
              </div>

              <!-- Quick View Overlay Button -->
              <button
                onclick="openQuickView('${product.id}')"
                class="absolute bottom-3 right-3 p-2.5 rounded-xl bg-white/95 hover:bg-white text-slate-900 shadow-md opacity-0 translate-y-2 group-hover:opacity-100 group-hover:translate-y-0 transition-all duration-200 flex items-center gap-1.5 text-xs font-semibold"
                title="Quick View"
              >
                <i data-lucide="eye" class="w-4 h-4 text-brand-600"></i>
                <span>Quick View</span>
              </button>
            </div>

            <!-- Card Body -->
            <div class="p-5 flex-1 flex flex-col justify-between">
              <div>
                <div class="flex items-center justify-between gap-2 text-xs mb-1.5">
                  <div class="flex items-center gap-1 text-amber-500 font-semibold">
                    <i data-lucide="star" class="w-3.5 h-3.5 fill-amber-400"></i>
                    <span class="text-slate-800">${product.rating.toFixed(1)}</span>
                    <span class="text-slate-400 font-normal">(${product.reviews})</span>
                  </div>
                  <span class="font-mono text-[11px] ${
                    outOfStock ? 'text-rose-600 font-semibold' : lowStock ? 'text-amber-600 font-semibold' : 'text-emerald-600'
                  }">
                    ${outOfStock ? 'Out of Stock' : `${product.stock} in stock`}
                  </span>
                </div>

                <h3
                  onclick="openQuickView('${product.id}')"
                  class="font-bold text-slate-900 text-base leading-snug hover:text-brand-600 cursor-pointer transition-colors line-clamp-1"
                >
                  ${product.title}
                </h3>
                <p class="text-xs text-slate-500 mt-1.5 line-clamp-2 leading-relaxed">
                  ${product.description}
                </p>
              </div>

              <!-- Price & Add to Cart -->
              <div class="mt-5 pt-4 border-t border-slate-100 flex items-center justify-between gap-3">
                <div>
                  <span class="text-[11px] text-slate-400 block">Price</span>
                  <span class="text-lg font-extrabold text-slate-900">$${product.price.toFixed(2)}</span>
                </div>
                <button
                  onclick="addToCart('${product.id}')"
                  ${outOfStock ? 'disabled' : ''}
                  class="px-4 py-2.5 rounded-xl text-xs font-bold transition-all flex items-center gap-1.5 ${
                    outOfStock
                      ? 'bg-slate-100 text-slate-400 cursor-not-allowed'
                      : 'bg-slate-900 hover:bg-brand-600 text-white shadow-xs active:scale-95'
                  }"
                >
                  <i data-lucide="plus" class="w-4 h-4"></i>
                  <span>${outOfStock ? 'Sold Out' : 'Add to Cart'}</span>
                </button>
              </div>
            </div>
          </article>
        `;
      }).join('');

      lucide.createIcons();
    }

    // 6. QUICK VIEW MODAL
    function openQuickView(productId) {
      const product = state.products.find(p => p.id === productId);
      if (!product) return;

      logApiRequest('GET', `/api/products/${product.id}`, 200, product.title);

      const modal = document.getElementById('quick-view-modal');
      const content = document.getElementById('quick-view-content');
      const outOfStock = product.stock <= 0;

      content.innerHTML = `
        <div class="grid grid-cols-1 md:grid-cols-2">
          <div class="bg-slate-100 aspect-square md:aspect-auto relative">
            <img
              src="${product.image}"
              alt="${product.title}"
              onerror="this.src='https://placehold.co/600x600/e2e8f0/475569?text=Product+Image'"
              class="w-full h-full object-cover"
            />
            <span class="absolute top-4 left-4 px-3 py-1 rounded-lg bg-slate-900/80 text-white text-xs font-semibold">
              ${product.category}
            </span>
          </div>
          <div class="p-6 sm:p-8 flex flex-col justify-between">
            <div>
              <div class="flex items-center justify-between">
                <span class="font-mono text-xs text-slate-400">SKU: ${product.id}</span>
                <button onclick="closeQuickView()" class="p-1.5 rounded-lg text-slate-400 hover:text-slate-700 hover:bg-slate-100">
                  <i data-lucide="x" class="w-5 h-5"></i>
                </button>
              </div>

              <h3 class="text-xl sm:text-2xl font-extrabold text-slate-900 mt-2">${product.title}</h3>

              <div class="flex items-center gap-3 mt-2">
                <div class="flex items-center gap-1 text-amber-500 text-sm font-bold">
                  <i data-lucide="star" class="w-4 h-4 fill-amber-400"></i>
                  <span class="text-slate-900">${product.rating.toFixed(1)}</span>
                </div>
                <span class="text-xs text-slate-400">•</span>
                <span class="text-xs text-slate-500">${product.reviews} verified reviews</span>
              </div>

              <p class="text-2xl font-extrabold text-brand-600 mt-4">$${product.price.toFixed(2)}</p>

              <p class="text-sm text-slate-600 mt-4 leading-relaxed">${product.description}</p>

              <div class="mt-5 p-3 rounded-xl bg-slate-50 border border-slate-200/80 flex items-center justify-between text-xs">
                <span class="text-slate-500 font-medium">Availability:</span>
                <span class="font-bold ${outOfStock ? 'text-rose-600' : 'text-emerald-600'}">
                  ${outOfStock ? 'Out of Stock' : `${product.stock} units ready to ship`}
                </span>
              </div>
            </div>

            <div class="mt-6 flex gap-3">
              <button
                onclick="addToCart('${product.id}'); closeQuickView();"
                ${outOfStock ? 'disabled' : ''}
                class="flex-1 py-3 rounded-xl font-bold text-sm transition-all flex items-center justify-center gap-2 ${
                  outOfStock
                    ? 'bg-slate-100 text-slate-400 cursor-not-allowed'
                    : 'bg-brand-600 hover:bg-brand-700 text-white shadow-md shadow-brand-600/20'
                }"
              >
                <i data-lucide="shopping-bag" class="w-4 h-4"></i>
                <span>${outOfStock ? 'Out of Stock' : 'Add to Cart'}</span>
              </button>
            </div>
          </div>
        </div>
      `;

      modal.classList.remove('hidden');
      lucide.createIcons();
    }

    function closeQuickView() {
      document.getElementById('quick-view-modal').classList.add('hidden');
    }

    // 7. SHOPPING CART LOGIC
    function toggleCart(open) {
      const overlay = document.getElementById('cart-drawer-overlay');
      const drawer = document.getElementById('cart-drawer');
      if (open) {
        overlay.classList.remove('hidden');
        requestAnimationFrame(() => {
          drawer.classList.remove('translate-x-full');
        });
      } else {
        drawer.classList.add('translate-x-full');
        setTimeout(() => {
          overlay.classList.add('hidden');
        }, 300);
      }
    }

    function addToCart(productId) {
      const product = state.products.find(p => p.id === productId);
      if (!product || product.stock <= 0) return;

      const existingItem = state.cart.find(item => item.productId === productId);
      if (existingItem) {
        if (existingItem.quantity >= product.stock) {
          showToast(`Maximum available stock (${product.stock}) reached for this item.`, 'warning');
          return;
        }
        existingItem.quantity += 1;
      } else {
        state.cart.push({ productId, quantity: 1 });
      }

      saveCart();
      updateCartUI();
      logApiRequest('POST', '/api/cart/items', 201, `Added ${product.id} (qty +1)`);
      showToast(`Added "${product.title}" to cart`, 'success');
    }

    function updateCartQuantity(productId, delta) {
      const index = state.cart.findIndex(item => item.productId === productId);
      if (index === -1) return;

      const product = state.products.find(p => p.id === productId);
      const newQty = state.cart[index].quantity + delta;

      if (newQty <= 0) {
        state.cart.splice(index, 1);
      } else if (product && newQty > product.stock) {
        showToast(`Only ${product.stock} units available in stock.`, 'warning');
        return;
      } else {
        state.cart[index].quantity = newQty;
      }

      saveCart();
      updateCartUI();
    }

    function removeFromCart(productId) {
      state.cart = state.cart.filter(item => item.productId !== productId);
      saveCart();
      updateCartUI();
      logApiRequest('DELETE', `/api/cart/items/${productId}`, 200);
    }

    function applyPromoCode() {
      const input = document.getElementById('promo-input').value.trim().toUpperCase();
      const status = document.getElementById('promo-status');
      status.classList.remove('hidden');

      if (input === 'ASHOK10') {
        state.promoApplied = true;
        status.textContent = '✓ Promo code ASHOK10 applied (10% discount unlocked!)';
        status.className = 'text-xs mt-1.5 text-emerald-600 font-semibold';
        showToast('10% promo discount applied!', 'success');
      } else {
        state.promoApplied = false;
        status.textContent = 'Invalid code. Try ASHOK10 for 10% off.';
        status.className = 'text-xs mt-1.5 text-rose-600 font-medium';
      }
      updateCartUI();
    }

    function calculateCartTotals() {
      let subtotal = 0;
      let totalItems = 0;

      state.cart.forEach(item => {
        const product = state.products.find(p => p.id === item.productId);
        if (product) {
          subtotal += product.price * item.quantity;
          totalItems += item.quantity;
        }
      });

      const discount = state.promoApplied ? subtotal * 0.1 : 0;
      const discountedSubtotal = subtotal - discount;
      const tax = discountedSubtotal * 0.08;
      const total = discountedSubtotal + tax;

      return { subtotal, discount, tax, total, totalItems };
    }

    function updateCartUI() {
      const { subtotal, discount, tax, total, totalItems } = calculateCartTotals();

      document.getElementById('cart-count-badge').textContent = totalItems;
      document.getElementById('drawer-item-count').textContent = totalItems;

      const container = document.getElementById('cart-items-container');
      const footer = document.getElementById('cart-footer');

      if (state.cart.length === 0) {
        footer.classList.add('hidden');
        container.innerHTML = `
          <div class="h-full flex flex-col items-center justify-center text-center py-12">
            <div class="w-16 h-16 rounded-2xl bg-slate-100 text-slate-400 flex items-center justify-center mb-4">
              <i data-lucide="shopping-cart" class="w-8 h-8"></i>
            </div>
            <h4 class="font-bold text-slate-900">Your cart is empty</h4>
            <p class="text-xs text-slate-500 mt-1 max-w-xs">Browse the Ashok_jenkins-project catalog and add items to test the full-stack checkout flow.</p>
            <button onclick="toggleCart(false)" class="mt-5 px-5 py-2.5 rounded-xl bg-brand-600 text-white text-xs font-bold hover:bg-brand-700">
              Explore Products
            </button>
          </div>
        `;
        lucide.createIcons();
        return;
      }

      footer.classList.remove('hidden');
      container.innerHTML = state.cart.map(item => {
        const product = state.products.find(p => p.id === item.productId);
        if (!product) return '';
        return `
          <div class="flex gap-3.5 p-3 rounded-2xl bg-slate-50 border border-slate-200/80">
            <img
              src="${product.image}"
              alt="${product.title}"
              onerror="this.src='https://placehold.co/120x120/e2e8f0/475569?text=Item'"
              class="w-20 h-20 rounded-xl object-cover bg-white shrink-0 border border-slate-200"
            />
            <div class="flex-1 min-w-0">
              <div class="flex items-start justify-between gap-2">
                <h4 class="text-sm font-bold text-slate-900 truncate">${product.title}</h4>
                <button onclick="removeFromCart('${product.id}')" class="text-slate-400 hover:text-rose-600 p-0.5" title="Remove">
                  <i data-lucide="trash-2" class="w-4 h-4"></i>
                </button>
              </div>
              <p class="text-xs text-slate-500 font-mono mt-0.5">$${product.price.toFixed(2)} each</p>

              <div class="flex items-center justify-between mt-3">
                <div class="inline-flex items-center bg-white border border-slate-200 rounded-lg">
                  <button onclick="updateCartQuantity('${product.id}', -1)" class="px-2.5 py-1 text-slate-600 hover:text-slate-900 font-bold">-</button>
                  <span class="px-2.5 py-1 text-xs font-bold text-slate-900">${item.quantity}</span>
                  <button onclick="updateCartQuantity('${product.id}', 1)" class="px-2.5 py-1 text-slate-600 hover:text-slate-900 font-bold">+</button>
                </div>
                <span class="text-sm font-extrabold text-slate-900">$${(product.price * item.quantity).toFixed(2)}</span>
              </div>
            </div>
          </div>
        `;
      }).join('');

      document.getElementById('cart-subtotal').textContent = `$${subtotal.toFixed(2)}`;
      const discountRow = document.getElementById('cart-discount-row');
      if (state.promoApplied && discount > 0) {
        discountRow.classList.remove('hidden');
        document.getElementById('cart-discount').textContent = `-$${discount.toFixed(2)}`;
      } else {
        discountRow.classList.add('hidden');
      }
      document.getElementById('cart-tax').textContent = `$${tax.toFixed(2)}`;
      document.getElementById('cart-total').textContent = `$${total.toFixed(2)}`;

      lucide.createIcons();
    }

    // 8. MULTI-STEP CHECKOUT FLOW
    function openCheckoutModal() {
      toggleCart(false);
      state.checkoutStep = 1;
      document.getElementById('checkout-modal').classList.remove('hidden');
      renderCheckoutStep();
    }

    function closeCheckoutModal() {
      document.getElementById('checkout-modal').classList.add('hidden');
    }

    function renderCheckoutStep() {
      const body = document.getElementById('checkout-body');
      const { total, totalItems } = calculateCartTotals();

      [1, 2, 3].forEach(step => {
        const badge = document.getElementById(`step-badge-${step}`);
        if (step === state.checkoutStep) {
          badge.className = 'text-brand-600 font-extrabold';
        } else if (step < state.checkoutStep) {
          badge.className = 'text-emerald-600 font-semibold';
        } else {
          badge.className = 'text-slate-400';
        }
      });

      if (state.checkoutStep === 1) {
        body.innerHTML = `
          <form onsubmit="submitShippingStep(event)" class="space-y-4">
            <div>
              <label class="block text-xs font-semibold text-slate-700 uppercase mb-1">Full Name *</label>
              <input type="text" id="ship-name" required value="${state.shippingData.name || 'Ashok Kumar'}" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-300 text-sm outline-none focus:border-brand-500" />
            </div>
            <div>
              <label class="block text-xs font-semibold text-slate-700 uppercase mb-1">Email Address *</label>
              <input type="email" id="ship-email" required value="${state.shippingData.email || 'ashok.devops@jenkins-project.io'}" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-300 text-sm outline-none focus:border-brand-500" />
            </div>
            <div>
              <label class="block text-xs font-semibold text-slate-700 uppercase mb-1">Shipping Address *</label>
              <input type="text" id="ship-address" required value="${state.shippingData.address || '742 Cloud Pipeline Way, Suite 400'}" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-300 text-sm outline-none focus:border-brand-500" />
            </div>
            <div class="grid grid-cols-2 gap-3">
              <div>
                <label class="block text-xs font-semibold text-slate-700 uppercase mb-1">City *</label>
                <input type="text" id="ship-city" required value="${state.shippingData.city || 'Hyderabad'}" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-300 text-sm outline-none focus:border-brand-500" />
              </div>
              <div>
                <label class="block text-xs font-semibold text-slate-700 uppercase mb-1">Postal Code *</label>
                <input type="text" id="ship-zip" required value="${state.shippingData.zip || '500081'}" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-300 text-sm outline-none focus:border-brand-500" />
              </div>
            </div>
            <button type="submit" class="w-full py-3 rounded-xl bg-brand-600 hover:bg-brand-700 text-white font-bold text-sm mt-2">
              Continue to Payment ($${total.toFixed(2)})
            </button>
          </form>
        `;
      } else if (state.checkoutStep === 2) {
        body.innerHTML = `
          <form onsubmit="submitPaymentStep(event)" class="space-y-4">
            <div class="p-3.5 rounded-xl bg-slate-50 border border-slate-200 flex items-center justify-between text-xs">
              <span class="text-slate-600">Order Summary (${totalItems} items)</span>
              <span class="font-extrabold text-slate-900 text-sm">$${total.toFixed(2)}</span>
            </div>

            <div>
              <label class="block text-xs font-semibold text-slate-700 uppercase mb-1">Cardholder Name *</label>
              <input type="text" required value="${state.shippingData.name || 'Ashok Kumar'}" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-300 text-sm outline-none focus:border-brand-500" />
            </div>
            <div>
              <label class="block text-xs font-semibold text-slate-700 uppercase mb-1">Card Number (Sandbox) *</label>
              <input type="text" required value="4532 •••• •••• 8894" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-300 text-sm font-mono outline-none focus:border-brand-500" />
            </div>
            <div class="grid grid-cols-2 gap-3">
              <div>
                <label class="block text-xs font-semibold text-slate-700 uppercase mb-1">Expiry *</label>
                <input type="text" required value="09/29" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-300 text-sm font-mono outline-none focus:border-brand-500" />
              </div>
              <div>
                <label class="block text-xs font-semibold text-slate-700 uppercase mb-1">CVC *</label>
                <input type="text" required value="842" class="w-full px-3.5 py-2.5 rounded-xl border border-slate-300 text-sm font-mono outline-none focus:border-brand-500" />
              </div>
            </div>

            <div class="flex gap-3 pt-2">
              <button type="button" onclick="state.checkoutStep = 1; renderCheckoutStep();" class="px-4 py-3 rounded-xl border border-slate-300 text-slate-700 font-semibold text-sm">
                Back
              </button>
              <button type="submit" class="flex-1 py-3 rounded-xl bg-emerald-600 hover:bg-emerald-700 text-white font-bold text-sm shadow-md shadow-emerald-600/20">
                Place Order • $${total.toFixed(2)}
              </button>
            </div>
          </form>
        `;
      } else if (state.checkoutStep === 3) {
        const latestOrder = state.orders[0];
        body.innerHTML = `
          <div class="text-center py-4 space-y-4">
            <div class="w-16 h-16 rounded-full bg-emerald-100 text-emerald-600 flex items-center justify-center mx-auto">
              <i data-lucide="check-circle-2" class="w-9 h-9"></i>
            </div>
            <div>
              <span class="px-2.5 py-1 rounded-md bg-slate-100 font-mono text-xs font-bold text-slate-700">Order #${latestOrder.id}</span>
              <h4 class="text-xl font-extrabold text-slate-900 mt-2">Order Confirmed!</h4>
              <p class="text-xs text-slate-500 mt-1">A confirmation payload was dispatched via <code class="text-brand-600">POST /api/orders</code> and inventory was updated.</p>
            </div>

            <div class="p-4 rounded-2xl bg-slate-50 border border-slate-200 text-left text-xs space-y-1.5">
              <div class="flex justify-between">
                <span class="text-slate-500">Customer:</span>
                <span class="font-semibold text-slate-900">${latestOrder.customer.name}</span>
              </div>
              <div class="flex justify-between">
                <span class="text-slate-500">Destination:</span>
                <span class="font-semibold text-slate-900">${latestOrder.customer.city}</span>
              </div>
              <div class="flex justify-between">
                <span class="text-slate-500">Total Paid:</span>
                <span class="font-extrabold text-emerald-600">$${latestOrder.total.toFixed(2)}</span>
              </div>
            </div>

            <div class="flex gap-3 pt-2">
              <button onclick="closeCheckoutModal(); openOrdersModal();" class="flex-1 py-2.5 rounded-xl border border-slate-300 text-slate-800 font-semibold text-xs">
                View Order History
              </button>
              <button onclick="closeCheckoutModal()" class="flex-1 py-2.5 rounded-xl bg-brand-600 text-white font-bold text-xs">
                Continue Shopping
              </button>
            </div>
          </div>
        `;
      }
      lucide.createIcons();
    }

    function submitShippingStep(e) {
      e.preventDefault();
      state.shippingData = {
        name: document.getElementById('ship-name').value.trim(),
        email: document.getElementById('ship-email').value.trim(),
        address: document.getElementById('ship-address').value.trim(),
        city: document.getElementById('ship-city').value.trim(),
        zip: document.getElementById('ship-zip').value.trim()
      };
      state.checkoutStep = 2;
      renderCheckoutStep();
    }

    function submitPaymentStep(e) {
      e.preventDefault();
      const { subtotal, discount, tax, total } = calculateCartTotals();

      // Build order record
      const orderItems = state.cart.map(item => {
        const product = state.products.find(p => p.id === item.productId);
        // Decrement stock in DB
        if (product) {
          product.stock = Math.max(0, product.stock - item.quantity);
        }
        return {
          productId: item.productId,
          title: product ? product.title : 'Product',
          price: product ? product.price : 0,
          quantity: item.quantity
        };
      });

      const newOrder = {
        id: 'ORD-' + Math.floor(100000 + Math.random() * 900000),
        date: new Date().toLocaleString(),
        status: 'Confirmed & Packaged',
        customer: { ...state.shippingData },
        items: orderItems,
        subtotal,
        discount,
        tax,
        total
      };

      state.orders.unshift(newOrder);
      state.cart = [];
      state.promoApplied = false;

      saveProducts();
      saveCart();
      saveOrders();

      logApiRequest('POST', '/api/orders', 201, `Created ${newOrder.id} ($${total.toFixed(2)})`);
      renderProducts();
      updateCartUI();
      updateOrdersBadge();
      renderAdminTable();

      state.checkoutStep = 3;
      renderCheckoutStep();
      showToast(`Order ${newOrder.id} placed successfully!`, 'success');
    }

    // 9. ORDER HISTORY MODAL
    function updateOrdersBadge() {
      const badge = document.getElementById('orders-badge');
      if (state.orders.length > 0) {
        badge.textContent = state.orders.length;
        badge.classList.remove('hidden');
      } else {
        badge.classList.add('hidden');
      }
    }

    function openOrdersModal() {
      logApiRequest('GET', '/api/orders', 200, `Returned ${state.orders.length} order records`);
      const modal = document.getElementById('orders-modal');
      const container = document.getElementById('orders-list-container');

      if (state.orders.length === 0) {
        container.innerHTML = `
          <div class="text-center py-12">
            <div class="w-14 h-14 rounded-2xl bg-slate-100 text-slate-400 flex items-center justify-center mx-auto mb-3">
              <i data-lucide="package-open" class="w-7 h-7"></i>
            </div>
            <h4 class="font-bold text-slate-900">No orders placed yet</h4>
            <p class="text-xs text-slate-500 mt-1">Complete a checkout in the storefront to see persistent order records here.</p>
          </div>
        `;
      } else {
        container.innerHTML = state.orders.map(order => `
          <div class="p-4 rounded-2xl border border-slate-200 bg-slate-50/70 space-y-3">
            <div class="flex flex-wrap items-center justify-between gap-2 pb-2 border-b border-slate-200">
              <div>
                <span class="font-mono text-xs font-extrabold text-brand-700">${order.id}</span>
                <span class="text-xs text-slate-400 ml-2">${order.date}</span>
              </div>
              <span class="px-2.5 py-0.5 rounded-full bg-emerald-100 text-emerald-700 text-xs font-semibold">
                ${order.status}
              </span>
            </div>
            <div class="space-y-1">
              ${order.items.map(i => `
                <div class="flex justify-between text-xs text-slate-700">
                  <span>${i.quantity}x ${i.title}</span>
                  <span class="font-semibold">$${(i.price * i.quantity).toFixed(2)}</span>
                </div>
              `).join('')}
            </div>
            <div class="pt-2 border-t border-slate-200 flex items-center justify-between text-xs">
              <span class="text-slate-500">Shipped to: <strong class="text-slate-700">${order.customer.name}, ${order.customer.city}</strong></span>
              <span class="text-sm font-extrabold text-slate-900">Total: $${order.total.toFixed(2)}</span>
            </div>
          </div>
        `).join('');
      }

      modal.classList.remove('hidden');
      lucide.createIcons();
    }

    function closeOrdersModal() {
      document.getElementById('orders-modal').classList.add('hidden');
    }

    // 10. ADMIN / API SIMULATOR HANDLERS
    function handleCreateProduct(e) {
      e.preventDefault();
      const title = document.getElementById('new-prod-title').value.trim();
      const category = document.getElementById('new-prod-category').value;
      const price = parseFloat(document.getElementById('new-prod-price').value);
      const stock = parseInt(document.getElementById('new-prod-stock').value, 10);
      const rating = parseFloat(document.getElementById('new-prod-rating').value) || 4.8;
      const imageInput = document.getElementById('new-prod-image').value.trim();
      const description = document.getElementById('new-prod-desc').value.trim();

      const fallbackImages = {
        'Electronics': 'https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&w=800&q=80',
        'Fashion': 'https://images.unsplash.com/photo-1523381210434-271e8be1f52b?auto=format&fit=crop&w=800&q=80',
        'Home & Living': 'https://images.unsplash.com/photo-1513694203232-719a280e022f?auto=format&fit=crop&w=800&q=80',
        'Accessories': 'https://images.unsplash.com/photo-1524805444758-089113d48a6d?auto=format&fit=crop&w=800&q=80'
      };

      const newProduct = {
        id: 'AJP-' + category.slice(0, 2).toUpperCase() + '-' + Math.floor(100 + Math.random() * 900),
        title,
        category,
        price,
        rating: Math.min(5, Math.max(1, rating)),
        reviews: 1,
        stock,
        badge: 'New API Drop',
        image: imageInput || fallbackImages[category],
        description
      };

      state.products.unshift(newProduct);
      saveProducts();
      logApiRequest('POST', '/api/products', 201, `Inserted ${newProduct.id}: "${newProduct.title}"`);

      e.target.reset();
      renderProducts();
      renderAdminTable();
      updateAdminStats();
      showToast(`Product "${newProduct.title}" added via POST /api/products`, 'success');
    }

    function deleteProduct(productId) {
      state.products = state.products.filter(p => p.id !== productId);
      state.cart = state.cart.filter(c => c.productId !== productId);
      saveProducts();
      saveCart();
      logApiRequest('DELETE', `/api/products/${productId}`, 200, 'Record deleted from DB');
      renderProducts();
      renderAdminTable();
      updateCartUI();
      updateAdminStats();
      showToast(`Deleted product ${productId}`, 'info');
    }

    function resetDatabase() {
      state.products = [...DEFAULT_PRODUCTS];
      saveProducts();
      logApiRequest('POST', '/api/admin/seed', 200, 'Database restored to default seed state');
      renderProducts();
      renderAdminTable();
      updateAdminStats();
      showToast('Database seeded with default catalog items.', 'success');
    }

    function clearApiLogs() {
      state.apiLogs = [];
      localStorage.removeItem(STORAGE_KEYS.LOGS);
      renderApiLogs();
      updateAdminStats();
    }

    function renderApiLogs() {
      const container = document.getElementById('api-logs-container');
      if (!container) return;

      if (state.apiLogs.length === 0) {
        container.innerHTML = `<p class="text-slate-500">No HTTP requests logged yet...</p>`;
        return;
      }

      container.innerHTML = state.apiLogs.map(log => {
        const methodColor =
          log.method === 'GET' ? 'text-sky-400' :
          log.method === 'POST' ? 'text-emerald-400' :
          'text-rose-400';

        return `
          <div class="flex flex-wrap items-center gap-2 border-b border-slate-900 pb-1.5">
            <span class="text-slate-500">[${log.timestamp}]</span>
            <span class="font-bold ${methodColor}">${log.method}</span>
            <span class="text-slate-200">${log.endpoint}</span>
            <span class="px-1.5 py-0.2 rounded bg-emerald-500/15 text-emerald-400">${log.status}</span>
            <span class="text-slate-500">(${log.latency})</span>
            ${log.payloadSummary ? `<span class="text-slate-400 truncate">— ${log.payloadSummary}</span>` : ''}
          </div>
        `;
      }).join('');
    }

    function renderAdminTable() {
      const tbody = document.getElementById('admin-products-table');
      if (!tbody) return;

      tbody.innerHTML = state.products.map(p => `
        <tr class="hover:bg-slate-50">
          <td class="px-4 py-3 font-medium text-slate-900">
            <div class="flex items-center gap-2.5">
              <img src="${p.image}" onerror="this.src='https://placehold.co/60x60/e2e8f0/475569?text=IMG'" class="w-8 h-8 rounded-lg object-cover bg-slate-100" />
              <div>
                <p class="font-semibold text-xs">${p.title}</p>
                <p class="font-mono text-[10px] text-slate-400">${p.id}</p>
              </div>
            </div>
          </td>
          <td class="px-4 py-3 text-xs text-slate-600">${p.category}</td>
          <td class="px-4 py-3 text-xs font-bold text-slate-900">$${p.price.toFixed(2)}</td>
          <td class="px-4 py-3 text-xs font-mono ${p.stock <= 5 ? 'text-amber-600 font-bold' : 'text-emerald-600'}">${p.stock}</td>
          <td class="px-4 py-3 text-right">
            <button onclick="deleteProduct('${p.id}')" class="text-rose-600 hover:text-rose-800 text-xs font-semibold">Delete</button>
          </td>
        </tr>
      `).join('');
    }

    function updateAdminStats() {
      document.getElementById('stat-total-products').textContent = state.products.length;
      document.getElementById('stat-total-orders').textContent = state.orders.length;
      const revenue = state.orders.reduce((sum, o) => sum + o.total, 0);
      document.getElementById('stat-total-revenue').textContent = `$${revenue.toFixed(2)}`;
      document.getElementById('stat-api-calls').textContent = state.apiLogs.length;
    }

    // 11. CUSTOM TOAST NOTIFICATIONS (REPLACING ALERT)
    function showToast(message, type = 'info') {
      const container = document.getElementById('toast-container');
      const toast = document.createElement('div');
      const colors = {
        success: 'bg-slate-900 text-white border-emerald-500/40',
        warning: 'bg-amber-950 text-amber-100 border-amber-500/40',
        info: 'bg-slate-900 text-white border-brand-500/40'
      };
      toast.className = `pointer-events-auto px-4 py-3 rounded-xl border shadow-xl text-xs font-semibold flex items-center justify-between gap-3 transition-all duration-300 ${colors[type] || colors.info}`;
      toast.innerHTML = `
        <span>${message}</span>
        <button onclick="this.parentElement.remove()" class="text-slate-400 hover:text-white">✕</button>
      `;
      container.appendChild(toast);
      setTimeout(() => {
        toast.style.opacity = '0';
        toast.style.transform = 'translateY(8px)';
        setTimeout(() => toast.remove(), 300);
      }, 3200);
    }

    // Initialize on load
    window.addEventListener('DOMContentLoaded', initApp);
  </script>
</body>
</html>
