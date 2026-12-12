import React, { useState, useEffect, useMemo } from 'react';
import {
  Search,
  MapPin,
  ShoppingCart,
  User,
  ChevronDown,
  Star,
  Clock,
  Heart,
  Flame,
  ArrowRight,
  ChevronLeft,
  ChevronRight,
  Plus,
  Minus,
  Trash2,
  X,
  CheckCircle2,
  Zap,
  Sparkles,
  Smartphone,
  Utensils,
  Award,
  ShieldCheck,
  Package,
  Menu,
  Tag,
  Send
} from 'lucide-react';

// --- RICH FOOD & RESTAURANT CATALOG DATA ---
const CATEGORIES = [
  {
    id: 'All',
    name: 'All Menu',
    image: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=300&q=80',
    count: 12
  },
  {
    id: 'Fast Food',
    name: 'Fast Food',
    image: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=300&q=80',
    count: 4
  },
  {
    id: 'Local Dishes',
    name: 'Local Dishes',
    image: 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?auto=format&fit=crop&w=300&q=80',
    count: 3
  },
  {
    id: 'Healthy',
    name: 'Healthy',
    image: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=300&q=80',
    count: 2
  },
  {
    id: 'Pizza',
    name: 'Pizza',
    image: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=300&q=80',
    count: 2
  },
  {
    id: 'Desserts',
    name: 'Desserts',
    image: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=300&q=80',
    count: 1
  }
];

const FOOD_ITEMS = [
  {
    id: 1,
    name: 'Double Smash Cheese Burger Meal',
    restaurant: 'Burger Hub',
    category: 'Fast Food',
    rating: 4.8,
    reviews: 1420,
    deliveryMins: 15,
    price: 12.99,
    originalPrice: 15.99,
    primeFast: true,
    bestseller: true,
    image: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=700&q=80',
    description: 'Juicy double-seared beef patty, melted aged cheddar, crisp lettuce, tomatoes, house secret sauce & golden fries.'
  },
  {
    id: 2,
    name: 'Mama Put Special Jollof & Grilled Chicken',
    restaurant: 'Mama Put Kitchen',
    category: 'Local Dishes',
    rating: 4.9,
    reviews: 2180,
    deliveryMins: 25,
    price: 14.50,
    originalPrice: 17.00,
    primeFast: true,
    bestseller: true,
    image: 'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?auto=format&fit=crop&w=700&q=80',
    description: 'Smoky party-style spiced rice served with flame-grilled peppered chicken, sweet fried plantains & coleslaw.'
  },
  {
    id: 3,
    name: 'Artisan Pepperoni & Basil Woodfired Pizza',
    restaurant: 'Pizza Palace',
    category: 'Pizza',
    rating: 4.7,
    reviews: 985,
    deliveryMins: 20,
    price: 16.99,
    originalPrice: 20.99,
    primeFast: true,
    bestseller: false,
    image: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?auto=format&fit=crop&w=700&q=80',
    description: 'Hand-stretched sourdough crust topped with San Marzano tomato sauce, fresh mozzarella, crispy pepperoni & basil.'
  },
  {
    id: 4,
    name: 'Mediterranean Avocado & Quinoa Power Bowl',
    restaurant: 'Green & Grain Co.',
    category: 'Healthy',
    rating: 4.8,
    reviews: 760,
    deliveryMins: 18,
    price: 13.49,
    originalPrice: 15.49,
    primeFast: true,
    bestseller: false,
    image: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=700&q=80',
    description: 'Organic tri-color quinoa, Hass avocado, roasted chickpeas, cherry tomatoes, feta & lemon-herb tahini dressing.'
  },
  {
    id: 5,
    name: 'Belgian Dark Chocolate Lava Velvet Cake',
    restaurant: 'Velvet Crumb Bakery',
    category: 'Desserts',
    rating: 4.9,
    reviews: 1120,
    deliveryMins: 22,
    price: 8.99,
    originalPrice: 10.99,
    primeFast: true,
    bestseller: true,
    image: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?auto=format&fit=crop&w=700&q=80',
    description: 'Rich dark chocolate sponge layered with silky ganache, whipped vanilla bean cream & fresh Maraschino cherries.'
  },
  {
    id: 6,
    name: 'Crispy Nashville Hot Chicken Sandwich',
    restaurant: 'Burger Hub',
    category: 'Fast Food',
    rating: 4.6,
    reviews: 840,
    deliveryMins: 16,
    price: 11.49,
    originalPrice: 13.99,
    primeFast: true,
    bestseller: false,
    image: 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?auto=format&fit=crop&w=700&q=80',
    description: 'Buttermilk-brined crispy chicken thigh glazed in cayenne honey butter, dill pickles & brioche bun.'
  },
  {
    id: 7,
    name: 'Hyderabadi Royal Dum Biryani Feast',
    restaurant: 'Spice Route Kitchen',
    category: 'Local Dishes',
    rating: 4.9,
    reviews: 3100,
    deliveryMins: 28,
    price: 15.99,
    originalPrice: 18.99,
    primeFast: true,
    bestseller: true,
    image: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?auto=format&fit=crop&w=700&q=80',
    description: 'Aromatic long-grain basmati rice slow-cooked with saffron, caramelized onions, tender spiced chicken & cooling raita.'
  },
  {
    id: 8,
    name: 'Truffle Mushroom & Four Cheese Pizza',
    restaurant: 'Pizza Palace',
    category: 'Pizza',
    rating: 4.7,
    reviews: 630,
    deliveryMins: 24,
    price: 18.49,
    originalPrice: 21.99,
    primeFast: false,
    bestseller: false,
    image: 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?auto=format&fit=crop&w=700&q=80',
    description: 'Roasted cremini & portobello mushrooms, white truffle oil, mozzarella, parmesan, gorgonzola & fresh thyme.'
  },
  {
    id: 9,
    name: 'Grilled Salmon & Citrus Kale Super Salad',
    restaurant: 'Green & Grain Co.',
    category: 'Healthy',
    rating: 4.8,
    reviews: 510,
    deliveryMins: 20,
    price: 16.49,
    originalPrice: 19.00,
    primeFast: true,
    bestseller: false,
    image: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=700&q=80',
    description: 'Wild-caught seared Atlantic salmon over massaged baby kale, toasted almonds, oranges & honey-mustard vinaigrette.'
  },
  {
    id: 10,
    name: 'Loaded Peri-Peri Fries & Wings Combo',
    restaurant: 'Burger Hub',
    category: 'Fast Food',
    rating: 4.5,
    reviews: 920,
    deliveryMins: 19,
    price: 13.99,
    originalPrice: 16.49,
    primeFast: true,
    bestseller: false,
    image: 'https://images.unsplash.com/photo-1527477396000-e27163b481c2?auto=format&fit=crop&w=700&q=80',
    description: '8 crispy flame-kissed peri-peri wings paired with cheese-drenched seasoned fries and garlic aioli dip.'
  },
  {
    id: 11,
    name: 'Coastal Coconut Curry & Garlic Naan',
    restaurant: 'Mama Put Kitchen',
    category: 'Local Dishes',
    rating: 4.7,
    reviews: 745,
    deliveryMins: 27,
    price: 14.99,
    originalPrice: 17.50,
    primeFast: false,
    bestseller: false,
    image: 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?auto=format&fit=crop&w=700&q=80',
    description: 'Velvety roasted coconut & tomato masala simmered with aromatic spices, served with warm buttered garlic naan.'
  },
  {
    id: 12,
    name: 'Truffle Bacon & Caramelized Onion Burger',
    restaurant: 'Burger Hub',
    category: 'Fast Food',
    rating: 4.8,
    reviews: 1290,
    deliveryMins: 17,
    price: 14.29,
    originalPrice: 16.99,
    primeFast: true,
    bestseller: true,
    image: 'https://images.unsplash.com/photo-1553979459-d2229ba7433b?auto=format&fit=crop&w=700&q=80',
    description: 'Prime beef patty, crispy smoked strips, Swiss cheese, sweet balsamic onions & black truffle aioli.'
  }
];

const TESTIMONIALS = [
  {
    id: 1,
    name: 'Sarah O.',
    role: 'Verified Foodie',
    avatar: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=150&q=80',
    quote: 'AshokB18_api makes it so easy to get my favorite meals delivered fast and fresh! The live tracking is super accurate.'
  },
  {
    id: 2,
    name: 'James K.',
    role: 'Prime Member',
    avatar: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=150&q=80',
    quote: 'Great variety of restaurants and the delivery is always on time. Combines the best deals with super fast checkout.'
  },
  {
    id: 3,
    name: 'Bolanle T.',
    role: 'Regular Customer',
    avatar: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?auto=format&fit=crop&w=150&q=80',
    quote: 'The best food delivery experience I’ve had so far. The 20% first order promo saved me so much. Highly recommended!'
  }
];

const SAVED_LOCATIONS = [
  'HITEC City, Hyderabad 500081',
  'Banjara Hills, Road No. 12',
  'Gachibowli Financial District',
  'Jubilee Hills, Checkpost'
];

export default function App() {
  // Set page title to AshokB18_api
  useEffect(() => {
    document.title = 'AshokB18_api - Delicious Food, Delivered Fast';
  }, []);

  // Navigation & Search States
  const [selectedCategory, setSelectedCategory] = useState('All');
  const [searchCategory, setSearchCategory] = useState('All');
  const [searchQuery, setSearchQuery] = useState('');
  const [sortBy, setSortBy] = useState('featured');
  const [onlyUnder30, setOnlyUnder30] = useState(false);

  // Location States
  const [deliveryLocation, setDeliveryLocation] = useState('HITEC City, Hyderabad 500081');
  const [heroLocationInput, setHeroLocationInput] = useState('');
  const [showLocationModal, setShowLocationModal] = useState(false);
  const [customLocationInput, setCustomLocationInput] = useState('');

  // Cart & Promo States
  const [cart, setCart] = useState([
    { ...FOOD_ITEMS[0], quantity: 1 },
    { ...FOOD_ITEMS[1], quantity: 1 }
  ]);
  const [isCartOpen, setIsCartOpen] = useState(false);
  const [promoCode, setPromoCode] = useState('');
  const [discountApplied, setDiscountApplied] = useState(false);
  const [orderPlacedSuccess, setOrderPlacedSuccess] = useState(false);

  // Wishlist & Modals
  const [wishlist, setWishlist] = useState([1, 2]);
  const [showOrdersModal, setShowOrdersModal] = useState(false);
  const [showSignInModal, setShowSignInModal] = useState(false);
  const [userName, setUserName] = useState('Guest');
  const [signInNameInput, setSignInNameInput] = useState('');
  const [toastMessage, setToastMessage] = useState(null);
  const [newsletterEmail, setNewsletterEmail] = useState('');

  // Recent Orders Mock History
  const [pastOrders, setPastOrders] = useState([
    {
      id: 'ORD-89421',
      date: 'Dec 10, 2026',
      items: 'Double Smash Cheese Burger Meal, Belgian Dark Chocolate Lava Velvet Cake',
      total: 21.98,
      status: 'Delivered'
    },
    {
      id: 'ORD-88104',
      date: 'Dec 04, 2026',
      items: 'Hyderabadi Royal Dum Biryani Feast',
      total: 15.99,
      status: 'Delivered'
    }
  ]);

  const triggerToast = (msg) => {
    setToastMessage(msg);
    setTimeout(() => {
      setToastMessage((prev) => (prev === msg ? null : prev));
    }, 3200);
  };

  // Filtered & Sorted Products
  const filteredItems = useMemo(() => {
    return FOOD_ITEMS.filter((item) => {
      const activeCat = selectedCategory !== 'All' ? selectedCategory : searchCategory;
      const matchesCategory = activeCat === 'All' || item.category === activeCat;
      const matchesSearch =
        item.name.toLowerCase().includes(searchQuery.toLowerCase()) ||
        item.restaurant.toLowerCase().includes(searchQuery.toLowerCase()) ||
        item.description.toLowerCase().includes(searchQuery.toLowerCase());
      const matchesTime = !onlyUnder30 || item.deliveryMins <= 22;
      return matchesCategory && matchesSearch && matchesTime;
    }).sort((a, b) => {
      if (sortBy === 'rating') return b.rating - a.rating;
      if (sortBy === 'time') return a.deliveryMins - b.deliveryMins;
      if (sortBy === 'price-low') return a.price - b.price;
      if (sortBy === 'price-high') return b.price - a.price;
      return (b.bestseller ? 1 : 0) - (a.bestseller ? 1 : 0);
    });
  }, [selectedCategory, searchCategory, searchQuery, sortBy, onlyUnder30]);

  // Cart Calculations
  const totalCartItems = cart.reduce((acc, item) => acc + item.quantity, 0);
  const subtotal = cart.reduce((acc, item) => acc + item.price * item.quantity, 0);
  const discountAmount = discountApplied ? subtotal * 0.2 : 0;
  const deliveryFee = subtotal > 25 || subtotal === 0 ? 0 : 1.99;
  const grandTotal = Math.max(0, subtotal - discountAmount + deliveryFee);

  // Cart Handlers
  const addToCart = (item) => {
    setCart((prev) => {
      const existing = prev.find((i) => i.id === item.id);
      if (existing) {
        return prev.map((i) => (i.id === item.id ? { ...i, quantity: i.quantity + 1 } : i));
      }
      return [...prev, { ...item, quantity: 1 }];
    });
    triggerToast(`Added "${item.name}" to your AshokB18_api cart!`);
  };

  const updateQuantity = (id, delta) => {
    setCart((prev) =>
      prev
        .map((item) => (item.id === id ? { ...item, quantity: item.quantity + delta } : item))
        .filter((item) => item.quantity > 0)
    );
  };

  const removeFromCart = (id) => {
    setCart((prev) => prev.filter((item) => item.id !== id));
  };

  const handleApplyPromo = (codeToApply = promoCode) => {
    if (codeToApply.trim().toUpperCase() === 'FIRST20') {
      setPromoCode('FIRST20');
      setDiscountApplied(true);
      triggerToast('Promo code FIRST20 applied! 20% off unlocked.');
    } else {
      triggerToast('Try code FIRST20 for 20% off your first order!');
    }
  };

  const handleClaimBannerOffer = () => {
    setPromoCode('FIRST20');
    setDiscountApplied(true);
    setIsCartOpen(true);
    triggerToast('20% OFF (FIRST20) automatically applied to your cart!');
  };

  const handleCheckout = () => {
    if (cart.length === 0) return;
    const newOrder = {
      id: `ORD-${Math.floor(10000 + Math.random() * 90000)}`,
      date: 'Today, Just Now',
      items: cart.map((i) => `${i.name} (x${i.quantity})`).join(', '),
      total: Number(grandTotal.toFixed(2)),
      status: 'Preparing • Arriving in 25 mins'
    };
    setPastOrders([newOrder, ...pastOrders]);
    setOrderPlacedSuccess(true);
    setCart([]);
    setDiscountApplied(false);
    setPromoCode('');
    setTimeout(() => {
      setOrderPlacedSuccess(false);
      setIsCartOpen(false);
    }, 3000);
  };

  const toggleWishlist = (id) => {
    setWishlist((prev) =>
      prev.includes(id) ? prev.filter((item) => item !== id) : [...prev, id]
    );
  };

  const scrollToSection = (id) => {
    const el = document.getElementById(id);
    if (el) {
      el.scrollIntoView({ behavior: 'smooth' });
    }
  };

  return (
    <div className="min-h-screen bg-[#FAF8F5] text-slate-900 font-sans selection:bg-orange-500 selection:text-white">
      {/* FLOATING TOAST NOTIFICATION */}
      {toastMessage && (
        <div className="fixed bottom-5 right-5 z-50 flex items-center gap-3 bg-slate-900 text-white px-4 py-3 rounded-xl shadow-2xl border border-orange-500/40 animate-bounce">
          <CheckCircle2 className="w-5 h-5 text-orange-400 shrink-0" />
          <span className="text-sm font-medium">{toastMessage}</span>
        </div>
      )}

      {/* =====================================================================
          1. AMAZON-STYLE TOP NAVIGATION HEADER (BRANDED: AshokB18_api)
      ====================================================================== */}
      <header className="sticky top-0 z-40 shadow-md">
        {/* Primary Dark Amazon-Inspired Top Bar */}
        <div className="bg-[#131921] text-white px-3 sm:px-6 py-2.5">
          <div className="max-w-[1440px] mx-auto flex flex-wrap lg:flex-nowrap items-center justify-between gap-3">
            {/* Brand Logo: AshokB18_api */}
            <div className="flex items-center gap-3">
              <a
                href="#top"
                onClick={(e) => {
                  e.preventDefault();
                  setSelectedCategory('All');
                  setSearchCategory('All');
                  setSearchQuery('');
                  window.scrollTo({ top: 0, behavior: 'smooth' });
                }}
                className="flex items-center gap-2.5 px-2 py-1.5 rounded-lg border border-transparent hover:border-white/40 transition group"
              >
                <div className="w-9 h-9 rounded-full bg-gradient-to-tr from-[#FF5A1F] to-orange-400 flex items-center justify-center shadow-md group-hover:scale-105 transition-transform">
                  <Utensils className="w-5 h-5 text-white" />
                </div>
                <div className="flex flex-col">
                  <span className="text-lg sm:text-xl font-extrabold tracking-tight leading-none text-white">
                    AshokB18<span className="text-[#FF6B2C]">_api</span>
                  </span>
                  <span className="text-[10px] text-orange-300 font-semibold tracking-wider uppercase">
                    express food store
                  </span>
                </div>
              </a>

              {/* Amazon-Style Deliver To Selector */}
              <button
                onClick={() => setShowLocationModal(true)}
                className="hidden sm:flex items-center gap-1.5 px-2.5 py-1.5 rounded-lg border border-transparent hover:border-white/40 text-left transition"
              >
                <MapPin className="w-4 h-4 text-[#FF6B2C] shrink-0 mt-1" />
                <div className="leading-tight">
                  <div className="text-[11px] text-slate-300">Deliver to</div>
                  <div className="text-xs font-bold text-white max-w-[165px] truncate">
                    {deliveryLocation}
                  </div>
                </div>
              </button>
            </div>

            {/* Amazon Full-Width Category + Search Bar */}
            <div className="order-3 lg:order-2 w-full lg:flex-1 max-w-3xl flex items-stretch h-10 rounded-lg overflow-hidden focus-within:ring-3 focus-within:ring-[#FF6B2C] bg-white">
              <select
                aria-label="Filter category"
                value={searchCategory}
                onChange={(e) => {
                  setSearchCategory(e.target.value);
                  setSelectedCategory(e.target.value);
                }}
                className="bg-slate-100 hover:bg-slate-200 text-slate-700 text-xs sm:text-sm font-medium px-2.5 sm:px-3 border-r border-slate-300 outline-none cursor-pointer"
              >
                {CATEGORIES.map((cat) => (
                  <option key={cat.id} value={cat.id}>
                    {cat.name}
                  </option>
                ))}
              </select>
              <input
                type="text"
                value={searchQuery}
                onChange={(e) => setSearchQuery(e.target.value)}
                placeholder="Search AshokB18_api for burgers, biryani, pizza, healthy bowls..."
                className="flex-1 px-3 text-sm text-slate-900 placeholder-slate-400 outline-none"
              />
              {searchQuery && (
                <button
                  onClick={() => setSearchQuery('')}
                  className="px-2 text-slate-400 hover:text-slate-600"
                  aria-label="Clear search"
                >
                  <X className="w-4 h-4" />
                </button>
              )}
              <button
                onClick={() => scrollToSection('menu-section')}
                className="bg-[#FF6B2C] hover:bg-[#e85a1c] text-white px-4 sm:px-5 flex items-center justify-center transition cursor-pointer"
                aria-label="Search food"
              >
                <Search className="w-5 h-5" />
              </button>
            </div>

            {/* Right Account, Orders, & Live Cart Counter */}
            <div className="order-2 lg:order-3 flex items-center gap-1 sm:gap-2">
              {/* Sign In / Account */}
              <button
                onClick={() => setShowSignInModal(true)}
                className="px-2.5 py-1.5 rounded-lg border border-transparent hover:border-white/40 text-left transition hidden md:block"
              >
                <div className="text-[11px] text-slate-300">Hello, {userName}</div>
                <div className="text-xs font-bold flex items-center gap-1">
                  Account & Lists <ChevronDown className="w-3 h-3 text-slate-400" />
                </div>
              </button>

              {/* Returns & Orders */}
              <button
                onClick={() => setShowOrdersModal(true)}
                className="px-2.5 py-1.5 rounded-lg border border-transparent hover:border-white/40 text-left transition hidden sm:block"
              >
                <div className="text-[11px] text-slate-300">Track &</div>
                <div className="text-xs font-bold">Orders ({pastOrders.length})</div>
              </button>

              {/* Interactive Cart Button */}
              <button
                onClick={() => setIsCartOpen(true)}
                className="relative flex items-center gap-2 px-3 py-1.5 rounded-lg bg-[#232F3E] hover:bg-[#2f3e52] border border-orange-500/30 transition cursor-pointer"
              >
                <div className="relative">
                  <ShoppingCart className="w-6 h-6 text-white" />
                  <span className="absolute -top-2 -right-2.5 bg-[#FF6B2C] text-white text-[11px] font-extrabold w-5 h-5 rounded-full flex items-center justify-center shadow">
                    {totalCartItems}
                  </span>
                </div>
                <div className="hidden sm:flex flex-col text-left leading-tight">
                  <span className="text-[10px] text-orange-300 font-semibold">Cart</span>
                  <span className="text-xs font-bold">${grandTotal.toFixed(2)}</span>
                </div>
              </button>
            </div>
          </div>
        </div>

        {/* Amazon Sub-Header Quick-Links Strip */}
        <nav className="bg-[#232F3E] text-white text-xs sm:text-sm px-3 sm:px-6 py-2 overflow-x-auto no-scrollbar">
          <div className="max-w-[1440px] mx-auto flex items-center gap-4 sm:gap-6 whitespace-nowrap">
            <button
              onClick={() => {
                setSelectedCategory('All');
                setOnlyUnder30(false);
                scrollToSection('menu-section');
              }}
              className="flex items-center gap-1.5 font-bold hover:text-orange-300 transition cursor-pointer"
            >
              <Menu className="w-4 h-4 text-[#FF6B2C]" />
              All Restaurants
            </button>
            <button
              onClick={() => {
                setSortBy('rating');
                scrollToSection('menu-section');
              }}
              className="hover:text-orange-300 transition cursor-pointer"
            >
              Popular Restaurants
            </button>
            <button
              onClick={() => {
                setOnlyUnder30(!onlyUnder30);
                scrollToSection('menu-section');
              }}
              className={`flex items-center gap-1 px-2 py-0.5 rounded transition cursor-pointer ${
                onlyUnder30 ? 'bg-[#FF6B2C] text-white font-semibold' : 'hover:text-orange-300'
              }`}
            >
              <Zap className="w-3.5 h-3.5 text-amber-400" />
              Under 25 Mins
            </button>
            <button
              onClick={handleClaimBannerOffer}
              className="flex items-center gap-1 text-orange-300 font-semibold hover:text-orange-200 transition cursor-pointer"
            >
              <Tag className="w-3.5 h-3.5" />
              20% Off First Order (FIRST20)
            </button>
            <button
              onClick={() => {
                setSelectedCategory('Healthy');
                scrollToSection('menu-section');
              }}
              className="hover:text-orange-300 transition cursor-pointer"
            >
              Healthy Picks
            </button>
            <button
              onClick={() => scrollToSection('app-download')}
              className="hover:text-orange-300 transition cursor-pointer"
            >
              Download Mobile App
            </button>
            <button
              onClick={() => setShowLocationModal(true)}
              className="sm:hidden flex items-center gap-1 text-orange-300 ml-auto"
            >
              <MapPin className="w-3.5 h-3.5" />
              <span className="truncate max-w-[120px]">{deliveryLocation}</span>
            </button>
          </div>
        </nav>
      </header>

      {/* =====================================================================
          2. HERO SECTION (CHOPDASH WARM AESTHETIC + FLOATING BADGES)
      ====================================================================== */}
      <section className="relative overflow-hidden bg-gradient-to-br from-[#FFF5ED] via-[#FFF9F4] to-[#FDE8D7] border-b border-orange-100">
        <div className="max-w-[1440px] mx-auto px-4 sm:px-8 py-10 lg:py-16 grid grid-cols-1 lg:grid-cols-12 gap-10 items-center">
          {/* Left Hero Copy & Location Finder */}
          <div className="lg:col-span-6 space-y-6 z-10">
            <div className="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-full bg-orange-100/90 border border-orange-200 text-[#FF5A1F] text-xs sm:text-sm font-bold shadow-xs">
              <Flame className="w-4 h-4 fill-[#FF5A1F]" />
              <span>Fast Delivery • Best Amazon-Style Deals</span>
            </div>

            <h1 className="text-4xl sm:text-5xl lg:text-6xl font-black tracking-tight text-slate-900 leading-[1.1]">
              Delicious Food,{' '}
              <span className="relative inline-block text-[#FF5A1F]">
                Delivered Fast
                <svg
                  className="absolute -bottom-2 left-0 w-full h-3 text-[#FF5A1F]"
                  viewBox="0 0 200 12"
                  fill="none"
                >
                  <path
                    d="M2 9.5C55 2.5 145 2.5 198 9.5"
                    stroke="currentColor"
                    strokeWidth="4"
                    strokeLinecap="round"
                  />
                </svg>
              </span>
            </h1>

            <p className="text-slate-600 text-base sm:text-lg max-w-xl leading-relaxed">
              Order from your favorite restaurants near you on{' '}
              <span className="font-bold text-slate-900">AshokB18_api</span>. Enjoy Prime-speed
              doorstep delivery, live order tracking, and exclusive daily combos.
            </p>

            {/* Quick Location Search Bar */}
            <div className="bg-white p-2 rounded-2xl shadow-xl shadow-orange-900/5 border border-orange-100 flex flex-col sm:flex-row items-stretch sm:items-center gap-2 max-w-xl">
              <div className="flex items-center gap-2.5 px-3 py-2 flex-1">
                <MapPin className="w-5 h-5 text-[#FF5A1F] shrink-0" />
                <input
                  type="text"
                  value={heroLocationInput}
                  onChange={(e) => setHeroLocationInput(e.target.value)}
                  placeholder="Enter your delivery location..."
                  className="w-full text-sm text-slate-800 placeholder-slate-400 outline-none"
                />
              </div>
              <button
                onClick={() => {
                  if (heroLocationInput.trim()) {
                    setDeliveryLocation(heroLocationInput.trim());
                    triggerToast(`Location updated to ${heroLocationInput.trim()}`);
                  }
                  scrollToSection('menu-section');
                }}
                className="bg-[#FF5A1F] hover:bg-[#e54b12] text-white font-bold text-sm px-6 py-3.5 rounded-xl flex items-center justify-center gap-2 shadow-md shadow-orange-500/25 transition cursor-pointer"
              >
                <span>Find Food</span>
                <ArrowRight className="w-4 h-4" />
              </button>
            </div>

            {/* Social Proof Avatars + Rating */}
            <div className="flex items-center gap-4 pt-2">
              <div className="flex -space-x-3">
                {TESTIMONIALS.map((t) => (
                  <img
                    key={t.id}
                    src={t.avatar}
                    alt={t.name}
                    className="w-10 h-10 rounded-full object-cover border-2 border-white shadow-sm"
                  />
                ))}
                <div className="w-10 h-10 rounded-full bg-orange-100 border-2 border-white flex items-center justify-center text-xs font-extrabold text-[#FF5A1F]">
                  +10k
                </div>
              </div>
              <div>
                <p className="text-xs sm:text-sm font-bold text-slate-800">
                  Join 10,000+ happy customers
                </p>
                <div className="flex items-center gap-1 text-amber-500 text-xs font-bold">
                  {[...Array(5)].map((_, idx) => (
                    <Star key={idx} className="w-3.5 h-3.5 fill-amber-400 text-amber-400" />
                  ))}
                  <span className="text-slate-700 ml-1">4.8 (12.4k reviews)</span>
                </div>
              </div>
            </div>
          </div>

          {/* Right Hero Appetizing Photography + Floating Cards */}
          <div className="lg:col-span-6 relative flex items-center justify-center">
            <div className="relative w-full max-w-lg">
              {/* Soft Decorative Glow */}
              <div className="absolute -inset-4 bg-gradient-to-tr from-orange-400/25 to-amber-300/25 rounded-full blur-2xl" />

              {/* Main Hero Platter Card */}
              <div className="relative rounded-3xl overflow-hidden shadow-2xl border-4 border-white bg-white">
                <img
                  src="https://images.unsplash.com/photo-1550547660-d9450f859349?auto=format&fit=crop&w=900&q=85"
                  alt="Gourmet Burger, Crispy Fries and Chilled Cola"
                  className="w-full h-[340px] sm:h-[420px] object-cover"
                />
                <div className="absolute inset-0 bg-gradient-to-t from-black/50 via-transparent to-transparent" />
                <div className="absolute bottom-4 left-4 right-4 flex items-center justify-between text-white">
                  <div>
                    <span className="bg-[#FF5A1F] text-[11px] font-extrabold uppercase px-2.5 py-1 rounded-md">
                      Today's #1 Combo
                    </span>
                    <p className="font-bold text-base sm:text-lg mt-1">
                      Double Smash Burger + Fries
                    </p>
                  </div>
                  <button
                    onClick={() => addToCart(FOOD_ITEMS[0])}
                    className="bg-white text-slate-900 hover:bg-orange-50 font-extrabold text-xs sm:text-sm px-4 py-2.5 rounded-xl shadow-lg transition cursor-pointer"
                  >
                    + Quick Add $12.99
                  </button>
                </div>
              </div>

              {/* Floating Badge Top-Left: 25 mins Delivery Time */}
              <div className="absolute -top-5 -left-3 sm:-left-6 bg-white/95 backdrop-blur-md px-4 py-3 rounded-2xl shadow-xl border border-orange-100 flex items-center gap-3">
                <div className="w-10 h-10 rounded-xl bg-orange-100 flex items-center justify-center text-[#FF5A1F]">
                  <Clock className="w-5 h-5" />
                </div>
                <div>
                  <div className="text-sm font-black text-slate-900">25 mins</div>
                  <div className="text-[11px] font-medium text-slate-500">Avg. Delivery Time</div>
                </div>
              </div>

              {/* Floating Badge Bottom-Right: 4.7 Avg Rating */}
              <div className="absolute -bottom-5 -right-2 sm:-right-6 bg-white/95 backdrop-blur-md px-4 py-3 rounded-2xl shadow-xl border border-orange-100 flex items-center gap-3">
                <div className="w-10 h-10 rounded-xl bg-amber-100 flex items-center justify-center text-amber-500">
                  <Star className="w-5 h-5 fill-amber-400 text-amber-400" />
                </div>
                <div>
                  <div className="text-sm font-black text-slate-900">4.7 ★</div>
                  <div className="text-[11px] font-medium text-slate-500">Avg. Customer Rating</div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* =====================================================================
          3. EXPLORE CATEGORIES CAROUSEL / GRID
      ====================================================================== */}
      <section className="max-w-[1440px] mx-auto px-4 sm:px-8 pt-12 pb-6">
        <div className="flex items-center justify-between mb-6">
          <div>
            <h2 className="text-2xl sm:text-3xl font-black text-slate-900">Explore Categories</h2>
            <p className="text-sm text-slate-500 mt-0.5">
              Tap a craving category to filter restaurants & dishes instantly
            </p>
          </div>
          <button
            onClick={() => {
              setSelectedCategory('All');
              setSearchCategory('All');
            }}
            className="text-sm font-bold text-[#FF5A1F] hover:underline flex items-center gap-1 cursor-pointer"
          >
            View all <ArrowRight className="w-4 h-4" />
          </button>
        </div>

        <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-6 gap-4">
          {CATEGORIES.map((category) => {
            const isActive = selectedCategory === category.id;
            return (
              <button
                key={category.id}
                onClick={() => {
                  setSelectedCategory(category.id);
                  setSearchCategory(category.id);
                }}
                className={`group p-4 rounded-2xl border-2 transition-all flex flex-col items-center text-center cursor-pointer ${
                  isActive
                    ? 'bg-[#FFF3EB] border-[#FF5A1F] shadow-md shadow-orange-500/10 scale-[1.02]'
                    : 'bg-white border-slate-100 hover:border-orange-300 hover:shadow-md'
                }`}
              >
                <div className="w-20 h-20 rounded-full overflow-hidden mb-3 shadow-sm border-2 border-white group-hover:scale-105 transition-transform">
                  <img
                    src={category.image}
                    alt={category.name}
                    className="w-full h-full object-cover"
                  />
                </div>
                <span
                  className={`font-bold text-sm ${
                    isActive ? 'text-[#FF5A1F]' : 'text-slate-800'
                  }`}
                >
                  {category.name}
                </span>
                <span className="text-[11px] text-slate-400 mt-0.5">
                  {category.count} items
                </span>
              </button>
            );
          })}
        </div>
      </section>

      {/* =====================================================================
          4. POPULAR RESTAURANTS & AMAZON-STYLE FOOD PRODUCT GRID
      ====================================================================== */}
      <section id="menu-section" className="max-w-[1440px] mx-auto px-4 sm:px-8 py-8">
        {/* Filter & Sort Controls Bar */}
        <div className="bg-white p-4 rounded-2xl border border-slate-200/80 shadow-xs mb-6 flex flex-col md:flex-row md:items-center justify-between gap-4">
          <div className="flex flex-wrap items-center gap-2">
            <h2 className="text-xl sm:text-2xl font-black text-slate-900 mr-2">
              Popular Restaurants & Menu
            </h2>
            <span className="text-xs font-semibold bg-orange-100 text-[#FF5A1F] px-2.5 py-1 rounded-full">
              {filteredItems.length} results
            </span>
            {selectedCategory !== 'All' && (
              <button
                onClick={() => {
                  setSelectedCategory('All');
                  setSearchCategory('All');
                }}
                className="text-xs bg-slate-100 hover:bg-slate-200 text-slate-700 px-2.5 py-1 rounded-full flex items-center gap-1 cursor-pointer"
              >
                Category: {selectedCategory} <X className="w-3 h-3" />
              </button>
            )}
          </div>

          <div className="flex flex-wrap items-center gap-3">
            <button
              onClick={() => setOnlyUnder30(!onlyUnder30)}
              className={`text-xs font-bold px-3 py-2 rounded-xl border transition flex items-center gap-1.5 cursor-pointer ${
                onlyUnder30
                  ? 'bg-orange-50 border-[#FF5A1F] text-[#FF5A1F]'
                  : 'bg-slate-50 border-slate-200 text-slate-700 hover:bg-slate-100'
              }`}
            >
              <Zap className="w-3.5 h-3.5 text-[#FF5A1F]" />
              Express &le; 22 mins
            </button>

            <div className="flex items-center gap-2 text-xs">
              <span className="text-slate-500 font-medium">Sort by:</span>
              <select
                value={sortBy}
                onChange={(e) => setSortBy(e.target.value)}
                className="bg-slate-50 border border-slate-200 rounded-xl px-3 py-2 font-bold text-slate-800 outline-none focus:border-[#FF5A1F] cursor-pointer"
              >
                <option value="featured">Featured & Bestsellers</option>
                <option value="rating">Avg. Customer Review</option>
                <option value="time">Fastest Delivery Time</option>
                <option value="price-low">Price: Low to High</option>
                <option value="price-high">Price: High to Low</option>
              </select>
            </div>
          </div>
        </div>

        {/* Product Grid */}
        {filteredItems.length === 0 ? (
          <div className="bg-white rounded-3xl p-12 text-center border border-slate-200">
            <p className="text-lg font-bold text-slate-800">
              No dishes matched "{searchQuery}" in {selectedCategory}
            </p>
            <p className="text-sm text-slate-500 mt-1">
              Try resetting your search filters to explore all popular dishes.
            </p>
            <button
              onClick={() => {
                setSelectedCategory('All');
                setSearchCategory('All');
                setSearchQuery('');
                setOnlyUnder30(false);
              }}
              className="mt-4 bg-[#FF5A1F] text-white font-bold text-sm px-5 py-2.5 rounded-xl cursor-pointer"
            >
              Reset All Filters
            </button>
          </div>
        ) : (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
            {filteredItems.map((item) => {
              const cartEntry = cart.find((c) => c.id === item.id);
              const isWished = wishlist.includes(item.id);
              const discountPct = Math.round(
                ((item.originalPrice - item.price) / item.originalPrice) * 100
              );

              return (
                <div
                  key={item.id}
                  className="bg-white rounded-2xl border border-slate-200/80 overflow-hidden shadow-xs hover:shadow-xl hover:-translate-y-1 transition-all flex flex-col justify-between group"
                >
                  <div>
                    {/* Food Image Container */}
                    <div className="relative h-48 overflow-hidden bg-slate-100">
                      <img
                        src={item.image}
                        alt={item.name}
                        className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
                      />

                      {/* Amazon Bestseller Ribbon */}
                      {item.bestseller && (
                        <span className="absolute top-3 left-3 bg-[#FF5A1F] text-white text-[10px] font-extrabold uppercase tracking-wider px-2.5 py-1 rounded-md shadow">
                          #1 Bestseller
                        </span>
                      )}

                      {/* Wishlist Heart Button */}
                      <button
                        onClick={() => toggleWishlist(item.id)}
                        aria-label="Save to wishlist"
                        className="absolute top-3 right-3 w-8 h-8 rounded-full bg-white/90 backdrop-blur-xs flex items-center justify-center shadow hover:scale-110 transition cursor-pointer"
                      >
                        <Heart
                          className={`w-4 h-4 ${
                            isWished ? 'fill-red-500 text-red-500' : 'text-slate-600'
                          }`}
                        />
                      </button>

                      {/* Delivery Time Pill */}
                      <div className="absolute bottom-2.5 left-3 bg-white/95 backdrop-blur-xs text-slate-800 text-[11px] font-bold px-2.5 py-1 rounded-lg shadow flex items-center gap-1">
                        <Clock className="w-3 h-3 text-[#FF5A1F]" />
                        {item.deliveryMins} mins
                      </div>
                    </div>

                    {/* Card Details */}
                    <div className="p-4">
                      <div className="flex items-center justify-between text-xs text-slate-500 font-semibold mb-1">
                        <span>{item.restaurant}</span>
                        <span className="text-orange-600 bg-orange-50 px-2 py-0.5 rounded">
                          {item.category}
                        </span>
                      </div>

                      <h3 className="font-bold text-slate-900 text-base leading-snug line-clamp-1 group-hover:text-[#FF5A1F] transition-colors">
                        {item.name}
                      </h3>

                      {/* Amazon-style Rating & Review Count */}
                      <div className="flex items-center gap-1.5 mt-1.5">
                        <div className="flex items-center text-amber-400">
                          {[...Array(5)].map((_, i) => (
                            <Star
                              key={i}
                              className={`w-3.5 h-3.5 ${
                                i < Math.round(item.rating)
                                  ? 'fill-amber-400 text-amber-400'
                                  : 'text-slate-200'
                              }`}
                            />
                          ))}
                        </div>
                        <span className="text-xs font-bold text-slate-800">{item.rating}</span>
                        <span className="text-xs text-slate-400">
                          ({item.reviews.toLocaleString()})
                        </span>
                      </div>

                      <p className="text-xs text-slate-500 mt-2 line-clamp-2 leading-relaxed">
                        {item.description}
                      </p>

                      {/* Price & Prime-style Fast Delivery Badge */}
                      <div className="mt-3 pt-3 border-t border-slate-100 flex items-baseline justify-between">
                        <div>
                          <span className="text-xl font-black text-slate-900">
                            ${item.price.toFixed(2)}
                          </span>
                          <span className="text-xs text-slate-400 line-through ml-1.5">
                            ${item.originalPrice.toFixed(2)}
                          </span>
                          <span className="text-[11px] font-bold text-emerald-600 ml-1.5">
                            ({discountPct}% off)
                          </span>
                        </div>
                      </div>

                      {item.primeFast && (
                        <div className="mt-1.5 flex items-center gap-1 text-[11px] font-bold text-sky-700">
                          <Zap className="w-3.5 h-3.5 fill-amber-400 text-amber-500" />
                          <span>AshokB18 Fast Free Delivery</span>
                        </div>
                      )}
                    </div>
                  </div>

                  {/* Card Footer Action: Order Now / Quantity Stepper */}
                  <div className="px-4 pb-4">
                    {cartEntry ? (
                      <div className="flex items-center justify-between bg-orange-50 border border-[#FF5A1F] rounded-xl p-1">
                        <button
                          onClick={() => updateQuantity(item.id, -1)}
                          className="w-8 h-8 rounded-lg bg-white text-[#FF5A1F] hover:bg-orange-100 flex items-center justify-center font-bold shadow-xs cursor-pointer"
                        >
                          <Minus className="w-4 h-4" />
                        </button>
                        <span className="text-sm font-extrabold text-slate-900">
                          {cartEntry.quantity} in Cart
                        </span>
                        <button
                          onClick={() => updateQuantity(item.id, 1)}
                          className="w-8 h-8 rounded-lg bg-[#FF5A1F] text-white hover:bg-[#e54b12] flex items-center justify-center font-bold shadow-xs cursor-pointer"
                        >
                          <Plus className="w-4 h-4" />
                        </button>
                      </div>
                    ) : (
                      <button
                        onClick={() => addToCart(item)}
                        className="w-full bg-[#FF5A1F] hover:bg-[#e54b12] active:scale-[0.99] text-white font-bold text-sm py-2.5 rounded-xl shadow-sm shadow-orange-500/20 transition flex items-center justify-center gap-2 cursor-pointer"
                      >
                        <ShoppingCart className="w-4 h-4" />
                        <span>Order Now</span>
                      </button>
                    )}
                  </div>
                </div>
              );
            })}
          </div>
        )}
      </section>

      {/* =====================================================================
          5. VIBRANT PROMOTIONAL OFFER BANNER (20% OFF FIRST ORDER)
      ====================================================================== */}
      <section className="max-w-[1440px] mx-auto px-4 sm:px-8 py-8">
        <div className="relative overflow-hidden rounded-3xl bg-gradient-to-r from-[#FF5A1F] via-[#FF4518] to-[#D92D18] text-white p-6 sm:p-10 lg:p-12 shadow-2xl shadow-orange-600/20">
          <div className="relative z-10 grid grid-cols-1 lg:grid-cols-12 gap-8 items-center">
            <div className="lg:col-span-7 space-y-4">
              <span className="inline-block bg-white/20 backdrop-blur-xs text-white text-xs font-extrabold uppercase tracking-widest px-3 py-1 rounded-full">
                Special Offer • Code: FIRST20
              </span>
              <h2 className="text-3xl sm:text-4xl lg:text-5xl font-black leading-tight">
                Get 20% off your first order on AshokB18_api
              </h2>
              <p className="text-orange-100 text-sm sm:text-base max-w-lg">
                Apply promo code <strong className="text-white underline">FIRST20</strong> at
                checkout or click below to activate instant 20% savings on your cart.
              </p>
              <div className="pt-2 flex flex-wrap items-center gap-4">
                <button
                  onClick={handleClaimBannerOffer}
                  className="bg-white text-[#FF5A1F] hover:bg-orange-50 font-extrabold text-sm sm:text-base px-7 py-3.5 rounded-full shadow-lg flex items-center gap-2 transition cursor-pointer"
                >
                  <span>Order Now & Claim 20% Off</span>
                  <ArrowRight className="w-4 h-4" />
                </button>
              </div>
            </div>

            <div className="lg:col-span-5 flex justify-center lg:justify-end">
              <div className="relative w-64 h-64 sm:w-72 sm:h-72 rounded-full border-8 border-white/25 overflow-hidden shadow-2xl">
                <img
                  src="https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?auto=format&fit=crop&w=600&q=85"
                  alt="Special Offer Platter"
                  className="w-full h-full object-cover"
                />
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* =====================================================================
          6. MOBILE APP DOWNLOAD & CUSTOMER TESTIMONIALS
      ====================================================================== */}
      <section id="app-download" className="max-w-[1440px] mx-auto px-4 sm:px-8 py-10">
        <div className="bg-[#FFF2E6] rounded-3xl p-6 sm:p-12 border border-orange-100 grid grid-cols-1 lg:grid-cols-12 gap-10 items-center">
          {/* Interactive Phone Mockup */}
          <div className="lg:col-span-5 flex justify-center">
            <div className="w-64 sm:w-72 bg-slate-900 rounded-[2.5rem] p-3 shadow-2xl border-4 border-slate-800 -rotate-2 hover:rotate-0 transition-transform duration-300">
              <div className="bg-white rounded-[2rem] overflow-hidden p-4 space-y-3">
                <div className="flex items-center justify-between">
                  <div>
                    <p className="text-[10px] text-slate-400">Hello, {userName} 👋</p>
                    <p className="text-xs font-extrabold text-slate-900">
                      What would you like to eat?
                    </p>
                  </div>
                  <div className="w-7 h-7 rounded-full bg-[#FF5A1F] text-white flex items-center justify-center text-xs font-bold">
                    A
                  </div>
                </div>
                <div className="bg-slate-100 rounded-xl px-3 py-2 text-[11px] text-slate-400 flex items-center gap-1.5">
                  <Search className="w-3.5 h-3.5 text-slate-400" />
                  Search AshokB18_api...
                </div>
                <div className="rounded-2xl overflow-hidden relative h-36">
                  <img
                    src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=500&q=80"
                    alt="Mobile App Food Preview"
                    className="w-full h-full object-cover"
                  />
                  <div className="absolute bottom-2 left-2 bg-white/95 px-2.5 py-1 rounded-lg text-[10px] font-extrabold text-slate-900">
                    Burger Hub • 15 mins ★ 4.8
                  </div>
                </div>
                <div className="flex items-center justify-between pt-1">
                  <span className="text-xs font-black text-[#FF5A1F]">AshokB18_api App</span>
                  <span className="text-[10px] bg-emerald-100 text-emerald-700 font-bold px-2 py-0.5 rounded-full">
                    Live GPS
                  </span>
                </div>
              </div>
            </div>
          </div>

          {/* App Download Callout */}
          <div className="lg:col-span-7 space-y-5">
            <div className="inline-flex items-center gap-2 bg-white px-3.5 py-1.5 rounded-full text-xs font-bold text-[#FF5A1F] shadow-xs">
              <Smartphone className="w-4 h-4" />
              <span>Get the AshokB18_api Mobile App</span>
            </div>
            <h2 className="text-3xl sm:text-4xl font-black text-slate-900 leading-tight">
              Download our <span className="text-[#FF5A1F]">mobile app</span>
            </h2>
            <p className="text-slate-600 text-sm sm:text-base max-w-xl leading-relaxed">
              Enjoy faster 1-tap ordering, app-exclusive lightning deals, and real-time courier GPS
              tracking straight to your doorstep.
            </p>
            <div className="flex flex-wrap items-center gap-4 pt-2">
              <button
                onClick={() => triggerToast('AshokB18_api iOS App link sent!')}
                className="bg-slate-900 hover:bg-slate-800 text-white px-5 py-3 rounded-xl flex items-center gap-3 shadow-md transition cursor-pointer"
              >
                <div className="text-left">
                  <div className="text-[10px] text-slate-300 uppercase">Download on the</div>
                  <div className="text-sm font-bold">App Store</div>
                </div>
              </button>
              <button
                onClick={() => triggerToast('AshokB18_api Android APK link sent!')}
                className="bg-slate-900 hover:bg-slate-800 text-white px-5 py-3 rounded-xl flex items-center gap-3 shadow-md transition cursor-pointer"
              >
                <div className="text-left">
                  <div className="text-[10px] text-slate-300 uppercase">Get it on</div>
                  <div className="text-sm font-bold">Google Play</div>
                </div>
              </button>
            </div>
          </div>
        </div>
      </section>

      {/* What Our Customers Say */}
      <section className="max-w-[1440px] mx-auto px-4 sm:px-8 py-10">
        <div className="flex items-center justify-between mb-6">
          <h2 className="text-2xl sm:text-3xl font-black text-slate-900">What Our Customers Say</h2>
          <span className="text-xs sm:text-sm font-bold text-[#FF5A1F]">
            4.8/5 Verified Reviews
          </span>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
          {TESTIMONIALS.map((review) => (
            <div
              key={review.id}
              className="bg-white p-6 rounded-2xl border border-slate-200/80 shadow-xs flex flex-col justify-between space-y-4"
            >
              <div>
                <div className="text-3xl font-black text-[#FF5A1F] leading-none mb-3">“</div>
                <p className="text-sm text-slate-600 leading-relaxed">{review.quote}</p>
              </div>
              <div className="flex items-center gap-3 pt-3 border-t border-slate-100">
                <img
                  src={review.avatar}
                  alt={review.name}
                  className="w-11 h-11 rounded-full object-cover"
                />
                <div>
                  <div className="text-sm font-bold text-slate-900">{review.name}</div>
                  <div className="flex items-center gap-0.5 text-amber-400 mt-0.5">
                    {[...Array(5)].map((_, i) => (
                      <Star key={i} className="w-3.5 h-3.5 fill-amber-400 text-amber-400" />
                    ))}
                  </div>
                </div>
              </div>
            </div>
          ))}
        </div>
      </section>

      {/* =====================================================================
          7. MULTI-COLUMN FOOTER WITH "BACK TO TOP"
      ====================================================================== */}
      <footer className="bg-white border-t border-slate-200 mt-10">
        <button
          onClick={() => window.scrollTo({ top: 0, behavior: 'smooth' })}
          className="w-full bg-[#232F3E] hover:bg-[#2f3f52] text-white text-xs font-bold py-3.5 transition cursor-pointer"
        >
          Back to top
        </button>

        <div className="max-w-[1440px] mx-auto px-4 sm:px-8 py-12 grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-8">
          {/* Brand Column */}
          <div className="lg:col-span-2 space-y-4">
            <div className="flex items-center gap-2.5">
              <div className="w-9 h-9 rounded-full bg-[#FF5A1F] flex items-center justify-center">
                <Utensils className="w-5 h-5 text-white" />
              </div>
              <span className="text-xl font-black text-slate-900">
                AshokB18<span className="text-[#FF5A1F]">_api</span>
              </span>
            </div>
            <p className="text-sm text-slate-500 max-w-sm leading-relaxed">
              AshokB18_api is your go-to platform for ordering delicious food from top-rated
              restaurants near you with Amazon-grade speed and reliability.
            </p>
          </div>

          {/* Company Links */}
          <div>
            <h4 className="font-bold text-slate-900 text-sm mb-3">Company</h4>
            <ul className="space-y-2 text-xs sm:text-sm text-slate-500">
              <li>
                <a href="#top" className="hover:text-[#FF5A1F]">
                  About AshokB18_api
                </a>
              </li>
              <li>
                <a href="#menu-section" className="hover:text-[#FF5A1F]">
                  Popular Restaurants
                </a>
              </li>
              <li>
                <a href="#app-download" className="hover:text-[#FF5A1F]">
                  Mobile Apps
                </a>
              </li>
              <li>
                <a href="#top" className="hover:text-[#FF5A1F]">
                  Careers & Press
                </a>
              </li>
            </ul>
          </div>

          {/* Support Links */}
          <div>
            <h4 className="font-bold text-slate-900 text-sm mb-3">Support</h4>
            <ul className="space-y-2 text-xs sm:text-sm text-slate-500">
              <li>
                <button
                  onClick={() => setShowOrdersModal(true)}
                  className="hover:text-[#FF5A1F] cursor-pointer"
                >
                  Track Your Order
                </button>
              </li>
              <li>
                <a href="#top" className="hover:text-[#FF5A1F]">
                  Help Center & FAQs
                </a>
              </li>
              <li>
                <a href="#top" className="hover:text-[#FF5A1F]">
                  Partner With Us
                </a>
              </li>
              <li>
                <a href="#top" className="hover:text-[#FF5A1F]">
                  Terms & Privacy
                </a>
              </li>
            </ul>
          </div>

          {/* Newsletter */}
          <div>
            <h4 className="font-bold text-slate-900 text-sm mb-3">Subscribe to Newsletter</h4>
            <p className="text-xs text-slate-500 mb-3">
              Get the latest food deals and promo codes delivered to your inbox.
            </p>
            <form
              onSubmit={(e) => {
                e.preventDefault();
                if (newsletterEmail.trim()) {
                  triggerToast(`Subscribed ${newsletterEmail} to AshokB18_api deals!`);
                  setNewsletterEmail('');
                }
              }}
              className="flex items-center gap-1.5"
            >
              <input
                type="email"
                required
                value={newsletterEmail}
                onChange={(e) => setNewsletterEmail(e.target.value)}
                placeholder="Enter your email"
                className="w-full px-3 py-2 text-xs rounded-xl border border-slate-200 outline-none focus:border-[#FF5A1F]"
              />
              <button
                type="submit"
                aria-label="Subscribe"
                className="bg-[#FF5A1F] hover:bg-[#e54b12] text-white p-2.5 rounded-xl shrink-0 cursor-pointer"
              >
                <Send className="w-4 h-4" />
              </button>
            </form>
          </div>
        </div>

        <div className="border-t border-slate-100 py-5 text-center text-xs text-slate-400">
          © {new Date().getFullYear()} AshokB18_api Food Delivery E-Commerce. All rights reserved.
        </div>
      </footer>

      {/* =====================================================================
          8. SLIDE-OVER SHOPPING CART & CHECKOUT DRAWER
      ====================================================================== */}
      {isCartOpen && (
        <div className="fixed inset-0 z-50 flex justify-end bg-black/50 backdrop-blur-xs">
          <div className="w-full max-w-md bg-white h-full shadow-2xl flex flex-col justify-between">
            {/* Cart Header */}
            <div className="p-5 bg-[#131921] text-white flex items-center justify-between">
              <div className="flex items-center gap-2.5">
                <ShoppingCart className="w-5 h-5 text-[#FF6B2C]" />
                <h3 className="font-extrabold text-base">
                  AshokB18_api Cart ({totalCartItems})
                </h3>
              </div>
              <button
                onClick={() => setIsCartOpen(false)}
                className="p-1.5 rounded-lg hover:bg-white/10 transition cursor-pointer"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            {/* Cart Body */}
            <div className="flex-1 overflow-y-auto p-5 space-y-4">
              {orderPlacedSuccess ? (
                <div className="h-full flex flex-col items-center justify-center text-center py-10 space-y-4">
                  <div className="w-16 h-16 rounded-full bg-emerald-100 text-emerald-600 flex items-center justify-center">
                    <CheckCircle2 className="w-10 h-10" />
                  </div>
                  <h4 className="text-xl font-black text-slate-900">Order Confirmed!</h4>
                  <p className="text-sm text-slate-600 max-w-xs">
                    Your fresh meal from <strong>AshokB18_api</strong> is being prepared and will
                    arrive at <strong>{deliveryLocation}</strong> in ~25 mins.
                  </p>
                </div>
              ) : cart.length === 0 ? (
                <div className="h-full flex flex-col items-center justify-center text-center py-12 space-y-3">
                  <ShoppingCart className="w-14 h-14 text-slate-300" />
                  <h4 className="text-lg font-bold text-slate-800">Your cart is empty</h4>
                  <p className="text-xs text-slate-500 max-w-xs">
                    Explore burgers, biryani, woodfired pizzas, and healthy bowls to start your
                    order.
                  </p>
                  <button
                    onClick={() => setIsCartOpen(false)}
                    className="mt-2 bg-[#FF5A1F] text-white text-xs font-bold px-5 py-2.5 rounded-xl cursor-pointer"
                  >
                    Browse Delicious Menu
                  </button>
                </div>
              ) : (
                <>
                  {/* Free Delivery Progress Bar */}
                  <div className="bg-orange-50 border border-orange-200 rounded-xl p-3 text-xs">
                    {subtotal >= 25 ? (
                      <p className="font-bold text-emerald-700 flex items-center gap-1.5">
                        <CheckCircle2 className="w-4 h-4" />
                        You unlocked FREE Express Delivery!
                      </p>
                    ) : (
                      <p className="text-slate-700">
                        Add{' '}
                        <strong className="text-[#FF5A1F]">
                          ${(25 - subtotal).toFixed(2)}
                        </strong>{' '}
                        more for <strong>FREE Express Delivery</strong>!
                      </p>
                    )}
                  </div>

                  {/* Cart Items List */}
                  <div className="space-y-3">
                    {cart.map((item) => (
                      <div
                        key={item.id}
                        className="flex items-center gap-3 p-3 rounded-2xl border border-slate-100 bg-slate-50/70"
                      >
                        <img
                          src={item.image}
                          alt={item.name}
                          className="w-16 h-16 rounded-xl object-cover shrink-0"
                        />
                        <div className="flex-1 min-w-0">
                          <h4 className="text-sm font-bold text-slate-900 truncate">{item.name}</h4>
                          <p className="text-[11px] text-slate-500">{item.restaurant}</p>
                          <p className="text-sm font-extrabold text-[#FF5A1F] mt-0.5">
                            ${(item.price * item.quantity).toFixed(2)}
                          </p>
                        </div>
                        <div className="flex flex-col items-end gap-1.5">
                          <button
                            onClick={() => removeFromCart(item.id)}
                            className="text-slate-400 hover:text-red-500 cursor-pointer"
                            aria-label="Remove item"
                          >
                            <Trash2 className="w-4 h-4" />
                          </button>
                          <div className="flex items-center gap-2 bg-white border border-slate-200 rounded-lg px-2 py-1">
                            <button
                              onClick={() => updateQuantity(item.id, -1)}
                              className="text-slate-600 hover:text-[#FF5A1F] cursor-pointer"
                            >
                              <Minus className="w-3 h-3" />
                            </button>
                            <span className="text-xs font-bold w-4 text-center">
                              {item.quantity}
                            </span>
                            <button
                              onClick={() => updateQuantity(item.id, 1)}
                              className="text-slate-600 hover:text-[#FF5A1F] cursor-pointer"
                            >
                              <Plus className="w-3 h-3" />
                            </button>
                          </div>
                        </div>
                      </div>
                    ))}
                  </div>

                  {/* Promo Code Box */}
                  <div className="pt-2">
                    <label className="block text-xs font-bold text-slate-700 mb-1.5">
                      Promo Code (Try <span className="text-[#FF5A1F]">FIRST20</span>)
                    </label>
                    <div className="flex gap-2">
                      <input
                        type="text"
                        value={promoCode}
                        onChange={(e) => setPromoCode(e.target.value)}
                        placeholder="Enter FIRST20"
                        className="flex-1 px-3 py-2 text-xs border border-slate-200 rounded-xl outline-none focus:border-[#FF5A1F] uppercase"
                      />
                      <button
                        onClick={() => handleApplyPromo(promoCode)}
                        className="bg-slate-900 hover:bg-slate-800 text-white text-xs font-bold px-4 py-2 rounded-xl cursor-pointer"
                      >
                        Apply
                      </button>
                    </div>
                  </div>
                </>
              )}
            </div>

            {/* Cart Footer Summary & Checkout Button */}
            {cart.length > 0 && !orderPlacedSuccess && (
              <div className="p-5 border-t border-slate-200 bg-slate-50 space-y-3">
                <div className="space-y-1.5 text-xs">
                  <div className="flex justify-between text-slate-600">
                    <span>Subtotal</span>
                    <span className="font-semibold">${subtotal.toFixed(2)}</span>
                  </div>
                  {discountApplied && (
                    <div className="flex justify-between text-emerald-600 font-bold">
                      <span>FIRST20 Discount (20%)</span>
                      <span>-${discountAmount.toFixed(2)}</span>
                    </div>
                  )}
                  <div className="flex justify-between text-slate-600">
                    <span>Express Delivery</span>
                    <span className="font-semibold">
                      {deliveryFee === 0 ? 'FREE' : `$${deliveryFee.toFixed(2)}`}
                    </span>
                  </div>
                  <div className="flex justify-between text-base font-black text-slate-900 pt-2 border-t border-slate-200">
                    <span>Order Total</span>
                    <span>${grandTotal.toFixed(2)}</span>
                  </div>
                </div>

                <button
                  onClick={handleCheckout}
                  className="w-full bg-[#FF5A1F] hover:bg-[#e54b12] text-white font-extrabold text-sm py-3.5 rounded-xl shadow-lg shadow-orange-500/25 transition flex items-center justify-center gap-2 cursor-pointer"
                >
                  <span>Proceed to Checkout • ${grandTotal.toFixed(2)}</span>
                  <ArrowRight className="w-4 h-4" />
                </button>
              </div>
            )}
          </div>
        </div>
      )}

      {/* =====================================================================
          9. LOCATION SELECTOR MODAL
      ====================================================================== */}
      {showLocationModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4">
          <div className="bg-white rounded-2xl max-w-md w-full overflow-hidden shadow-2xl">
            <div className="bg-[#131921] text-white px-5 py-4 flex items-center justify-between">
              <h3 className="font-bold text-sm">Choose your delivery location</h3>
              <button
                onClick={() => setShowLocationModal(false)}
                className="text-slate-300 hover:text-white cursor-pointer"
              >
                <X className="w-5 h-5" />
              </button>
            </div>
            <div className="p-5 space-y-4">
              <p className="text-xs text-slate-500">
                Delivery options and speeds may vary for different locations on AshokB18_api.
              </p>
              <div className="space-y-2">
                {SAVED_LOCATIONS.map((loc) => (
                  <button
                    key={loc}
                    onClick={() => {
                      setDeliveryLocation(loc);
                      setShowLocationModal(false);
                      triggerToast(`Delivering to ${loc}`);
                    }}
                    className={`w-full text-left px-3.5 py-2.5 rounded-xl border text-xs font-bold flex items-center justify-between cursor-pointer ${
                      deliveryLocation === loc
                        ? 'border-[#FF5A1F] bg-orange-50 text-[#FF5A1F]'
                        : 'border-slate-200 hover:bg-slate-50 text-slate-700'
                    }`}
                  >
                    <span className="flex items-center gap-2">
                      <MapPin className="w-4 h-4" />
                      {loc}
                    </span>
                    {deliveryLocation === loc && <span>Active</span>}
                  </button>
                ))}
              </div>
              <div className="pt-2 border-t border-slate-100 flex gap-2">
                <input
                  type="text"
                  value={customLocationInput}
                  onChange={(e) => setCustomLocationInput(e.target.value)}
                  placeholder="Or enter custom street / pincode..."
                  className="flex-1 px-3 py-2 text-xs border border-slate-200 rounded-xl outline-none focus:border-[#FF5A1F]"
                />
                <button
                  onClick={() => {
                    if (customLocationInput.trim()) {
                      setDeliveryLocation(customLocationInput.trim());
                      setCustomLocationInput('');
                      setShowLocationModal(false);
                      triggerToast(`Location updated!`);
                    }
                  }}
                  className="bg-[#FF5A1F] text-white text-xs font-bold px-4 py-2 rounded-xl cursor-pointer"
                >
                  Apply
                </button>
              </div>
            </div>
          </div>
        </div>
      )}

      {/* =====================================================================
          10. ORDERS HISTORY MODAL
      ====================================================================== */}
      {showOrdersModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4">
          <div className="bg-white rounded-2xl max-w-lg w-full overflow-hidden shadow-2xl">
            <div className="bg-[#131921] text-white px-5 py-4 flex items-center justify-between">
              <div className="flex items-center gap-2">
                <Package className="w-5 h-5 text-[#FF6B2C]" />
                <h3 className="font-bold text-sm">Your AshokB18_api Orders</h3>
              </div>
              <button
                onClick={() => setShowOrdersModal(false)}
                className="text-slate-300 hover:text-white cursor-pointer"
              >
                <X className="w-5 h-5" />
              </button>
            </div>
            <div className="p-5 space-y-3 max-h-[65vh] overflow-y-auto">
              {pastOrders.map((order) => (
                <div
                  key={order.id}
                  className="p-4 rounded-xl border border-slate-200 bg-slate-50 space-y-1.5"
                >
                  <div className="flex items-center justify-between text-xs">
                    <span className="font-extrabold text-slate-900">{order.id}</span>
                    <span className="px-2 py-0.5 rounded-full bg-emerald-100 text-emerald-700 font-bold">
                      {order.status}
                    </span>
                  </div>
                  <p className="text-xs text-slate-600">{order.items}</p>
                  <div className="flex items-center justify-between text-xs pt-1 text-slate-500">
                    <span>{order.date}</span>
                    <span className="font-extrabold text-slate-900">
                      Total: ${order.total.toFixed(2)}
                    </span>
                  </div>
                </div>
              ))}
            </div>
          </div>
        </div>
      )}

      {/* =====================================================================
          11. QUICK SIGN-IN MODAL
      ====================================================================== */}
      {showSignInModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4">
          <div className="bg-white rounded-2xl max-w-sm w-full overflow-hidden shadow-2xl">
            <div className="bg-[#131921] text-white px-5 py-4 flex items-center justify-between">
              <h3 className="font-bold text-sm">Sign in to AshokB18_api</h3>
              <button
                onClick={() => setShowSignInModal(false)}
                className="text-slate-300 hover:text-white cursor-pointer"
              >
                <X className="w-5 h-5" />
              </button>
            </div>
            <form
              onSubmit={(e) => {
                e.preventDefault();
                if (signInNameInput.trim()) {
                  setUserName(signInNameInput.trim());
                  setShowSignInModal(false);
                  triggerToast(`Welcome back, ${signInNameInput.trim()}!`);
                }
              }}
              className="p-5 space-y-4"
            >
              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1">
                  Your Display Name
                </label>
                <input
                  type="text"
                  required
                  value={signInNameInput}
                  onChange={(e) => setSignInNameInput(e.target.value)}
                  placeholder="e.g., Ashok B."
                  className="w-full px-3 py-2 text-sm border border-slate-200 rounded-xl outline-none focus:border-[#FF5A1F]"
                />
              </div>
              <button
                type="submit"
                className="w-full bg-[#FF5A1F] hover:bg-[#e54b12] text-white font-bold text-sm py-2.5 rounded-xl cursor-pointer"
              >
                Continue to AshokB18_api
              </button>
            </form>
          </div>
        </div>
      )}
    </div>
  );
}
