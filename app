
// ==============================
// DATA
// ==============================
const menuData = [
  { id:1, name:"Truffle Arancini", emoji:"🫓", cat:"starters", price:320, desc:"Crispy risotto balls stuffed with black truffle and mozzarella, served with aioli.", badge:"Chef's Pick", veg:true },
  { id:2, name:"Burrata Bruschetta", emoji:"🍅", cat:"starters", price:280, desc:"Creamy burrata on toasted sourdough with heirloom tomatoes and basil oil.", badge:"Veg", veg:true },
  { id:3, name:"Prawn Cocktail", emoji:"🦐", cat:"starters", price:420, desc:"Chilled tiger prawns with classic Marie Rose sauce and avocado.", badge:"", veg:false },
  { id:4, name:"Spicy Wings", emoji:"🍗", cat:"starters", price:350, desc:"Crispy chicken wings tossed in our signature sriracha-honey glaze.", badge:"Spicy 🌶", veg:false },
  { id:5, name:"Butter Chicken", emoji:"🍛", cat:"mains", price:490, desc:"Slow-cooked chicken in velvety tomato-cream sauce with warm naan.", badge:"Bestseller", veg:false },
  { id:6, name:"Paneer Makhani", emoji:"🧆", cat:"mains", price:390, desc:"Soft paneer cubes in rich makhani gravy, served with saffron rice.", badge:"Veg", veg:true },
  { id:7, name:"Lamb Rogan Josh", emoji:"🍲", cat:"mains", price:580, desc:"Tender slow-braised lamb in Kashmiri spices with charred naan.", badge:"Spicy 🌶", veg:false },
  { id:8, name:"Grilled Sea Bass", emoji:"🐟", cat:"mains", price:650, desc:"Pan-seared sea bass fillet with lemon caper butter and seasonal vegetables.", badge:"Premium", veg:false },
  { id:9, name:"Margherita Royale", emoji:"🍕", cat:"pizza", price:380, desc:"San Marzano tomato, fresh mozzarella, basil on wood-fired crust.", badge:"Veg", veg:true },
  { id:10, name:"Diavola", emoji:"🍕", cat:"pizza", price:450, desc:"Spicy salami, jalapeños, chilli oil, and smoked mozzarella.", badge:"Spicy 🌶", veg:false },
  { id:11, name:"BBQ Chicken", emoji:"🍕", cat:"pizza", price:480, desc:"Smoky BBQ base, grilled chicken, caramelised onions, and coriander.", badge:"", veg:false },
  { id:12, name:"Classic Smash Burger", emoji:"🍔", cat:"burgers", price:360, desc:"Double smashed beef patty, American cheese, pickles, and secret sauce.", badge:"Bestseller", veg:false },
  { id:13, name:"Crispy Chicken Burger", emoji:"🍔", cat:"burgers", price:320, desc:"Buttermilk fried chicken, slaw, sriracha mayo in a brioche bun.", badge:"", veg:false },
  { id:14, name:"Truffle Mushroom Burger", emoji:"🍔", cat:"burgers", price:340, desc:"Portobello patty, truffle mayo, gruyère, caramelised onions.", badge:"Veg", veg:true },
  { id:15, name:"Cacio e Pepe", emoji:"🍝", cat:"pasta", price:380, desc:"Roman classic with Pecorino Romano, Parmesan, and cracked black pepper.", badge:"Veg", veg:true },
  { id:16, name:"Penne Arrabbiata", emoji:"🍝", cat:"pasta", price:320, desc:"Spicy tomato sauce, garlic, olives, and fresh basil.", badge:"Spicy 🌶", veg:true },
  { id:17, name:"Spaghetti Bolognese", emoji:"🍝", cat:"pasta", price:420, desc:"Slow-cooked beef ragù with san marzano tomatoes and fresh pasta.", badge:"", veg:false },
  { id:18, name:"Chocolate Fondant", emoji:"🍫", cat:"desserts", price:280, desc:"Warm dark chocolate lava cake with vanilla bean ice cream.", badge:"Chef's Pick", veg:true },
  { id:19, name:"Tiramisu", emoji:"🍰", cat:"desserts", price:250, desc:"Classic Italian dessert with espresso-soaked ladyfingers and mascarpone.", badge:"Veg", veg:true },
  { id:20, name:"Gulab Jamun", emoji:"🟤", cat:"desserts", price:180, desc:"Soft milk-solid dumplings soaked in rose cardamom syrup.", badge:"Veg", veg:true },
  { id:21, name:"Virgin Mojito", emoji:"🍃", cat:"drinks", price:150, desc:"Fresh mint, lime, sugar, soda — the perfect refresher.", badge:"Veg", veg:true },
  { id:22, name:"Mango Lassi", emoji:"🥭", cat:"drinks", price:160, desc:"Thick creamy yogurt blended with Alphonso mangoes.", badge:"Veg", veg:true },
  { id:23, name:"Cold Brew Coffee", emoji:"☕", cat:"drinks", price:180, desc:"12-hour steeped cold brew served over ice with condensed milk.", badge:"", veg:true },
];

let cart = JSON.parse(localStorage.getItem('savoriaCart') || '{}');
let orders = JSON.parse(localStorage.getItem('savoriaOrders') || '[]');

// Sample historical orders if empty
if (orders.length === 0) {
  orders = [
    { id:'SAV-1001', items:[{name:'Butter Chicken',qty:1,price:490},{name:'Naan',qty:2,price:0}], total:560, status:'delivered', date:'Mar 28, 2026', time:'7:45 PM', address:'12 MG Road, Rajkot' },
    { id:'SAV-1002', items:[{name:'Margherita Royale',qty:1,price:380},{name:'Mango Lassi',qty:2,price:320}], total:700, status:'delivered', date:'Mar 25, 2026', time:'1:20 PM', address:'12 MG Road, Rajkot' },
  ];
  saveOrders();
}

function saveCart() { localStorage.setItem('savoriaCart', JSON.stringify(cart)); }
function saveOrders() { localStorage.setItem('savoriaOrders', JSON.stringify(orders)); }

// ==============================
// PAGE NAVIGATION
// ==============================
let currentPage = 'menu';
function showPage(page, btn, isMobile) {
  document.querySelectorAll('.page').forEach(p => p.classList.remove('active'));
  document.getElementById(page + 'Page').classList.add('active');

  // Update desktop nav
  document.querySelectorAll('#desktopNav .nav-btn').forEach(b => b.classList.remove('active'));
  // Update mobile nav
  document.querySelectorAll('.mobile-nav .mob-btn').forEach(b => b.classList.remove('active'));

  if (btn) btn.classList.add('active');

  currentPage = page;

  if (page === 'cart') renderCart();
  if (page === 'orders') renderOrders();
  if (page === 'tracking') renderTracking();
  if (page === 'bill') renderBillSelect();
  if (page === 'checkout') renderCheckoutSummary();
}

function toggleMobileMenu() {}

// ==============================
// MENU
// ==============================
let currentCat = 'all';
function filterCat(cat, btn) {
  currentCat = cat;
  document.querySelectorAll('.cat-btn').forEach(b => b.classList.remove('active'));
  btn.classList.add('active');
  renderMenu();
}

function renderMenu() {
  const grid = document.getElementById('menuGrid');
  const items = menuData.filter(i => currentCat === 'all' || i.cat === currentCat);
  grid.innerHTML = items.map(item => {
    const qty = cart[item.id] || 0;
    const badgeClass = item.veg ? 'veg' : item.badge.includes('🌶') ? 'spicy' : '';
    return `
      <div class="menu-card">
        <div class="card-img">${item.emoji}
          ${item.badge ? `<span class="card-badge ${badgeClass}">${item.badge}</span>` : ''}
        </div>
        <div class="card-body">
          <div class="card-name">${item.name}</div>
          <div class="card-desc">${item.desc}</div>
          <div class="card-footer">
            <div class="card-price">₹${item.price} <span>/ plate</span></div>
            ${qty === 0
              ? `<button class="add-btn" onclick="addToCart(${item.id})">+ Add</button>`
              : `<div class="qty-control">
                  <button class="qty-btn" onclick="changeQty(${item.id}, -1)">−</button>
                  <span class="qty-num">${qty}</span>
                  <button class="qty-btn" onclick="changeQty(${item.id}, 1)">+</button>
                </div>`
            }
          </div>
        </div>
      </div>`;
  }).join('');
}

function addToCart(id) {
  cart[id] = 1;
  saveCart(); updateBadge(); renderMenu();
  const item = menuData.find(i => i.id === id);
  showToast(`${item.emoji} ${item.name} added to cart`);
}

function changeQty(id, delta) {
  cart[id] = (cart[id] || 0) + delta;
  if (cart[id] <= 0) delete cart[id];
  saveCart(); updateBadge(); renderMenu();
}

function updateBadge() {
  const count = Object.values(cart).reduce((a,b) => a+b, 0);
  ['cartBadge','cartBadgeMob'].forEach(id => {
    const el = document.getElementById(id);
    if (count > 0) { el.textContent = count; el.classList.remove('hidden'); }
    else el.classList.add('hidden');
  });
}

// ==============================
// CART
// ==============================
function getCartItems() {
  return Object.entries(cart).map(([id, qty]) => {
    const item = menuData.find(i => i.id == id);
    return { ...item, qty };
  });
}

function getCartTotal() {
  const items = getCartItems();
  const subtotal = items.reduce((a, i) => a + i.price * i.qty, 0);
  const delivery = subtotal > 500 ? 0 : 49;
  const tax = Math.round(subtotal * 0.05);
  return { subtotal, delivery, tax, total: subtotal + delivery + tax };
}

function renderCart() {
  const content = document.getElementById('cartContent');
  const items = getCartItems();

  if (items.length === 0) {
    content.innerHTML = `<div class="empty-state">
      <div class="icon">🛒</div>
      <h3>Your cart is empty</h3>
      <p>Add some delicious items from our menu</p>
      <button onclick="showPage('menu', document.querySelector('#desktopNav .nav-btn'))">Browse Menu</button>
    </div>`;
    document.getElementById('cartHeaderSub').textContent = '0 items';
    return;
  }

  const { subtotal, delivery, tax, total } = getCartTotal();
  document.getElementById('cartHeaderSub').textContent = `${items.reduce((a,i)=>a+i.qty,0)} items`;

  content.innerHTML = `<div class="cart-layout">
    <div class="cart-items">
      ${items.map(item => `
        <div class="cart-item">
          <div class="cart-item-emoji">${item.emoji}</div>
          <div class="cart-item-info">
            <div class="cart-item-name">${item.name}</div>
            <div class="cart-item-price">₹${item.price} each · ₹${item.price * item.qty} total</div>
            <div class="cart-item-controls">
              <div class="qty-control">
                <button class="qty-btn" onclick="changeQtyCart(${item.id}, -1)">−</button>
                <span class="qty-num">${item.qty}</span>
                <button class="qty-btn" onclick="changeQtyCart(${item.id}, 1)">+</button>
              </div>
              <button class="remove-btn" onclick="removeFromCart(${item.id})">Remove</button>
            </div>
          </div>
        </div>`).join('')}
    </div>

    <div class="order-summary">
      <div class="summary-title">Order Summary</div>
      <div class="summary-row"><span>Subtotal</span><span>₹${subtotal}</span></div>
      <div class="summary-row"><span>Delivery</span><span>${delivery === 0 ? '<span style="color:var(--green)">Free</span>' : '₹'+delivery}</span></div>
      <div class="summary-row"><span>GST (5%)</span><span>₹${tax}</span></div>
      ${delivery === 0 ? '' : `<div style="font-size:12px;color:var(--green);margin-top:-6px;margin-bottom:8px;">Add ₹${500-subtotal} more for free delivery!</div>`}
      <div class="coupon-row">
        <input class="coupon-input" placeholder="Promo code" id="couponInput">
        <button class="coupon-btn" onclick="applyCoupon()">Apply</button>
      </div>
      <div id="discountRow" style="display:none;" class="summary-row" style="color:var(--green);">
        <span>Discount</span><span id="discountAmt" style="color:var(--green)"></span>
      </div>
      <div class="summary-row total"><span>Total</span><span>₹${total}</span></div>
      <button class="checkout-btn" onclick="goToCheckout()">Proceed to Checkout →</button>
      <div style="text-align:center;margin-top:12px;font-size:12px;color:var(--text-muted);">🔒 Secure & Encrypted Payment</div>
    </div>
  </div>`;
}

function changeQtyCart(id, delta) {
  cart[id] = (cart[id] || 0) + delta;
  if (cart[id] <= 0) delete cart[id];
  saveCart(); updateBadge(); renderCart();
}

function removeFromCart(id) {
  delete cart[id];
  saveCart(); updateBadge(); renderCart();
  showToast('Item removed from cart');
}

function applyCoupon() {
  const code = document.getElementById('couponInput').value.trim().toUpperCase();
  const valid = { 'SAVORIA20': 20, 'FIRST50': 50, 'TASTE10': 10 };
  if (valid[code]) {
    showToast(`🎉 Coupon applied! ${valid[code]}% off`);
  } else {
    showToast('❌ Invalid coupon code');
  }
}

function goToCheckout() {
  if (getCartItems().length === 0) { showToast('Your cart is empty!'); return; }
  showPage('checkout');
  document.querySelectorAll('#desktopNav .nav-btn').forEach(b => b.classList.remove('active'));
}

// ==============================
// CHECKOUT
// ==============================
function selectPay(el) {
  document.querySelectorAll('.pay-opt').forEach(p => p.classList.remove('selected'));
  el.classList.add('selected');
  const isCard = el.querySelector('.pay-name').textContent === 'Card';
  document.getElementById('cardFields').style.display = isCard ? 'grid' : 'none';
  document.getElementById('cardExpiry').style.display = isCard ? 'grid' : 'none';
}

function renderCheckoutSummary() {
  const { subtotal, delivery, tax, total } = getCartTotal();
  const items = getCartItems();
  document.getElementById('checkoutSummary').innerHTML = `
    <div class="summary-title">Order Summary</div>
    ${items.map(i => `<div class="summary-row"><span>${i.emoji} ${i.name} x${i.qty}</span><span>₹${i.price*i.qty}</span></div>`).join('')}
    <div class="summary-row"><span>Delivery</span><span>${delivery===0?'Free':'₹'+delivery}</span></div>
    <div class="summary-row"><span>GST</span><span>₹${tax}</span></div>
    <div class="summary-row total"><span>Total</span><span>₹${total}</span></div>`;
}

function placeOrder() {
  const name = document.getElementById('fname').value || 'Guest';
  const address = document.getElementById('address').value || '12 MG Road, Rajkot';
  const { total } = getCartTotal();
  const items = getCartItems();

  const orderId = 'SAV-' + (1000 + orders.length + 1);
  const now = new Date();
  const newOrder = {
    id: orderId,
    items: items.map(i => ({ name: i.name, qty: i.qty, price: i.price, emoji: i.emoji })),
    total,
    status: 'preparing',
    date: now.toLocaleDateString('en-IN', { month:'short', day:'numeric', year:'numeric' }),
    time: now.toLocaleTimeString('en-IN', { hour:'2-digit', minute:'2-digit' }),
    address,
    steps: [
      { label:'Order Received', time: now.toLocaleTimeString('en-IN',{hour:'2-digit',minute:'2-digit'}), done:true, active:false },
      { label:'Being Prepared', time: '', done:false, active:true },
      { label:'Out for Delivery', time:'', done:false, active:false },
      { label:'Delivered', time:'', done:false, active:false }
    ]
  };

  orders.unshift(newOrder);
  saveOrders();
  cart = {};
  saveCart();
  updateBadge();

  document.getElementById('successOrderId').textContent = 'Order ID: ' + orderId;
  document.getElementById('successOverlay').classList.add('show');
}

function closeSuccess() {
  document.getElementById('successOverlay').classList.remove('show');
  showPage('tracking');
  document.getElementById('trackInput').value = orders[0]?.id || '';
  renderTracking();
}

// ==============================
// ORDER HISTORY
// ==============================
let orderFilter = 'all';
function filterOrders(status, btn) {
  orderFilter = status;
  document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
  btn.classList.add('active');
  renderOrders();
}

function renderOrders() {
  const grid = document.getElementById('ordersGrid');
  const filtered = orders.filter(o => orderFilter === 'all' || o.status === orderFilter);

  if (filtered.length === 0) {
    grid.innerHTML = `<div class="empty-state">
      <div class="icon">📋</div>
      <h3>No orders found</h3>
      <p>Your orders will appear here after you place one</p>
    </div>`;
    return;
  }

  grid.innerHTML = filtered.map(order => `
    <div class="history-card">
      <div class="history-header">
        <div>
          <div class="history-order-id">${order.id}</div>
          <div class="history-order-date">${order.date} · ${order.time}</div>
        </div>
        <span class="status-pill ${order.status}">${order.status === 'preparing' ? '⏳ Preparing' : order.status === 'delivered' ? '✅ Delivered' : '❌ Cancelled'}</span>
      </div>
      <div class="history-items">
        ${order.items.map(i => `<span class="history-item-pill">${i.emoji||'🍽'} ${i.name} x${i.qty}</span>`).join('')}
      </div>
      <div class="history-footer">
        <div class="history-total">₹${order.total}</div>
        <div style="display:flex;gap:8px;">
          ${order.status === 'preparing' ? `<button class="reorder-btn" onclick="trackFromHistory('${order.id}')">Track Order</button>` : ''}
          <button class="reorder-btn" onclick="reorder('${order.id}')">Reorder</button>
          <button class="reorder-btn" onclick="viewBill('${order.id}')">View Bill</button>
        </div>
      </div>
    </div>`).join('');
}

function reorder(orderId) {
  const order = orders.find(o => o.id === orderId);
  if (!order) return;
  order.items.forEach(item => {
    const found = menuData.find(m => m.name === item.name);
    if (found) cart[found.id] = (cart[found.id] || 0) + item.qty;
  });
  saveCart(); updateBadge();
  showToast('🛒 Items added to cart!');
}

function trackFromHistory(orderId) {
  showPage('tracking');
  document.getElementById('trackInput').value = orderId;
  trackOrder();
}

function viewBill(orderId) {
  showPage('bill');
  renderBillSelect(orderId);
}

// ==============================
// TRACKING
// ==============================
function renderTracking() {
  const result = document.getElementById('trackingResult');
  if (orders.length === 0) {
    result.innerHTML = `<div class="empty-state"><div class="icon">🚴</div><h3>No orders to track</h3><p>Place an order first</p></div>`;
  }
}

function trackOrder() {
  const orderId = document.getElementById('trackInput').value.trim().toUpperCase();
  const order = orders.find(o => o.id === orderId);
  const result = document.getElementById('trackingResult');

  if (!order) {
    result.innerHTML = `<div class="tracking-card" style="text-align:center;padding:40px;">
      <div style="font-size:48px;margin-bottom:12px;">🔍</div>
      <h3 style="font-family:'Playfair Display',serif;color:var(--cream-dim);">Order not found</h3>
      <p style="color:var(--text-muted);margin-top:8px;">Check the order ID and try again</p>
    </div>`;
    return;
  }

  const steps = order.steps || [
    { label:'Order Received', desc:'Your order has been confirmed', time: order.time, done:true, active:false },
    { label:'Being Prepared', desc:'Our chefs are crafting your meal', time:'', done:order.status!=='preparing', active:order.status==='preparing' },
    { label:'Out for Delivery', desc:'Your order is on the way', time:'', done:false, active:false },
    { label:'Delivered', desc:'Enjoy your meal!', time:'', done:order.status==='delivered', active:false }
  ];

  result.innerHTML = `
    <div class="tracking-card">
      <div class="track-order-id">Order ID · ${order.id}</div>
      <div class="track-order-name">${order.items.map(i=>`${i.emoji||'🍽'}${i.name}`).join(', ')}</div>
      <div class="track-steps">
        ${steps.map((step, i) => `
          <div class="track-step">
            <div class="step-dot ${step.done?'done':''} ${step.active?'active':''}">
              ${step.done ? '✓' : step.active ? '●' : (i+1)}
            </div>
            <div class="step-info">
              <h4 style="color:${step.done||step.active?'var(--cream)':'var(--text-muted)'};">${step.label}</h4>
              <p>${step.desc || ''}</p>
              ${step.time ? `<div class="step-time">⏱ ${step.time}</div>` : ''}
            </div>
          </div>`).join('')}
      </div>
      <div class="eta-badge">
        🕐 ${order.status === 'delivered' ? 'Delivered at ' + order.time : 'Estimated delivery: 30-45 minutes'}
      </div>
    </div>`;
}

// ==============================
// BILL
// ==============================
function renderBillSelect(selectId) {
  const sel = document.getElementById('billOrderSelect');
  if (!orders.length) {
    sel.innerHTML = '<option>No orders yet</option>';
    document.getElementById('billContent').innerHTML = `<div class="empty-state"><div class="icon">🧾</div><h3>No orders found</h3><p>Place an order to view your bill</p></div>`;
    return;
  }
  sel.innerHTML = orders.map(o => `<option value="${o.id}" ${selectId===o.id?'selected':''}>${o.id} — ₹${o.total} (${o.date})</option>`).join('');
  if (selectId) sel.value = selectId;
  renderBill();
}

function renderBill() {
  const orderId = document.getElementById('billOrderSelect').value;
  const order = orders.find(o => o.id === orderId);
  if (!order) return;

  const subtotal = order.items.reduce((a,i) => a + i.price*i.qty, 0);
  const delivery = subtotal > 500 ? 0 : 49;
  const tax = Math.round(subtotal * 0.05);
  const total = order.total;

  document.getElementById('billContent').innerHTML = `
    <div class="receipt">
      <div class="receipt-header">
        <div class="receipt-logo">Savoria</div>
        <div class="receipt-tagline">Fine Dining Experience</div>
        <div style="margin-top:16px;font-size:13px;color:var(--cream-dim);">${order.date} · ${order.time}</div>
        <div style="font-size:12px;color:var(--text-muted);margin-top:4px;">Order ID: ${order.id}</div>
      </div>
      <div class="receipt-body" style="padding-top:36px;">
        <div style="font-family:'Playfair Display',serif;font-size:13px;color:var(--text-muted);text-transform:uppercase;letter-spacing:2px;margin-bottom:12px;">Items Ordered</div>
        ${order.items.map(i => `
          <div class="receipt-row">
            <span>${i.emoji||'🍽'} ${i.name} × ${i.qty}</span>
            <span>₹${i.price * i.qty}</span>
          </div>`).join('')}
        <hr class="receipt-divider">
        <div class="receipt-row"><span>Subtotal</span><span>₹${subtotal}</span></div>
        <div class="receipt-row"><span>Delivery Charge</span><span>${delivery===0?'Free':'₹'+delivery}</span></div>
        <div class="receipt-row"><span>GST (5%)</span><span>₹${tax}</span></div>
        <div class="receipt-row total"><span>Total Paid</span><span>₹${total}</span></div>
      </div>
      <div class="receipt-footer">
        <div class="thank-you">Thank you for dining with us!</div>
        <p>Savoria Fine Dining · Rajkot, Gujarat<br>support@savoria.in · +91 98765 00000<br>GSTIN: 24ABCDE1234F1Z5</p>
      </div>
    </div>
    <div class="bill-actions">
      <button class="bill-action-btn primary" onclick="window.print()">🖨 Print Receipt</button>
      <button class="bill-action-btn secondary" onclick="showToast('📩 Receipt sent to your email!')">📧 Email Receipt</button>
    </div>`;
}

// ==============================
// TOAST
// ==============================
let toastTimer;
function showToast(msg) {
  const t = document.getElementById('toast');
  t.textContent = msg;
  t.classList.add('show');
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => t.classList.remove('show'), 2500);
}

// ==============================
// INIT
// ==============================
renderMenu();
updateBadge();
