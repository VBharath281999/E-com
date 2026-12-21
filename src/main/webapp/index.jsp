
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>NexusShop — Modern E-Commerce</title>

  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Poppins:wght@600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

  <style>
    :root {
      --bg: #f7f8fc;
      --primary: #171b35;
      --accent: #6c63ff;
      --muted: #747b91;
      --card: #fff;
      --surface: #f0f1fa;
      --success: #18a879;
      --radius: 18px;
      --container: 1200px;
    }

    * { box-sizing: border-box; }

    html { scroll-behavior: smooth; }

    body {
      margin: 0;
      font-family: Inter, sans-serif;
      color: var(--primary);
      background: var(--bg);
      line-height: 1.5;
    }

    a { color: inherit; text-decoration: none; }

    button, input { font: inherit; }

    .container {
      width: 100%;
      max-width: var(--container);
      margin: auto;
      padding: 0 20px;
    }

    /* HEADER */
    header {
      position: sticky;
      top: 0;
      z-index: 100;
      background: rgba(255,255,255,.95);
      backdrop-filter: blur(12px);
      box-shadow: 0 2px 18px rgba(20,20,50,.05);
    }

    .header-inner {
      min-height: 76px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 20px;
    }

    .brand {
      font-family: Poppins, sans-serif;
      font-size: 25px;
      font-weight: 800;
      white-space: nowrap;
    }

    .brand span { color: var(--accent); }

    nav ul {
      display: flex;
      align-items: center;
      gap: 25px;
      list-style: none;
      padding: 0;
      margin: 0;
    }

    nav a {
      font-size: 14px;
      font-weight: 600;
      transition: color .2s;
    }

    nav a:hover { color: var(--accent); }

    .search {
      display: flex;
      align-items: center;
      gap: 9px;
      background: var(--surface);
      padding: 11px 15px;
      border-radius: 30px;
      width: 240px;
    }

    .search input {
      border: 0;
      outline: 0;
      background: transparent;
      width: 100%;
      min-width: 0;
    }

    .header-actions {
      display: flex;
      align-items: center;
      gap: 16px;
    }

    .icon-btn {
      border: 0;
      background: transparent;
      color: var(--primary);
      cursor: pointer;
      font-size: 19px;
      position: relative;
    }

    .cart-count {
      position: absolute;
      top: -10px;
      right: -11px;
      background: var(--accent);
      color: white;
      border-radius: 50%;
      min-width: 19px;
      height: 19px;
      display: grid;
      place-items: center;
      font-size: 11px;
      font-weight: 700;
    }

    .mobile-toggle {
      display: none;
      border: 0;
      background: transparent;
      font-size: 22px;
      cursor: pointer;
    }

    /* HERO */
    .hero {
      min-height: 470px;
      display: flex;
      align-items: center;
      color: white;
      background:
        linear-gradient(90deg, rgba(17,20,48,.88), rgba(17,20,48,.25)),
        url("https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1600&q=85") center/cover;
      border-radius: 0 0 25px 25px;
    }

    .hero-content { max-width: 650px; }

    .eyebrow {
      color: #d5d1ff;
      font-size: 13px;
      font-weight: 700;
      letter-spacing: 2px;
      text-transform: uppercase;
    }

    .hero h1 {
      font-family: Poppins, sans-serif;
      font-size: clamp(36px, 5vw, 58px);
      line-height: 1.12;
      margin: 14px 0;
    }

    .hero p {
      color: #ececff;
      max-width: 520px;
      margin-bottom: 28px;
    }

    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: 9px;
      border: 0;
      border-radius: 30px;
      padding: 13px 22px;
      font-weight: 700;
      cursor: pointer;
      transition: .2s;
    }

    .btn-primary {
      background: var(--accent);
      color: white;
    }

    .btn-primary:hover {
      background: #554be9;
      transform: translateY(-2px);
    }

    .btn-light {
      background: white;
      color: var(--primary);
    }

    /* GENERAL SECTIONS */
    .section { padding: 65px 0; }

    .section-heading {
      text-align: center;
      margin-bottom: 32px;
    }

    .section-heading h2 {
      font-family: Poppins, sans-serif;
      font-size: 30px;
      margin: 0 0 8px;
    }

    .section-heading p {
      color: var(--muted);
      margin: 0;
    }

    .grid {
      display: grid;
      gap: 22px;
    }

    /* CATEGORIES */
    .categories {
      grid-template-columns: repeat(6, 1fr);
    }

    .cat-card {
      background: white;
      padding: 25px 12px;
      border-radius: var(--radius);
      text-align: center;
      box-shadow: 0 7px 25px rgba(30,30,70,.05);
      transition: .25s;
    }

    .cat-card:hover {
      transform: translateY(-7px);
      box-shadow: 0 15px 35px rgba(50,40,120,.12);
    }

    .cat-card .icon {
      width: 58px;
      height: 58px;
      margin: auto auto 12px;
      display: grid;
      place-items: center;
      border-radius: 18px;
      background: #efedff;
      color: var(--accent);
      font-size: 24px;
    }

    .cat-card h4 {
      margin: 0;
      font-size: 14px;
    }

    /* PRODUCTS */
    .products {
      grid-template-columns: repeat(4, 1fr);
    }

    .product {
      background: white;
      border-radius: var(--radius);
      overflow: hidden;
      box-shadow: 0 7px 25px rgba(30,30,70,.05);
      transition: .25s;
    }

    .product:hover {
      transform: translateY(-6px);
      box-shadow: 0 16px 35px rgba(30,30,70,.12);
    }

    .product-image {
      position: relative;
      overflow: hidden;
      background: #eeeef5;
    }

    .product img {
      width: 100%;
      height: 220px;
      object-fit: cover;
      display: block;
      transition: transform .4s;
    }

    .product:hover img { transform: scale(1.06); }

    .product-tag {
      position: absolute;
      top: 13px;
      left: 13px;
      background: var(--accent);
      color: white;
      padding: 5px 10px;
      border-radius: 20px;
      font-size: 11px;
      font-weight: 700;
    }

    .wish-btn {
      position: absolute;
      top: 12px;
      right: 12px;
      border: 0;
      width: 36px;
      height: 36px;
      border-radius: 50%;
      background: white;
      color: var(--primary);
      cursor: pointer;
    }

    .wish-btn.active { color: #ed4775; }

    .product-body { padding: 17px; }

    .product h3 {
      font-size: 15px;
      margin: 0 0 8px;
    }

    .rating {
      color: #f4b400;
      font-size: 13px;
      margin-bottom: 10px;
    }

    .price-row {
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 8px;
    }

    .price {
      font-size: 18px;
      font-weight: 800;
    }

    .old-price {
      color: #9a9aab;
      text-decoration: line-through;
      font-size: 13px;
      margin-left: 5px;
    }

    .add-btn {
      width: 100%;
      margin-top: 14px;
      border: 0;
      border-radius: 10px;
      padding: 11px;
      background: var(--primary);
      color: white;
      font-weight: 700;
      cursor: pointer;
      transition: .2s;
    }

    .add-btn:hover { background: var(--accent); }

    /* DEAL */
    .deal {
      display: flex;
      align-items: center;
      overflow: hidden;
      background: #eeedff;
      border-radius: 22px;
    }

    .deal img {
      width: 50%;
      height: 350px;
      object-fit: cover;
    }

    .deal-content { padding: 40px; flex: 1; }

    .deal-content h2 {
      font-family: Poppins, sans-serif;
      font-size: 32px;
      margin: 10px 0;
    }

    .deal-content p { color: var(--muted); }

    .timer {
      display: flex;
      gap: 10px;
      margin: 22px 0;
    }

    .time-box {
      min-width: 65px;
      padding: 10px;
      text-align: center;
      color: white;
      background: var(--primary);
      border-radius: 10px;
    }

    .time-box strong {
      display: block;
      font-size: 20px;
    }

    .time-box small { font-size: 10px; }

    /* TESTIMONIALS */
    .testimonials {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 20px;
    }

    .testimonial {
      background: white;
      border-radius: var(--radius);
      padding: 25px;
      box-shadow: 0 7px 25px rgba(30,30,70,.05);
    }

    .testimonial .stars { color: #f4b400; }

    .testimonial p {
      color: var(--muted);
      font-size: 14px;
    }

    .customer {
      display: flex;
      align-items: center;
      gap: 12px;
      margin-top: 18px;
    }

    .avatar {
      width: 42px;
      height: 42px;
      border-radius: 50%;
      background: #e9e6ff;
      color: var(--accent);
      display: grid;
      place-items: center;
      font-weight: 800;
    }

    /* NEWSLETTER */
    .newsletter {
      background: var(--primary);
      color: white;
      padding: 45px 25px;
      border-radius: 22px;
      text-align: center;
    }

    .newsletter h2 {
      font-family: Poppins, sans-serif;
      margin: 0 0 8px;
    }

    .newsletter p { color: #c6c8dc; }

    .newsletter form {
      display: flex;
      justify-content: center;
      gap: 10px;
      flex-wrap: wrap;
      margin-top: 20px;
    }

    .newsletter input {
      width: 330px;
      max-width: 100%;
      border: 0;
      border-radius: 30px;
      padding: 13px 18px;
      outline: none;
    }

    /* FOOTER */
    footer {
      margin-top: 60px;
      padding: 45px 0;
      background: white;
      color: var(--muted);
    }

    .footer-grid {
      display: grid;
      grid-template-columns: 2fr 1fr 1fr 1fr;
      gap: 30px;
    }

    footer h3, footer h4 { color: var(--primary); }

    footer ul {
      list-style: none;
      padding: 0;
      line-height: 2.2;
    }

    footer a:hover { color: var(--accent); }

    .copyright {
      border-top: 1px solid #eee;
      padding-top: 20px;
      margin-top: 30px;
      text-align: center;
      font-size: 13px;
    }

    /* MOBILE */
    @media (max-width: 1000px) {
      .categories { grid-template-columns: repeat(3, 1fr); }
      .products { grid-template-columns: repeat(2, 1fr); }
      nav { display: none; }
      nav.open {
        display: block;
        position: absolute;
        top: 76px;
        left: 0;
        right: 0;
        background: white;
        padding: 20px;
        box-shadow: 0 10px 20px rgba(0,0,0,.08);
      }
      nav.open ul {
        flex-direction: column;
        align-items: flex-start;
      }
      .mobile-toggle { display: block; }
    }

    @media (max-width: 650px) {
      .search { display: none; }
      .hero { min-height: 400px; }
      .hero h1 { font-size: 36px; }
      .categories { grid-template-columns: repeat(2, 1fr); }
      .products { grid-template-columns: 1fr; }
      .deal { flex-direction: column; }
      .deal img { width: 100%; height: 230px; }
      .deal-content { padding: 25px; }
      .testimonials { grid-template-columns: 1fr; }
      .footer-grid { grid-template-columns: 1fr 1fr; }
    }
  </style>
</head>

<body>

<header>
  <div class="container header-inner">
    <a href="#" class="brand">Nexus<span>Shop.</span></a>

    <nav id="mainNav">
      <ul>
        <li><a href="#home">Home</a></li>
        <li><a href="#categories">Categories</a></li>
        <li><a href="#products">Shop</a></li>
        <li><a href="#deal">Deals</a></li>
        <li><a href="#contact">Contact</a></li>
      </ul>
    </nav>

    <div class="search">
      <i class="fa fa-search"></i>
      <input type="search" id="searchInput" placeholder="Search products...">
    </div>

    <div class="header-actions">
      <button class="icon-btn" aria-label="Shopping cart">
        <i class="fa fa-shopping-bag"></i>
        <span class="cart-count" id="cartCount">0</span>
      </button>
      <button class="mobile-toggle" id="mobileToggle" aria-label="Toggle menu">
        <i class="fa fa-bars"></i>
      </button>
    </div>
  </div>
</header>

<main>
  <!-- HERO -->
  <section class="hero" id="home">
    <div class="container">
      <div class="hero-content">
        <span class="eyebrow">New season collection</span>
        <h1>Discover Your<br>Next Favorite Thing.</h1>
        <p>
          Explore the latest trends, discover quality products and enjoy
          an effortless shopping experience with NexusShop.
        </p>
        <a href="#products" class="btn btn-primary">
          Shop Now <i class="fa fa-arrow-right"></i>
        </a>
      </div>
    </div>
  </section>

  <!-- CATEGORIES -->
  <section class="section" id="categories">
    <div class="container">
      <div class="section-heading">
        <h2>Shop by Category</h2>
        <p>Find exactly what you are looking for.</p>
      </div>

      <div class="grid categories">
        <a class="cat-card" href="#products">
          <div class="icon"><i class="fa fa-mobile-screen"></i></div>
          <h4>Electronics</h4>
        </a>
        <a class="cat-card" href="#products">
          <div class="icon"><i class="fa fa-shirt"></i></div>
          <h4>Fashion</h4>
        </a>
        <a class="cat-card" href="#products">
          <div class="icon"><i class="fa fa-couch"></i></div>
          <h4>Home & Living</h4>
        </a>
        <a class="cat-card" href="#products">
          <div class="icon"><i class="fa fa-clock"></i></div>
          <h4>Accessories</h4>
        </a>
        <a class="cat-card" href="#products">
          <div class="icon"><i class="fa fa-heart"></i></div>
          <h4>Beauty</h4>
        </a>
        <a class="cat-card" href="#products">
          <div class="icon"><i class="fa fa-basketball"></i></div>
          <h4>Sports</h4>
        </a>
      </div>
    </div>
  </section>

  <!-- PRODUCTS -->
  <section class="section" id="products">
    <div class="container">
      <div class="section-heading">
        <h2>Featured Products</h2>
        <p>Our most popular picks, selected for you.</p>
      </div>

      <div class="grid products" id="productGrid">

        <article class="product">
          <div class="product-image">
            <img loading="lazy" src="https://images.unsplash.com/photo-1505740420928-5e560c06d30e?auto=format&fit=crop&w=700&q=80" alt="Wireless headphones">
            <span class="product-tag">Popular</span>
            <button class="wish-btn" aria-label="Add headphones to wishlist"><i class="fa fa-heart"></i></button>
          </div>
          <div class="product-body">
            <h3>Wireless Headphones</h3>
            <div class="rating">★★★★★ <span>(4.8)</span></div>
            <div class="price-row">
              <div><span class="price">₹2,499</span><span class="old-price">₹3,499</span></div>
            </div>
            <button class="add-btn">Add to Cart</button>
          </div>
        </article>

        <article class="product">
          <div class="product-image">
            <img loading="lazy" src="https://images.unsplash.com/photo-1523275335684-37898b6baf30?auto=format&fit=crop&w=700&q=80" alt="Smart watch">
            <span class="product-tag">Sale</span>
            <button class="wish-btn" aria-label="Add watch to wishlist"><i class="fa fa-heart"></i></button>
          </div>
          <div class="product-body">
            <h3>Classic Smart Watch</h3>
            <div class="rating">★★★★★ <span>(4.7)</span></div>
            <div class="price-row">
              <div><span class="price">₹3,199</span><span class="old-price">₹4,299</span></div>
            </div>
            <button class="add-btn">Add to Cart</button>
          </div>
        </article>

        <article class="product">
          <div class="product-image">
            <img loading="lazy" src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=700&q=80" alt="Red sports shoes">
            <span class="product-tag">Trending</span>
            <button class="wish-btn" aria-label="Add shoes to wishlist"><i class="fa fa-heart"></i></button>
          </div>
          <div class="product-body">
            <h3>Sport Running Shoes</h3>
            <div class="rating">★★★★★ <span>(4.9)</span></div>
            <div class="price-row">
              <div><span class="price">₹2,899</span><span class="old-price">₹3,799</span></div>
            </div>
            <button class="add-btn">Add to Cart</button>
          </div>
        </article>

        <article class="product">
          <div class="product-image">
            <img loading="lazy" src="https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f?auto=format&fit=crop&w=700&q=80" alt="Camera">
            <span class="product-tag">New</span>
            <button class="wish-btn" aria-label="Add camera to wishlist"><i class="fa fa-heart"></i></button>
          </div>
          <div class="product-body">
            <h3>Digital Camera</h3>
            <div class="rating">★★★★★ <span>(4.6)</span></div>
            <div class="price-row">
              <div><span class="price">₹5,499</span><span class="old-price">₹6,499</span></div>
            </div>
            <button class="add-btn">Add to Cart</button>
          </div>
        </article>

      </div>
    </div>
  </section>

  <!-- DEAL -->
  <section class="section" id="deal">
    <div class="container">
      <div class="deal">
        <img loading="lazy" src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=1000&q=80" alt="Featured sneaker deal">
        <div class="deal-content">
          <span class="eyebrow">Limited time offer</span>
          <h2>Big Style.<br>Better Prices.</h2>
          <p>Get amazing deals on selected products. Shop your favorites before the offer ends.</p>
          <div class="timer">
            <div class="time-box"><strong id="hours">08</strong><small>HOURS</small></div>
            <div class="time-box"><strong id="minutes">24</strong><small>MINUTES</small></div>
            <div class="time-box"><strong id="seconds">59</strong><small>SECONDS</small></div>
          </div>
          <a href="#products" class="btn btn-primary">Explore Deals</a>
        </div>
      </div>
    </div>
  </section>

  <!-- TESTIMONIALS -->
  <section class="section">
    <div class="container">
      <div class="section-heading">
        <h2>What Our Customers Say</h2>
        <p>Real feedback from happy shoppers.</p>
      </div>

      <div class="testimonials">
        <article class="testimonial">
          <div class="stars">★★★★★</div>
          <p>"Great products and a smooth shopping experience. My order arrived quickly and was exactly what I expected."</p>
          <div class="customer">
            <div class="avatar">A</div>
            <div><strong>Alex Morgan</strong><br><small>Verified Customer</small></div>
          </div>
        </article>

        <article class="testimonial">
          <div class="stars">★★★★★</div>
          <p>"The website is easy to use and the product quality is excellent. I will definitely shop here again."</p>
          <div class="customer">
            <div class="avatar">S</div>
            <div><strong>Sophia Lee</strong><br><small>Verified Customer</small></div>
          </div>
        </article>

        <article class="testimonial">
          <div class="stars">★★★★★</div>
          <p>"Fantastic deals and helpful service. Finding what I needed was simple and checkout was straightforward."</p>
          <div class="customer">
            <div class="avatar">J</div>
            <div><strong>James Wilson</strong><br><small>Verified Customer</small></div>
          </div>
        </article>
      </div>
    </div>
  </section>

  <!-- NEWSLETTER -->
  <section class="section" id="contact">
    <div class="container">
      <div class="newsletter">
        <h2>Join the NexusShop Community</h2>
        <p>Subscribe to receive updates, special offers and new arrivals.</p>
        <form id="newsletterForm">
          <input type="email" id="emailInput" placeholder="Enter your email address" required>
          <button class="btn btn-primary" type="submit">Subscribe</button>
        </form>
        <p id="newsletterMessage" aria-live="polite"></p>
      </div>
    </div>
  </section>
</main>

<!-- FOOTER -->
<footer>
  <div class="container">
    <div class="footer-grid">
      <div>
        <a href="#" class="brand">Nexus<span>Shop.</span></a>
        <p>Your destination for quality products, everyday essentials and great deals.</p>
      </div>

      <div>
        <h4>Quick Links</h4>
        <ul>
          <li><a href="#home">Home</a></li>
          <li><a href="#categories">Categories</a></li>
          <li><a href="#products">Products</a></li>
          <li><a href="#deal">Deals</a></li>
        </ul>
      </div>

      <div>
        <h4>Customer Care</h4>
        <ul>
          <li><a href="#contact">Contact Us</a></li>
          <li><a href="#contact">Shipping Info</a></li>
          <li><a href="#contact">Returns</a></li>
          <li><a href="#contact">FAQs</a></li>
        </ul>
      </div>

      <div>
        <h4>Follow Us</h4>
        <ul>
          <li><a href="#"><i class="fab fa-instagram"></i> Instagram</a></li>
          <li><a href="#"><i class="fab fa-facebook"></i> Facebook</a></li>
          <li><a href="#"><i class="fab fa-twitter"></i> Twitter</a></li>
        </ul>
      </div>
    </div>

    <div class="copyright">
      © 2026 NexusShop. All rights reserved.
    </div>
  </div>
</footer>

<script>
  // Mobile navigation
  const mobileToggle = document.getElementById("mobileToggle");
  const mainNav = document.getElementById("mainNav");

  mobileToggle.addEventListener("click", () => {
    mainNav.classList.toggle("open");
  });

  // Shopping cart counter
  let cartCount = 0;
  const cartCountElement = document.getElementById("cartCount");

  document.querySelectorAll(".add-btn").forEach(button => {
    button.addEventListener("click", () => {
      cartCount++;
      cartCountElement.textContent = cartCount;

      button.textContent = "Added!";
      setTimeout(() => {
        button.textContent = "Add to Cart";
      }, 900);
    });
  });

  // Wishlist buttons
  document.querySelectorAll(".wish-btn").forEach(button => {
    button.addEventListener("click", () => {
      button.classList.toggle("active");
      const icon = button.querySelector("i");

      if (button.classList.contains("active")) {
        icon.classList.remove("fa-heart");
        icon.classList.add("fa-solid", "fa-heart");
      } else {
        icon.classList.remove("fa-solid");
        icon.classList.add("fa-heart");
      }
    });
  });

  // Product search
  const searchInput = document.getElementById("searchInput");
  const products = document.querySelectorAll(".product");

  searchInput.addEventListener("input", () => {
    const searchTerm = searchInput.value.toLowerCase().trim();

    products.forEach(product => {
      const productName = product.querySelector("h3").textContent.toLowerCase();
      product.style.display = productName.includes(searchTerm) ? "" : "none";
    });
  });

  // Newsletter form
  document.getElementById("newsletterForm").addEventListener("submit", event => {
    event.preventDefault();

    const email = document.getElementById("emailInput").value;
    document.getElementById("newsletterMessage").textContent =
      "Thank you for subscribing!";

    event.target.reset();
  });

  // Deal countdown
  let remainingSeconds = (8 * 60 * 60) + (24 * 60) + 59;

  function updateCountdown() {
    const hours = Math.floor(remainingSeconds / 3600);
    const minutes = Math.floor((remainingSeconds % 3600) / 60);
    const seconds = remainingSeconds % 60;

    document.getElementById("hours").textContent = String(hours).padStart(2, "0");
    document.getElementById("minutes").textContent = String(minutes).padStart(2, "0");
    document.getElementById("seconds").textContent = String(seconds).padStart(2, "0");

    if (remainingSeconds > 0) remainingSeconds--;
  }

  updateCountdown();
  setInterval(updateCountdown, 1000);
</script>

</body>
</html>
