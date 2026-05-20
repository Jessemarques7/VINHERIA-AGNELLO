// Configuração do Firebase
const firebaseConfig = {
  apiKey: "SUA_API_KEY_AQUI",
  authDomain: "vinheria-agnello.firebaseapp.com",
  projectId: "vinheria-agnello",
  storageBucket: "vinheria-agnello.appspot.com",
  messagingSenderId: "123456789",
  appId: "1:123456789:web:abcdef123456",
};

const isFirebaseAvailable = typeof firebase !== "undefined";

let db = null;
let auth = null;

if (isFirebaseAvailable) {
  try {
    if (!firebase.apps.length) {
      firebase.initializeApp(firebaseConfig);
    }
    db = firebase.firestore();
    auth = firebase.auth();
  } catch (error) {
    console.warn("Firebase nao configurado, usando modo local.", error.message);
  }
} else {
  console.info("Firebase SDK nao carregado. Executando em modo offline.");
}

// Modulo de banco de dados (Firestore)
window.FirebaseDB = {
  async saveNewsletter(email) {
    if (db) {
      try {
        await db.collection("newsletter").add({
          email,
          subscribedAt: firebase.firestore.FieldValue.serverTimestamp(),
          source: "website",
        });
        return true;
      } catch (error) {
        console.error("Erro ao salvar newsletter:", error);
      }
    }
    const subs = JSON.parse(localStorage.getItem("va_newsletter") || "[]");
    subs.push({ email, date: new Date().toISOString() });
    localStorage.setItem("va_newsletter", JSON.stringify(subs));
    return true;
  },

  async saveOrder(orderData) {
    if (db) {
      try {
        const docRef = await db.collection("orders").add({
          ...orderData,
          createdAt: firebase.firestore.FieldValue.serverTimestamp(),
          status: "pendente",
        });
        return docRef.id;
      } catch (error) {
        console.error("Erro ao salvar pedido:", error);
      }
    }
    const orders = JSON.parse(localStorage.getItem("va_orders") || "[]");
    const orderId = "ORD-" + Date.now();
    orders.push({ id: orderId, ...orderData, date: new Date().toISOString() });
    localStorage.setItem("va_orders", JSON.stringify(orders));
    return orderId;
  },

  async getOrders(userId) {
    if (db && userId) {
      try {
        const snapshot = await db
          .collection("orders")
          .where("userId", "==", userId)
          .orderBy("createdAt", "desc")
          .get();

        return snapshot.docs.map((doc) => ({
          id: doc.id,
          ...doc.data(),
        }));
      } catch (error) {
        console.error("Erro ao buscar pedidos:", error);
      }
    }
    return JSON.parse(localStorage.getItem("va_orders") || "[]");
  },

  async saveReview(wineId, reviewData) {
    if (db) {
      try {
        await db.collection("reviews").add({
          wineId,
          ...reviewData,
          createdAt: firebase.firestore.FieldValue.serverTimestamp(),
        });
        return true;
      } catch (error) {
        console.error("Erro ao salvar avaliacao:", error);
      }
    }
    const reviews = JSON.parse(localStorage.getItem("va_reviews") || "[]");
    reviews.push({ wineId, ...reviewData, date: new Date().toISOString() });
    localStorage.setItem("va_reviews", JSON.stringify(reviews));
    return true;
  },

  async saveUserProfile(userId, profileData) {
    if (db) {
      try {
        await db
          .collection("users")
          .doc(userId)
          .set(profileData, { merge: true });
        return true;
      } catch (error) {
        console.error("Erro ao salvar perfil:", error);
      }
    }
    localStorage.setItem("va_user_profile", JSON.stringify(profileData));
    return true;
  },

  async getUserProfile(userId) {
    if (db && userId) {
      try {
        const doc = await db.collection("users").doc(userId).get();
        if (doc.exists) return doc.data();
      } catch (error) {
        console.error("Erro ao buscar perfil:", error);
      }
    }
    return JSON.parse(localStorage.getItem("va_user_profile") || "null");
  },
};

// Modulo de autenticacao (Firebase Auth)
window.FirebaseAuth = {
  currentUser: null,

  async register(email, password, displayName) {
    if (auth) {
      try {
        const credential = await auth.createUserWithEmailAndPassword(
          email,
          password
        );
        await credential.user.updateProfile({ displayName });

        await window.FirebaseDB.saveUserProfile(credential.user.uid, {
          name: displayName,
          email,
          createdAt: new Date().toISOString(),
        });

        this.currentUser = credential.user;
        return { success: true, user: credential.user };
      } catch (error) {
        return { success: false, error: this._translateError(error.code) };
      }
    }

    const users = JSON.parse(localStorage.getItem("va_users") || "[]");
    if (users.find((u) => u.email === email)) {
      return { success: false, error: "Este email ja esta cadastrado." };
    }

    const user = {
      uid: "user_" + Date.now(),
      email,
      displayName,
      createdAt: new Date().toISOString(),
    };
    users.push({ ...user, password });
    localStorage.setItem("va_users", JSON.stringify(users));
    this._setLocalUser(user);
    return { success: true, user };
  },

  async login(email, password) {
    if (auth) {
      try {
        const credential = await auth.signInWithEmailAndPassword(
          email,
          password
        );
        this.currentUser = credential.user;
        return { success: true, user: credential.user };
      } catch (error) {
        return { success: false, error: this._translateError(error.code) };
      }
    }

    const users = JSON.parse(localStorage.getItem("va_users") || "[]");
    const user = users.find(
      (u) => u.email === email && u.password === password
    );
    if (!user) {
      return { success: false, error: "Email ou senha incorretos." };
    }
    this._setLocalUser(user);
    return { success: true, user };
  },

  async loginWithGoogle() {
    if (auth) {
      try {
        const provider = new firebase.auth.GoogleAuthProvider();
        const credential = await auth.signInWithPopup(provider);

        await window.FirebaseDB.saveUserProfile(credential.user.uid, {
          name: credential.user.displayName,
          email: credential.user.email,
          photo: credential.user.photoURL,
          provider: "google",
        });

        this.currentUser = credential.user;
        return { success: true, user: credential.user };
      } catch (error) {
        return { success: false, error: this._translateError(error.code) };
      }
    }

    const user = {
      uid: "google_" + Date.now(),
      email: "usuario@gmail.com",
      displayName: "Usuario Google",
      provider: "google",
    };
    this._setLocalUser(user);
    return { success: true, user };
  },

  async logout() {
    if (auth) {
      try {
        await auth.signOut();
      } catch (error) {
        console.error("Erro ao fazer logout:", error);
      }
    }
    localStorage.removeItem("va_current_user");
    this.currentUser = null;
    window.dispatchEvent(new Event("auth-changed"));
  },

  getUser() {
    if (auth && auth.currentUser) {
      return auth.currentUser;
    }
    return JSON.parse(localStorage.getItem("va_current_user") || "null");
  },

  onAuthStateChanged(callback) {
    if (auth) {
      auth.onAuthStateChanged((user) => {
        this.currentUser = user;
        callback(user);
      });
    } else {
      const user = this.getUser();
      this.currentUser = user;
      callback(user);
    }
  },

  _setLocalUser(user) {
    const safeUser = {
      uid: user.uid,
      email: user.email,
      displayName: user.displayName,
    };
    localStorage.setItem("va_current_user", JSON.stringify(safeUser));
    this.currentUser = safeUser;
    window.dispatchEvent(new Event("auth-changed"));
  },

  _translateError(code) {
    const errors = {
      "auth/email-already-in-use": "Este email ja esta cadastrado.",
      "auth/invalid-email": "Email invalido.",
      "auth/operation-not-allowed": "Operacao nao permitida.",
      "auth/weak-password": "A senha precisa ter pelo menos 6 caracteres.",
      "auth/user-disabled": "Esta conta foi desabilitada.",
      "auth/user-not-found": "Usuario nao encontrado.",
      "auth/wrong-password": "Senha incorreta.",
      "auth/too-many-requests": "Muitas tentativas. Tente novamente mais tarde.",
      "auth/popup-closed-by-user": "Login cancelado.",
    };
    return errors[code] || "Ocorreu um erro. Tente novamente.";
  },
};
