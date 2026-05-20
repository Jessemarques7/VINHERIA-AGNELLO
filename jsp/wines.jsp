<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%
  String query = request.getParameter("q");
  if (query == null) query = "";
  request.setAttribute("query", query);

  String pageParam = request.getParameter("page");
  int currentPage = 1;
  try { if (pageParam != null) currentPage = Integer.parseInt(pageParam); } catch (Exception e) {}
  int itemsPerPage = 6;
  request.setAttribute("currentPage", currentPage);

  List<Map<String, Object>> todosVinhos = new ArrayList<>();
  String[][] dados = {
    {"1", "Agnello Cabernet Sauvignon", "Cabernet Sauvignon", "Tinto", "189.00", "220.00", "4.5", "../assets/wine-cabernet.png"},
    {"2", "Miolo Malbec Reserva", "Malbec", "Tinto", "240.00", "260.00", "3.5", "../assets/wine-malbec.png"},
    {"3", "Aurora Chardonnay Estate", "Chardonnay", "Branco", "145.00", "", "5.0", "../assets/wine-chardonnay.png"},
    {"4", "Salton Pinot Noir Premium", "Pinot Noir", "Tinto", "180.00", "", "4.5", "../assets/wine-pinot.png"},
    {"5", "Agnello Reserva Especial", "Cabernet Sauvignon", "Tinto", "320.00", "380.00", "5.0", "../assets/wine-cabernet.png"},
    {"6", "Casa Perini Merlot", "Merlot", "Tinto", "130.00", "160.00", "4.0", "../assets/wine-malbec.png"}
  };

  for (String[] d : dados) {
    Map<String, Object> v = new HashMap<>();
    v.put("id", Integer.parseInt(d[0]));
    v.put("nome", d[1]);
    v.put("uva", d[2]);
    v.put("tipo", d[3]);
    v.put("preco", Double.parseDouble(d[4]));
    v.put("precoOriginal", d[5].isEmpty() ? null : Double.parseDouble(d[5]));
    v.put("avaliacao", Double.parseDouble(d[6]));
    v.put("imagem", d[7]);
    todosVinhos.add(v);
  }

  List<Map<String, Object>> filtrados = new ArrayList<>();
  for (Map<String, Object> v : todosVinhos) {
    String nome = ((String) v.get("nome")).toLowerCase();
    String uva = ((String) v.get("uva")).toLowerCase();
    if (query.isEmpty() || nome.contains(query.toLowerCase()) || uva.contains(query.toLowerCase())) {
      filtrados.add(v);
    }
  }

  int totalItems = filtrados.size();
  int totalPages = (int) Math.ceil((double) totalItems / itemsPerPage);
  int startIdx = (currentPage - 1) * itemsPerPage;
  int endIdx = Math.min(startIdx + itemsPerPage, totalItems);
  List<Map<String, Object>> paginados = filtrados.subList(startIdx, endIdx);

  request.setAttribute("vinhos", paginados);
  request.setAttribute("totalVinhos", totalItems);
  request.setAttribute("totalPages", totalPages);
%>

<!DOCTYPE html>
<html lang="pt-BR">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Vinheria Agnello | Vinhos</title>
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Lato:wght@300;400;700;900&family=Playfair+Display:ital,wght@0,500;0,600;0,700;1,600;1,700&display=swap" />
    <link rel="stylesheet" href="../styles.css" />
  </head>
  <body>
    <div class="site-shell">
      <header class="site-header">
        <nav class="top-nav">
          <div class="container nav-row">
            <a class="brand" href="index.jsp"><span class="brand-mark">VA</span><span>Vinheria Agnello</span></a>
            <div class="nav-links"><a href="wines.jsp" aria-current="page">Vinhos</a></div>
            <div class="nav-tools">
              <form class="search-bar" action="wines.jsp" method="get">
                <input id="site-search" name="q" type="search" placeholder="Pesquise um vinho" value="${query}" />
              </form>
            </div>
          </div>
        </nav>
      </header>

      <main id="main" class="page-main">
        <div class="container">
          <div class="page-heading">
            <h1 class="section-title">Vinhos</h1>
            <p>Resultados para: <strong>"${query}"</strong> (${totalVinhos} encontrados)</p>
          </div>

          <div class="product-grid product-grid--catalog">
            <c:forEach var="vinho" items="${vinhos}">
              <a class="product-card" href="product.jsp?id=${vinho.id}">
                <div class="product-card__media">
                  <img class="product-card__image" src="${vinho.imagem}" alt="${vinho.nome}" />
                </div>
                <div class="product-card__body">
                  <h2 class="product-card__title">${vinho.nome}</h2>
                  <div class="price-row">
                    <span class="price">R$ <fmt:formatNumber value="${vinho.preco}" pattern="#,##0.00" /></span>
                  </div>
                </div>
              </a>
            </c:forEach>
          </div>
        </div>
      </main>
    </div>
  </body>
</html>
