// Catalogo de vinhos
const WINES = [
  {
    id: 1,
    name: "Agnello Cabernet Sauvignon",
    grape: "Cabernet Sauvignon",
    type: "Tinto",
    region: "Vale dos Vinhedos",
    vintage: "2019",
    body: "Encorpado",
    price: 189.0,
    originalPrice: 220.0,
    rating: 4.5,
    image: "assets/wine-cabernet.png",
    occasion: ["Jantar romantico", "Evento especial"],
    pairing: ["Carne vermelha", "Queijos"],
    description:
      "Notas de frutas vermelhas maduras, especiarias e final aveludado. Ideal para carnes vermelhas e momentos especiais.",
    temperature: "16°C - 18°C",
  },
  {
    id: 2,
    name: "Miolo Malbec Reserva",
    grape: "Malbec",
    type: "Tinto",
    region: "Serra Gaucha",
    vintage: "2020",
    body: "Encorpado",
    price: 240.0,
    originalPrice: 260.0,
    rating: 3.5,
    image: "assets/wine-malbec.png",
    occasion: ["Evento especial", "Degustacao"],
    pairing: ["Carne vermelha", "Massas leves"],
    description:
      "Um Malbec robusto, com taninos macios e notas de ameixa, chocolate e tabaco. Elegancia em cada gole.",
    temperature: "16°C - 18°C",
  },
  {
    id: 3,
    name: "Aurora Chardonnay Estate",
    grape: "Chardonnay",
    type: "Branco",
    region: "Campanha Gaucha",
    vintage: "2022",
    body: "Medio",
    price: 145.0,
    originalPrice: null,
    rating: 5.0,
    image: "assets/wine-chardonnay.png",
    occasion: ["Almoco em familia", "Dia a dia"],
    pairing: ["Peixes", "Frutos do mar", "Massas leves"],
    description:
      "Frescor tropical com notas de pessego e baunilha. Acidez equilibrada e final limpo.",
    temperature: "8°C - 10°C",
  },
  {
    id: 4,
    name: "Salton Pinot Noir Premium",
    grape: "Pinot Noir",
    type: "Tinto",
    region: "Serra Gaucha",
    vintage: "2021",
    body: "Leve",
    price: 180.0,
    originalPrice: null,
    rating: 4.5,
    image: "assets/wine-pinot.png",
    occasion: ["Jantar romantico", "Presente"],
    pairing: ["Carne branca", "Peixes", "Queijos"],
    description:
      "Delicado e aromatico, com cereja, framboesa e notas florais. Perfeito para quem aprecia elegancia.",
    temperature: "14°C - 16°C",
  },
  {
    id: 5,
    name: "Agnello Reserva Especial",
    grape: "Cabernet Sauvignon",
    type: "Tinto",
    region: "Vale dos Vinhedos",
    vintage: "2018",
    body: "Encorpado",
    price: 320.0,
    originalPrice: 380.0,
    rating: 5.0,
    image: "assets/wine-cabernet.png",
    occasion: ["Evento especial", "Presente", "Degustacao"],
    pairing: ["Carne vermelha", "Queijos"],
    description:
      "Nossa safra mais premiada. Envelhecido 18 meses em carvalho frances. Complexo, profundo e memoravel.",
    temperature: "16°C - 18°C",
  },
  {
    id: 6,
    name: "Casa Perini Merlot",
    grape: "Merlot",
    type: "Tinto",
    region: "Serra Gaucha",
    vintage: "2021",
    body: "Medio",
    price: 130.0,
    originalPrice: 160.0,
    rating: 4.0,
    image: "assets/wine-malbec.png",
    occasion: ["Dia a dia", "Almoco em familia"],
    pairing: ["Massas leves", "Carne branca", "Queijos"],
    description:
      "Merlot suave e frutado, com taninos sedosos. Uma escolha versatil para o dia a dia.",
    temperature: "14°C - 16°C",
  },
  {
    id: 7,
    name: "Miolo Sauvignon Blanc",
    grape: "Sauvignon Blanc",
    type: "Branco",
    region: "Campanha Gaucha",
    vintage: "2023",
    body: "Leve",
    price: 95.0,
    originalPrice: null,
    rating: 4.0,
    image: "assets/wine-chardonnay.png",
    occasion: ["Dia a dia", "Almoco em familia"],
    pairing: ["Peixes", "Frutos do mar", "Sobremesas"],
    description:
      "Citrico e refrescante, com notas de maracuja e limao siciliano. Perfeito para dias quentes.",
    temperature: "6°C - 8°C",
  },
  {
    id: 8,
    name: "Salton Intenso Tannat",
    grape: "Tannat",
    type: "Tinto",
    region: "Campanha Gaucha",
    vintage: "2020",
    body: "Encorpado",
    price: 210.0,
    originalPrice: 245.0,
    rating: 4.5,
    image: "assets/wine-pinot.png",
    occasion: ["Evento especial", "Degustacao"],
    pairing: ["Carne vermelha", "Queijos"],
    description:
      "Potente e intenso, com taninos firmes, cor profunda e notas de amora, cafe e couro.",
    temperature: "16°C - 18°C",
  },
  {
    id: 9,
    name: "Aurora Moscato",
    grape: "Moscato",
    type: "Branco",
    region: "Serra Gaucha",
    vintage: "2023",
    body: "Leve",
    price: 78.0,
    originalPrice: null,
    rating: 3.5,
    image: "assets/wine-chardonnay.png",
    occasion: ["Presente", "Dia a dia"],
    pairing: ["Sobremesas", "Frutos do mar"],
    description:
      "Doce, floral e com leve borbulha. Um vinho encantador para brindes e sobremesas.",
    temperature: "6°C - 8°C",
  },
];

// Carrinho de compras
const Cart = {
  KEY: "va_cart",

  getItems() {
    try {
      return JSON.parse(localStorage.getItem(this.KEY)) || [];
    } catch {
      return [];
    }
  },

  save(items) {
    localStorage.setItem(this.KEY, JSON.stringify(items));
    this.updateBadge();
    window.dispatchEvent(new Event("cart-updated"));
  },

  add(wineId, qty = 1) {
    const wine = WINES.find((w) => w.id === wineId);
    if (!wine) return;

    const items = this.getItems();
    const existing = items.find((i) => i.id === wineId);

    if (existing) {
      existing.qty += qty;
    } else {
      items.push({
        id: wine.id,
        name: wine.name,
        grape: wine.grape,
        vintage: wine.vintage,
        price: wine.price,
        image: wine.image,
        qty,
      });
    }

    this.save(items);
    Toast.show(`${wine.name} adicionado a sacola!`, "success");
  },

  remove(wineId) {
    const items = this.getItems().filter((i) => i.id !== wineId);
    this.save(items);
    Toast.show("Item removido da sacola.", "info");
  },

  updateQty(wineId, qty) {
    const items = this.getItems();
    const item = items.find((i) => i.id === wineId);
    if (!item) return;

    if (qty <= 0) {
      this.remove(wineId);
      return;
    }

    item.qty = qty;
    this.save(items);
  },

  clear() {
    this.save([]);
  },

  getTotal() {
    return this.getItems().reduce((sum, i) => sum + i.price * i.qty, 0);
  },

  getCount() {
    return this.getItems().reduce((sum, i) => sum + i.qty, 0);
  },

  updateBadge() {
    const badges = document.querySelectorAll(".cart-badge");
    const count = this.getCount();
    badges.forEach((b) => {
      b.textContent = count;
      b.style.display = count > 0 ? "flex" : "none";
    });
  },
};

// Notificacoes toast
const Toast = {
  container: null,

  init() {
    if (this.container) return;
    this.container = document.createElement("div");
    this.container.className = "toast-container";
    document.body.appendChild(this.container);
  },

  show(message, type = "info", duration = 3000) {
    this.init();
    const toast = document.createElement("div");
    toast.className = `toast toast--${type}`;

    const icons = {
      success: "✓",
      error: "✕",
      info: "ℹ",
    };

    toast.innerHTML = `
      <span class="toast__icon">${icons[type] || icons.info}</span>
      <span class="toast__message">${message}</span>
    `;

    this.container.appendChild(toast);

    requestAnimationFrame(() => toast.classList.add("toast--visible"));

    setTimeout(() => {
      toast.classList.remove("toast--visible");
      toast.addEventListener("transitionend", () => toast.remove());
    }, duration);
  },
};

// Renderizacao de cards de produto
function renderStars(rating) {
  const full = Math.floor(rating);
  const half = rating % 1 >= 0.5 ? 1 : 0;
  const empty = 5 - full - half;
  return "★".repeat(full) + (half ? "★" : "") + "☆".repeat(empty);
}

function renderProductCard(wine) {
  const discount = wine.originalPrice
    ? Math.round(((wine.originalPrice - wine.price) / wine.originalPrice) * 100)
    : 0;

  return `
    <a class="product-card" href="product.html?id=${wine.id}" data-wine-id="${wine.id}">
      <div class="product-card__media">
        <img class="product-card__image" src="${wine.image}" width="512" height="512" loading="lazy" decoding="async" alt="${wine.name}" />
      </div>
      <div class="product-card__body">
        <h3 class="product-card__title">${wine.name}</h3>
        <div class="rating rating--small" aria-label="${wine.rating} de 5 estrelas">
          <span class="stars">${renderStars(wine.rating)}</span>
          <span class="rating__value">${wine.rating.toFixed(1)}/5</span>
        </div>
        <div class="price-row">
          <span class="price">R$ ${wine.price.toFixed(2).replace(".", ",")}</span>
          ${wine.originalPrice
      ? `<span class="price-original">R$ ${wine.originalPrice.toFixed(2).replace(".", ",")}</span>
              <span class="discount-badge">-${discount}%</span>`
      : ""
    }
        </div>
      </div>
    </a>
  `;
}

// Filtros do catalogo
function initCatalogFilters() {
  const grid = document.querySelector(".product-grid--catalog");
  if (!grid) return;

  const chips = document.querySelectorAll(".chip");
  const filterLinks = document.querySelectorAll(".filter-link");
  const rangeInput = document.querySelector('input[type="range"]');
  const searchInput = document.getElementById("site-search");
  const summaryEl = document.querySelector(".catalog-summary");

  let activeFilters = {
    occasion: null,
    type: null,
    maxPrice: 400,
    query: "",
  };

  function applyFilters() {
    let filtered = [...WINES];

    if (activeFilters.query) {
      const q = activeFilters.query.toLowerCase();
      filtered = filtered.filter(
        (w) =>
          w.name.toLowerCase().includes(q) ||
          w.grape.toLowerCase().includes(q) ||
          w.region.toLowerCase().includes(q)
      );
    }

    if (activeFilters.occasion) {
      filtered = filtered.filter((w) =>
        w.occasion.includes(activeFilters.occasion)
      );
    }

    if (activeFilters.type) {
      filtered = filtered.filter(
        (w) =>
          w.type === activeFilters.type ||
          w.grape === activeFilters.type ||
          w.body === activeFilters.type
      );
    }

    if (activeFilters.maxPrice) {
      filtered = filtered.filter((w) => w.price <= activeFilters.maxPrice);
    }

    grid.innerHTML = filtered.length
      ? filtered.map(renderProductCard).join("")
      : `<div class="empty-state">
           <p>Nenhum vinho encontrado com esses filtros.</p>
           <button class="button button--outline" onclick="resetFilters()">Limpar filtros</button>
         </div>`;

    if (summaryEl) {
      summaryEl.innerHTML = `Mostrando ${filtered.length} de ${WINES.length} produtos.<br>Ordem: <strong>Mais popular</strong>`;
    }
  }

  chips.forEach((chip) => {
    chip.addEventListener("click", () => {
      const text = chip.textContent.trim();
      chips.forEach((c) => c.classList.remove("chip--active"));

      if (activeFilters.occasion === text) {
        activeFilters.occasion = null;
      } else {
        chip.classList.add("chip--active");
        activeFilters.occasion = text;
      }
      applyFilters();
    });
  });

  filterLinks.forEach((link) => {
    link.addEventListener("click", (e) => {
      e.preventDefault();
      const text = link.querySelector("span:first-child").textContent.trim();

      filterLinks.forEach((l) => l.classList.remove("filter-link--active"));
      if (activeFilters.type === text) {
        activeFilters.type = null;
      } else {
        link.classList.add("filter-link--active");
        activeFilters.type = text;
      }
      applyFilters();
    });
  });

  if (rangeInput) {
    rangeInput.max = "400";
    rangeInput.value = "400";
    rangeInput.addEventListener("input", () => {
      activeFilters.maxPrice = parseInt(rangeInput.value);
      const metaRight = rangeInput.parentElement.querySelector(
        ".range-meta span:last-child"
      );
      if (metaRight)
        metaRight.textContent = `R$ ${activeFilters.maxPrice}`;
      applyFilters();
    });
  }

  if (searchInput) {
    const form = searchInput.closest("form");
    if (form) {
      form.addEventListener("submit", (e) => {
        e.preventDefault();
        activeFilters.query = searchInput.value;
        applyFilters();
      });
    }
    searchInput.addEventListener("input", () => {
      activeFilters.query = searchInput.value;
      applyFilters();
    });
  }

  const applyBtn = document.querySelector(".filter-panel .button--primary");
  if (applyBtn) {
    applyBtn.addEventListener("click", (e) => {
      e.preventDefault();
      applyFilters();
      Toast.show("Filtros aplicados!", "success");
    });
  }

  window.resetFilters = function () {
    activeFilters = { occasion: null, type: null, maxPrice: 400, query: "" };
    chips.forEach((c) => c.classList.remove("chip--active"));
    filterLinks.forEach((l) => l.classList.remove("filter-link--active"));
    if (rangeInput) rangeInput.value = "400";
    if (searchInput) searchInput.value = "";
    applyFilters();
  };

  applyFilters();
}

// Pagina de produto
function initProductPage() {
  const productLayout = document.querySelector(".product-layout");
  if (!productLayout) return;

  const params = new URLSearchParams(window.location.search);
  const wineId = parseInt(params.get("id")) || 1;
  const wine = WINES.find((w) => w.id === wineId) || WINES[0];

  const title = document.querySelector(".product-title");
  if (title) title.textContent = wine.name;

  const stars = productLayout.querySelector(".stars");
  if (stars) stars.textContent = renderStars(wine.rating);

  const ratingVal = productLayout.querySelector(".rating__value");
  if (ratingVal) ratingVal.textContent = `${wine.rating.toFixed(1)}/5`;

  const priceEl = productLayout.querySelector(".price--large");
  if (priceEl)
    priceEl.textContent = `R$ ${wine.price.toFixed(2).replace(".", ",")}`;

  const originalEl = productLayout.querySelector(".price-original");
  if (originalEl) {
    if (wine.originalPrice) {
      originalEl.textContent = `R$ ${wine.originalPrice.toFixed(2).replace(".", ",")}`;
      originalEl.style.display = "";
    } else {
      originalEl.style.display = "none";
    }
  }

  const discountEl = productLayout.querySelector(".discount-badge");
  if (discountEl) {
    if (wine.originalPrice) {
      const pct = Math.round(
        ((wine.originalPrice - wine.price) / wine.originalPrice) * 100
      );
      discountEl.textContent = `-${pct}%`;
      discountEl.style.display = "";
    } else {
      discountEl.style.display = "none";
    }
  }

  const lead = document.querySelector(".product-copy__lead");
  if (lead) lead.textContent = wine.description;

  const stageImages = document.querySelectorAll(".product-stage__image");
  stageImages.forEach((img) => (img.src = wine.image));

  const thumbImages = document.querySelectorAll(".product-thumb img");
  thumbImages.forEach((img) => (img.src = wine.image));

  const metas = document.querySelectorAll(".meta-card");
  if (metas[0]) metas[0].querySelector("strong").textContent = wine.grape;
  if (metas[1]) metas[1].querySelector("strong").textContent = wine.body;
  if (metas[2]) metas[2].querySelector("strong").textContent = wine.region;

  const features = document.querySelector(".feature-list");
  if (features) {
    features.innerHTML = `
      <li><strong>Notas:</strong> ${wine.description.split(".")[0]}.</li>
      <li><strong>Servir a:</strong> ${wine.temperature} para ressaltar estrutura e aromas.</li>
      <li><strong>Harmoniza com:</strong> ${wine.pairing.join(", ")}.</li>
    `;
  }

  const breadcrumbCurrent = document.querySelector(
    '.breadcrumbs [aria-current="page"]'
  );
  if (breadcrumbCurrent) breadcrumbCurrent.textContent = wine.name;

  const addBtn = document.querySelector(".quantity-row .button--primary");
  const qtyInput = document.querySelector(".quantity-shell input");
  if (addBtn) {
    addBtn.href = "javascript:void(0)";
    addBtn.addEventListener("click", (e) => {
      e.preventDefault();
      const qty = parseInt(qtyInput?.value) || 1;
      Cart.add(wine.id, qty);
    });
  }

  const relatedGrid = document.querySelector(
    ".section .product-grid:not(.product-grid--catalog)"
  );
  if (relatedGrid) {
    const related = WINES.filter((w) => w.id !== wine.id).slice(0, 4);
    relatedGrid.innerHTML = related.map(renderProductCard).join("");
  }

  document.title = `Vinheria Agnello | ${wine.name}`;
}

// Pagina do carrinho
function initCartPage() {
  const cartItems = document.querySelector(".cart-items");
  if (!cartItems) return;

  function renderCart() {
    const items = Cart.getItems();

    if (items.length === 0) {
      cartItems.innerHTML = `
        <div class="empty-cart">
          <h3>Sua sacola esta vazia</h3>
          <p>Explore nosso catalogo e descubra vinhos incriveis!</p>
          <a class="button button--primary" href="wines.html">Ver vinhos</a>
        </div>
      `;

      const summary = document.querySelector(".order-summary");
      if (summary) summary.style.display = "none";
      return;
    }

    cartItems.innerHTML = items
      .map(
        (item) => `
      <article class="cart-item" data-cart-id="${item.id}">
        <div class="cart-item__media">
          <img src="${item.image}" width="512" height="512" loading="lazy" decoding="async" alt="${item.name}" />
        </div>
        <div>
          <h2 class="cart-item__title">${item.name}</h2>
          <div class="cart-item__meta">
            <span>Safra: ${item.vintage || "Reserva"}</span>
            <span>Uva: ${item.grape}</span>
          </div>
          <div class="cart-item__actions">
            <strong class="price">R$ ${item.price.toFixed(2).replace(".", ",")}</strong>
            <label class="quantity-shell">
              <span>Qtd.</span>
              <input type="number" min="1" value="${item.qty}" data-item-id="${item.id}" aria-label="Quantidade de ${item.name}" />
            </label>
          </div>
        </div>
        <a class="text-link" href="javascript:void(0)" onclick="Cart.remove(${item.id})" aria-label="Remover ${item.name}">Remover</a>
      </article>
    `
      )
      .join("");

    cartItems.querySelectorAll('input[type="number"]').forEach((input) => {
      input.addEventListener("change", () => {
        const id = parseInt(input.dataset.itemId);
        Cart.updateQty(id, parseInt(input.value) || 1);
      });
    });

    updateCartSummary();
  }

  function updateCartSummary() {
    const items = Cart.getItems();
    const subtotal = items.reduce((sum, i) => sum + i.price * i.qty, 0);
    const shipping = subtotal > 300 ? 0 : 15;
    const total = subtotal + shipping;

    const summaryRows = document.querySelectorAll(".summary-row");
    if (summaryRows[0])
      summaryRows[0].querySelector("strong").textContent =
        `R$ ${subtotal.toFixed(2).replace(".", ",")}`;
    if (summaryRows[1]) {
      summaryRows[1].style.display = "none";
    }
    if (summaryRows[2])
      summaryRows[2].querySelector("strong").textContent =
        shipping === 0 ? "Gratis" : `R$ ${shipping.toFixed(2).replace(".", ",")}`;
    if (summaryRows[3])
      summaryRows[3].querySelector("strong").textContent =
        `R$ ${total.toFixed(2).replace(".", ",")}`;

    const checkoutBtn = document.querySelector(".order-summary__cta");
    if (checkoutBtn) {
      checkoutBtn.href = "checkout.html";
    }

    const summary = document.querySelector(".order-summary");
    if (summary) summary.style.display = "";
  }

  const couponForm = document.querySelector(".coupon-row");
  if (couponForm) {
    couponForm.addEventListener("submit", (e) => {
      e.preventDefault();
      const input = couponForm.querySelector('input[name="coupon"]');
      if (input && input.value.toUpperCase() === "AGNELLO10") {
        Toast.show("Cupom aplicado! 10% de desconto.", "success");
      } else {
        Toast.show("Cupom invalido.", "error");
      }
    });
  }

  window.addEventListener("cart-updated", renderCart);
  renderCart();
}

// Pagina inicial
function initHomePage() {
  const sections = document.querySelectorAll(
    ".section:not(.section--compact) .product-grid:not(.product-grid--catalog)"
  );
  if (sections[0]) {
    const launches = WINES.slice(0, 4);
    sections[0].innerHTML = launches.map(renderProductCard).join("");
  }

  const compactSections = document.querySelectorAll(
    ".section--compact .product-grid"
  );
  if (compactSections[0]) {
    const bestSellers = [...WINES]
      .sort((a, b) => b.rating - a.rating)
      .slice(0, 4);
    compactSections[0].innerHTML = bestSellers.map(renderProductCard).join("");
  }
}

// Newsletter
function initNewsletter() {
  const forms = document.querySelectorAll(".newsletter-form");
  forms.forEach((form) => {
    form.addEventListener("submit", async (e) => {
      e.preventDefault();
      const emailInput = form.querySelector('input[type="email"]');
      const email = emailInput?.value;

      if (!email || !email.includes("@")) {
        Toast.show("Por favor, insira um email valido.", "error");
        return;
      }

      if (window.FirebaseDB && typeof window.FirebaseDB.saveNewsletter === "function") {
        try {
          await window.FirebaseDB.saveNewsletter(email);
        } catch (err) {
          console.error("Erro na newsletter:", err);
        }
      }

      Toast.show(
        "Inscrito com sucesso! Voce recebera nossas novidades.",
        "success"
      );
      emailInput.value = "";
    });
  });
}

// Menu mobile
function initMobileMenu() {
  const navRow = document.querySelector(".nav-row");
  if (!navRow) return;

  const navLinks = navRow.querySelector(".nav-links");
  if (!navLinks) return;

  const hamburger = document.createElement("button");
  hamburger.className = "hamburger";
  hamburger.setAttribute("aria-label", "Abrir menu");
  hamburger.innerHTML = `<span></span><span></span><span></span>`;

  const navTools = navRow.querySelector(".nav-tools");
  if (navTools) navRow.insertBefore(hamburger, navTools);

  hamburger.addEventListener("click", () => {
    navLinks.classList.toggle("nav-links--open");
    hamburger.classList.toggle("hamburger--open");
  });
}

// Badge do carrinho no header
function initCartBadge() {
  const cartLink = document.querySelector('a[href="cart.html"].icon-link');
  if (!cartLink) return;

  cartLink.style.position = "relative";

  const badge = document.createElement("span");
  badge.className = "cart-badge";
  badge.style.display = "none";
  cartLink.appendChild(badge);

  Cart.updateBadge();
}

// Link do icone de usuario
function initUserLink() {
  const userLink = document.querySelector('a[aria-label="Ver conta"]');
  if (userLink) {
    userLink.href = "login.html";
  }
}

// Inicializacao
document.addEventListener("DOMContentLoaded", () => {
  initCartBadge();
  initUserLink();
  initMobileMenu();
  initNewsletter();

  const path = window.location.pathname;

  if (path.endsWith("index.html") || path.endsWith("/") || path === "") {
    initHomePage();
  } else if (path.endsWith("wines.html")) {
    initCatalogFilters();
  } else if (path.endsWith("product.html")) {
    initProductPage();
  } else if (path.endsWith("cart.html")) {
    initCartPage();
  }
});
