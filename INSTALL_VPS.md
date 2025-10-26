# 🚀 Guia de Instalação - Site Tech no VPS

## ✅ **Você está aqui! Já rodou os comandos iniciais!**

---

## 📥 **AGORA: Enviar os Arquivos**

### **Opção 1: WinSCP (Recomendado - Mais Fácil)**

1. **Baixar WinSCP:** https://winscp.net/eng/download.php
2. **Abrir e Conectar:**
   - Host: `SEU_IP_DO_VPS`
   - Usuário: `root`
   - Senha: `a que você usou no PuTTY`
   - Porta: `22`
3. **Arrastar a pasta extraída** para `/home/sitetech/`

### **Opção 2: CMD/PowerShell**

```cmd
cd C:\caminho\da\pasta\extraida
scp -r * root@SEU_IP:/home/sitetech/
```

---

## ⚙️ **Depois de enviar, volte pro PuTTY e rode:**

### **1. Entrar na pasta:**
```bash
cd /home/sitetech
```

### **2. Instalar dependências:**
```bash
npm install
```

### **3. Criar arquivo .env:**
```bash
nano .env
```

**Cole isso (clique direito):**
```env
NODE_ENV=production
DATABASE_URL=postgresql://postgres:SUA_SENHA@localhost:5432/sitetech
PGHOST=localhost
PGPORT=5432
PGUSER=postgres
PGPASSWORD=SUA_SENHA
PGDATABASE=sitetech
SESSION_SECRET=Cole_Uma_Senha_Muito_Forte_Aqui_Random123456
```

**Salvar:** `Ctrl+O`, `Enter`, `Ctrl+X`

---

### **4. Configurar senha do PostgreSQL:**
```bash
sudo -u postgres psql
```

Dentro do PostgreSQL:
```sql
ALTER USER postgres PASSWORD 'SuaSenhaSuperForte123';
CREATE DATABASE sitetech;
\q
```

---

### **5. Criar as tabelas:**
```bash
npm run db:push
```

Se der erro, rode:
```bash
npm run db:push --force
```

---

### **6. Criar usuário admin:**
```bash
sudo -u postgres psql -d sitetech
```

Dentro do PostgreSQL:
```sql
INSERT INTO auth_users (username, password_hash, display_name, is_admin)
VALUES ('admin@sitetech.com', '$2b$10$INhOj472Ya34eihg9TFJOO7HitayPb.Xepe1.LxO5fMmZeKdU7.0i', 'Administrador', true);
\q
```

**Login:** `admin@sitetech.com`  
**Senha:** `Admin001`

---

### **7. Build do projeto:**
```bash
npm run build
```

---

### **8. Iniciar o site:**
```bash
pm2 start dist/index.js --name sitetech
pm2 save
pm2 startup
```

---

## 🌐 **Apontar o Domínio**

No painel da Hostinger:
1. **Domínios** → Seu domínio
2. **DNS/Nameservers**
3. Adicionar **registro A**:
   - Nome: `@`
   - Aponta para: `IP do VPS`
   - TTL: `14400`

Aguarde 10-30 minutos para propagar!

---

## ✅ **Comandos Úteis**

```bash
# Ver logs
pm2 logs sitetech

# Reiniciar
pm2 restart sitetech

# Status
pm2 status

# Parar
pm2 stop sitetech
```

---

## 🎉 **Pronto!**

Seu site estará em: `http://seu-dominio.com`

Admin: `http://seu-dominio.com/admin/login`
