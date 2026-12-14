<!DOCTYPE html>
<html lang="en" class="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NovaTrade | Modern Stock Market & Portfolio Terminal</title>
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Chart.js for Interactive Charts -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <!-- Google Fonts: Inter & JetBrains Mono -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Font Awesome for crisp UI Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <script>
        tailwind.config = {
            darkMode: 'class',
            theme: {
                extend: {
                    fontFamily: {
                        sans: ['Inter', 'sans-serif'],
                        mono: ['JetBrains Mono', 'monospace'],
                    },
                    colors: {
                        slate: {
                            850: '#151e32',
                            900: '#0f172a',
                            950: '#090d16',
                        }
                    }
                }
            }
        }
    </script>
</head>
<body class="bg-slate-950 text-slate-100 font-sans antialiased selection:bg-indigo-500 selection:text-white min-h-screen flex flex-col">

    <!-- Top Navigation Bar -->
    <header class="sticky top-0 z-40 bg-slate-950/90 backdrop-blur-md border-b border-slate-800/80">
        <div class="max-w-[1600px] mx-auto px-4 sm:px-6 h-16 flex items-center justify-between gap-4">
            <!-- Brand & Live Market Status -->
            <div class="flex items-center gap-4">
                <div class="flex items-center gap-2.5">
                    <div class="w-9 h-9 rounded-xl bg-gradient-to-tr from-indigo-600 to-cyan-400 flex items-center justify-center shadow-lg shadow-indigo-500/20">
                        <i class="fa-solid fa-chart-line text-white text-base"></i>
                    </div>
                    <span class="text-xl font-bold tracking-tight bg-gradient-to-r from-white to-slate-400 bg-clip-text text-transparent">NovaTrade</span>
                </div>
                <div class="hidden md:flex items-center gap-2 px-3 py-1 rounded-full bg-emerald-500/10 border border-emerald-500/20 text-emerald-400 text-xs font-medium">
                    <span class="w-2 h-2 rounded-full bg-emerald-400 animate-pulse"></span>
                    NASDAQ LIVE • SIMULATED FEED
                </div>
            </div>

            <!-- Search Filter -->
            <div class="flex-1 max-w-md hidden sm:block">
                <div class="relative">
                    <i class="fa-solid fa-magnifying-glass absolute left-3.5 top-1/2 -translate-y-1/2 text-slate-400 text-sm"></i>
                    <input type="text" id="stockSearchInput" placeholder="Search ticker or company (e.g. NVDA, Apple)..." 
                        class="w-full bg-slate-900/90 border border-slate-800 rounded-xl pl-10 pr-4 py-2 text-sm text-slate-200 placeholder-slate-500 focus:outline-none focus:border-indigo-500 focus:ring-1 focus:ring-indigo-500 transition">
                </div>
            </div>

            <!-- Portfolio Quick Summary Pill -->
            <div class="flex items-center gap-3 sm:gap-5">
                <div class="text-right">
                    <div class="text-[11px] uppercase tracking-wider text-slate-400 font-medium">Net Portfolio Value</div>
                    <div id="headerPortfolioValue" class="font-mono text-base sm:text-lg font-bold text-white">$100,000.00</div>
                </div>
                <div class="hidden lg:block h-8 w-px bg-slate-800"></div>
                <div class="hidden lg:block text-right">
                    <div class="text-[11px] uppercase tracking-wider text-slate-400 font-medium">Buying Power</div>
                    <div id="headerCashBalance" class="font-mono text-base font-semibold text-emerald-400">$100,000.00</div>
                </div>
                <button onclick="resetPortfolioModal()" title="Reset Virtual Account" class="p-2.5 rounded-xl bg-slate-900 hover:bg-slate-800 border border-slate-800 text-slate-400 hover:text-white transition">
                    <i class="fa-solid fa-rotate-right text-sm"></i>
                </button>
            </div>
        </div>
    </header>

    <!-- Toast Notification Banner (Replaces alert) -->
    <div id="toastContainer" class="fixed bottom-5 right-5 z-50 flex flex-col gap-2 pointer-events-none"></div>

    <!-- Main Dashboard Grid -->
    <main class="flex-1 max-w-[1600px] w-full mx-auto px-4 sm:px-6 py-6 grid grid-cols-1 lg:grid-cols-12 gap-6">
        
        <!-- LEFT COLUMN: Market Watchlist (4 cols on desktop) -->
        <section class="lg:col-span-4 xl:col-span-3 flex flex-col gap-5">
            <!-- Market Indices Mini Ticker -->
            <div class="grid grid-cols-2 gap-3">
                <div class="bg-slate-900/70 border border-slate-800/80 rounded-2xl p-3.5">
                    <div class="flex items-center justify-between text-xs text-slate-400 mb-1">
                        <span>S&P 500</span>
                        <span class="text-emerald-400 font-mono">+0.84%</span>
                    </div>
                    <div class="font-mono font-bold text-base text-white">6,142.30</div>
                </div>
                <div class="bg-slate-900/70 border border-slate-800/80 rounded-2xl p-3.5">
                    <div class="flex items-center justify-between text-xs text-slate-400 mb-1">
                        <span>NASDAQ</span>
                        <span class="text-emerald-400 font-mono">+1.26%</span>
                    </div>
                    <div class="font-mono font-bold text-base text-white">19,890.15</div>
                </div>
            </div>

            <!-- Watchlist Panel -->
            <div class="bg-slate-900/70 border border-slate-800/80 rounded-2xl p-4 flex-1 flex flex-col">
                <div class="flex items-center justify-between mb-4">
                    <div>
                        <h2 class="text-base font-semibold text-white">Market Watchlist</h2>
                        <p class="text-xs text-slate-400">Click a stock to inspect & trade</p>
                    </div>
                    <button id="toggleSimBtn" onclick="toggleSimulation()" class="px-2.5 py-1.5 rounded-lg bg-indigo-500/15 border border-indigo-500/30 text-indigo-400 text-xs font-medium hover:bg-indigo-500/25 transition flex items-center gap-1.5">
                        <i id="simIcon" class="fa-solid fa-pause text-[10px]"></i>
                        <span id="simText">Live Ticks</span>
                    </button>
                </div>

                <!-- Mobile Search -->
                <div class="sm:hidden mb-3">
                    <input type="text" id="mobileSearchInput" placeholder="Filter stocks..." 
                        class="w-full bg-slate-950 border border-slate-800 rounded-xl px-3.5 py-2 text-sm text-slate-200 placeholder-slate-500 focus:outline-none focus:border-indigo-500">
                </div>

                <!-- Stock Watchlist Items -->
                <div id="watchlistContainer" class="flex flex-col gap-2.5 overflow-y-auto max-h-[680px] pr-1">
                    <!-- Populated dynamically via JS -->
                </div>
            </div>
        </section>

        <!-- CENTER COLUMN: Interactive Stock Detail View + News (5 cols on lg, 6 on xl) -->
        <section class="lg:col-span-8 xl:col-span-6 flex flex-col gap-6">
            
            <!-- Company Banner & Header Card -->
            <div class="bg-slate-900/70 border border-slate-800/80 rounded-2xl overflow-hidden shadow-xl">
                <!-- Company Hero Banner Image -->
                <div class="relative h-36 sm:h-44 w-full overflow-hidden bg-slate-800">
                    <img id="detailBannerImg" src="https://images.unsplash.com/photo-1611974789855-9c2a0a7236a3?auto=format&fit=crop&w=1200&q=80" 
                         onerror="this.onerror=null;this.src='https://placehold.co/1200x300/1e293b/94a3b8?text=Market+Terminal';"
                         alt="Company Header Banner" class="w-full h-full object-cover opacity-55 transition-all duration-500">
                    <div class="absolute inset-0 bg-gradient-to-t from-slate-900 via-slate-900/50 to-transparent"></div>
                    
                    <!-- Sector Badge -->
                    <div class="absolute top-4 right-4">
                        <span id="detailSectorBadge" class="px-3 py-1 rounded-full bg-slate-950/80 backdrop-blur-md border border-slate-700/70 text-xs font-medium text-slate-300">
                            Technology • Semiconductors
                        </span>
                    </div>
                </div>

                <!-- Company Identity & Price Header -->
                <div class="px-5 sm:px-6 pb-6 -mt-10 relative z-10">
                    <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
                        <div class="flex items-end gap-4">
                            <!-- High-Res Company Logo Box -->
                            <div id="detailLogoContainer" class="w-16 h-16 sm:w-20 sm:h-20 rounded-2xl bg-slate-950 border-2 border-slate-800 p-2.5 flex items-center justify-center shadow-2xl shrink-0">
                                <!-- SVG Logo injected here -->
                            </div>
                            <div class="pb-1">
                                <div class="flex items-center gap-2.5">
                                    <h1 id="detailCompanyName" class="text-xl sm:text-2xl font-bold text-white">NVIDIA Corporation</h1>
                                    <span id="detailTickerBadge" class="px-2 py-0.5 rounded-md bg-slate-800 text-slate-300 font-mono text-xs font-semibold">NVDA</span>
                                </div>
                                <p id="detailTagline" class="text-xs sm:text-sm text-slate-400 mt-0.5 line-clamp-1">AI Computing, Data Center GPUs & Accelerated Graphics</p>
                            </div>
                        </div>

                        <!-- Live Price & Change -->
                        <div class="sm:text-right pt-2 sm:pt-0 border-t sm:border-t-0 border-slate-800/80">
                            <div id="detailPrice" class="font-mono text-2xl sm:text-3xl font-bold text-white tracking-tight">$142.80</div>
                            <div class="flex items-center sm:justify-end gap-2 mt-1">
                                <span id="detailChangeBadge" class="inline-flex items-center gap-1 px-2 py-0.5 rounded-md text-xs font-mono font-semibold bg-emerald-500/15 text-emerald-400">
                                    <i class="fa-solid fa-caret-up"></i> +$4.15 (+2.99%)
                                </span>
                                <span class="text-[11px] text-slate-500">Today</span>
                            </div>
                        </div>
                    </div>

                    <!-- Timeframe Selector & Interactive Main Chart -->
                    <div class="mt-6">
                        <div class="flex flex-wrap items-center justify-between gap-2 mb-3">
                            <div class="flex items-center gap-1 bg-slate-950/90 p-1 rounded-xl border border-slate-800/80" id="timeframeButtons">
                                <button data-tf="1D" class="tf-btn px-3 py-1 rounded-lg text-xs font-semibold bg-indigo-600 text-white transition">1D</button>
                                <button data-tf="1W" class="tf-btn px-3 py-1 rounded-lg text-xs font-semibold text-slate-400 hover:text-white transition">1W</button>
                                <button data-tf="1M" class="tf-btn px-3 py-1 rounded-lg text-xs font-semibold text-slate-400 hover:text-white transition">1M</button>
                                <button data-tf="1Y" class="tf-btn px-3 py-1 rounded-lg text-xs font-semibold text-slate-400 hover:text-white transition">1Y</button>
                            </div>
                            <div class="text-xs text-slate-400 font-mono">
                                Hover chart for historical price points
                            </div>
                        </div>

                        <!-- Responsive Chart Container -->
                        <div class="relative w-full h-64 sm:h-72 bg-slate-950/50 rounded-xl p-2 border border-slate-800/60">
                            <canvas id="mainStockChart"></canvas>
                        </div>
                    </div>

                    <!-- Key Financial Metrics Grid -->
                    <div class="grid grid-cols-2 sm:grid-cols-4 gap-3 mt-5">
                        <div class="bg-slate-950/70 border border-slate-800/80 rounded-xl p-3">
                            <div class="text-[11px] text-slate-400 uppercase tracking-wider">Market Cap</div>
                            <div id="metricMarketCap" class="font-mono text-sm sm:text-base font-semibold text-white mt-0.5">$3.49T</div>
                        </div>
                        <div class="bg-slate-950/70 border border-slate-800/80 rounded-xl p-3">
                            <div class="text-[11px] text-slate-400 uppercase tracking-wider">P/E Ratio</div>
                            <div id="metricPeRatio" class="font-mono text-sm sm:text-base font-semibold text-white mt-0.5">54.20</div>
                        </div>
                        <div class="bg-slate-950/70 border border-slate-800/80 rounded-xl p-3">
                            <div class="text-[11px] text-slate-400 uppercase tracking-wider">52W Range</div>
                            <div id="metric52W" class="font-mono text-xs sm:text-sm font-semibold text-white mt-1">$75.60 - $152.89</div>
                        </div>
                        <div class="bg-slate-950/70 border border-slate-800/80 rounded-xl p-3">
                            <div class="text-[11px] text-slate-400 uppercase tracking-wider">24h Volume</div>
                            <div id="metricVolume" class="font-mono text-sm sm:text-base font-semibold text-white mt-0.5">218.4M</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Company News & Intelligence Feed with Thumbnail Images -->
            <div class="bg-slate-900/70 border border-slate-800/80 rounded-2xl p-5 sm:p-6">
                <div class="flex items-center justify-between mb-4">
                    <div class="flex items-center gap-2">
                        <i class="fa-regular fa-newspaper text-indigo-400"></i>
                        <h3 class="text-base font-semibold text-white">Latest Market Intelligence & News</h3>
                    </div>
                    <span id="newsTickerLabel" class="text-xs font-mono text-slate-400">NVDA FEED</span>
                </div>

                <div id="companyNewsContainer" class="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <!-- Populated dynamically with thumbnail images -->
                </div>
            </div>
        </section>

        <!-- RIGHT COLUMN: Buy/Sell Order Ticket & Portfolio Holdings (3 cols on xl, full width on lg) -->
        <section class="lg:col-span-12 xl:col-span-3 grid grid-cols-1 md:grid-cols-2 xl:grid-cols-1 gap-6 content-start">
            
            <!-- Simulated Order Execution Ticket -->
            <div class="bg-slate-900/70 border border-slate-800/80 rounded-2xl p-5 shadow-xl">
                <div class="flex items-center justify-between mb-4">
                    <h3 class="text-base font-semibold text-white">Trade Execution</h3>
                    <span id="tradeTicketSymbol" class="px-2.5 py-1 rounded-lg bg-indigo-500/15 border border-indigo-500/30 text-indigo-400 font-mono text-xs font-bold">NVDA</span>
                </div>

                <!-- Buy / Sell Tabs -->
                <div class="grid grid-cols-2 gap-2 p-1 bg-slate-950 rounded-xl border border-slate-800 mb-4">
                    <button id="tabBuyBtn" onclick="setOrderSide('BUY')" class="py-2 rounded-lg text-xs font-bold uppercase tracking-wider bg-emerald-500 text-slate-950 shadow transition">
                        Buy Shares
                    </button>
                    <button id="tabSellBtn" onclick="setOrderSide('SELL')" class="py-2 rounded-lg text-xs font-bold uppercase tracking-wider text-slate-400 hover:text-white transition">
                        Sell Shares
                    </button>
                </div>

                <!-- Order Form -->
                <form id="orderForm" onsubmit="executeOrder(event)" class="space-y-4">
                    <div>
                        <div class="flex justify-between text-xs mb-1.5">
                            <label for="shareQuantityInput" class="text-slate-400 font-medium">Quantity (Shares)</label>
                            <button type="button" onclick="setMaxShares()" class="text-indigo-400 hover:text-indigo-300 font-mono text-[11px] underline">
                                Max Available
                            </button>
                        </div>
                        <div class="relative">
                            <input type="number" id="shareQuantityInput" min="1" step="1" value="10" required
                                class="w-full bg-slate-950 border border-slate-800 rounded-xl px-4 py-2.5 font-mono text-base font-semibold text-white focus:outline-none focus:border-indigo-500 transition">
                            <div class="absolute right-2 top-1/2 -translate-y-1/2 flex gap-1">
                                <button type="button" onclick="adjustShares(1)" class="px-2 py-1 rounded bg-slate-800 hover:bg-slate-700 text-xs font-mono text-slate-300">+1</button>
                                <button type="button" onclick="adjustShares(10)" class="px-2 py-1 rounded bg-slate-800 hover:bg-slate-700 text-xs font-mono text-slate-300">+10</button>
                            </div>
                        </div>
                    </div>

                    <!-- Order Breakdown Summary -->
                    <div class="bg-slate-950/80 border border-slate-800/80 rounded-xl p-3.5 space-y-2 text-xs">
                        <div class="flex justify-between text-slate-400">
                            <span>Market Price</span>
                            <span id="ticketMarketPrice" class="font-mono text-slate-200 font-medium">$142.80</span>
                        </div>
                        <div class="flex justify-between text-slate-400">
                            <span>Currently Owned</span>
                            <span id="ticketOwnedShares" class="font-mono text-slate-200 font-medium">0 shares</span>
                        </div>
                        <div class="border-t border-slate-800 pt-2 flex justify-between text-sm font-semibold">
                            <span class="text-slate-300">Estimated Total</span>
                            <span id="ticketEstimatedTotal" class="font-mono text-white">$1,428.00</span>
                        </div>
                    </div>

                    <button type="submit" id="submitOrderBtn" class="w-full py-3 rounded-xl font-bold text-sm text-slate-950 bg-emerald-500 hover:bg-emerald-400 active:scale-[0.99] transition shadow-lg shadow-emerald-500/20">
                        Buy 10 NVDA
                    </button>
                </form>
            </div>

            <!-- Portfolio Holdings & Asset Allocation Card -->
            <div class="bg-slate-900/70 border border-slate-800/80 rounded-2xl p-5 flex flex-col gap-4">
                <div class="flex items-center justify-between">
                    <div>
                        <h3 class="text-base font-semibold text-white">Your Portfolio</h3>
                        <p class="text-xs text-slate-400">Live holdings & allocation</p>
                    </div>
                    <div id="portfolioTotalReturnBadge" class="px-2.5 py-1 rounded-lg bg-slate-800 font-mono text-xs font-semibold text-slate-300">
                        +0.00%
                    </div>
                </div>

                <!-- Portfolio Summary Cards -->
                <div class="grid grid-cols-2 gap-2.5">
                    <div class="bg-slate-950/80 border border-slate-800/80 rounded-xl p-3">
                        <div class="text-[11px] text-slate-400">Invested Equity</div>
                        <div id="portfolioEquityValue" class="font-mono text-sm font-bold text-white mt-0.5">$0.00</div>
                    </div>
                    <div class="bg-slate-950/80 border border-slate-800/80 rounded-xl p-3">
                        <div class="text-[11px] text-slate-400">Cash Balance</div>
                        <div id="portfolioCashValue" class="font-mono text-sm font-bold text-emerald-400 mt-0.5">$100,000.00</div>
                    </div>
                </div>

                <!-- Allocation Doughnut Chart -->
                <div class="relative h-44 w-full flex items-center justify-center bg-slate-950/40 rounded-xl p-2 border border-slate-800/60">
                    <canvas id="allocationChart"></canvas>
                </div>

                <!-- Holdings Table / List -->
                <div>
                    <div class="text-xs font-semibold uppercase tracking-wider text-slate-400 mb-2.5">Active Positions</div>
                    <div id="holdingsListContainer" class="space-y-2 max-h-64 overflow-y-auto pr-1">
                        <!-- Dynamically populated -->
                    </div>
                </div>
            </div>

        </section>
    </main>

    <!-- Confirmation Modal for Account Reset (Replaces window.confirm) -->
    <div id="resetModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-950/80 backdrop-blur-sm p-4">
        <div class="bg-slate-900 border border-slate-800 rounded-2xl max-w-sm w-full p-6 shadow-2xl">
            <div class="w-12 h-12 rounded-xl bg-amber-500/15 border border-amber-500/30 text-amber-400 flex items-center justify-center mb-4">
                <i class="fa-solid fa-triangle-exclamation text-xl"></i>
            </div>
            <h3 class="text-lg font-bold text-white">Reset Virtual Portfolio?</h3>
            <p class="text-sm text-slate-400 mt-2">This will clear all your stock positions and restore your virtual cash balance back to <span class="font-mono text-white font-semibold">$100,000.00</span>.</p>
            <div class="flex items-center justify-end gap-3 mt-6">
                <button onclick="closeResetModal()" class="px-4 py-2 rounded-xl bg-slate-800 hover:bg-slate-700 text-sm font-medium text-slate-200 transition">Cancel</button>
                <button onclick="confirmResetPortfolio()" class="px-4 py-2 rounded-xl bg-rose-600 hover:bg-rose-500 text-sm font-semibold text-white transition">Reset Account</button>
            </div>
        </div>
    </div>

    <script>
        /**
         * ============================================================================
         * 1. RICH STOCK DATASET WITH CUSTOM SVG COMPANY LOGOS & BANNER/NEWS IMAGES
         * ============================================================================
         */
        const STOCKS_DATA = [
            {
                ticker: 'NVDA',
                name: 'NVIDIA Corporation',
                sector: 'Technology • Semiconductors',
                tagline: 'AI Computing, Data Center GPUs & Accelerated Graphics',
                price: 142.80,
                prevClose: 138.65,
                marketCap: '$3.49T',
                peRatio: '54.20',
                range52W: '$75.60 - $152.89',
                volume: '218.4M',
                color: '#76b900',
                bannerImg: 'https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&w=1200&q=80',
                logoSvg: `<svg viewBox="0 0 64 64" class="w-full h-full"><rect width="64" height="64" rx="14" fill="#76B900"/><path d="M27 20c8.5-3.5 19.5 1 22 10.5-3.8 7.5-12.5 11.5-21 9.5-5.5-1.3-9.5-5.5-10.5-10.5 2-4.5 5-7.8 9.5-9.5zm2 5.5c-3 1.2-4.8 3.5-5.2 6.5 1.2 2.8 4 4.8 7.2 5.2 4.8.6 9.5-1.8 11.8-6-1.8-5.2-8.2-7.8-13.8-5.7z" fill="#fff"/><circle cx="32" cy="31" r="3.5" fill="#fff"/></svg>`,
                news: [
                    {
                        title: 'Next-Gen Blackwell AI Cluster Shipments Accelerate Across Cloud Hyperscalers',
                        source: 'Bloomberg Tech',
                        time: '1h ago',
                        img: 'https://images.unsplash.com/photo-1558494949-ef010cbdcc31?auto=format&fit=crop&w=500&q=80'
                    },
                    {
                        title: 'Enterprise AI Inference Demand Pushes Data Center Revenue to Record Highs',
                        source: 'Reuters Markets',
                        time: '4h ago',
                        img: 'https://images.unsplash.com/photo-1620712943543-bcc4688e7485?auto=format&fit=crop&w=500&q=80'
                    }
                ]
            },
            {
                ticker: 'AAPL',
                name: 'Apple Inc.',
                sector: 'Technology • Consumer Electronics',
                tagline: 'iPhone, Mac, Wearables & High-Margin Digital Services Ecosystem',
                price: 234.50,
                prevClose: 231.90,
                marketCap: '$3.56T',
                peRatio: '36.85',
                range52W: '$164.08 - $237.49',
                volume: '48.2M',
                color: '#38bdf8',
                bannerImg: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1200&q=80',
                logoSvg: `<svg viewBox="0 0 64 64" class="w-full h-full"><rect width="64" height="64" rx="14" fill="#1e293b"/><path d="M40.8 33.4c-.1-4.8 3.9-7.1 4.1-7.2-2.2-3.3-5.7-3.7-6.9-3.8-2.9-.3-5.8 1.7-7.3 1.7-1.5 0-3.8-1.7-6.3-1.6-3.2.1-6.2 1.9-7.8 4.8-3.4 5.8-.9 14.4 2.4 19.1 1.6 2.3 3.5 4.9 6 4.8 2.4-.1 3.3-1.6 6.2-1.6 2.9 0 3.7 1.6 6.3 1.5 2.6-.1 4.2-2.3 5.8-4.7 1.8-2.7 2.6-5.3 2.6-5.4-.1-.1-5.1-2-5.1-7.6zM36.1 19.3c1.3-1.6 2.2-3.8 2-6.1-1.9.1-4.3 1.3-5.6 2.9-1.2 1.4-2.3 3.7-2 5.9 2.2.2 4.3-1.1 5.6-2.7z" fill="#f8fafc"/></svg>`,
                news: [
                    {
                        title: 'Apple Intelligence Rollout Drives Strong Holiday Upgrade Cycle in North America',
                        source: 'Financial Times',
                        time: '2h ago',
                        img: 'https://images.unsplash.com/photo-1510557880182-3d4d3cba35a5?auto=format&fit=crop&w=500&q=80'
                    },
                    {
                        title: 'Services Division Crosses $100B Annual Run Rate Amid Paid Subscription Surge',
                        source: 'CNBC',
                        time: '5h ago',
                        img: 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?auto=format&fit=crop&w=500&q=80'
                    }
                ]
            },
            {
                ticker: 'MSFT',
                name: 'Microsoft Corporation',
                sector: 'Technology • Cloud & Enterprise Software',
                tagline: 'Azure Cloud Infrastructure, Office 365 & Enterprise Copilot AI',
                price: 448.20,
                prevClose: 451.10,
                marketCap: '$3.33T',
                peRatio: '37.12',
                range52W: '$385.58 - $468.35',
                volume: '19.7M',
                color: '#0ea5e9',
                bannerImg: 'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=1200&q=80',
                logoSvg: `<svg viewBox="0 0 64 64" class="w-full h-full"><rect width="64" height="64" rx="14" fill="#0f172a"/><rect x="16" y="16" width="14" height="14" rx="2" fill="#f25022"/><rect x="34" y="16" width="14" height="14" rx="2" fill="#7fba00"/><rect x="16" y="34" width="14" height="14" rx="2" fill="#00a4ef"/><rect x="34" y="34" width="14" height="14" rx="2" fill="#ffb900"/></svg>`,
                news: [
                    {
                        title: 'Azure Cloud Growth Hits 33% YoY as Enterprise AI Workloads Scale Globally',
                        source: 'Wall Street Journal',
                        time: '3h ago',
                        img: 'https://images.unsplash.com/photo-1544197150-b99a580bb7a8?auto=format&fit=crop&w=500&q=80'
                    },
                    {
                        title: 'Fortune 500 Adoption of Microsoft 365 Copilot Accelerates in Q4',
                        source: 'TechCrunch',
                        time: '6h ago',
                        img: 'https://images.unsplash.com/photo-1497215728101-856f4ea42174?auto=format&fit=crop&w=500&q=80'
                    }
                ]
            },
            {
                ticker: 'TSLA',
                name: 'Tesla, Inc.',
                sector: 'Automotive • Clean Energy & Robotics',
                tagline: 'Electric Vehicles, Autonomous Full Self-Driving & Megapack Storage',
                price: 348.90,
                prevClose: 336.40,
                marketCap: '$1.12T',
                peRatio: '92.40',
                range52W: '$138.80 - $365.00',
                volume: '89.5M',
                color: '#f43f5e',
                bannerImg: 'https://images.unsplash.com/photo-1560958089-b8a1929cea89?auto=format&fit=crop&w=1200&q=80',
                logoSvg: `<svg viewBox="0 0 64 64" class="w-full h-full"><rect width="64" height="64" rx="14" fill="#e11d48"/><path d="M16 20c10-3 22-3 32 0l-2 4c-8.5-2.2-19.5-2.2-28 0l-2-4zm16 5c4.5 0 9 .6 13 1.8l-1.5 3.2c-3-.8-6.2-1.2-9.5-1.3L32 49l-2-20.3c-3.3.1-6.5.5-9.5 1.3L19 26.8c4-1.2 8.5-1.8 13-1.8z" fill="#fff"/></svg>`,
                news: [
                    {
                        title: 'Megapack Energy Storage Deployments Double YoY as Utility Grid Demand Booms',
                        source: 'Bloomberg',
                        time: '1h ago',
                        img: 'https://images.unsplash.com/photo-1593941707882-a5bba14938c7?auto=format&fit=crop&w=500&q=80'
                    },
                    {
                        title: 'Analysts Highlight Autonomous Fleet Software Margins Ahead of Next Investor Day',
                        source: 'Barron’s',
                        time: '7h ago',
                        img: 'https://images.unsplash.com/photo-1536700503339-1e4b06520771?auto=format&fit=crop&w=500&q=80'
                    }
                ]
            },
            {
                ticker: 'AMZN',
                name: 'Amazon.com, Inc.',
                sector: 'Consumer Cyclical • Cloud & E-Commerce',
                tagline: 'Global E-Commerce Logistics, AWS Cloud & Digital Advertising',
                price: 214.60,
                prevClose: 211.25,
                marketCap: '$2.25T',
                peRatio: '44.90',
                range52W: '$144.05 - $219.80',
                volume: '37.9M',
                color: '#f59e0b',
                bannerImg: 'https://images.unsplash.com/photo-1586528116311-ad8dd3c8310d?auto=format&fit=crop&w=1200&q=80',
                logoSvg: `<svg viewBox="0 0 64 64" class="w-full h-full"><rect width="64" height="64" rx="14" fill="#1e293b"/><text x="32" y="36" text-anchor="middle" fill="#fff" font-family="Inter, sans-serif" font-weight="800" font-size="24">a</text><path d="M18 42c8 5.5 20 5.5 28 0" stroke="#f59e0b" stroke-width="3.5" stroke-linecap="round" fill="none"/><path d="M43 39l4 3-3 4" stroke="#f59e0b" stroke-width="3" stroke-linecap="round" stroke-linejoin="round" fill="none"/></svg>`,
                news: [
                    {
                        title: 'AWS Custom Trainium AI Chips Attract Major Foundation Model Startups',
                        source: 'Reuters',
                        time: '2h ago',
                        img: 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&w=500&q=80'
                    },
                    {
                        title: 'Regional Fulfillment Automation Lifts North America Retail Operating Margins',
                        source: 'MarketWatch',
                        time: '8h ago',
                        img: 'https://images.unsplash.com/photo-1566576912321-d58ddd7a6088?auto=format&fit=crop&w=500&q=80'
                    }
                ]
            },
            {
                ticker: 'GOOGL',
                name: 'Alphabet Inc.',
                sector: 'Communication Services • Search & AI',
                tagline: 'Google Search, YouTube, Google Cloud & Gemini AI Models',
                price: 184.35,
                prevClose: 185.80,
                marketCap: '$2.28T',
                peRatio: '24.60',
                range52W: '$130.67 - $191.75',
                volume: '25.1M',
                color: '#6366f1',
                bannerImg: 'https://images.unsplash.com/photo-1573164713988-8665fc963095?auto=format&fit=crop&w=1200&q=80',
                logoSvg: `<svg viewBox="0 0 64 64" class="w-full h-full"><rect width="64" height="64" rx="14" fill="#ffffff"/><path d="M47.5 32.4c0-1.1-.1-2.2-.3-3.2H32v6.1h8.7c-.4 2-1.5 3.7-3.2 4.8v4h5.2c3-2.8 4.8-6.9 4.8-11.7z" fill="#4285F4"/><path d="M32 48c4.4 0 8-1.4 10.7-3.9l-5.2-4c-1.4 1-3.3 1.6-5.5 1.6-4.2 0-7.8-2.9-9.1-6.7h-5.4v4.1C20.2 44.4 25.7 48 32 48z" fill="#34A853"/><path d="M22.9 35c-.3-1-.5-2-.5-3s.2-2 .5-3v-4.1h-5.4C16.5 27 16 29.4 16 32s.5 5 1.5 7.1l5.4-4.1z" fill="#FBBC05"/><path d="M32 22.3c2.4 0 4.5.8 6.2 2.4l4.6-4.6C40 17.5 36.4 16 32 16c-6.3 0-11.8 3.6-14.5 8.9l5.4 4.1c1.3-3.8 4.9-6.7 9.1-6.7z" fill="#EA4335"/></svg>`,
                news: [
                    {
                        title: 'Google Cloud Operating Income Surges as Gemini Enterprise API Adoption Grows',
                        source: 'CNBC Tech',
                        time: '3h ago',
                        img: 'https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=500&q=80'
                    },
                    {
                        title: 'YouTube Connected TV Viewership Hits All-Time High Across Global Markets',
                        source: 'The Verge',
                        time: '9h ago',
                        img: 'https://images.unsplash.com/photo-1611162617474-5b21e879e113?auto=format&fit=crop&w=500&q=80'
                    }
                ]
            }
        ];

        /**
         * ============================================================================
         * 2. APPLICATION STATE & HISTORICAL SERIES GENERATOR
         * ============================================================================
         */
        const INITIAL_CASH = 100000.00;
        let state = {
            selectedTicker: 'NVDA',
            timeframe: '1D',
            orderSide: 'BUY',
            isSimulating: true,
            searchQuery: '',
            cash: INITIAL_CASH,
            // Holdings: { ticker: { shares: number, avgCost: number } }
            holdings: {
                'NVDA': { shares: 40, avgCost: 132.50 },
                'AAPL': { shares: 25, avgCost: 224.00 }
            },
            historyCache: {} // Stores generated price arrays per ticker & timeframe
        };

        // Adjust starting cash to reflect initial sample holdings so Net Portfolio Value starts cleanly near $100k
        state.cash = INITIAL_CASH - (40 * 132.50) - (25 * 224.00);

        // Chart instances
        let mainChartInstance = null;
        let allocationChartInstance = null;
        let sparklineCharts = {};
        let simulationInterval = null;

        /**
         * Generate realistic historical price points for each stock & timeframe
         */
        function generateHistoricalSeries(stock, timeframe) {
            const cacheKey = `${stock.ticker}_${timeframe}`;
            if (state.historyCache[cacheKey]) {
                return state.historyCache[cacheKey];
            }

            const counts = { '1D': 36, '1W': 35, '1M': 30, '1Y': 52 };
            const volatility = { '1D': 0.0045, '1W': 0.012, '1M': 0.022, '1Y': 0.045 };
            const count = counts[timeframe] || 36;
            const vol = volatility[timeframe] || 0.005;

            const labels = [];
            const prices = [];
            let current = stock.price;

            // Walk backwards from current live price
            for (let i = 0; i < count; i++) {
                prices.unshift(Number(current.toFixed(2)));
                const changePct = (Math.random() - 0.485) * vol;
                current = current / (1 + changePct);

                if (timeframe === '1D') {
                    const totalMins = 9 * 60 + 30 + Math.floor((count - 1 - i) * (390 / count));
                    const hrs = Math.floor(totalMins / 60);
                    const mins = String(totalMins % 60).padStart(2, '0');
                    labels.unshift(`${hrs}:${mins}`);
                } else if (timeframe === '1W') {
                    const daysAgo = Math.floor((i) / 5);
                    const d = new Date();
                    d.setDate(d.getDate() - daysAgo);
                    labels.unshift(d.toLocaleDateString('en-US', { weekday: 'short', hour: 'numeric' }));
                } else if (timeframe === '1M') {
                    const d = new Date();
                    d.setDate(d.getDate() - i);
                    labels.unshift(d.toLocaleDateString('en-US', { month: 'short', day: 'numeric' }));
                } else {
                    const d = new Date();
                    d.setDate(d.getDate() - i * 7);
                    labels.unshift(d.toLocaleDateString('en-US', { month: 'short', year: '2-digit' }));
                }
            }

            // Ensure last point matches exact live price
            prices[prices.length - 1] = stock.price;
            const result = { labels, prices };
            state.historyCache[cacheKey] = result;
            return result;
        }

        /**
         * ============================================================================
         * 3. FORMATTING & UI TOAST UTILITIES
         * ============================================================================
         */
        function formatCurrency(val) {
            return new Intl.NumberFormat('en-US', {
                style: 'currency',
                currency: 'USD',
                minimumFractionDigits: 2,
                maximumFractionDigits: 2
            }).format(val);
        }

        function showToast(title, message, type = 'success') {
            const container = document.getElementById('toastContainer');
            const toast = document.createElement('div');
            const isSuccess = type === 'success';
            const borderColor = isSuccess ? 'border-emerald-500/40' : 'border-rose-500/40';
            const iconHtml = isSuccess
                ? '<div class="w-8 h-8 rounded-lg bg-emerald-500/20 text-emerald-400 flex items-center justify-center shrink-0"><i class="fa-solid fa-check"></i></div>'
                : '<div class="w-8 h-8 rounded-lg bg-rose-500/20 text-rose-400 flex items-center justify-center shrink-0"><i class="fa-solid fa-circle-exclamation"></i></div>';

            toast.className = `pointer-events-auto flex items-center gap-3 bg-slate-900/95 backdrop-blur-md border ${borderColor} rounded-xl p-3.5 shadow-2xl max-w-sm transition-all duration-300 translate-y-2 opacity-0`;
            toast.innerHTML = `
                ${iconHtml}
                <div>
                    <div class="text-xs font-bold text-white">${title}</div>
                    <div class="text-xs text-slate-400 mt-0.5">${message}</div>
                </div>
            `;
            container.appendChild(toast);

            requestAnimationFrame(() => {
                toast.classList.remove('translate-y-2', 'opacity-0');
            });

            setTimeout(() => {
                toast.classList.add('opacity-0', 'translate-y-2');
                setTimeout(() => toast.remove(), 300);
            }, 3500);
        }

        /**
         * ============================================================================
         * 4. RENDER WATCHLIST & SPARKLINES
         * ============================================================================
         */
        function renderWatchlist() {
            const container = document.getElementById('watchlistContainer');
            const query = state.searchQuery.toLowerCase().trim();

            const filtered = STOCKS_DATA.filter(s =>
                s.ticker.toLowerCase().includes(query) ||
                s.name.toLowerCase().includes(query) ||
                s.sector.toLowerCase().includes(query)
            );

            // Destroy old sparkline instances before re-rendering DOM
            Object.values(sparklineCharts).forEach(chart => chart.destroy());
            sparklineCharts = {};

            if (filtered.length === 0) {
                container.innerHTML = `
                    <div class="text-center py-10 text-slate-500 text-sm">
                        No matching stocks found for "${state.searchQuery}"
                    </div>`;
                return;
            }

            container.innerHTML = filtered.map(stock => {
                const change = stock.price - stock.prevClose;
                const changePct = (change / stock.prevClose) * 100;
                const isUp = change >= 0;
                const isSelected = stock.ticker === state.selectedTicker;

                return `
                    <div onclick="selectStock('${stock.ticker}')" 
                         class="group cursor-pointer rounded-xl p-3 border transition-all duration-200 flex items-center justify-between gap-2.5
                         ${isSelected 
                            ? 'bg-indigo-500/10 border-indigo-500/50 shadow-md shadow-indigo-500/5' 
                            : 'bg-slate-950/60 hover:bg-slate-900 border-slate-800/70 hover:border-slate-700'}">
                        
                        <!-- Left: Logo & Ticker -->
                        <div class="flex items-center gap-3 min-w-0">
                            <div class="w-10 h-10 rounded-xl bg-slate-900 border border-slate-800 p-1.5 shrink-0 flex items-center justify-center">
                                ${stock.logoSvg}
                            </div>
                            <div class="min-w-0">
                                <div class="flex items-center gap-1.5">
                                    <span class="font-mono font-bold text-sm text-white">${stock.ticker}</span>
                                    ${state.holdings[stock.ticker]?.shares > 0 
                                        ? `<span class="w-1.5 h-1.5 rounded-full bg-indigo-400" title="In Portfolio"></span>` 
                                        : ''}
                                </div>
                                <div class="text-xs text-slate-400 truncate max-w-[95px]">${stock.name}</div>
                            </div>
                        </div>

                        <!-- Center: Mini Sparkline -->
                        <div class="w-16 h-9 shrink-0">
                            <canvas id="spark_${stock.ticker}"></canvas>
                        </div>

                        <!-- Right: Price & % Badge -->
                        <div class="text-right shrink-0">
                            <div id="watchPrice_${stock.ticker}" class="font-mono text-sm font-bold text-white">${formatCurrency(stock.price)}</div>
                            <div id="watchBadge_${stock.ticker}" class="inline-block px-1.5 py-0.5 rounded text-[11px] font-mono font-semibold mt-0.5
                                ${isUp ? 'bg-emerald-500/15 text-emerald-400' : 'bg-rose-500/15 text-rose-400'}">
                                ${isUp ? '+' : ''}${changePct.toFixed(2)}%
                            </div>
                        </div>
                    </div>
                `;
            }).join('');

            // Initialize Sparkline Charts
            filtered.forEach(stock => {
                const ctx = document.getElementById(`spark_${stock.ticker}`);
                if (!ctx) return;
                const series = generateHistoricalSeries(stock, '1D');
                const isUp = stock.price >= stock.prevClose;
                const lineColor = isUp ? '#34d399' : '#fb7185';

                sparklineCharts[stock.ticker] = new Chart(ctx, {
                    type: 'line',
                    data: {
                        labels: series.labels,
                        datasets: [{
                            data: series.prices,
                            borderColor: lineColor,
                            borderWidth: 1.75,
                            pointRadius: 0,
                            tension: 0.35,
                            fill: false
                        }]
                    },
                    options: {
                        responsive: true,
                        maintainAspectRatio: false,
                        animation: false,
                        plugins: { legend: { display: false }, tooltip: { enabled: false } },
                        scales: { x: { display: false }, y: { display: false } }
                    }
                });
            });
        }

        /**
         * ============================================================================
         * 5. RENDER INTERACTIVE STOCK DETAIL VIEW & MAIN CHART
         * ============================================================================
         */
        function selectStock(ticker) {
            state.selectedTicker = ticker;
            renderWatchlist();
            renderStockDetail();
            updateOrderTicket();
        }

        function renderStockDetail() {
            const stock = STOCKS_DATA.find(s => s.ticker === state.selectedTicker);
            if (!stock) return;

            const change = stock.price - stock.prevClose;
            const changePct = (change / stock.prevClose) * 100;
            const isUp = change >= 0;

            // Update Banner & Header Elements
            document.getElementById('detailBannerImg').src = stock.bannerImg;
            document.getElementById('detailSectorBadge').textContent = stock.sector;
            document.getElementById('detailLogoContainer').innerHTML = stock.logoSvg;
            document.getElementById('detailCompanyName').textContent = stock.name;
            document.getElementById('detailTickerBadge').textContent = stock.ticker;
            document.getElementById('detailTagline').textContent = stock.tagline;

            // Price & Badge
            document.getElementById('detailPrice').textContent = formatCurrency(stock.price);
            const badge = document.getElementById('detailChangeBadge');
            badge.className = `inline-flex items-center gap-1 px-2 py-0.5 rounded-md text-xs font-mono font-semibold ${
                isUp ? 'bg-emerald-500/15 text-emerald-400' : 'bg-rose-500/15 text-rose-400'
            }`;
            badge.innerHTML = `<i class="fa-solid ${isUp ? 'fa-caret-up' : 'fa-caret-down'}"></i> ${isUp ? '+' : ''}${formatCurrency(change)} (${isUp ? '+' : ''}${changePct.toFixed(2)}%)`;

            // Metrics
            document.getElementById('metricMarketCap').textContent = stock.marketCap;
            document.getElementById('metricPeRatio').textContent = stock.peRatio;
            document.getElementById('metric52W').textContent = stock.range52W;
            document.getElementById('metricVolume').textContent = stock.volume;

            // News Cards with Thumbnails
            document.getElementById('newsTickerLabel').textContent = `${stock.ticker} FEED`;
            const newsContainer = document.getElementById('companyNewsContainer');
            newsContainer.innerHTML = stock.news.map(item => `
                <article class="group bg-slate-950/70 border border-slate-800/80 hover:border-slate-700 rounded-xl overflow-hidden flex flex-col transition">
                    <div class="h-32 w-full overflow-hidden bg-slate-800 relative">
                        <img src="${item.img}" 
                             onerror="this.onerror=null;this.src='https://placehold.co/600x300/1e293b/94a3b8?text=Market+News';"
                             alt="News Thumbnail" class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500">
                        <span class="absolute bottom-2 left-2 px-2 py-0.5 rounded bg-slate-950/85 backdrop-blur text-[10px] font-semibold text-indigo-400">
                            ${item.source}
                        </span>
                    </div>
                    <div class="p-3.5 flex-1 flex flex-col justify-between">
                        <h4 class="text-sm font-semibold text-slate-100 group-hover:text-indigo-400 transition line-clamp-2 leading-snug">
                            ${item.title}
                        </h4>
                        <div class="flex items-center justify-between text-[11px] text-slate-500 mt-3 pt-2 border-t border-slate-800/60">
                            <span><i class="fa-regular fa-clock mr-1"></i>${item.time}</span>
                            <span class="text-slate-400 group-hover:translate-x-0.5 transition-transform">Read brief →</span>
                        </div>
                    </div>
                </article>
            `).join('');

            renderMainChart(stock);
        }

        function renderMainChart(stock) {
            const ctx = document.getElementById('mainStockChart');
            if (!ctx) return;

            const series = generateHistoricalSeries(stock, state.timeframe);
            const isPositivePeriod = series.prices[series.prices.length - 1] >= series.prices[0];
            const strokeColor = isPositivePeriod ? '#10b981' : '#f43f5e';
            const fillTop = isPositivePeriod ? 'rgba(16, 185, 129, 0.25)' : 'rgba(244, 63, 94, 0.25)';

            if (mainChartInstance) {
                mainChartInstance.destroy();
            }

            const chartCtx = ctx.getContext('2d');
            const gradient = chartCtx.createLinearGradient(0, 0, 0, 260);
            gradient.addColorStop(0, fillTop);
            gradient.addColorStop(1, 'rgba(15, 23, 42, 0.0)');

            mainChartInstance = new Chart(ctx, {
                type: 'line',
                data: {
                    labels: series.labels,
                    datasets: [{
                        label: `${stock.ticker} Price`,
                        data: series.prices,
                        borderColor: strokeColor,
                        borderWidth: 2.5,
                        backgroundColor: gradient,
                        fill: true,
                        tension: 0.3,
                        pointRadius: 0,
                        pointHoverRadius: 5,
                        pointHoverBackgroundColor: strokeColor,
                        pointHoverBorderColor: '#fff',
                        pointHoverBorderWidth: 2
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    interaction: {
                        mode: 'index',
                        intersect: false
                    },
                    plugins: {
                        legend: { display: false },
                        tooltip: {
                            backgroundColor: '#0f172a',
                            titleColor: '#94a3b8',
                            bodyColor: '#f8fafc',
                            borderColor: '#334155',
                            borderWidth: 1,
                            padding: 10,
                            displayColors: false,
                            titleFont: { family: 'JetBrains Mono', size: 11 },
                            bodyFont: { family: 'JetBrains Mono', size: 13, weight: 'bold' },
                            callbacks: {
                                label: (context) => `Price: ${formatCurrency(context.parsed.y)}`
                            }
                        }
                    },
                    scales: {
                        x: {
                            grid: { display: false },
                            ticks: {
                                color: '#64748b',
                                font: { family: 'JetBrains Mono', size: 10 },
                                maxTicksLimit: 7
                            }
                        },
                        y: {
                            position: 'right',
                            grid: { color: 'rgba(51, 65, 85, 0.3)' },
                            ticks: {
                                color: '#64748b',
                                font: { family: 'JetBrains Mono', size: 10 },
                                callback: (val) => '$' + val.toFixed(0)
                            }
                        }
                    }
                }
            });
        }

        /**
         * ============================================================================
         * 6. BUY / SELL ORDER EXECUTION & PORTFOLIO MANAGEMENT
         * ============================================================================
         */
        function setOrderSide(side) {
            state.orderSide = side;
            const buyBtn = document.getElementById('tabBuyBtn');
            const sellBtn = document.getElementById('tabSellBtn');
            const submitBtn = document.getElementById('submitOrderBtn');

            if (side === 'BUY') {
                buyBtn.className = 'py-2 rounded-lg text-xs font-bold uppercase tracking-wider bg-emerald-500 text-slate-950 shadow transition';
                sellBtn.className = 'py-2 rounded-lg text-xs font-bold uppercase tracking-wider text-slate-400 hover:text-white transition';
                submitBtn.className = 'w-full py-3 rounded-xl font-bold text-sm text-slate-950 bg-emerald-500 hover:bg-emerald-400 active:scale-[0.99] transition shadow-lg shadow-emerald-500/20';
            } else {
                sellBtn.className = 'py-2 rounded-lg text-xs font-bold uppercase tracking-wider bg-rose-500 text-white shadow transition';
                buyBtn.className = 'py-2 rounded-lg text-xs font-bold uppercase tracking-wider text-slate-400 hover:text-white transition';
                submitBtn.className = 'w-full py-3 rounded-xl font-bold text-sm text-white bg-rose-600 hover:bg-rose-500 active:scale-[0.99] transition shadow-lg shadow-rose-500/20';
            }
            updateOrderTicket();
        }

        function adjustShares(delta) {
            const input = document.getElementById('shareQuantityInput');
            const current = parseInt(input.value, 10) || 0;
            input.value = Math.max(1, current + delta);
            updateOrderTicket();
        }

        function setMaxShares() {
            const stock = STOCKS_DATA.find(s => s.ticker === state.selectedTicker);
            const input = document.getElementById('shareQuantityInput');
            if (state.orderSide === 'BUY') {
                const maxAffordable = Math.floor(state.cash / stock.price);
                input.value = Math.max(1, maxAffordable);
            } else {
                const owned = state.holdings[stock.ticker]?.shares || 0;
                input.value = Math.max(1, owned);
            }
            updateOrderTicket();
        }

        function updateOrderTicket() {
            const stock = STOCKS_DATA.find(s => s.ticker === state.selectedTicker);
            if (!stock) return;

            const qty = Math.max(0, parseInt(document.getElementById('shareQuantityInput').value, 10) || 0);
            const total = qty * stock.price;
            const owned = state.holdings[stock.ticker]?.shares || 0;

            document.getElementById('tradeTicketSymbol').textContent = stock.ticker;
            document.getElementById('ticketMarketPrice').textContent = formatCurrency(stock.price);
            document.getElementById('ticketOwnedShares').textContent = `${owned} ${owned === 1 ? 'share' : 'shares'}`;
            document.getElementById('ticketEstimatedTotal').textContent = formatCurrency(total);

            const actionLabel = state.orderSide === 'BUY' ? 'Buy' : 'Sell';
            document.getElementById('submitOrderBtn').textContent = `${actionLabel} ${qty} ${stock.ticker}`;
        }

        function executeOrder(e) {
            e.preventDefault();
            const stock = STOCKS_DATA.find(s => s.ticker === state.selectedTicker);
            const qty = parseInt(document.getElementById('shareQuantityInput').value, 10);

            if (!qty || qty <= 0) {
                showToast('Invalid Quantity', 'Please enter at least 1 share.', 'error');
                return;
            }

            const totalCost = qty * stock.price;

            if (state.orderSide === 'BUY') {
                if (totalCost > state.cash) {
                    showToast('Insufficient Buying Power', `You need ${formatCurrency(totalCost)} but have ${formatCurrency(state.cash)}.`, 'error');
                    return;
                }

                const existing = state.holdings[stock.ticker] || { shares: 0, avgCost: 0 };
                const newTotalShares = existing.shares + qty;
                const newAvgCost = ((existing.shares * existing.avgCost) + totalCost) / newTotalShares;

                state.holdings[stock.ticker] = {
                    shares: newTotalShares,
                    avgCost: newAvgCost
                };
                state.cash -= totalCost;

                showToast('Buy Order Filled', `Purchased ${qty} ${stock.ticker} @ ${formatCurrency(stock.price)}`, 'success');
            } else {
                const existing = state.holdings[stock.ticker];
                if (!existing || existing.shares < qty) {
                    showToast('Insufficient Shares', `You only own ${existing?.shares || 0} shares of ${stock.ticker}.`, 'error');
                    return;
                }

                existing.shares -= qty;
                state.cash += totalCost;

                if (existing.shares === 0) {
                    delete state.holdings[stock.ticker];
                }

                showToast('Sell Order Filled', `Sold ${qty} ${stock.ticker} @ ${formatCurrency(stock.price)}`, 'success');
            }

            updateOrderTicket();
            renderPortfolio();
            renderWatchlist();
        }

        function renderPortfolio() {
            let equityValue = 0;
            const holdingEntries = Object.entries(state.holdings).filter(([_, pos]) => pos.shares > 0);

            const allocationLabels = ['Cash'];
            const allocationValues = [state.cash];
            const allocationColors = ['#334155'];

            const holdingsContainer = document.getElementById('holdingsListContainer');

            if (holdingEntries.length === 0) {
                holdingsContainer.innerHTML = `
                    <div class="text-center py-6 px-3 rounded-xl bg-slate-950/50 border border-dashed border-slate-800 text-xs text-slate-500">
                        No active equity positions. Use the Trade Execution ticket above to buy shares.
                    </div>
                `;
            } else {
                holdingsContainer.innerHTML = holdingEntries.map(([ticker, pos]) => {
                    const stock = STOCKS_DATA.find(s => s.ticker === ticker);
                    const currentVal = pos.shares * stock.price;
                    const costBasis = pos.shares * pos.avgCost;
                    const pnl = currentVal - costBasis;
                    const pnlPct = (pnl / costBasis) * 100;
                    const isProfit = pnl >= 0;

                    equityValue += currentVal;
                    allocationLabels.push(ticker);
                    allocationValues.push(currentVal);
                    allocationColors.push(stock.color);

                    return `
                        <div onclick="selectStock('${ticker}')" class="cursor-pointer bg-slate-950/70 hover:bg-slate-900 border border-slate-800/80 rounded-xl p-3 flex items-center justify-between transition">
                            <div class="flex items-center gap-2.5">
                                <div class="w-8 h-8 rounded-lg bg-slate-900 border border-slate-800 p-1 shrink-0">
                                    ${stock.logoSvg}
                                </div>
                                <div>
                                    <div class="font-mono text-xs font-bold text-white">${ticker}</div>
                                    <div class="text-[11px] text-slate-400 font-mono">${pos.shares} sh @ ${formatCurrency(pos.avgCost)}</div>
                                </div>
                            </div>
                            <div class="text-right">
                                <div class="font-mono text-xs font-bold text-white">${formatCurrency(currentVal)}</div>
                                <div class="font-mono text-[11px] font-semibold ${isProfit ? 'text-emerald-400' : 'text-rose-400'}">
                                    ${isProfit ? '+' : ''}${formatCurrency(pnl)} (${isProfit ? '+' : ''}${pnlPct.toFixed(1)}%)
                                </div>
                            </div>
                        </div>
                    `;
                }).join('');
            }

            const totalPortfolioValue = state.cash + equityValue;
            const totalReturnPct = ((totalPortfolioValue - INITIAL_CASH) / INITIAL_CASH) * 100;
            const isNetPositive = totalReturnPct >= 0;

            // Update Header & Portfolio Cards
            document.getElementById('headerPortfolioValue').textContent = formatCurrency(totalPortfolioValue);
            document.getElementById('headerCashBalance').textContent = formatCurrency(state.cash);
            document.getElementById('portfolioEquityValue').textContent = formatCurrency(equityValue);
            document.getElementById('portfolioCashValue').textContent = formatCurrency(state.cash);

            const returnBadge = document.getElementById('portfolioTotalReturnBadge');
            returnBadge.className = `px-2.5 py-1 rounded-lg font-mono text-xs font-semibold ${
                isNetPositive ? 'bg-emerald-500/15 text-emerald-400' : 'bg-rose-500/15 text-rose-400'
            }`;
            returnBadge.textContent = `${isNetPositive ? '+' : ''}${totalReturnPct.toFixed(2)}%`;

            renderAllocationChart(allocationLabels, allocationValues, allocationColors);
        }

        function renderAllocationChart(labels, values, colors) {
            const ctx = document.getElementById('allocationChart');
            if (!ctx) return;

            if (allocationChartInstance) {
                allocationChartInstance.destroy();
            }

            allocationChartInstance = new Chart(ctx, {
                type: 'doughnut',
                data: {
                    labels: labels,
                    datasets: [{
                        data: values,
                        backgroundColor: colors,
                        borderColor: '#0f172a',
                        borderWidth: 2,
                        hoverOffset: 4
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    cutout: '68%',
                    plugins: {
                        legend: {
                            position: 'right',
                            labels: {
                                color: '#cbd5e1',
                                font: { family: 'JetBrains Mono', size: 11 },
                                boxWidth: 10,
                                padding: 10
                            }
                        },
                        tooltip: {
                            backgroundColor: '#0f172a',
                            borderColor: '#334155',
                            borderWidth: 1,
                            bodyFont: { family: 'JetBrains Mono', size: 11 },
                            callbacks: {
                                label: (context) => ` ${context.label}: ${formatCurrency(context.parsed)}`
                            }
                        }
                    }
                }
            });
        }

        /**
         * ============================================================================
         * 7. REAL-TIME SIMULATED PRICE TICK ENGINE
         * ============================================================================
         */
        function simulateMarketTick() {
            if (!state.isSimulating) return;

            STOCKS_DATA.forEach(stock => {
                // Subtle random walk tick (-0.28% to +0.29%)
                const tickPct = (Math.random() - 0.495) * 0.0055;
                stock.price = Math.max(1, Number((stock.price * (1 + tickPct)).toFixed(2)));

                // Append latest point to 1D series
                const key1D = `${stock.ticker}_1D`;
                if (state.historyCache[key1D]) {
                    const series = state.historyCache[key1D];
                    series.prices.push(stock.price);
                    const now = new Date();
                    series.labels.push(now.toLocaleTimeString('en-US', { hour12: false, hour: '2-digit', minute: '2-digit', second: '2-digit' }));
                    if (series.prices.length > 45) {
                        series.prices.shift();
                        series.labels.shift();
                    }
                }

                // Fast DOM update for Watchlist row
                const priceEl = document.getElementById(`watchPrice_${stock.ticker}`);
                const badgeEl = document.getElementById(`watchBadge_${stock.ticker}`);
                if (priceEl && badgeEl) {
                    const change = stock.price - stock.prevClose;
                    const changePct = (change / stock.prevClose) * 100;
                    const isUp = change >= 0;

                    priceEl.textContent = formatCurrency(stock.price);
                    badgeEl.className = `inline-block px-1.5 py-0.5 rounded text-[11px] font-mono font-semibold mt-0.5 ${
                        isUp ? 'bg-emerald-500/15 text-emerald-400' : 'bg-rose-500/15 text-rose-400'
                    }`;
                    badgeEl.textContent = `${isUp ? '+' : ''}${changePct.toFixed(2)}%`;
                }

                // Update Sparkline
                if (sparklineCharts[stock.ticker] && state.historyCache[key1D]) {
                    const isUp = stock.price >= stock.prevClose;
                    sparklineCharts[stock.ticker].data.labels = state.historyCache[key1D].labels;
                    sparklineCharts[stock.ticker].data.datasets[0].data = state.historyCache[key1D].prices;
                    sparklineCharts[stock.ticker].data.datasets[0].borderColor = isUp ? '#34d399' : '#fb7185';
                    sparklineCharts[stock.ticker].update('none');
                }
            });

            // Update active stock detail header & chart smoothly
            const activeStock = STOCKS_DATA.find(s => s.ticker === state.selectedTicker);
            if (activeStock) {
                const change = activeStock.price - activeStock.prevClose;
                const changePct = (change / activeStock.prevClose) * 100;
                const isUp = change >= 0;

                document.getElementById('detailPrice').textContent = formatCurrency(activeStock.price);
                const badge = document.getElementById('detailChangeBadge');
                badge.className = `inline-flex items-center gap-1 px-2 py-0.5 rounded-md text-xs font-mono font-semibold ${
                    isUp ? 'bg-emerald-500/15 text-emerald-400' : 'bg-rose-500/15 text-rose-400'
                }`;
                badge.innerHTML = `<i class="fa-solid ${isUp ? 'fa-caret-up' : 'fa-caret-down'}"></i> ${isUp ? '+' : ''}${formatCurrency(change)} (${isUp ? '+' : ''}${changePct.toFixed(2)}%)`;

                if (mainChartInstance && state.timeframe === '1D') {
                    const series = state.historyCache[`${activeStock.ticker}_1D`];
                    if (series) {
                        mainChartInstance.data.labels = series.labels;
                        mainChartInstance.data.datasets[0].data = series.prices;
                        mainChartInstance.update('none');
                    }
                }
            }

            updateOrderTicket();
            renderPortfolio();
        }

        function toggleSimulation() {
            state.isSimulating = !state.isSimulating;
            const icon = document.getElementById('simIcon');
            const text = document.getElementById('simText');
            if (state.isSimulating) {
                icon.className = 'fa-solid fa-pause text-[10px]';
                text.textContent = 'Live Ticks';
                showToast('Live Feed Resumed', 'Real-time market tick simulation active.', 'success');
            } else {
                icon.className = 'fa-solid fa-play text-[10px]';
                text.textContent = 'Paused';
                showToast('Live Feed Paused', 'Market prices frozen for inspection.', 'success');
            }
        }

        /**
         * ============================================================================
         * 8. MODAL & EVENT LISTENERS INITIALIZATION
         * ============================================================================
         */
        function resetPortfolioModal() {
            const modal = document.getElementById('resetModal');
            modal.classList.remove('hidden');
            modal.classList.add('flex');
        }

        function closeResetModal() {
            const modal = document.getElementById('resetModal');
            modal.classList.add('hidden');
            modal.classList.remove('flex');
        }

        function confirmResetPortfolio() {
            state.cash = INITIAL_CASH;
            state.holdings = {};
            closeResetModal();
            updateOrderTicket();
            renderPortfolio();
            renderWatchlist();
            showToast('Account Reset', 'Virtual cash restored to $100,000.00.', 'success');
        }

        document.addEventListener('DOMContentLoaded', () => {
            // Timeframe button switching
            document.querySelectorAll('.tf-btn').forEach(btn => {
                btn.addEventListener('click', () => {
                    document.querySelectorAll('.tf-btn').forEach(b => {
                        b.className = 'tf-btn px-3 py-1 rounded-lg text-xs font-semibold text-slate-400 hover:text-white transition';
                    });
                    btn.className = 'tf-btn px-3 py-1 rounded-lg text-xs font-semibold bg-indigo-600 text-white transition';
                    state.timeframe = btn.dataset.tf;
                    const stock = STOCKS_DATA.find(s => s.ticker === state.selectedTicker);
                    renderMainChart(stock);
                });
            });

            // Quantity input live calculation
            document.getElementById('shareQuantityInput').addEventListener('input', updateOrderTicket);

            // Desktop & Mobile Search Filters
            const handleSearch = (e) => {
                state.searchQuery = e.target.value;
                document.getElementById('stockSearchInput').value = state.searchQuery;
                document.getElementById('mobileSearchInput').value = state.searchQuery;
                renderWatchlist();
            };
            document.getElementById('stockSearchInput').addEventListener('input', handleSearch);
            document.getElementById('mobileSearchInput').addEventListener('input', handleSearch);

            // Initial UI Render
            renderWatchlist();
            renderStockDetail();
            updateOrderTicket();
            renderPortfolio();

            // Start 2.2-second live market tick loop
            simulationInterval = setInterval(simulateMarketTick, 2200);
        });
    </script>
</body>
</html>
