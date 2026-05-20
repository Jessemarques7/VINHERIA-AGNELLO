<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
  @SuppressWarnings("unchecked")
  List<Map<String, Object>> carrinho = (List<Map<String, Object>>) session.getAttribute("carrinho");
  if (carrinho == null) carrinho = new ArrayList<>();
  double subtotal = 0;
  for (Map<String, Object> item : carrinho) {
    subtotal += (double) item.get("preco") * (int) item.get("quantidade");
  }
  request.setAttribute("carrinho", carrinho);
  request.setAttribute("subtotal", subtotal);
%>

<!DOCTYPE html>
<html lang="pt-BR">
  <head>
    <meta charset="UTF-8" />
    <title>Vinheria Agnello | Sacola</title>
    <link rel="stylesheet" href="../styles.css" />
  </head>
  <body>
    <div class="site-shell">
      <main class="page-main">
        <div class="container">
          <h1 class="section-title">Sua sacola</h1>
          <section class="cart-items">
            <c:forEach var="item" items="${carrinho}">
              <article class="cart-item">
                <div class="cart-item__media">
                  <img src="${item.imagem}" alt="${item.nome}" />
                </div>
                <div>
                  <h2 class="cart-item__title">${item.nome}</h2>
                  <strong class="price">R$ <fmt:formatNumber value="${item.preco}" /></strong>
                </div>
              </article>
            </c:forEach>
            <c:if test="${empty carrinho}"><p>Sua sacola está vazia.</p></c:if>
          </section>
        </div>
      </main>
    </div>
  </body>
</html>
