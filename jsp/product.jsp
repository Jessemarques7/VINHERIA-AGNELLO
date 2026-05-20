<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
  String idParam = request.getParameter("id");
  int produtoId = 1;
  try { if (idParam != null) produtoId = Integer.parseInt(idParam); } catch (Exception e) {}

  Map<Integer, Map<String, Object>> banco = new LinkedHashMap<>();
  Map<String, Object> p1 = new HashMap<>();
  p1.put("nome", "Agnello Cabernet Sauvignon");
  p1.put("uva", "Cabernet Sauvignon");
  p1.put("preco", 189.00);
  p1.put("avaliacao", 4.5);
  p1.put("imagem", "../assets/wine-cabernet.png");
  p1.put("descricao", "Notas de frutas vermelhas maduras.");
  banco.put(1, p1);

  Map<String, Object> produto = banco.get(produtoId);
  if (produto == null) produto = banco.get(1);

  request.setAttribute("produto", produto);
  request.setAttribute("produtoId", produtoId);
%>

<!DOCTYPE html>
<html lang="pt-BR">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Vinheria Agnello | ${produto.nome}</title>
    <link rel="stylesheet" href="../styles.css" />
  </head>
  <body>
    <div class="site-shell">
      <main class="page-main">
        <div class="container">
          <div class="product-layout">
            <section class="product-gallery">
              <div class="product-stage">
                <img class="product-stage__image" src="${produto.imagem}" alt="${produto.nome}" style="opacity: 1; transform: none;" />
              </div>
            </section>
            <section class="product-copy">
              <h1 class="product-title">${produto.nome}</h1>
              <div class="price-row"><span class="price">R$ <fmt:formatNumber value="${produto.preco}" /></span></div>
              <p>${produto.descricao}</p>
            </section>
          </div>
        </div>
      </main>
    </div>
  </body>
</html>
