<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
  // Verificar se usuário está logado
  String nomeLogado = (String) session.getAttribute("nomeUsuario");
  if (nomeLogado == null) {
      response.sendRedirect("login.jsp");
      return;
  }
%>
<!doctype html>
<html lang="pt-BR">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Vinheria Agnello | Checkout</title>
    <meta name="description" content="Finalize sua compra na Vinheria Agnello com segurança e rapidez." />
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Lato:wght@300;400;700;900&family=Playfair+Display:ital,wght@0,500;0,600;0,700;1,600;1,700&display=swap" />
    <link rel="stylesheet" href="styles.css" />
  </head>
  <body>
    <a class="skip-link" href="#main">Pular para o conteúdo</a>
    <div class="site-shell">
      <header class="site-header">
        <div class="banner-top">
          <div class="container banner-top__inner">
            <p>Concluindo o pedido de: <strong><%= nomeLogado %></strong></p>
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

      <main id="main" class="page-main">
        <div class="container">
          <nav class="breadcrumbs" aria-label="Breadcrumb">
            <ol>
              <li><a href="index.jsp">Home</a></li>
              <li><a href="cart.jsp">Sacola</a></li>
              <li><span aria-current="page">Checkout</span></li>
            </ol>
          </nav>

          <div class="page-heading">
            <div>
              <h1 class="section-title">Finalizar compra</h1>
              <p>Preencha os dados para concluir seu pedido com segurança.</p>
            </div>
          </div>

          <div class="checkout-layout">
            <!-- Formulário -->
            <form class="checkout-form" action="minha-conta.jsp?success=true" method="POST">
              <!-- Etapa 1: Dados pessoais -->
              <section class="checkout-section">
                <h2 class="checkout-section__title">
                  <span class="checkout-step">1</span>
                  Dados pessoais
                </h2>
                <div class="checkout-fields">
                  <div class="checkout-field checkout-field--full">
                    <label for="ck-name">Nome completo</label>
                    <input type="text" id="ck-name" name="name" value="<%= nomeLogado %>" autocomplete="name" required />
                  </div>
                  <div class="checkout-field">
                    <label for="ck-email">Email</label>
                    <input type="email" id="ck-email" name="email" value="<%= session.getAttribute("emailUsuario") != null ? session.getAttribute("emailUsuario") : "" %>" autocomplete="email" required />
                  </div>
                  <div class="checkout-field">
                    <label for="ck-phone">Telefone</label>
                    <input type="tel" id="ck-phone" name="phone" placeholder="(11) 99999-9999" autocomplete="tel" required />
                  </div>
                  <div class="checkout-field">
                    <label for="ck-cpf">CPF</label>
                    <input type="text" id="ck-cpf" name="cpf" placeholder="000.000.000-00" autocomplete="off" required />
                  </div>
                </div>
              </section>

              <!-- Etapa 2: Endereço -->
              <section class="checkout-section">
                <h2 class="checkout-section__title">
                  <span class="checkout-step">2</span>
                  Endereço de entrega
                </h2>
                <div class="checkout-fields">
                  <div class="checkout-field">
                    <label for="ck-cep">CEP</label>
                    <input type="text" id="ck-cep" name="cep" placeholder="00000-000" autocomplete="postal-code" required />
                  </div>
                  <div class="checkout-field checkout-field--full">
                    <label for="ck-street">Rua / Avenida</label>
                    <input type="text" id="ck-street" name="street" placeholder="Nome da rua" autocomplete="street-address" required />
                  </div>
                  <div class="checkout-field checkout-field--small">
                    <label for="ck-number">Número</label>
                    <input type="text" id="ck-number" name="number" placeholder="123" required />
                  </div>
                  <div class="checkout-field">
                    <label for="ck-complement">Complemento</label>
                    <input type="text" id="ck-complement" name="complement" placeholder="Apto, bloco..." />
                  </div>
                  <div class="checkout-field">
                    <label for="ck-neighborhood">Bairro</label>
                    <input type="text" id="ck-neighborhood" name="neighborhood" placeholder="Nome do bairro" required />
                  </div>
                  <div class="checkout-field">
                    <label for="ck-city">Cidade</label>
                    <input type="text" id="ck-city" name="city" placeholder="Sua cidade" autocomplete="address-level2" required />
                  </div>
                  <div class="checkout-field checkout-field--small">
                    <label for="ck-state">Estado</label>
                    <select id="ck-state" name="state" required>
                      <option value="">UF</option>
                      <option value="SP" selected>SP</option><option value="RJ">RJ</option><option value="MG">MG</option>
                    </select>
                  </div>
                </div>
              </section>

              <!-- Etapa 3: Pagamento -->
              <section class="checkout-section">
                <h2 class="checkout-section__title">
                  <span class="checkout-step">3</span>
                  Forma de pagamento
                </h2>
                <div class="payment-options">
                  <label class="payment-option">
                    <input type="radio" name="payment" value="credit" checked />
                    <div class="payment-option__content">
                      <strong>Cartão de Crédito</strong>
                      <span>Até 12x sem juros</span>
                    </div>
                  </label>
                  <label class="payment-option">
                    <input type="radio" name="payment" value="pix" />
                    <div class="payment-option__content">
                      <strong>PIX</strong>
                      <span>5% de desconto</span>
                    </div>
                  </label>
                  <label class="payment-option">
                    <input type="radio" name="payment" value="boleto" />
                    <div class="payment-option__content">
                      <strong>Boleto Bancário</strong>
                      <span>Vencimento em 3 dias úteis</span>
                    </div>
                  </label>
                </div>
              </section>

              <button class="button button--primary button--full checkout-submit" type="submit">
                Confirmar pedido
              </button>
            </form>

            <!-- Resumo -->
            <aside class="checkout-summary" aria-label="Resumo do pedido">
              <h2>Aviso Importante</h2>
              <p style="color: var(--muted); margin-bottom: 2rem; font-size: 0.95rem;">Você está visualizando a tela de testes estrutural para o checkout JSP.</p>

              <div class="summary-list">
                <div class="summary-row">
                  <span>Subtotal</span>
                  <strong>R$ 334,00</strong>
                </div>
                <div class="summary-row">
                  <span>Frete</span>
                  <strong>Grátis</strong>
                </div>
                <div class="summary-row summary-row--total">
                  <span>Total</span>
                  <strong>R$ 334,00</strong>
                </div>
              </div>
            </aside>
          </div>
        </div>
      </main>

      <footer>
        <section class="site-footer">
          <div class="container">
            <div class="footer-bottom">
              <span>Vinheria Agnello &copy; 2000-2026. Todos os direitos reservados.</span>
            </div>
          </div>
        </section>
      </footer>
    </div>
  </body>
</html>
