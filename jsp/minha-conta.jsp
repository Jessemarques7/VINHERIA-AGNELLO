<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Vinheria Agnello | Minha Conta</title>
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Lato:wght@300;400;700;900&family=Playfair+Display:ital,wght@0,500;0,600;0,700;1,600;1,700&display=swap" />
    <link rel="stylesheet" href="../styles.css" />

    <!-- Firebase SDK -->
    <script src="https://www.gstatic.com/firebasejs/9.23.0/firebase-app-compat.js"></script>
    <script src="https://www.gstatic.com/firebasejs/9.23.0/firebase-auth-compat.js"></script>
    <script src="https://www.gstatic.com/firebasejs/9.23.0/firebase-firestore-compat.js"></script>
  </head>
  <body>
    <div class="site-shell">
      <header class="site-header">
        <div class="banner-top">
          <div class="container banner-top__inner">
            <p id="welcome-banner">Carregando...</p>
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
              <a href="cart.jsp">Sacola</a>
            </div>
          </div>
        </nav>
      </header>

      <main id="main" class="page-main">
        <div class="container">
          <nav class="breadcrumbs" aria-label="Breadcrumb">
            <ol>
              <li><a href="index.jsp">Home</a></li>
              <li><span aria-current="page">Minha Conta</span></li>
            </ol>
          </nav>

          <div class="account-layout">
            <!-- Sidebar -->
            <aside class="account-sidebar">
              <div class="account-avatar" id="account-avatar">
                <span>?</span>
              </div>
              <h2 class="account-name" id="account-name">Carregando...</h2>
              <p class="account-email" id="account-email" style="color: var(--muted); font-size: 0.9rem;"></p>

              <nav class="account-nav">
                <a class="account-nav__link account-nav__link--active" href="#perfil" data-section="perfil">
                  Meu Perfil
                </a>
                <a class="account-nav__link" href="#pedidos" data-section="pedidos">
                  Meus Pedidos
                </a>
                <button class="account-nav__link account-nav__link--logout" id="btn-logout" type="button">
                  Sair da conta
                </button>
              </nav>
            </aside>

            <!-- Conteúdo principal -->
            <div class="account-content">
              <!-- Seção: Perfil -->
              <section id="section-perfil" class="account-section">
                <div class="account-card">
                  <h2 style="margin-bottom: 1.5rem;">Informações pessoais</h2>
                  <form id="form-profile">
                    <div class="checkout-fields">
                      <div class="checkout-field">
                        <label for="profile-name">Nome</label>
                        <input type="text" id="profile-name" placeholder="Seu nome" />
                      </div>
                      <div class="checkout-field">
                        <label for="profile-email">Email</label>
                        <input type="email" id="profile-email" placeholder="seu@email.com" disabled />
                      </div>
                      <div class="checkout-field">
                        <label for="profile-phone">Telefone</label>
                        <input type="tel" id="profile-phone" placeholder="(11) 99999-9999" />
                      </div>
                      <div class="checkout-field">
                        <label for="profile-birthday">Data de nascimento</label>
                        <input type="date" id="profile-birthday" />
                      </div>
                      <div class="checkout-field checkout-field--full">
                        <button class="button button--primary" type="submit">Salvar alterações</button>
                      </div>
                    </div>
                  </form>
                  <div id="profile-msg" style="display: none; margin-top: 1rem; padding: 0.75rem 1rem; border-radius: var(--radius-sm); background: rgba(44,138,82,0.1); color: var(--success); font-weight: 700;"></div>
                </div>
              </section>

              <!-- Seção: Pedidos -->
              <section id="section-pedidos" class="account-section" style="display: none;">
                <div class="account-card">
                  <h2 style="margin-bottom: 1.5rem;">Histórico de pedidos</h2>
                  <div id="orders-list">
                    <p style="color: var(--muted);">Carregando pedidos...</p>
                  </div>
                </div>
              </section>
            </div>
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

    <script src="../js/firebase-config.js"></script>

    <script>
      (function () {
        var user = window.FirebaseAuth.getUser();
        if (!user) {
          window.location.href = 'login.jsp';
          return;
        }

        var displayName = user.displayName || user.email || 'Usuario';
        var initials = displayName.split(' ').map(w => w[0]).join('').substring(0, 2).toUpperCase();

        document.getElementById('welcome-banner').innerHTML = 'Bem-vindo de volta, <strong>' + displayName + '</strong>!';
        document.getElementById('account-avatar').innerHTML = '<span>' + initials + '</span>';
        document.getElementById('account-name').textContent = displayName;
        document.getElementById('account-email').textContent = user.email || '';
        document.getElementById('profile-name').value = displayName;
        document.getElementById('profile-email').value = user.email || '';

        var navLinks = document.querySelectorAll('.account-nav__link[data-section]');
        navLinks.forEach(function (link) {
          link.addEventListener('click', function (e) {
            e.preventDefault();
            navLinks.forEach(l => l.classList.remove('account-nav__link--active'));
            link.classList.add('account-nav__link--active');

            document.querySelectorAll('.account-section').forEach(s => s.style.display = 'none');
            document.getElementById('section-' + link.dataset.section).style.display = 'block';
          });
        });

        document.getElementById('form-profile').addEventListener('submit', async function (e) {
          e.preventDefault();
          var profileData = {
            name: document.getElementById('profile-name').value,
            phone: document.getElementById('profile-phone').value,
            birthday: document.getElementById('profile-birthday').value,
          };

          await window.FirebaseDB.saveUserProfile(user.uid, profileData);

          var msg = document.getElementById('profile-msg');
          msg.textContent = 'Perfil salvo com sucesso!';
          msg.style.display = 'block';
          setTimeout(function () { msg.style.display = 'none'; }, 3000);
        });

        async function loadOrders() {
          var orders = await window.FirebaseDB.getOrders(user.uid);
          var container = document.getElementById('orders-list');

          if (!orders || orders.length === 0) {
            container.innerHTML = '<div style="text-align: center; padding: 3rem 1rem;">' +
              '<p style="font-size: 1.1rem; color: var(--muted); margin-bottom: 1rem;">Voce ainda nao tem pedidos.</p>' +
              '<a class="button button--primary" href="wines.jsp">Explorar vinhos</a></div>';
            return;
          }

          var html = '';
          orders.forEach(function (order) {
            html += '<article class="order-card" style="padding: 1.25rem; border: 1px solid var(--border); border-radius: var(--radius-md); margin-bottom: 1rem;">' +
              '<div style="display: flex; justify-content: space-between; align-items: center;">' +
                '<div><strong>Pedido #' + order.id + '</strong>' +
                '<p style="color: var(--muted); font-size: 0.85rem; margin-top: 0.25rem;">' + (order.date || '') + '</p></div>' +
                '<span style="padding: 0.35rem 0.85rem; border-radius: 2rem; font-size: 0.8rem; font-weight: 700; background: rgba(44,138,82,0.1); color: var(--success);">' + (order.status || 'pendente') + '</span>' +
              '</div></article>';
          });
          container.innerHTML = html;
        }
        loadOrders();

        document.getElementById('btn-logout').addEventListener('click', async function () {
          await window.FirebaseAuth.logout();
          window.location.href = 'login.jsp';
        });
      })();
    </script>
  </body>
</html>
