<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, java.text.SimpleDateFormat" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
  SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
  String dataAtual = sdf.format(new Date());

  List<Map<String, Object>> lancamentos = new ArrayList<>();

  Map<String, Object> v1 = new HashMap<>();
  v1.put("id", 1);
  v1.put("nome", "Agnello Cabernet Sauvignon");
  v1.put("uva", "Cabernet Sauvignon");
  v1.put("preco", 189.00);
  v1.put("precoOriginal", 220.00);
  v1.put("avaliacao", 4.5);
  v1.put("imagem", "../assets/wine-cabernet.png");
  lancamentos.add(v1);

  Map<String, Object> v2 = new HashMap<>();
  v2.put("id", 2);
  v2.put("nome", "Miolo Malbec Reserva");
  v2.put("uva", "Malbec");
  v2.put("preco", 240.00);
  v2.put("precoOriginal", 260.00);
  v2.put("avaliacao", 3.5);
  v2.put("imagem", "../assets/wine-malbec.png");
  lancamentos.add(v2);

  Map<String, Object> v3 = new HashMap<>();
  v3.put("id", 3);
  v3.put("nome", "Aurora Chardonnay Estate");
  v3.put("uva", "Chardonnay");
  v3.put("preco", 145.00);
  v3.put("precoOriginal", null);
  v3.put("avaliacao", 5.0);
  v3.put("imagem", "../assets/wine-chardonnay.png");
  lancamentos.add(v3);

  Map<String, Object> v4 = new HashMap<>();
  v4.put("id", 4);
  v4.put("nome", "Salton Pinot Noir Premium");
  v4.put("uva", "Pinot Noir");
  v4.put("preco", 180.00);
  v4.put("precoOriginal", null);
  v4.put("avaliacao", 4.5);
  v4.put("imagem", "../assets/wine-pinot.png");
  lancamentos.add(v4);

  request.setAttribute("lancamentos", lancamentos);
  request.setAttribute("dataAtual", dataAtual);

  String nomeUsuario = (String) session.getAttribute("nomeUsuario");
  boolean logado = nomeUsuario != null;
  request.setAttribute("logado", logado);
  request.setAttribute("nomeUsuario", nomeUsuario);
%>

<!DOCTYPE html>
<html lang="pt-BR">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Vinheria Agnello</title>
    <meta name="description" content="Vinheria Agnello: curadoria de vinhos importados." />
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Lato:wght@300;400;700;900&family=Playfair+Display:ital,wght@0,500;0,600;0,700;1,600;1,700&display=swap" />
    <link rel="stylesheet" href="../styles.css" />
  </head>
  <body>
    <div class="site-shell">
      <header class="site-header">
        <div class="banner-top">
          <div class="container banner-top__inner">
            <c:choose>
              <c:when test="${logado}">
                <p>Bem-vindo de volta, <strong>${nomeUsuario}</strong>!</p>
              </c:when>
              <c:otherwise>
                <p>Cadastre-se e ganhe 10% OFF na sua primeira compra.</p>
              </c:otherwise>
            </c:choose>
          </div>
        </div>
        <nav class="top-nav" aria-label="Principal">
          <div class="container nav-row">
            <a class="brand" href="index.jsp">
              <span class="brand-mark">VA</span>
              <span>Vinheria Agnello</span>
            </a>
            <div class="nav-links">
              <a href="wines.jsp">Vinhos</a>
              <a href="wines.jsp">Promoções</a>
              <a href="product.jsp">Guia</a>
            </div>
          </div>
        </nav>
      </header>

      <main id="main">
        <section class="hero">
          <img class="hero__image" src="../assets/hero-wine.jpg" alt="Taças de vinho sobre uma mesa sofisticada" width="1920" height="1080" />
          <div class="hero__overlay"></div>
          <div class="container hero__content">
            <div class="hero__copy">
              <h1 class="hero__title">Encontre o vinho ideal para sua ocasião.</h1>
              <p class="hero__text">Uma curadoria elegante para jantares, presentes, degustações e brindes memoráveis.</p>
              <div class="hero__actions">
                <a class="button button--primary" href="wines.jsp">Consulte nosso especialista</a>
              </div>
              <p style="margin-top: 1.5rem; font-size: 0.85rem; opacity: 0.7;">🕐 Atualizado em: <%= dataAtual %></p>
            </div>
          </div>
        </section>

        <section class="section">
          <div class="container">
            <div class="section-header section-header--center">
              <h2 class="section-title">Lançamentos</h2>
            </div>

            <div class="product-grid">
              <c:forEach var="vinho" items="${lancamentos}">
                <a class="product-card" href="product.jsp?id=${vinho.id}">
                  <div class="product-card__media">
                    <img class="product-card__image" src="${vinho.imagem}" width="512" height="512" loading="lazy" decoding="async" alt="${vinho.nome}" />
                  </div>
                  <div class="product-card__body">
                    <h3 class="product-card__title">${vinho.nome}</h3>
                    <div class="rating rating--small">
                      <span class="stars">★★★★☆</span>
                      <span class="rating__value">${vinho.avaliacao}/5</span>
                    </div>
                    <div class="price-row">
                      <span class="price">R$ <fmt:formatNumber value="${vinho.preco}" pattern="#,##0.00" /></span>
                      <c:if test="${vinho.precoOriginal != null}">
                        <span class="price-original">R$ <fmt:formatNumber value="${vinho.precoOriginal}" pattern="#,##0.00" /></span>
                      </c:if>
                    </div>
                  </div>
                </a>
              </c:forEach>
            </div>
            <div class="section-actions">
              <a class="button button--outline" href="wines.jsp">Ver tudo</a>
            </div>
          </div>
        </section>
      </main>
      <footer>
        <section class="site-footer">
          <div class="container"><div class="footer-bottom"><span>Vinheria Agnello &copy; 2026. Todos os direitos reservados.</span></div></div>
        </section>
      </footer>
    </div>
  </body>
</html>
