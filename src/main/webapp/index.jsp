<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ApexMarkets | Institutional Stock Trading & Visual Analytics</title>
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Google Fonts: Inter & JetBrains Mono -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Font Awesome Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    fontFamily: {
                        sans: ['Inter', 'sans-serif'],
                        mono: ['JetBrains Mono', 'monospace'],
                    },
                    colors: {
                        gain: '#059669',
                        loss: '#e11d48',
                        brand: '#4f46e5',
                    }
                }
            }
        }
    </script>
    <style>
        /* Custom scrollbar for clean institutional look */
        ::-webkit-scrollbar { width: 6px; height: 6px; }
        ::-webkit-scrollbar-track { background: #f1f5f9; }
        ::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 9999px; }
        ::-webkit-scrollbar-thumb:hover { background: #94a3b8; }
        .price-flash-up { animation: flashUp 0.6s ease-out; }
        .price-flash-down { animation: flashDown 0.6s ease-out; }
        @keyframes flashUp {
            0% { background-color: rgba(5, 150, 105, 0.22); }
            100% { background-color: transparent; }
        }
        @keyframes flashDown {
            0% { background-color: rgba(225, 29, 72, 0.22); }
            100% { background-color: transparent; }
        }
    </style>
</head>
<body class="bg-slate-50 text-slate-900 font-sans antialiased min-h-screen flex flex-col">

    <!-- Top Institutional Navigation Header -->
    <header class="sticky top-0 z-40 bg-white/95 backdrop-blur-md border-b border-slate-200 shadow-xs">
        <div class="max-w-[1640px] mx-auto px-4 sm:px-6 h-16 flex items-center justify-between gap-4">
            <!-- Brand Identity -->
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-xl bg-indigo-600 flex items-center justify-center text-white shadow-md shadow-indigo-600/20">
                    <svg viewBox="0 0 24 24" class="w-6 h-6" fill="none" stroke="currentColor" stroke-width="2.4">
                        <path stroke-linecap="round" stroke-linejoin="round" d="M3 17l6-6 4 4 8-8M14 7h7v7"/>
                    </svg>
                </div>
                <div>
                    <div class="flex items-center gap-2">
                        <span class="text-lg font-extrabold tracking-tight text-slate-900">ApexMarkets</span>
                        <span class="hidden sm:inline-block px-2 py-0.5 rounded-full bg-indigo-50 text-indigo-700 border border-indigo-200 text-[10px] font-bold uppercase tracking-wider">Pro Terminal</span>
                    </div>
                    <p class="text-[11px] text-slate-500 hidden md:block">Real-Time Equities, Visual Heatmap & Execution Desk</p>
                </div>
            </div>

            <!-- Live Simulation Speed Controller & Search -->
            <div class="flex items-center gap-3 flex-1 max-w-xl justify-end">
                <div class="relative flex-1 max-w-xs hidden sm:block">
                    <i class="fa-solid fa-magnifying-glass absolute left-3.5 top-1/2 -translate-y-1/2 text-slate-400 text-xs"></i>
                    <input type="text" id="globalSearchInput" placeholder="Filter ticker or company..." 
                        class="w-full bg-slate-100 border border-slate-200 rounded-xl pl-9 pr-3 py-1.5 text-sm text-slate-800 placeholder-slate-400 focus:bg-white focus:outline-none focus:border-indigo-600 transition">
                </div>

                <!-- Simulation Speed Pill -->
                <div class="flex items-center bg-slate-100 p-1 rounded-xl border border-slate-200">
                    <span class="px-2 text-[11px] font-semibold text-slate-500 hidden lg:inline">Feed:</span>
                    <button onclick="setSimSpeed(0)" id="speedBtn0" class="speed-btn px-2.5 py-1 rounded-lg text-xs font-semibold text-slate-600 hover:text-slate-900 transition">
                        <i class="fa-solid fa-pause text-[10px]"></i>
                    </button>
                    <button onclick="setSimSpeed(1)" id="speedBtn1" class="speed-btn px-2.5 py-1 rounded-lg text-xs font-bold bg-indigo-600 text-white shadow-xs transition">
                        1x
                    </button>
                    <button onclick="setSimSpeed(3)" id="speedBtn3" class="speed-btn px-2.5 py-1 rounded-lg text-xs font-semibold text-slate-600 hover:text-slate-900 transition">
                        3x
                    </button>
                </div>
            </div>

            <!-- Account Buying Power & Net Worth -->
            <div class="flex items-center gap-4 border-l border-slate-200 pl-4">
                <div class="text-right">
                    <div class="text-[10px] font-bold uppercase tracking-wider text-slate-400">Net Account Value</div>
                    <div id="topNetValue" class="font-mono text-base sm:text-lg font-bold text-slate-900">$150,000.00</div>
                </div>
                <div class="hidden xl:block text-right">
                    <div class="text-[10px] font-bold uppercase tracking-wider text-slate-400">Cash Buying Power</div>
                    <div id="topCashPower" class="font-mono text-base font-bold text-emerald-600">$150,000.00</div>
                </div>
            </div>
        </div>
    </header>

    <!-- Toast Notification Container -->
    <div id="toastStack" class="fixed bottom-5 right-5 z-50 flex flex-col gap-2.5 pointer-events-none"></div>

    <!-- Main Content Container -->
    <main class="flex-1 max-w-[1640px] w-full mx-auto px-4 sm:px-6 py-5 space-y-6">

        <!-- 1. TOP MARKET INDICES STRIP WITH MINI TREND CHARTS -->
        <section aria-label="Global Market Indices" class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4" id="indicesContainer">
            <!-- Rendered dynamically with mini trend canvas -->
        </section>

        <!-- 2. PRIMARY WORKSPACE GRID: CHART STUDIO + ORDER EXECUTION DESK -->
        <section class="grid grid-cols-1 xl:grid-cols-12 gap-6">

            <!-- LEFT / CENTER (8 Cols): Interactive Candlestick / Area Chart Studio & Stock Banner -->
            <div class="xl:col-span-8 bg-white border border-slate-200 rounded-2xl shadow-xs overflow-hidden flex flex-col">
                
                <!-- Photographic Sector Banner Header -->
                <div class="relative h-36 sm:h-40 w-full bg-slate-900 overflow-hidden">
                    <img id="heroSectorBanner" src="https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&w=1400&q=80"
                         onerror="this.onerror=null;this.src='https://placehold.co/1400x320/1e293b/ffffff?text=ApexMarkets+Equity+Terminal';"
                         alt="Sector Banner" class="w-full h-full object-cover opacity-65 transition-all duration-500">
                    <div class="absolute inset-0 bg-gradient-to-t from-slate-950/90 via-slate-950/40 to-transparent"></div>

                    <!-- Top Pills on Banner -->
                    <div class="absolute top-3.5 left-4 right-4 flex items-center justify-between">
                        <span id="heroSectorTag" class="px-3 py-1 rounded-full bg-white/95 text-slate-900 text-xs font-bold shadow-sm">
                            Semiconductors & AI
                        </span>
                        <span class="px-2.5 py-1 rounded-full bg-emerald-500/90 text-white text-[11px] font-mono font-bold flex items-center gap-1.5">
                            <span class="w-1.5 h-1.5 rounded-full bg-white animate-ping"></span> MARKET OPEN
                        </span>
                    </div>

                    <!-- Company Logo + Title Overlay -->
                    <div class="absolute bottom-3.5 left-4 right-4 flex flex-wrap items-end justify-between gap-3">
                        <div class="flex items-center gap-3.5">
                            <div id="heroLogoBox" class="w-14 h-14 rounded-2xl bg-white p-2 shadow-lg border border-slate-100 shrink-0 flex items-center justify-center">
                                <!-- Custom SVG Emblem -->
                            </div>
                            <div>
                                <div class="flex items-center gap-2">
                                    <h1 id="heroCompanyName" class="text-xl sm:text-2xl font-extrabold text-white tracking-tight">NVIDIA Corporation</h1>
                                    <span id="heroTickerPill" class="px-2 py-0.5 rounded-md bg-indigo-600 text-white font-mono text-xs font-bold">NVDA</span>
                                </div>
                                <p id="heroSubtitle" class="text-xs text-slate-300 mt-0.5">NASDAQ: NVDA • Real-Time Institutional Quote</p>
                            </div>
                        </div>

                        <div class="text-right">
                            <div id="heroLivePrice" class="font-mono text-2xl sm:text-3xl font-extrabold text-white">$144.25</div>
                            <div id="heroPriceDelta" class="font-mono text-xs font-bold text-emerald-400">+$3.85 (+2.74%) Today</div>
                        </div>
                    </div>
                </div>

                <!-- Chart Studio Toolbar -->
                <div class="px-4 sm:px-6 py-3 bg-slate-50/80 border-b border-slate-200 flex flex-wrap items-center justify-between gap-3">
                    <!-- Chart Mode Toggle: Candlestick vs Smooth Area -->
                    <div class="flex items-center gap-1.5 bg-white p-1 rounded-xl border border-slate-200 shadow-2xs">
                        <button onclick="setChartMode('candle')" id="btnModeCandle" class="px-3 py-1.5 rounded-lg text-xs font-bold bg-indigo-600 text-white flex items-center gap-1.5 transition">
                            <i class="fa-solid fa-chart-column"></i> Candlestick (OHLC)
                        </button>
                        <button onclick="setChartMode('area')" id="btnModeArea" class="px-3 py-1.5 rounded-lg text-xs font-semibold text-slate-600 hover:text-slate-900 flex items-center gap-1.5 transition">
                            <i class="fa-solid fa-chart-area"></i> Smooth Area
                        </button>
                    </div>

                    <!-- Live Crosshair OHLCV Readout -->
                    <div id="ohlcReadout" class="flex flex-wrap items-center gap-3 font-mono text-xs text-slate-600 bg-white px-3 py-1.5 rounded-xl border border-slate-200">
                        <span>O: <strong id="readOpen" class="text-slate-900">$141.10</strong></span>
                        <span>H: <strong id="readHigh" class="text-emerald-600">$145.00</strong></span>
                        <span>L: <strong id="readLow" class="text-rose-600">$140.40</strong></span>
                        <span>C: <strong id="readClose" class="text-slate-900">$144.25</strong></span>
                        <span class="hidden sm:inline">Vol: <strong id="readVol" class="text-indigo-600">42.8M</strong></span>
                    </div>
                </div>

                <!-- Custom Interactive HTML5 Canvas Chart -->
                <div class="relative w-full h-[330px] sm:h-[370px] p-4 bg-white select-none" id="chartContainerWrapper">
                    <canvas id="studioChartCanvas" class="w-full h-full cursor-crosshair block"></canvas>
                </div>

                <!-- Fundamental Key Stats Footer -->
                <div class="grid grid-cols-2 sm:grid-cols-5 border-t border-slate-200 bg-slate-50/60 divide-y sm:divide-y-0 sm:divide-x divide-slate-200">
                    <div class="p-3.5">
                        <div class="text-[11px] font-semibold text-slate-500 uppercase">Market Cap</div>
                        <div id="statMktCap" class="font-mono text-sm font-bold text-slate-900 mt-0.5">$3.52T</div>
                    </div>
                    <div class="p-3.5">
                        <div class="text-[11px] font-semibold text-slate-500 uppercase">P/E Ratio</div>
                        <div id="statPE" class="font-mono text-sm font-bold text-slate-900 mt-0.5">53.8x</div>
                    </div>
                    <div class="p-3.5">
                        <div class="text-[11px] font-semibold text-slate-500 uppercase">Day Range</div>
                        <div id="statDayRange" class="font-mono text-xs font-bold text-slate-900 mt-1">$140.40 - $145.00</div>
                    </div>
                    <div class="p-3.5">
                        <div class="text-[11px] font-semibold text-slate-500 uppercase">52W High</div>
                        <div id="stat52High" class="font-mono text-sm font-bold text-emerald-600 mt-0.5">$152.89</div>
                    </div>
                    <div class="p-3.5 col-span-2 sm:col-span-1">
                        <div class="text-[11px] font-semibold text-slate-500 uppercase">Dividend Yield</div>
                        <div id="statDiv" class="font-mono text-sm font-bold text-slate-900 mt-0.5">0.03%</div>
                    </div>
                </div>
            </div>

            <!-- RIGHT (4 Cols): Order Execution Desk (Market/Limit) + Holdings & Order History -->
            <div class="xl:col-span-4 flex flex-col gap-6">

                <!-- Order Execution Panel -->
                <div class="bg-white border border-slate-200 rounded-2xl p-5 shadow-xs">
                    <div class="flex items-center justify-between mb-4">
                        <div class="flex items-center gap-2">
                            <span class="w-2.5 h-2.5 rounded-full bg-indigo-600"></span>
                            <h2 class="text-base font-bold text-slate-900">Order Execution Ticket</h2>
                        </div>
                        <span id="orderTickerLabel" class="px-2.5 py-1 rounded-lg bg-indigo-50 text-indigo-700 border border-indigo-200 font-mono text-xs font-bold">NVDA</span>
                    </div>

                    <!-- Buy / Sell Toggle -->
                    <div class="grid grid-cols-2 gap-2 p-1 bg-slate-100 rounded-xl border border-slate-200 mb-4">
                        <button type="button" id="sideBuyBtn" onclick="setTradeSide('BUY')" class="py-2 rounded-lg text-xs font-bold uppercase tracking-wider bg-emerald-600 text-white shadow-xs transition">
                            Buy Equity
                        </button>
                        <button type="button" id="sideSellBtn" onclick="setTradeSide('SELL')" class="py-2 rounded-lg text-xs font-bold uppercase tracking-wider text-slate-600 hover:text-slate-900 transition">
                            Sell Equity
                        </button>
                    </div>

                    <form id="tradeOrderForm" onsubmit="submitTradeOrder(event)" class="space-y-3.5">
                        <!-- Order Type: Market vs Limit -->
                        <div class="grid grid-cols-2 gap-3">
                            <div>
                                <label class="block text-xs font-semibold text-slate-600 mb-1">Order Type</label>
                                <select id="orderTypeSelect" onchange="handleOrderTypeChange()" class="w-full bg-slate-50 border border-slate-200 rounded-xl px-3 py-2 text-xs font-semibold text-slate-800 focus:bg-white focus:outline-none focus:border-indigo-600">
                                    <option value="MARKET">Market Order</option>
                                    <option value="LIMIT">Limit Order</option>
                                </select>
                            </div>
                            <div>
                                <div class="flex justify-between items-center mb-1">
                                    <label for="orderQtyInput" class="text-xs font-semibold text-slate-600">Shares</label>
                                    <button type="button" onclick="fillMaxQty()" class="text-[11px] font-bold text-indigo-600 hover:underline">Max</button>
                                </div>
                                <input type="number" id="orderQtyInput" min="1" step="1" value="15" required
                                    class="w-full bg-slate-50 border border-slate-200 rounded-xl px-3 py-2 font-mono text-sm font-bold text-slate-900 focus:bg-white focus:outline-none focus:border-indigo-600">
                            </div>
                        </div>

                        <!-- Conditional Limit Price Input -->
                        <div id="limitPriceField" class="hidden">
                            <label for="limitPriceInput" class="block text-xs font-semibold text-slate-600 mb-1">Limit Price ($ USD)</label>
                            <input type="number" id="limitPriceInput" step="0.01" min="0.01"
                                class="w-full bg-slate-50 border border-slate-200 rounded-xl px-3 py-2 font-mono text-sm font-bold text-slate-900 focus:bg-white focus:outline-none focus:border-indigo-600">
                        </div>

                        <!-- Order Cost Breakdown -->
                        <div class="bg-slate-50 border border-slate-200 rounded-xl p-3.5 space-y-2 text-xs">
                            <div class="flex justify-between text-slate-500">
                                <span>Execution Price</span>
                                <span id="ticketExecPrice" class="font-mono font-semibold text-slate-800">$144.25</span>
                            </div>
                            <div class="flex justify-between text-slate-500">
                                <span>Commission & Brokerage</span>
                                <span class="font-mono font-semibold text-emerald-600">$0.00</span>
                            </div>
                            <div class="flex justify-between text-slate-500">
                                <span>Position Owned</span>
                                <span id="ticketOwnedQty" class="font-mono font-semibold text-slate-800">0 Shares</span>
                            </div>
                            <div class="border-t border-slate-200 pt-2 flex justify-between text-sm font-bold text-slate-900">
                                <span>Estimated Total</span>
                                <span id="ticketTotalCost" class="font-mono">$2,163.75</span>
                            </div>
                            <div class="flex justify-between text-[11px] text-slate-500">
                                <span>Remaining Buying Power</span>
                                <span id="ticketRemainingCash" class="font-mono font-semibold text-indigo-600">$147,836.25</span>
                            </div>
                        </div>

                        <button type="submit" id="placeOrderButton" class="w-full py-3 rounded-xl font-bold text-sm text-white bg-emerald-600 hover:bg-emerald-700 active:scale-[0.99] transition shadow-md shadow-emerald-600/20">
                            Place Buy Order • 15 NVDA
                        </button>
                    </form>
                </div>

                <!-- Holdings & Order History Tabbed Card -->
                <div class="bg-white border border-slate-200 rounded-2xl p-5 shadow-xs flex-1 flex flex-col">
                    <div class="flex items-center justify-between border-b border-slate-200 pb-3 mb-3">
                        <div class="flex gap-2">
                            <button onclick="switchPortfolioTab('holdings')" id="tabHoldings" class="px-3 py-1.5 rounded-lg text-xs font-bold bg-indigo-600 text-white transition">
                                Holdings (<span id="holdingsCountBadge">2</span>)
                            </button>
                            <button onclick="switchPortfolioTab('history')" id="tabHistory" class="px-3 py-1.5 rounded-lg text-xs font-semibold text-slate-600 hover:bg-slate-100 transition">
                                Order History (<span id="historyCountBadge">2</span>)
                            </button>
                        </div>
                        <div id="unrealizedPnlPill" class="font-mono text-xs font-bold text-emerald-600 bg-emerald-50 border border-emerald-200 px-2 py-1 rounded-lg">
                            +$0.00
                        </div>
                    </div>

                    <!-- Tab Content Area -->
                    <div id="portfolioTabBody" class="space-y-2.5 overflow-y-auto max-h-[250px] pr-1">
                        <!-- Dynamically rendered holdings or order history -->
                    </div>
                </div>
            </div>
        </section>

        <!-- 3. VISUAL SECTOR HEATMAP & FILTERABLE 8-STOCK GALLERY -->
        <section class="bg-white border border-slate-200 rounded-2xl p-5 sm:p-6 shadow-xs">
            <div class="flex flex-col md:flex-row md:items-center justify-between gap-4 mb-5">
                <div>
                    <h2 class="text-lg font-extrabold text-slate-900">Visual Market Heatmap & Equity Gallery</h2>
                    <p class="text-xs text-slate-500 mt-0.5">Select any equity card to load its Candlestick Studio or execute an instant trade</p>
                </div>

                <!-- Sector Filter Pills -->
                <div class="flex flex-wrap items-center gap-2" id="sectorFilterBar">
                    <button data-sector="ALL" class="sector-pill px-3.5 py-1.5 rounded-xl text-xs font-bold bg-indigo-600 text-white shadow-2xs transition">All Sectors (8)</button>
                    <button data-sector="Tech" class="sector-pill px-3.5 py-1.5 rounded-xl text-xs font-semibold bg-slate-100 text-slate-700 hover:bg-slate-200 transition">Tech & AI</button>
                    <button data-sector="EV & Auto" class="sector-pill px-3.5 py-1.5 rounded-xl text-xs font-semibold bg-slate-100 text-slate-700 hover:bg-slate-200 transition">EV & Auto</button>
                    <button data-sector="Fintech" class="sector-pill px-3.5 py-1.5 rounded-xl text-xs font-semibold bg-slate-100 text-slate-700 hover:bg-slate-200 transition">Fintech</button>
                    <button data-sector="Healthcare" class="sector-pill px-3.5 py-1.5 rounded-xl text-xs font-semibold bg-slate-100 text-slate-700 hover:bg-slate-200 transition">Healthcare</button>
                </div>
            </div>

            <!-- 8-Stock Visual Cards Grid -->
            <div id="stockGalleryGrid" class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
                <!-- Populated dynamically with sector photos, SVG brand emblems, live prices, and action buttons -->
            </div>
        </section>

        <!-- 4. VISUAL MARKET NEWS & ANALYST CONSENSUS RATINGS -->
        <section class="grid grid-cols-1 lg:grid-cols-12 gap-6 pb-6">
            
            <!-- Market News Feed with Photographic Thumbnails & Sentiment Tags (8 Cols) -->
            <div class="lg:col-span-8 bg-white border border-slate-200 rounded-2xl p-5 sm:p-6 shadow-xs">
                <div class="flex items-center justify-between mb-4">
                    <div>
                        <h3 class="text-base font-extrabold text-slate-900">Institutional News & Sentiment Wire</h3>
                        <p class="text-xs text-slate-500">Curated market coverage with algorithmic sentiment tagging</p>
                    </div>
                    <span class="px-2.5 py-1 rounded-lg bg-slate-100 text-slate-600 font-mono text-xs font-semibold">LIVE WIRE</span>
                </div>

                <div id="marketNewsGrid" class="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <!-- Populated dynamically -->
                </div>
            </div>

            <!-- Wall Street Analyst Consensus Ratings Card (4 Cols) -->
            <div class="lg:col-span-4 bg-white border border-slate-200 rounded-2xl p-5 sm:p-6 shadow-xs flex flex-col justify-between">
                <div>
                    <div class="flex items-center justify-between mb-3">
                        <h3 class="text-base font-extrabold text-slate-900">Analyst Consensus</h3>
                        <span id="analystTickerBadge" class="px-2.5 py-1 rounded-lg bg-indigo-50 text-indigo-700 font-mono text-xs font-bold">NVDA</span>
                    </div>
                    <p class="text-xs text-slate-500 mb-5">Aggregated institutional ratings from 42 Wall Street research desks</p>

                    <!-- Overall Score Box -->
                    <div class="flex items-center gap-4 p-4 rounded-2xl bg-slate-50 border border-slate-200 mb-5">
                        <div id="analystScoreCircle" class="w-16 h-16 rounded-2xl bg-emerald-600 text-white flex flex-col items-center justify-center shrink-0 shadow-md shadow-emerald-600/20">
                            <span id="analystScoreNum" class="font-mono text-xl font-extrabold leading-none">4.8</span>
                            <span class="text-[9px] uppercase font-bold tracking-wider mt-1">Out of 5</span>
                        </div>
                        <div>
                            <div id="analystVerdictText" class="text-base font-extrabold text-emerald-700">Strong Buy</div>
                            <div id="analystTargetPrice" class="text-xs text-slate-600 mt-0.5 font-mono">Mean Target: <strong>$168.50</strong> (+16.8%)</div>
                            <div class="text-[11px] text-slate-400 mt-1">Updated Dec 2026</div>
                        </div>
                    </div>

                    <!-- Consensus Breakdown Progress Bars -->
                    <div class="space-y-3.5 text-xs">
                        <div>
                            <div class="flex justify-between font-semibold mb-1">
                                <span class="text-emerald-700">Strong Buy / Buy</span>
                                <span id="barBuyPct" class="font-mono text-slate-800">84%</span>
                            </div>
                            <div class="w-full h-2.5 bg-slate-100 rounded-full overflow-hidden">
                                <div id="barBuyFill" class="h-full bg-emerald-600 rounded-full transition-all duration-500" style="width: 84%"></div>
                            </div>
                        </div>

                        <div>
                            <div class="flex justify-between font-semibold mb-1">
                                <span class="text-amber-600">Hold / Neutral</span>
                                <span id="barHoldPct" class="font-mono text-slate-800">12%</span>
                            </div>
                            <div class="w-full h-2.5 bg-slate-100 rounded-full overflow-hidden">
                                <div id="barHoldFill" class="h-full bg-amber-500 rounded-full transition-all duration-500" style="width: 12%"></div>
                            </div>
                        </div>

                        <div>
                            <div class="flex justify-between font-semibold mb-1">
                                <span class="text-rose-600">Underperform / Sell</span>
                                <span id="barSellPct" class="font-mono text-slate-800">4%</span>
                            </div>
                            <div class="w-full h-2.5 bg-slate-100 rounded-full overflow-hidden">
                                <div id="barSellFill" class="h-full bg-rose-600 rounded-full transition-all duration-500" style="width: 4%"></div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Sector Photographic Accent Card -->
                <div class="mt-6 relative h-24 rounded-xl overflow-hidden border border-slate-200">
                    <img src="https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?auto=format&fit=crop&w=800&q=80"
                         onerror="this.onerror=null;this.src='https://placehold.co/800x200/e2e8f0/475569?text=Institutional+Research';"
                         alt="Wall Street Research" class="w-full h-full object-cover">
                    <div class="absolute inset-0 bg-slate-900/65 flex items-center justify-between px-4">
                        <div class="text-white">
                            <div class="text-xs font-bold">Q4 Earnings & Institutional Flow</div>
                            <div class="text-[11px] text-slate-300">Net institutional inflow remains positive</div>
                        </div>
                        <i class="fa-solid fa-building-columns text-indigo-300 text-xl"></i>
                    </div>
                </div>
            </div>
        </section>

    </main>

    <script>
        /**
         * ============================================================================
         * 1. MARKET INDICES & 8-STOCK DATASET WITH CUSTOM SVG LOGOS & BANNERS
         * ============================================================================
         */
        const MARKET_INDICES = [
            { id: 'SPX', name: 'S&P 500', value: 6158.40, changePct: 0.92, points: [6102, 6115, 6108, 6129, 6140, 6135, 6151, 6158.40] },
            { id: 'NDX', name: 'NASDAQ 100', value: 21490.75, changePct: 1.48, points: [21180, 21240, 21210, 21310, 21395, 21420, 21460, 21490.75] },
            { id: 'DJI', name: 'DOW JONES', value: 44612.10, changePct: -0.24, points: [44720, 44705, 44680, 44690, 44650, 44630, 44625, 44612.10] },
            { id: 'NIFTY', name: 'NIFTY 50', value: 24895.60, changePct: 1.15, points: [24610, 24660, 24710, 24695, 24780, 24820, 24865, 24895.60] }
        ];

        const EQUITIES = [
            {
                ticker: 'NVDA',
                name: 'NVIDIA Corporation',
                sector: 'Tech',
                sectorLabel: 'Semiconductors & AI',
                price: 144.25,
                prevClose: 140.40,
                mktCap: '$3.52T',
                pe: '53.8x',
                high52: '$152.89',
                divYield: '0.03%',
                banner: 'https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&w=1200&q=80',
                analyst: { score: '4.8', verdict: 'Strong Buy', target: '$168.50', buy: 84, hold: 12, sell: 4 },
                logo: `<svg viewBox="0 0 64 64" class="w-full h-full"><rect width="64" height="64" rx="14" fill="#76b900"/><path d="M27 20c8.5-3.5 19.5 1 22 10.5-3.8 7.5-12.5 11.5-21 9.5-5.5-1.3-9.5-5.5-10.5-10.5 2-4.5 5-7.8 9.5-9.5zm2 5.5c-3 1.2-4.8 3.5-5.2 6.5 1.2 2.8 4 4.8 7.2 5.2 4.8.6 9.5-1.8 11.8-6-1.8-5.2-8.2-7.8-13.8-5.7z" fill="#fff"/><circle cx="32" cy="31" r="3.5" fill="#fff"/></svg>`
            },
            {
                ticker: 'AAPL',
                name: 'Apple Inc.',
                sector: 'Tech',
                sectorLabel: 'Consumer Technology',
                price: 236.80,
                prevClose: 233.50,
                mktCap: '$3.60T',
                pe: '37.1x',
                high52: '$239.90',
                divYield: '0.44%',
                banner: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1200&q=80',
                analyst: { score: '4.4', verdict: 'Buy', target: '$258.00', buy: 72, hold: 21, sell: 7 },
                logo: `<svg viewBox="0 0 64 64" class="w-full h-full"><rect width="64" height="64" rx="14" fill="#0f172a"/><path d="M40.8 33.4c-.1-4.8 3.9-7.1 4.1-7.2-2.2-3.3-5.7-3.7-6.9-3.8-2.9-.3-5.8 1.7-7.3 1.7-1.5 0-3.8-1.7-6.3-1.6-3.2.1-6.2 1.9-7.8 4.8-3.4 5.8-.9 14.4 2.4 19.1 1.6 2.3 3.5 4.9 6 4.8 2.4-.1 3.3-1.6 6.2-1.6 2.9 0 3.7 1.6 6.3 1.5 2.6-.1 4.2-2.3 5.8-4.7 1.8-2.7 2.6-5.3 2.6-5.4-.1-.1-5.1-2-5.1-7.6zM36.1 19.3c1.3-1.6 2.2-3.8 2-6.1-1.9.1-4.3 1.3-5.6 2.9-1.2 1.4-2.3 3.7-2 5.9 2.2.2 4.3-1.1 5.6-2.7z" fill="#ffffff"/></svg>`
            },
            {
                ticker: 'MSFT',
                name: 'Microsoft Corp.',
                sector: 'Tech',
                sectorLabel: 'Cloud & Enterprise AI',
                price: 452.40,
                prevClose: 454.90,
                mktCap: '$3.36T',
                pe: '36.9x',
                high52: '$468.35',
                divYield: '0.72%',
                banner: 'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=1200&q=80',
                analyst: { score: '4.7', verdict: 'Strong Buy', target: '$505.00', buy: 86, hold: 11, sell: 3 },
                logo: `<svg viewBox="0 0 64 64" class="w-full h-full"><rect width="64" height="64" rx="14" fill="#f8fafc"/><rect x="15" y="15" width="15" height="15" rx="2" fill="#f25022"/><rect x="34" y="15" width="15" height="15" rx="2" fill="#7fba00"/><rect x="15" y="34" width="15" height="15" rx="2" fill="#00a4ef"/><rect x="34" y="34" width="15" height="15" rx="2" fill="#ffb900"/></svg>`
            },
            {
                ticker: 'TSLA',
                name: 'Tesla, Inc.',
                sector: 'EV & Auto',
                sectorLabel: 'Electric Vehicles & Clean Energy',
                price: 352.10,
                prevClose: 341.20,
                mktCap: '$1.13T',
                pe: '91.5x',
                high52: '$365.00',
                divYield: '0.00%',
                banner: 'https://images.unsplash.com/photo-1560958089-b8a1929cea89?auto=format&fit=crop&w=1200&q=80',
                analyst: { score: '3.6', verdict: 'Moderate Buy', target: '$360.00', buy: 48, hold: 34, sell: 18 },
                logo: `<svg viewBox="0 0 64 64" class="w-full h-full"><rect width="64" height="64" rx="14" fill="#e11d48"/><path d="M16 20c10-3 22-3 32 0l-2 4c-8.5-2.2-19.5-2.2-28 0l-2-4zm16 5c4.5 0 9 .6 13 1.8l-1.5 3.2c-3-.8-6.2-1.2-9.5-1.3L32 49l-2-20.3c-3.3.1-6.5.5-9.5 1.3L19 26.8c4-1.2 8.5-1.8 13-1.8z" fill="#fff"/></svg>`
            },
            {
                ticker: 'JPM',
                name: 'JPMorgan Chase & Co.',
                sector: 'Fintech',
                sectorLabel: 'Global Banking & Fintech',
                price: 248.65,
                prevClose: 245.10,
                mktCap: '$702B',
                pe: '13.4x',
                high52: '$254.30',
                divYield: '2.05%',
                banner: 'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?auto=format&fit=crop&w=1200&q=80',
                analyst: { score: '4.3', verdict: 'Buy', target: '$265.00', buy: 68, hold: 26, sell: 6 },
                logo: `<svg viewBox="0 0 64 64" class="w-full h-full"><rect width="64" height="64" rx="14" fill="#1e3a8a"/><path d="M24 16h16l8 8v16l-8 8H24l-8-8V24l8-8zm3 7l-4 4v10l4 4h10l4-4V27l-4-4H27z" fill="#ffffff"/></svg>`
            },
            {
                ticker: 'JNJ',
                name: 'Johnson & Johnson',
                sector: 'Healthcare',
                sectorLabel: 'Biopharma & MedTech',
                price: 158.90,
                prevClose: 159.75,
                mktCap: '$382B',
                pe: '15.2x',
                high52: '$168.85',
                divYield: '3.12%',
                banner: 'https://images.unsplash.com/photo-1579684385127-1ef15d508118?auto=format&fit=crop&w=1200&q=80',
                analyst: { score: '4.0', verdict: 'Buy', target: '$174.00', buy: 58, hold: 36, sell: 6 },
                logo: `<svg viewBox="0 0 64 64" class="w-full h-full"><rect width="64" height="64" rx="14" fill="#dc2626"/><text x="32" y="39" text-anchor="middle" fill="#ffffff" font-family="Georgia, serif" font-weight="bold" font-size="22">J&amp;J</text></svg>`
            },
            {
                ticker: 'AMD',
                name: 'Advanced Micro Devices',
                sector: 'Tech',
                sectorLabel: 'Semiconductors & Compute',
                price: 162.40,
                prevClose: 157.80,
                mktCap: '$263B',
                pe: '46.2x',
                high52: '$227.30',
                divYield: '0.00%',
                banner: 'https://images.unsplash.com/photo-1555664424-778a1e5e1b48?auto=format&fit=crop&w=1200&q=80',
                analyst: { score: '4.5', verdict: 'Strong Buy', target: '$192.00', buy: 79, hold: 17, sell: 4 },
                logo: `<svg viewBox="0 0 64 64" class="w-full h-full"><rect width="64" height="64" rx="14" fill="#0f172a"/><path d="M20 18h26v26l-8-8V26H28l-8-8zm0 12l8 8v8h8l8 8H20V30z" fill="#10b981"/></svg>`
            },
            {
                ticker: 'META',
                name: 'Meta Platforms, Inc.',
                sector: 'Tech',
                sectorLabel: 'Social Platforms & AI',
                price: 612.30,
                prevClose: 604.50,
                mktCap: '$1.55T',
                pe: '27.8x',
                high52: '$624.00',
                divYield: '0.33%',
                banner: 'https://images.unsplash.com/photo-1611162617474-5b21e879e113?auto=format&fit=crop&w=1200&q=80',
                analyst: { score: '4.6', verdict: 'Strong Buy', target: '$665.00', buy: 82, hold: 14, sell: 4 },
                logo: `<svg viewBox="0 0 64 64" class="w-full h-full"><rect width="64" height="64" rx="14" fill="#2563eb"/><path d="M21 39c-4.5 0-7-3.2-7-7.2 0-4.6 3.5-8.8 7.8-8.8 3.4 0 6.1 2.2 10.2 7.5 4.1-5.3 6.8-7.5 10.2-7.5 4.3 0 7.8 4.2 7.8 8.8 0 4-2.5 7.2-7 7.2-3.2 0-5.7-1.9-11-8.5-5.3 6.6-7.8 8.5-11 8.5z" fill="none" stroke="#ffffff" stroke-width="4.2" stroke-linecap="round"/></svg>`
            }
        ];

        const NEWS_ARTICLES = [
            {
                title: 'AI Infrastructure Spending Fuels Semiconductor Rally Heading Into Q1',
                source: 'Bloomberg Institutional',
                time: '24 mins ago',
                sentiment: 'Bullish',
                ticker: 'NVDA • AMD',
                img: 'https://images.unsplash.com/photo-1558494949-ef010cbdcc31?auto=format&fit=crop&w=600&q=80'
            },
            {
                title: 'Global Banking Net Interest Margins Stabilize Amid Steady Rate Outlook',
                source: 'Financial Times',
                time: '1 hour ago',
                sentiment: 'Bullish',
                ticker: 'JPM',
                img: 'https://images.unsplash.com/photo-1590283603385-17ffb3a7f29f?auto=format&fit=crop&w=600&q=80'
            },
            {
                title: 'Next-Gen Battery Supply Chain Advances Boost EV Gross Margin Forecasts',
                source: 'Reuters Markets',
                time: '2 hours ago',
                sentiment: 'Neutral',
                ticker: 'TSLA',
                img: 'https://images.unsplash.com/photo-1593941707882-a5bba14938c7?auto=format&fit=crop&w=600&q=80'
            },
            {
                title: 'Biopharma R&D Pipeline Approvals Accelerate Across Oncology & MedTech',
                source: 'Wall Street Journal',
                time: '3 hours ago',
                sentiment: 'Bullish',
                ticker: 'JNJ',
                img: 'https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?auto=format&fit=crop&w=600&q=80'
            }
        ];

        /**
         * ============================================================================
         * 2. APPLICATION STATE & OHLC CANDLESTICK GENERATOR
         * ============================================================================
         */
        const STARTING_CASH = 150000.00;
        let appState = {
            selectedTicker: 'NVDA',
            chartMode: 'candle', // 'candle' | 'area'
            tradeSide: 'BUY',    // 'BUY' | 'SELL'
            orderType: 'MARKET', // 'MARKET' | 'LIMIT'
            sectorFilter: 'ALL',
            searchQuery: '',
            portfolioTab: 'holdings',
            simSpeed: 1,         // 0 = paused, 1 = 1x, 3 = 3x
            cash: 150000.00,
            holdings: {
                'NVDA': { shares: 50, avgPrice: 136.00 },
                'AAPL': { shares: 30, avgPrice: 229.50 }
            },
            orderHistory: [
                { id: 'ORD-8821', time: '09:32:14', side: 'BUY', type: 'MARKET', ticker: 'NVDA', qty: 50, price: 136.00, status: 'FILLED' },
                { id: 'ORD-8824', time: '10:15:40', side: 'BUY', type: 'LIMIT', ticker: 'AAPL', qty: 30, price: 229.50, status: 'FILLED' }
            ],
            ohlcCache: {} // { ticker: [ { time, open, high, low, close, volume } ] }
        };

        // Deduct initial holdings cost from starting cash so Net Value starts cleanly at $150,000+
        appState.cash = STARTING_CASH - (50 * 136.00) - (30 * 229.50);

        let hoverCandleIndex = -1;
        let simTimer = null;

        /**
         * Generate 34 realistic OHLCV candles for each equity
         */
        function getOhlcSeries(equity) {
            if (appState.ohlcCache[equity.ticker]) {
                return appState.ohlcCache[equity.ticker];
            }

            const candles = [];
            const numCandles = 34;
            let cursorPrice = equity.prevClose * 0.992;

            for (let i = 0; i < numCandles; i++) {
                const open = Number(cursorPrice.toFixed(2));
                const move = (Math.random() - 0.47) * (equity.price * 0.011);
                let close = Number((open + move).toFixed(2));
                if (i === numCandles - 1) {
                    close = equity.price;
                }
                const wickUp = Math.random() * (equity.price * 0.005);
                const wickDown = Math.random() * (equity.price * 0.005);
                const high = Number((Math.max(open, close) + wickUp).toFixed(2));
                const low = Number((Math.min(open, close) - wickDown).toFixed(2));
                const volume = (Math.random() * 4.5 + 1.2).toFixed(1) + 'M';

                const minsFromOpen = i * 11;
                const hr = 9 + Math.floor((30 + minsFromOpen) / 60);
                const mn = String((30 + minsFromOpen) % 60).padStart(2, '0');

                candles.push({ time: `${hr}:${mn}`, open, high, low, close, volume });
                cursorPrice = close;
            }

            appState.ohlcCache[equity.ticker] = candles;
            return candles;
        }

        function formatUSD(num) {
            return new Intl.NumberFormat('en-US', {
                style: 'currency',
                currency: 'USD',
                minimumFractionDigits: 2,
                maximumFractionDigits: 2
            }).format(num);
        }

        function showNotification(title, desc, isPositive = true) {
            const stack = document.getElementById('toastStack');
            const el = document.createElement('div');
            el.className = `pointer-events-auto flex items-center gap-3 bg-white border ${isPositive ? 'border-emerald-200' : 'border-rose-200'} rounded-2xl p-3.5 shadow-xl max-w-sm transition-all duration-300 translate-y-2 opacity-0`;
            el.innerHTML = `
                <div class="w-9 h-9 rounded-xl ${isPositive ? 'bg-emerald-50 text-emerald-600' : 'bg-rose-50 text-rose-600'} flex items-center justify-center shrink-0">
                    <i class="fa-solid ${isPositive ? 'fa-circle-check' : 'fa-circle-exclamation'}"></i>
                </div>
                <div>
                    <div class="text-xs font-extrabold text-slate-900">${title}</div>
                    <div class="text-xs text-slate-500 mt-0.5">${desc}</div>
                </div>
            `;
            stack.appendChild(el);
            requestAnimationFrame(() => el.classList.remove('translate-y-2', 'opacity-0'));
            setTimeout(() => {
                el.classList.add('opacity-0', 'translate-y-2');
                setTimeout(() => el.remove(), 300);
            }, 3400);
        }

        /**
         * ============================================================================
         * 3. RENDER TOP MARKET INDICES STRIP WITH SPARKLINE CANVASES
         * ============================================================================
         */
        function renderIndicesStrip() {
            const container = document.getElementById('indicesContainer');
            container.innerHTML = MARKET_INDICES.map(idx => {
                const isUp = idx.changePct >= 0;
                return `
                    <div class="bg-white border border-slate-200 rounded-2xl p-4 shadow-2xs flex items-center justify-between gap-3">
                        <div>
                            <div class="flex items-center gap-2">
                                <span class="text-xs font-extrabold text-slate-800">${idx.name}</span>
                                <span class="px-1.5 py-0.5 rounded text-[10px] font-mono font-bold ${isUp ? 'bg-emerald-50 text-emerald-700' : 'bg-rose-50 text-rose-700'}">
                                    ${isUp ? '+' : ''}${idx.changePct.toFixed(2)}%
                                </span>
                            </div>
                            <div id="idxVal_${idx.id}" class="font-mono text-lg font-extrabold text-slate-900 mt-1">
                                ${idx.value.toLocaleString('en-US', { minimumFractionDigits: 2, maximumFractionDigits: 2 })}
                            </div>
                        </div>
                        <div class="w-24 h-11 shrink-0">
                            <canvas id="idxCanvas_${idx.id}" width="96" height="44"></canvas>
                        </div>
                    </div>
                `;
            }).join('');

            MARKET_INDICES.forEach(idx => drawMiniIndexSparkline(idx));
        }

        function drawMiniIndexSparkline(idx) {
            const canvas = document.getElementById(`idxCanvas_${idx.id}`);
            if (!canvas) return;
            const ctx = canvas.getContext('2d');
            const w = canvas.width;
            const h = canvas.height;
            ctx.clearRect(0, 0, w, h);

            const pts = idx.points;
            const min = Math.min(...pts);
            const max = Math.max(...pts);
            const range = max - min || 1;
            const isUp = idx.changePct >= 0;
            const color = isUp ? '#059669' : '#e11d48';

            ctx.beginPath();
            pts.forEach((val, i) => {
                const x = (i / (pts.length - 1)) * (w - 4) + 2;
                const y = h - 4 - ((val - min) / range) * (h - 8);
                if (i === 0) ctx.moveTo(x, y);
                else ctx.lineTo(x, y);
            });
            ctx.strokeStyle = color;
            ctx.lineWidth = 2;
            ctx.stroke();
        }

        /**
         * ============================================================================
         * 4. CUSTOM INTERACTIVE CANDLESTICK (OHLC) & SMOOTH AREA CANVAS CHART STUDIO
         * ============================================================================
         */
        function setChartMode(mode) {
            appState.chartMode = mode;
            const btnCandle = document.getElementById('btnModeCandle');
            const btnArea = document.getElementById('btnModeArea');

            if (mode === 'candle') {
                btnCandle.className = 'px-3 py-1.5 rounded-lg text-xs font-bold bg-indigo-600 text-white flex items-center gap-1.5 transition';
                btnArea.className = 'px-3 py-1.5 rounded-lg text-xs font-semibold text-slate-600 hover:text-slate-900 flex items-center gap-1.5 transition';
            } else {
                btnArea.className = 'px-3 py-1.5 rounded-lg text-xs font-bold bg-indigo-600 text-white flex items-center gap-1.5 transition';
                btnCandle.className = 'px-3 py-1.5 rounded-lg text-xs font-semibold text-slate-600 hover:text-slate-900 flex items-center gap-1.5 transition';
            }
            drawStudioChart();
        }

        function drawStudioChart() {
            const canvas = document.getElementById('studioChartCanvas');
            const wrapper = document.getElementById('chartContainerWrapper');
            if (!canvas || !wrapper) return;

            const dpr = window.devicePixelRatio || 1;
            const rect = wrapper.getBoundingClientRect();
            const width = rect.width - 32;
            const height = rect.height - 32;

            canvas.width = width * dpr;
            canvas.height = height * dpr;
            const ctx = canvas.getContext('2d');
            ctx.scale(dpr, dpr);
            ctx.clearRect(0, 0, width, height);

            const equity = EQUITIES.find(e => e.ticker === appState.selectedTicker);
            const candles = getOhlcSeries(equity);

            const padLeft = 14;
            const padRight = 64;
            const padTop = 18;
            const padBottom = 28;
            const chartW = width - padLeft - padRight;
            const chartH = height - padTop - padBottom;

            let minPrice = Infinity;
            let maxPrice = -Infinity;
            candles.forEach(c => {
                if (c.low < minPrice) minPrice = c.low;
                if (c.high > maxPrice) maxPrice = c.high;
            });
            const pricePad = (maxPrice - minPrice) * 0.08 || 1;
            minPrice -= pricePad;
            maxPrice += pricePad;
            const priceSpan = maxPrice - minPrice;

            const priceToY = (p) => padTop + chartH - ((p - minPrice) / priceSpan) * chartH;
            const stepX = chartW / candles.length;

            // Horizontal Grid Lines & Right-Side Price Axis Labels
            ctx.font = '500 11px "JetBrains Mono", monospace';
            ctx.textAlign = 'left';
            const gridSteps = 5;
            for (let g = 0; g <= gridSteps; g++) {
                const pVal = minPrice + (priceSpan * (g / gridSteps));
                const y = priceToY(pVal);

                ctx.beginPath();
                ctx.moveTo(padLeft, y);
                ctx.lineTo(padLeft + chartW, y);
                ctx.strokeStyle = '#e2e8f0';
                ctx.lineWidth = 1;
                ctx.stroke();

                ctx.fillStyle = '#64748b';
                ctx.fillText('$' + pVal.toFixed(2), padLeft + chartW + 8, y + 4);
            }

            // Bottom Time Labels
            ctx.textAlign = 'center';
            candles.forEach((c, idx) => {
                if (idx % 6 === 0 || idx === candles.length - 1) {
                    const cx = padLeft + idx * stepX + stepX / 2;
                    ctx.fillStyle = '#64748b';
                    ctx.fillText(c.time, cx, height - 8);
                }
            });

            if (appState.chartMode === 'candle') {
                // Draw OHLC Candlesticks
                const bodyWidth = Math.max(5, Math.min(14, stepX * 0.62));
                candles.forEach((c, idx) => {
                    const cx = padLeft + idx * stepX + stepX / 2;
                    const isBull = c.close >= c.open;
                    const color = isBull ? '#059669' : '#e11d48';

                    const yHigh = priceToY(c.high);
                    const yLow = priceToY(c.low);
                    const yOpen = priceToY(c.open);
                    const yClose = priceToY(c.close);

                    // High-Low Wick
                    ctx.beginPath();
                    ctx.moveTo(cx, yHigh);
                    ctx.lineTo(cx, yLow);
                    ctx.strokeStyle = color;
                    ctx.lineWidth = 1.5;
                    ctx.stroke();

                    // Candle Body
                    const topY = Math.min(yOpen, yClose);
                    const bodyH = Math.max(2, Math.abs(yClose - yOpen));
                    ctx.fillStyle = color;
                    ctx.fillRect(cx - bodyWidth / 2, topY, bodyWidth, bodyH);
                });
            } else {
                // Draw Smooth Area Chart
                const isUp = candles[candles.length - 1].close >= candles[0].open;
                const strokeCol = isUp ? '#059669' : '#e11d48';
                const grad = ctx.createLinearGradient(0, padTop, 0, padTop + chartH);
                grad.addColorStop(0, isUp ? 'rgba(5, 150, 105, 0.24)' : 'rgba(225, 29, 72, 0.24)');
                grad.addColorStop(1, 'rgba(255, 255, 255, 0.0)');

                ctx.beginPath();
                candles.forEach((c, idx) => {
                    const cx = padLeft + idx * stepX + stepX / 2;
                    const cy = priceToY(c.close);
                    if (idx === 0) ctx.moveTo(cx, cy);
                    else ctx.lineTo(cx, cy);
                });

                ctx.strokeStyle = strokeCol;
                ctx.lineWidth = 2.5;
                ctx.stroke();

                // Fill Area Under Line
                const lastX = padLeft + (candles.length - 1) * stepX + stepX / 2;
                const firstX = padLeft + stepX / 2;
                ctx.lineTo(lastX, padTop + chartH);
                ctx.lineTo(firstX, padTop + chartH);
                ctx.closePath();
                ctx.fillStyle = grad;
                ctx.fill();
            }

            // Interactive Crosshair on Hover
            const activeCandle = (hoverCandleIndex >= 0 && hoverCandleIndex < candles.length)
                ? candles[hoverCandleIndex]
                : candles[candles.length - 1];

            // Update Top OHLC Readout Bar
            document.getElementById('readOpen').textContent = formatUSD(activeCandle.open);
            document.getElementById('readHigh').textContent = formatUSD(activeCandle.high);
            document.getElementById('readLow').textContent = formatUSD(activeCandle.low);
            document.getElementById('readClose').textContent = formatUSD(activeCandle.close);
            document.getElementById('readVol').textContent = activeCandle.volume;

            if (hoverCandleIndex >= 0 && hoverCandleIndex < candles.length) {
                const hx = padLeft + hoverCandleIndex * stepX + stepX / 2;
                const hy = priceToY(activeCandle.close);

                ctx.save();
                ctx.setLineDash([4, 4]);
                ctx.strokeStyle = '#4f46e5';
                ctx.lineWidth = 1.2;

                // Vertical Crosshair
                ctx.beginPath();
                ctx.moveTo(hx, padTop);
                ctx.lineTo(hx, padTop + chartH);
                ctx.stroke();

                // Horizontal Crosshair
                ctx.beginPath();
                ctx.moveTo(padLeft, hy);
                ctx.lineTo(padLeft + chartW, hy);
                ctx.stroke();
                ctx.restore();

                // Highlight Dot
                ctx.beginPath();
                ctx.arc(hx, hy, 4.5, 0, Math.PI * 2);
                ctx.fillStyle = '#4f46e5';
                ctx.fill();
                ctx.strokeStyle = '#ffffff';
                ctx.lineWidth = 2;
                ctx.stroke();
            }
        }

        /**
         * ============================================================================
         * 5. UPDATE SELECTED STOCK HERO, ANALYST RATINGS & GALLERY CARDS
         * ============================================================================
         */
        function selectEquity(ticker) {
            appState.selectedTicker = ticker;
            hoverCandleIndex = -1;
            const eq = EQUITIES.find(e => e.ticker === ticker);
            if (!eq) return;

            // Update Hero Banner & Identity
            document.getElementById('heroSectorBanner').src = eq.banner;
            document.getElementById('heroSectorTag').textContent = eq.sectorLabel;
            document.getElementById('heroLogoBox').innerHTML = eq.logo;
            document.getElementById('heroCompanyName').textContent = eq.name;
            document.getElementById('heroTickerPill').textContent = eq.ticker;
            document.getElementById('heroSubtitle').textContent = `NASDAQ/NYSE: ${eq.ticker} • Real-Time Institutional Quote`;

            updateHeroQuoteDisplay(eq);

            // Key Stats
            document.getElementById('statMktCap').textContent = eq.mktCap;
            document.getElementById('statPE').textContent = eq.pe;
            document.getElementById('stat52High').textContent = eq.high52;
            document.getElementById('statDiv').textContent = eq.divYield;

            // Update Analyst Consensus Card
            document.getElementById('analystTickerBadge').textContent = eq.ticker;
            document.getElementById('analystScoreNum').textContent = eq.analyst.score;
            document.getElementById('analystVerdictText').textContent = eq.analyst.verdict;
            const upside = (((parseFloat(eq.analyst.target.replace('$', '')) - eq.price) / eq.price) * 100).toFixed(1);
            document.getElementById('analystTargetPrice').innerHTML = `Mean Target: <strong>${eq.analyst.target}</strong> (${upside >= 0 ? '+' : ''}${upside}%)`;

            document.getElementById('barBuyPct').textContent = `${eq.analyst.buy}%`;
            document.getElementById('barBuyFill').style.width = `${eq.analyst.buy}%`;
            document.getElementById('barHoldPct').textContent = `${eq.analyst.hold}%`;
            document.getElementById('barHoldFill').style.width = `${eq.analyst.hold}%`;
            document.getElementById('barSellPct').textContent = `${eq.analyst.sell}%`;
            document.getElementById('barSellFill').style.width = `${eq.analyst.sell}%`;

            // Sync Limit Price Default & Order Ticket
            document.getElementById('limitPriceInput').value = eq.price.toFixed(2);
            updateOrderTicketCalculations();
            drawStudioChart();
            renderStockGallery();
        }

        function updateHeroQuoteDisplay(eq) {
            const delta = eq.price - eq.prevClose;
            const deltaPct = (delta / eq.prevClose) * 100;
            const isUp = delta >= 0;

            document.getElementById('heroLivePrice').textContent = formatUSD(eq.price);
            const deltaEl = document.getElementById('heroPriceDelta');
            deltaEl.className = `font-mono text-xs font-bold ${isUp ? 'text-emerald-400' : 'text-rose-400'}`;
            deltaEl.textContent = `${isUp ? '+' : ''}${formatUSD(delta)} (${isUp ? '+' : ''}${deltaPct.toFixed(2)}%) Today`;

            const candles = getOhlcSeries(eq);
            const dayLow = Math.min(...candles.map(c => c.low));
            const dayHigh = Math.max(...candles.map(c => c.high));
            document.getElementById('statDayRange').textContent = `${formatUSD(dayLow)} - ${formatUSD(dayHigh)}`;
        }

        function renderStockGallery() {
            const grid = document.getElementById('stockGalleryGrid');
            const query = appState.searchQuery.toLowerCase().trim();

            const filtered = EQUITIES.filter(eq => {
                const matchSector = appState.sectorFilter === 'ALL' || eq.sector === appState.sectorFilter;
                const matchQuery = !query || eq.ticker.toLowerCase().includes(query) || eq.name.toLowerCase().includes(query);
                return matchSector && matchQuery;
            });

            if (filtered.length === 0) {
                grid.innerHTML = `<div class="col-span-full text-center py-10 text-sm text-slate-400">No equities match your current filter.</div>`;
                return;
            }

            grid.innerHTML = filtered.map(eq => {
                const delta = eq.price - eq.prevClose;
                const deltaPct = (delta / eq.prevClose) * 100;
                const isUp = delta >= 0;
                const isSelected = eq.ticker === appState.selectedTicker;

                return `
                    <div id="galleryCard_${eq.ticker}" class="group rounded-2xl border ${isSelected ? 'border-indigo-600 ring-2 ring-indigo-600/15' : 'border-slate-200 hover:border-slate-300'} bg-white overflow-hidden shadow-2xs hover:shadow-md transition-all flex flex-col">
                        <!-- Photographic Sector Card Top -->
                        <div class="relative h-24 w-full bg-slate-800 overflow-hidden">
                            <img src="${eq.banner}"
                                 onerror="this.onerror=null;this.src='https://placehold.co/600x200/334155/ffffff?text=${eq.ticker}';"
                                 alt="${eq.sectorLabel}" class="w-full h-full object-cover opacity-75 group-hover:scale-105 transition-transform duration-500">
                            <div class="absolute inset-0 bg-gradient-to-t from-slate-950/80 via-slate-950/20 to-transparent"></div>
                            <span class="absolute top-2.5 right-2.5 px-2 py-0.5 rounded-md bg-white/90 text-slate-800 text-[10px] font-bold">
                                ${eq.sector}
                            </span>
                        </div>

                        <!-- Card Content -->
                        <div class="p-4 pt-0 flex-1 flex flex-col justify-between relative">
                            <div>
                                <!-- Brand Emblem + Price Row -->
                                <div class="flex items-end justify-between -mt-6 mb-2.5 relative z-10">
                                    <div class="w-12 h-12 rounded-xl bg-white p-1.5 border border-slate-200 shadow-sm shrink-0">
                                        ${eq.logo}
                                    </div>
                                    <span id="cardBadge_${eq.ticker}" class="px-2 py-1 rounded-lg font-mono text-xs font-bold ${isUp ? 'bg-emerald-50 text-emerald-700 border border-emerald-200' : 'bg-rose-50 text-rose-700 border border-rose-200'}">
                                        ${isUp ? '+' : ''}${deltaPct.toFixed(2)}%
                                    </span>
                                </div>

                                <div class="flex items-baseline justify-between gap-2">
                                    <div>
                                        <div class="font-mono text-sm font-extrabold text-slate-900">${eq.ticker}</div>
                                        <div class="text-xs text-slate-500 truncate max-w-[140px]">${eq.name}</div>
                                    </div>
                                    <div id="cardPrice_${eq.ticker}" class="font-mono text-base font-extrabold text-slate-900">
                                        ${formatUSD(eq.price)}
                                    </div>
                                </div>
                            </div>

                            <!-- Quick Inspect & Trade Action Buttons -->
                            <div class="grid grid-cols-2 gap-2 mt-4 pt-3 border-t border-slate-100">
                                <button onclick="selectEquity('${eq.ticker}'); window.scrollTo({top: 0, behavior: 'smooth'});"
                                    class="py-1.5 px-2.5 rounded-xl bg-slate-100 hover:bg-slate-200 text-slate-800 text-xs font-bold transition flex items-center justify-center gap-1.5">
                                    <i class="fa-solid fa-chart-line text-indigo-600"></i> Inspect
                                </button>
                                <button onclick="quickTrade('${eq.ticker}')"
                                    class="py-1.5 px-2.5 rounded-xl bg-indigo-600 hover:bg-indigo-700 text-white text-xs font-bold transition flex items-center justify-center gap-1.5">
                                    <i class="fa-solid fa-bolt"></i> Trade
                                </button>
                            </div>
                        </div>
                    </div>
                `;
            }).join('');
        }

        function quickTrade(ticker) {
            selectEquity(ticker);
            setTradeSide('BUY');
            window.scrollTo({ top: 0, behavior: 'smooth' });
            document.getElementById('orderQtyInput').focus();
        }

        /**
         * ============================================================================
         * 6. ORDER EXECUTION (MARKET & LIMIT) + HOLDINGS & HISTORY
         * ============================================================================
         */
        function setTradeSide(side) {
            appState.tradeSide = side;
            const buyBtn = document.getElementById('sideBuyBtn');
            const sellBtn = document.getElementById('sideSellBtn');
            const placeBtn = document.getElementById('placeOrderButton');

            if (side === 'BUY') {
                buyBtn.className = 'py-2 rounded-lg text-xs font-bold uppercase tracking-wider bg-emerald-600 text-white shadow-xs transition';
                sellBtn.className = 'py-2 rounded-lg text-xs font-bold uppercase tracking-wider text-slate-600 hover:text-slate-900 transition';
                placeBtn.className = 'w-full py-3 rounded-xl font-bold text-sm text-white bg-emerald-600 hover:bg-emerald-700 active:scale-[0.99] transition shadow-md shadow-emerald-600/20';
            } else {
                sellBtn.className = 'py-2 rounded-lg text-xs font-bold uppercase tracking-wider bg-rose-600 text-white shadow-xs transition';
                buyBtn.className = 'py-2 rounded-lg text-xs font-bold uppercase tracking-wider text-slate-600 hover:text-slate-900 transition';
                placeBtn.className = 'w-full py-3 rounded-xl font-bold text-sm text-white bg-rose-600 hover:bg-rose-700 active:scale-[0.99] transition shadow-md shadow-rose-600/20';
            }
            updateOrderTicketCalculations();
        }

        function handleOrderTypeChange() {
            const type = document.getElementById('orderTypeSelect').value;
            appState.orderType = type;
            const limitDiv = document.getElementById('limitPriceField');
            const eq = EQUITIES.find(e => e.ticker === appState.selectedTicker);

            if (type === 'LIMIT') {
                limitDiv.classList.remove('hidden');
                document.getElementById('limitPriceInput').value = eq.price.toFixed(2);
            } else {
                limitDiv.classList.add('hidden');
            }
            updateOrderTicketCalculations();
        }

        function fillMaxQty() {
            const eq = EQUITIES.find(e => e.ticker === appState.selectedTicker);
            const execPrice = appState.orderType === 'LIMIT'
                ? (parseFloat(document.getElementById('limitPriceInput').value) || eq.price)
                : eq.price;

            if (appState.tradeSide === 'BUY') {
                const maxShares = Math.floor(appState.cash / execPrice);
                document.getElementById('orderQtyInput').value = Math.max(1, maxShares);
            } else {
                const owned = appState.holdings[eq.ticker]?.shares || 0;
                document.getElementById('orderQtyInput').value = Math.max(1, owned);
            }
            updateOrderTicketCalculations();
        }

        function updateOrderTicketCalculations() {
            const eq = EQUITIES.find(e => e.ticker === appState.selectedTicker);
            if (!eq) return;

            const qty = Math.max(0, parseInt(document.getElementById('orderQtyInput').value, 10) || 0);
            const execPrice = appState.orderType === 'LIMIT'
                ? (parseFloat(document.getElementById('limitPriceInput').value) || eq.price)
                : eq.price;

            const total = qty * execPrice;
            const owned = appState.holdings[eq.ticker]?.shares || 0;
            const remainingCash = appState.tradeSide === 'BUY' ? (appState.cash - total) : (appState.cash + total);

            document.getElementById('orderTickerLabel').textContent = eq.ticker;
            document.getElementById('ticketExecPrice').textContent = formatUSD(execPrice);
            document.getElementById('ticketOwnedQty').textContent = `${owned} Shares`;
            document.getElementById('ticketTotalCost').textContent = formatUSD(total);

            const remEl = document.getElementById('ticketRemainingCash');
            remEl.textContent = formatUSD(remainingCash);
            remEl.className = `font-mono font-semibold ${remainingCash < 0 ? 'text-rose-600' : 'text-indigo-600'}`;

            const sideWord = appState.tradeSide === 'BUY' ? 'Buy' : 'Sell';
            document.getElementById('placeOrderButton').textContent = `Place ${sideWord} Order • ${qty} ${eq.ticker}`;
        }

        function submitTradeOrder(e) {
            e.preventDefault();
            const eq = EQUITIES.find(e => e.ticker === appState.selectedTicker);
            const qty = parseInt(document.getElementById('orderQtyInput').value, 10);
            const execPrice = appState.orderType === 'LIMIT'
                ? parseFloat(document.getElementById('limitPriceInput').value)
                : eq.price;

            if (!qty || qty <= 0 || !execPrice || execPrice <= 0) {
                showNotification('Invalid Order Parameters', 'Please enter a valid share quantity and price.', false);
                return;
            }

            const total = qty * execPrice;

            if (appState.tradeSide === 'BUY') {
                if (total > appState.cash) {
                    showNotification('Insufficient Buying Power', `Order requires ${formatUSD(total)}, available cash is ${formatUSD(appState.cash)}.`, false);
                    return;
                }
                const pos = appState.holdings[eq.ticker] || { shares: 0, avgPrice: 0 };
                const updatedShares = pos.shares + qty;
                const updatedAvg = ((pos.shares * pos.avgPrice) + total) / updatedShares;

                appState.holdings[eq.ticker] = { shares: updatedShares, avgPrice: updatedAvg };
                appState.cash -= total;
                showNotification('Buy Order Filled', `Bought ${qty} ${eq.ticker} @ ${formatUSD(execPrice)} (${appState.orderType})`, true);
            } else {
                const pos = appState.holdings[eq.ticker];
                if (!pos || pos.shares < qty) {
                    showNotification('Insufficient Shares', `You hold ${pos?.shares || 0} shares of ${eq.ticker}.`, false);
                    return;
                }
                pos.shares -= qty;
                appState.cash += total;
                if (pos.shares === 0) delete appState.holdings[eq.ticker];
                showNotification('Sell Order Filled', `Sold ${qty} ${eq.ticker} @ ${formatUSD(execPrice)} (${appState.orderType})`, true);
            }

            // Record in Order History
            const nowStr = new Date().toLocaleTimeString('en-US', { hour12: false });
            appState.orderHistory.unshift({
                id: 'ORD-' + Math.floor(1000 + Math.random() * 9000),
                time: nowStr,
                side: appState.tradeSide,
                type: appState.orderType,
                ticker: eq.ticker,
                qty: qty,
                price: execPrice,
                status: 'FILLED'
            });

            updateOrderTicketCalculations();
            renderPortfolioPanel();
        }

        function switchPortfolioTab(tab) {
            appState.portfolioTab = tab;
            const hBtn = document.getElementById('tabHoldings');
            const oBtn = document.getElementById('tabHistory');
            if (tab === 'holdings') {
                hBtn.className = 'px-3 py-1.5 rounded-lg text-xs font-bold bg-indigo-600 text-white transition';
                oBtn.className = 'px-3 py-1.5 rounded-lg text-xs font-semibold text-slate-600 hover:bg-slate-100 transition';
            } else {
                oBtn.className = 'px-3 py-1.5 rounded-lg text-xs font-bold bg-indigo-600 text-white transition';
                hBtn.className = 'px-3 py-1.5 rounded-lg text-xs font-semibold text-slate-600 hover:bg-slate-100 transition';
            }
            renderPortfolioPanel();
        }

        function renderPortfolioPanel() {
            const entries = Object.entries(appState.holdings).filter(([_, p]) => p.shares > 0);
            let totalEquity = 0;
            let totalCostBasis = 0;

            entries.forEach(([ticker, pos]) => {
                const eq = EQUITIES.find(e => e.ticker === ticker);
                totalEquity += pos.shares * eq.price;
                totalCostBasis += pos.shares * pos.avgPrice;
            });

            const netWorth = appState.cash + totalEquity;
            const unrealizedPnl = totalEquity - totalCostBasis;
            const isPnlUp = unrealizedPnl >= 0;

            document.getElementById('topNetValue').textContent = formatUSD(netWorth);
            document.getElementById('topCashPower').textContent = formatUSD(appState.cash);
            document.getElementById('holdingsCountBadge').textContent = entries.length;
            document.getElementById('historyCountBadge').textContent = appState.orderHistory.length;

            const pnlPill = document.getElementById('unrealizedPnlPill');
            pnlPill.className = `font-mono text-xs font-bold px-2 py-1 rounded-lg border ${
                isPnlUp ? 'text-emerald-700 bg-emerald-50 border-emerald-200' : 'text-rose-700 bg-rose-50 border-rose-200'
            }`;
            pnlPill.textContent = `${isPnlUp ? '+' : ''}${formatUSD(unrealizedPnl)}`;

            const body = document.getElementById('portfolioTabBody');

            if (appState.portfolioTab === 'holdings') {
                if (entries.length === 0) {
                    body.innerHTML = `<div class="text-center py-8 text-xs text-slate-400">No open equity positions. Execute a Buy order above.</div>`;
                    return;
                }
                body.innerHTML = entries.map(([ticker, pos]) => {
                    const eq = EQUITIES.find(e => e.ticker === ticker);
                    const val = pos.shares * eq.price;
                    const pnl = val - (pos.shares * pos.avgPrice);
                    const pct = (pnl / (pos.shares * pos.avgPrice)) * 100;
                    const up = pnl >= 0;
                    return `
                        <div onclick="selectEquity('${ticker}')" class="cursor-pointer p-3 rounded-xl bg-slate-50 hover:bg-slate-100 border border-slate-200 flex items-center justify-between transition">
                            <div class="flex items-center gap-2.5">
                                <div class="w-8 h-8 rounded-lg bg-white p-1 border border-slate-200 shrink-0">${eq.logo}</div>
                                <div>
                                    <div class="font-mono text-xs font-extrabold text-slate-900">${ticker}</div>
                                    <div class="font-mono text-[11px] text-slate-500">${pos.shares} sh @ ${formatUSD(pos.avgPrice)}</div>
                                </div>
                            </div>
                            <div class="text-right">
                                <div class="font-mono text-xs font-extrabold text-slate-900">${formatUSD(val)}</div>
                                <div class="font-mono text-[11px] font-bold ${up ? 'text-emerald-600' : 'text-rose-600'}">
                                    ${up ? '+' : ''}${formatUSD(pnl)} (${up ? '+' : ''}${pct.toFixed(1)}%)
                                </div>
                            </div>
                        </div>
                    `;
                }).join('');
            } else {
                body.innerHTML = appState.orderHistory.map(ord => {
                    const isBuy = ord.side === 'BUY';
                    return `
                        <div class="p-2.5 rounded-xl bg-slate-50 border border-slate-200 flex items-center justify-between text-xs">
                            <div>
                                <div class="flex items-center gap-1.5">
                                    <span class="px-1.5 py-0.5 rounded font-mono text-[10px] font-bold ${isBuy ? 'bg-emerald-100 text-emerald-800' : 'bg-rose-100 text-rose-800'}">${ord.side}</span>
                                    <span class="font-mono font-extrabold text-slate-900">${ord.qty} ${ord.ticker}</span>
                                    <span class="text-[10px] text-slate-400 font-mono">(${ord.type})</span>
                                </div>
                                <div class="text-[10px] text-slate-400 font-mono mt-0.5">${ord.id} • ${ord.time}</div>
                            </div>
                            <div class="text-right font-mono">
                                <div class="font-bold text-slate-900">@ ${formatUSD(ord.price)}</div>
                                <div class="text-[10px] font-bold text-emerald-600">${ord.status}</div>
                            </div>
                        </div>
                    `;
                }).join('');
            }
        }

        /**
         * ============================================================================
         * 7. RENDER NEWS WIRE & LIVE SIMULATION TICK ENGINE
         * ============================================================================
         */
        function renderNewsWire() {
            const container = document.getElementById('marketNewsGrid');
            container.innerHTML = NEWS_ARTICLES.map(art => {
                const badgeStyle = art.sentiment === 'Bullish'
                    ? 'bg-emerald-50 text-emerald-700 border-emerald-200'
                    : 'bg-amber-50 text-amber-700 border-amber-200';
                return `
                    <article class="group rounded-2xl border border-slate-200 bg-slate-50/60 hover:bg-white overflow-hidden flex flex-col transition shadow-2xs">
                        <div class="relative h-36 w-full bg-slate-200 overflow-hidden">
                            <img src="${art.img}"
                                 onerror="this.onerror=null;this.src='https://placehold.co/600x300/e2e8f0/475569?text=Market+Wire';"
                                 alt="News Thumbnail" class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500">
                            <span class="absolute top-2.5 left-2.5 px-2.5 py-0.5 rounded-md bg-slate-900/85 text-white font-mono text-[10px] font-bold">
                                ${art.ticker}
                            </span>
                            <span class="absolute top-2.5 right-2.5 px-2 py-0.5 rounded-md border text-[10px] font-bold ${badgeStyle}">
                                ${art.sentiment}
                            </span>
                        </div>
                        <div class="p-4 flex-1 flex flex-col justify-between">
                            <h4 class="text-sm font-bold text-slate-900 group-hover:text-indigo-600 transition leading-snug">
                                ${art.title}
                            </h4>
                            <div class="flex items-center justify-between text-[11px] text-slate-500 mt-3 pt-2.5 border-t border-slate-200/80">
                                <span class="font-semibold text-slate-700">${art.source}</span>
                                <span><i class="fa-regular fa-clock mr-1"></i>${art.time}</span>
                            </div>
                        </div>
                    </article>
                `;
            }).join('');
        }

        function setSimSpeed(speed) {
            appState.simSpeed = speed;
            [0, 1, 3].forEach(s => {
                const btn = document.getElementById(`speedBtn${s}`);
                if (s === speed) {
                    btn.className = 'speed-btn px-2.5 py-1 rounded-lg text-xs font-bold bg-indigo-600 text-white shadow-xs transition';
                } else {
                    btn.className = 'speed-btn px-2.5 py-1 rounded-lg text-xs font-semibold text-slate-600 hover:text-slate-900 transition';
                }
            });

            if (simTimer) clearInterval(simTimer);
            if (speed > 0) {
                const intervalMs = speed === 3 ? 850 : 2200;
                simTimer = setInterval(runMarketTick, intervalMs);
            }
        }

        function runMarketTick() {
            if (appState.simSpeed === 0) return;

            // Update Equities
            EQUITIES.forEach(eq => {
                const oldPrice = eq.price;
                const drift = (Math.random() - 0.492) * 0.0048;
                eq.price = Math.max(5, Number((eq.price * (1 + drift)).toFixed(2)));

                // Update latest candle in OHLC series
                const series = getOhlcSeries(eq);
                const lastCandle = series[series.length - 1];
                lastCandle.close = eq.price;
                if (eq.price > lastCandle.high) lastCandle.high = eq.price;
                if (eq.price < lastCandle.low) lastCandle.low = eq.price;

                // Update Gallery Card Price & Flash
                const priceEl = document.getElementById(`cardPrice_${eq.ticker}`);
                const badgeEl = document.getElementById(`cardBadge_${eq.ticker}`);
                if (priceEl && badgeEl) {
                    const delta = eq.price - eq.prevClose;
                    const pct = (delta / eq.prevClose) * 100;
                    const up = delta >= 0;

                    priceEl.textContent = formatUSD(eq.price);
                    priceEl.classList.remove('price-flash-up', 'price-flash-down');
                    void priceEl.offsetWidth; // trigger reflow
                    priceEl.classList.add(eq.price >= oldPrice ? 'price-flash-up' : 'price-flash-down');

                    badgeEl.className = `px-2 py-1 rounded-lg font-mono text-xs font-bold ${up ? 'bg-emerald-50 text-emerald-700 border border-emerald-200' : 'bg-rose-50 text-rose-700 border border-rose-200'}`;
                    badgeEl.textContent = `${up ? '+' : ''}${pct.toFixed(2)}%`;
                }
            });

            // Slightly tick Market Indices
            MARKET_INDICES.forEach(idx => {
                const move = (Math.random() - 0.49) * 0.0015;
                idx.value = Number((idx.value * (1 + move)).toFixed(2));
                idx.points.push(idx.value);
                if (idx.points.length > 10) idx.points.shift();
                const valEl = document.getElementById(`idxVal_${idx.id}`);
                if (valEl) valEl.textContent = idx.value.toLocaleString('en-US', { minimumFractionDigits: 2, maximumFractionDigits: 2 });
                drawMiniIndexSparkline(idx);
            });

            const activeEq = EQUITIES.find(e => e.ticker === appState.selectedTicker);
            if (activeEq) {
                updateHeroQuoteDisplay(activeEq);
                drawStudioChart();
            }

            updateOrderTicketCalculations();
            renderPortfolioPanel();
        }

        /**
         * ============================================================================
         * 8. INITIALIZATION & CANVAS HOVER LISTENERS
         * ============================================================================
         */
        document.addEventListener('DOMContentLoaded', () => {
            renderIndicesStrip();
            renderStockGallery();
            renderNewsWire();
            selectEquity('NVDA');
            renderPortfolioPanel();

            // Sector Filter Buttons
            document.querySelectorAll('.sector-pill').forEach(btn => {
                btn.addEventListener('click', () => {
                    document.querySelectorAll('.sector-pill').forEach(b => {
                        b.className = 'sector-pill px-3.5 py-1.5 rounded-xl text-xs font-semibold bg-slate-100 text-slate-700 hover:bg-slate-200 transition';
                    });
                    btn.className = 'sector-pill px-3.5 py-1.5 rounded-xl text-xs font-bold bg-indigo-600 text-white shadow-2xs transition';
                    appState.sectorFilter = btn.dataset.sector;
                    renderStockGallery();
                });
            });

            // Global Search Input
            document.getElementById('globalSearchInput').addEventListener('input', (e) => {
                appState.searchQuery = e.target.value;
                renderStockGallery();
            });

            // Order Quantity & Limit Price Live Listeners
            document.getElementById('orderQtyInput').addEventListener('input', updateOrderTicketCalculations);
            document.getElementById('limitPriceInput').addEventListener('input', updateOrderTicketCalculations);

            // Canvas Interactive Crosshair Mouse & Touch Events
            const canvas = document.getElementById('studioChartCanvas');
            const updateHoverFromClientX = (clientX) => {
                const rect = canvas.getBoundingClientRect();
                const relX = clientX - rect.left - 14;
                const chartW = rect.width - 14 - 64;
                const eq = EQUITIES.find(e => e.ticker === appState.selectedTicker);
                const candles = getOhlcSeries(eq);
                const idx = Math.floor((relX / chartW) * candles.length);
                hoverCandleIndex = Math.max(0, Math.min(candles.length - 1, idx));
                drawStudioChart();
            };

            canvas.addEventListener('mousemove', (e) => updateHoverFromClientX(e.clientX));
            canvas.addEventListener('mouseleave', () => {
                hoverCandleIndex = -1;
                drawStudioChart();
            });
            canvas.addEventListener('touchmove', (e) => {
                if (e.touches.length > 0) {
                    updateHoverFromClientX(e.touches[0].clientX);
                }
            }, { passive: true });

            window.addEventListener('resize', drawStudioChart);

            // Start 1x Live Simulation
            setSimSpeed(1);
        });
    </script>
</body>
</html>
