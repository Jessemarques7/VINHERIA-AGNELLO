<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-BR">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Vinheria Agnello | Login</title>
    <meta name="description" content="Faça login ou cadastre-se na Vinheria Agnello." />
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Lato:wght@300;400;700;900&family=Playfair+Display:ital,wght@0,500;0,600;0,700;1,600;1,700&display=swap" />
    <link rel="stylesheet" href="../styles.css" />

    <!-- Firebase SDK (Google Cloud) -->
    <script src="https://www.gstatic.com/firebasejs/9.23.0/firebase-app-compat.js"></script>
    <script src="https://www.gstatic.com/firebasejs/9.23.0/firebase-auth-compat.js"></script>
    <script src="https://www.gstatic.com/firebasejs/9.23.0/firebase-firestore-compat.js"></script>
  </head>
  <body>
    <a class="skip-link" href="#main">Pular para o conteúdo</a>
    <div class="site-shell">
      <header class="site-header">
        <div class="banner-top">
          <div class="container banner-top__inner">
            <p>Cadastre-se e ganhe 10% OFF na sua primeira compra.</p>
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
              <li><span aria-current="page">Login</span></li>
            </ol>
          </nav>

          <div class="auth-layout">
            <!-- Card de autenticação -->
            <div class="auth-card">
              <!-- Alert de erro (escondido por padrão) -->
              <div id="auth-error" class="auth-error" style="display:none;"></div>
              <div id="auth-success" style="display:none; padding: 0.85rem 1rem; margin-bottom: 1rem; border-radius: var(--radius-sm); background: rgba(44,138,82,0.1); color: var(--success); font-weight: 700;"></div>

              <!-- Tabs Login / Cadastro -->
              <div class="auth-tabs" role="tablist">
                <button class="auth-tab auth-tab--active" role="tab" data-tab="login" id="tab-login" aria-selected="true" aria-controls="panel-login">Entrar</button>
                <button class="auth-tab" role="tab" data-tab="register" id="tab-register" aria-selected="false" aria-controls="panel-register">Criar conta</button>
              </div>

              <!-- Painel: Login -->
              <div id="panel-login" class="auth-panel" role="tabpanel" aria-labelledby="tab-login">
                <h1 class="auth-title">Bem-vindo de volta</h1>
                <p class="auth-subtitle">Insira suas credenciais para acessar sua conta.</p>

                <form id="form-login" class="auth-form" novalidate>
                  <div class="auth-field">
                    <label for="login-email">Email</label>
                    <input type="email" id="login-email" placeholder="seu@email.com" autocomplete="email" required />
                  </div>
                  <div class="auth-field">
                    <label for="login-password">Senha</label>
                    <input type="password" id="login-password" placeholder="Mínimo 6 caracteres" autocomplete="current-password" required />
                  </div>
                  <button class="button button--primary button--full" type="submit" id="btn-login">
                    <span class="btn-text">Entrar</span>
                    <span class="btn-loading" style="display:none;">Entrando...</span>
                  </button>
                </form>

                <div class="auth-divider"><span>ou continue com</span></div>

                <button class="button button--outline button--full auth-google-btn" id="btn-google-login" type="button">
                  <svg width="20" height="20" viewBox="0 0 48 48" aria-hidden="true">
                    <path fill="#EA4335" d="M24 9.5c3.54 0 6.71 1.22 9.21 3.6l6.85-6.85C35.9 2.38 30.47 0 24 0 14.62 0 6.51 5.38 2.56 13.22l7.98 6.19C12.43 13.72 17.74 9.5 24 9.5z"/>
                    <path fill="#4285F4" d="M46.98 24.55c0-1.57-.15-3.09-.38-4.55H24v9.02h12.94c-.58 2.96-2.26 5.48-4.78 7.18l7.73 6c4.51-4.18 7.09-10.36 7.09-17.65z"/>
                    <path fill="#FBBC05" d="M10.53 28.59c-.48-1.45-.76-2.99-.76-4.59s.27-3.14.76-4.59l-7.98-6.19C.92 16.46 0 20.12 0 24c0 3.88.92 7.54 2.56 10.78l7.97-6.19z"/>
                    <path fill="#34A853" d="M24 48c6.48 0 11.93-2.13 15.89-5.81l-7.73-6c-2.15 1.45-4.92 2.3-8.16 2.3-6.26 0-11.57-4.22-13.47-9.91l-7.98 6.19C6.51 42.62 14.62 48 24 48z"/>
                  </svg>
                  Entrar com Google
                </button>
              </div>

              <!-- Painel: Cadastro -->
              <div id="panel-register" class="auth-panel" role="tabpanel" aria-labelledby="tab-register" style="display:none;">
                <h1 class="auth-title">Crie sua conta</h1>
                <p class="auth-subtitle">Cadastre-se e ganhe 10% de desconto na primeira compra.</p>

                <form id="form-register" class="auth-form" novalidate>
                  <div class="auth-field">
                    <label for="register-name">Nome completo</label>
                    <input type="text" id="register-name" placeholder="Seu nome" autocomplete="name" required />
                  </div>
                  <div class="auth-field">
                    <label for="register-email">Email</label>
                    <input type="email" id="register-email" placeholder="seu@email.com" autocomplete="email" required />
                  </div>
                  <div class="auth-field">
                    <label for="register-password">Senha</label>
                    <input type="password" id="register-password" placeholder="Mínimo 6 caracteres" autocomplete="new-password" required />
                  </div>
                  <div class="auth-field">
                    <label for="register-confirm">Confirmar senha</label>
                    <input type="password" id="register-confirm" placeholder="Repita a senha" autocomplete="new-password" required />
                  </div>
                  <button class="button button--primary button--full" type="submit" id="btn-register">
                    <span class="btn-text">Criar conta</span>
                    <span class="btn-loading" style="display:none;">Criando...</span>
                  </button>
                </form>

                <div class="auth-divider"><span>ou continue com</span></div>

                <button class="button button--outline button--full auth-google-btn" id="btn-google-register" type="button">
                  <svg width="20" height="20" viewBox="0 0 48 48" aria-hidden="true">
                    <path fill="#EA4335" d="M24 9.5c3.54 0 6.71 1.22 9.21 3.6l6.85-6.85C35.9 2.38 30.47 0 24 0 14.62 0 6.51 5.38 2.56 13.22l7.98 6.19C12.43 13.72 17.74 9.5 24 9.5z"/>
                    <path fill="#4285F4" d="M46.98 24.55c0-1.57-.15-3.09-.38-4.55H24v9.02h12.94c-.58 2.96-2.26 5.48-4.78 7.18l7.73 6c4.51-4.18 7.09-10.36 7.09-17.65z"/>
                    <path fill="#FBBC05" d="M10.53 28.59c-.48-1.45-.76-2.99-.76-4.59s.27-3.14.76-4.59l-7.98-6.19C.92 16.46 0 20.12 0 24c0 3.88.92 7.54 2.56 10.78l7.97-6.19z"/>
                    <path fill="#34A853" d="M24 48c6.48 0 11.93-2.13 15.89-5.81l-7.73-6c-2.15 1.45-4.92 2.3-8.16 2.3-6.26 0-11.57-4.22-13.47-9.91l-7.98 6.19C6.51 42.62 14.62 48 24 48z"/>
                  </svg>
                  Cadastrar com Google
                </button>
              </div>
            </div>

            <!-- Info lateral -->
            <div class="auth-info">
              <div class="auth-info__card">
                <h2>Por que criar uma conta?</h2>
                <ul style="margin-top: 1.25rem; list-style: none; display: grid; gap: 1rem;">
                  <li style="display: flex; gap: 0.75rem; align-items: start;">
                    <span style="font-size: 1.3rem;"></span>
                    <div>
                      <strong>Recomendações personalizadas</strong>
                      <p style="color: var(--muted); font-size: 0.9rem; margin-top: 0.25rem;">Vinhos selecionados com base no seu perfil de degustação.</p>
                    </div>
                  </li>
                  <li style="display: flex; gap: 0.75rem; align-items: start;">
                    <span style="font-size: 1.3rem;"></span>
                    <div>
                      <strong>Acompanhe pedidos</strong>
                      <p style="color: var(--muted); font-size: 0.9rem; margin-top: 0.25rem;">Histórico completo dos seus pedidos e entregas.</p>
                    </div>
                  </li>
                  <li style="display: flex; gap: 0.75rem; align-items: start;">
                    <span style="font-size: 1.3rem;"></span>
                    <div>
                      <strong>Ofertas exclusivas</strong>
                      <p style="color: var(--muted); font-size: 0.9rem; margin-top: 0.25rem;">Descontos e promoções disponíveis apenas para membros.</p>
                    </div>
                  </li>
                </ul>

                <div style="margin-top: 2rem; padding-top: 1.5rem; border-top: 1px solid var(--border);">
                  <p style="font-size: 0.85rem; color: var(--muted); line-height: 1.6;">
                    <strong style="color: var(--dark);">Seus dados estão seguros.</strong><br/>
                    A autenticação é gerenciada pelo <strong>Google Firebase</strong>, garantindo proteção contra acessos não autorizados.
                  </p>
                </div>
              </div>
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

    <!-- Firebase config + Auth module -->
    <script src="../js/firebase-config.js"></script>

    <script>
      (function () {
        var existingUser = window.FirebaseAuth.getUser();
        if (existingUser) {
          window.location.href = 'index.jsp';
          return;
        }

        var tabs = document.querySelectorAll('.auth-tab');
        var panelLogin = document.getElementById('panel-login');
        var panelRegister = document.getElementById('panel-register');
        var formLogin = document.getElementById('form-login');
        var formRegister = document.getElementById('form-register');
        var errorBox = document.getElementById('auth-error');
        var successBox = document.getElementById('auth-success');
        var btnGoogleLogin = document.getElementById('btn-google-login');
        var btnGoogleRegister = document.getElementById('btn-google-register');

        tabs.forEach(function (tab) {
          tab.addEventListener('click', function () {
            tabs.forEach(function (t) {
              t.classList.remove('auth-tab--active');
              t.setAttribute('aria-selected', 'false');
            });
            tab.classList.add('auth-tab--active');
            tab.setAttribute('aria-selected', 'true');

            hideMessages();

            if (tab.dataset.tab === 'login') {
              panelLogin.style.display = 'block';
              panelRegister.style.display = 'none';
            } else {
              panelLogin.style.display = 'none';
              panelRegister.style.display = 'block';
            }
          });
        });

        function showError(msg) {
          errorBox.textContent = msg;
          errorBox.style.display = 'block';
          successBox.style.display = 'none';
        }

        function showSuccess(msg) {
          successBox.textContent = msg;
          successBox.style.display = 'block';
          errorBox.style.display = 'none';
        }

        function hideMessages() {
          errorBox.style.display = 'none';
          successBox.style.display = 'none';
        }

        function setLoading(btn, loading) {
          var textEl = btn.querySelector('.btn-text');
          var loadEl = btn.querySelector('.btn-loading');
          if (textEl) textEl.style.display = loading ? 'none' : '';
          if (loadEl) loadEl.style.display = loading ? '' : 'none';
          btn.disabled = loading;
        }

        function onAuthSuccess(user) {
          showSuccess('Login realizado com sucesso! Redirecionando...');
          setTimeout(function () {
            window.location.href = 'index.jsp';
          }, 1000);
        }

        formLogin.addEventListener('submit', async function (e) {
          e.preventDefault();
          hideMessages();

          var email = document.getElementById('login-email').value.trim();
          var password = document.getElementById('login-password').value;

          if (!email || !password) {
            showError('Preencha todos os campos.');
            return;
          }

          var btn = document.getElementById('btn-login');
          setLoading(btn, true);

          try {
            var result = await window.FirebaseAuth.login(email, password);
            if (result.success) {
              onAuthSuccess(result.user);
            } else {
              showError(result.error);
              setLoading(btn, false);
            }
          } catch (err) {
            showError('Ocorreu um erro. Tente novamente.');
            setLoading(btn, false);
          }
        });

        formRegister.addEventListener('submit', async function (e) {
          e.preventDefault();
          hideMessages();

          var name = document.getElementById('register-name').value.trim();
          var email = document.getElementById('register-email').value.trim();
          var password = document.getElementById('register-password').value;
          var confirm = document.getElementById('register-confirm').value;

          if (!name || !email || !password || !confirm) {
            showError('Preencha todos os campos.');
            return;
          }
          if (password.length < 6) {
            showError('A senha precisa ter pelo menos 6 caracteres.');
            return;
          }
          if (password !== confirm) {
            showError('As senhas não coincidem.');
            return;
          }

          var btn = document.getElementById('btn-register');
          setLoading(btn, true);

          try {
            var result = await window.FirebaseAuth.register(email, password, name);
            if (result.success) {
              onAuthSuccess(result.user);
            } else {
              showError(result.error);
              setLoading(btn, false);
            }
          } catch (err) {
            showError('Ocorreu um erro. Tente novamente.');
            setLoading(btn, false);
          }
        });

        async function handleGoogleLogin() {
          hideMessages();
          try {
            var result = await window.FirebaseAuth.loginWithGoogle();
            if (result.success) {
              onAuthSuccess(result.user);
            } else {
              showError(result.error);
            }
          } catch (err) {
            showError('Erro ao conectar com o Google.');
          }
        }

        btnGoogleLogin.addEventListener('click', handleGoogleLogin);
        btnGoogleRegister.addEventListener('click', handleGoogleLogin);
      })();
    </script>
  </body>
</html>
