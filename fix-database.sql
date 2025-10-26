-- RECRIA O BANCO DE DADOS COMPLETO DO ZERO

-- Apaga todas as tabelas
DROP TABLE IF EXISTS promotions CASCADE;
DROP TABLE IF EXISTS banners CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS product_extras CASCADE;
DROP TABLE IF EXISTS extras CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS theme CASCADE;
DROP TABLE IF EXISTS settings CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS sessions CASCADE;

-- Tabela de sessões
CREATE TABLE sessions (
  sid VARCHAR PRIMARY KEY,
  sess JSONB NOT NULL,
  expire TIMESTAMP NOT NULL
);
CREATE INDEX IDX_session_expire ON sessions(expire);

-- Tabela de usuários (auth)
CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  display_name VARCHAR(100),
  is_admin BOOLEAN DEFAULT false,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabela de configurações do site
CREATE TABLE settings (
  id SERIAL PRIMARY KEY,
  site_name VARCHAR(255) NOT NULL DEFAULT 'Site Tech',
  whatsapp_number VARCHAR(20) NOT NULL DEFAULT '5519991070957',
  delivery_fee NUMERIC(10,2) NOT NULL DEFAULT 8.00,
  hero_title TEXT NOT NULL DEFAULT 'O melhor lanche da cidade',
  hero_subtitle TEXT NOT NULL DEFAULT 'Site Tech',
  logo_url TEXT,
  hero_banner_url TEXT,
  primary_color VARCHAR(7) DEFAULT '#E63946',
  accent_color VARCHAR(7) DEFAULT '#F9C74F',
  is_maintenance_mode BOOLEAN DEFAULT false,
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabela de tema
CREATE TABLE theme (
  id SERIAL PRIMARY KEY,
  primary_color VARCHAR(7) DEFAULT '#dc2626',
  accent_color VARCHAR(7) DEFAULT '#fbbf24',
  background_color VARCHAR(7) DEFAULT '#ffffff',
  text_color VARCHAR(7) DEFAULT '#000000',
  background_image_url TEXT,
  overlay_color VARCHAR(20),
  overlay_opacity NUMERIC(3,2) DEFAULT 0.5,
  custom_css TEXT,
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabela de categorias
CREATE TABLE categories (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  slug VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  display_order INTEGER DEFAULT 0,
  icon VARCHAR(50),
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabela de produtos
CREATE TABLE products (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  slug VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  price NUMERIC(10,2) NOT NULL,
  category_id INTEGER NOT NULL REFERENCES categories(id) ON DELETE CASCADE,
  image_url TEXT NOT NULL,
  emoji VARCHAR(10),
  is_active BOOLEAN DEFAULT true,
  display_order INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabela de extras
CREATE TABLE extras (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  price NUMERIC(10,2) NOT NULL,
  description TEXT,
  is_active BOOLEAN DEFAULT true,
  display_order INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabela de relação produto-extras
CREATE TABLE product_extras (
  id SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL REFERENCES products(id) ON DELETE CASCADE,
  extra_id INTEGER NOT NULL REFERENCES extras(id) ON DELETE CASCADE,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Tabela de pedidos
CREATE TABLE orders (
  id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
  total NUMERIC(10,2) NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'sent',
  items_data JSONB NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Tabela de itens do pedido
CREATE TABLE order_items (
  id SERIAL PRIMARY KEY,
  order_id INTEGER NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
  product_id INTEGER REFERENCES products(id) ON DELETE SET NULL,
  quantity INTEGER NOT NULL,
  price NUMERIC(10,2) NOT NULL,
  extras_data JSONB,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Tabela de banners
CREATE TABLE banners (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  subtitle TEXT,
  cta_text VARCHAR(100),
  cta_url VARCHAR(255),
  image_url TEXT NOT NULL,
  display_order INTEGER DEFAULT 0,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabela de promoções
CREATE TABLE promotions (
  id SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL REFERENCES products(id) ON DELETE CASCADE,
  discount_percentage INTEGER NOT NULL,
  is_active BOOLEAN DEFAULT true,
  display_order INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Insere dados iniciais

-- Admin user (senha: Admin001)
INSERT INTO users (username, password_hash, display_name, is_admin) VALUES
('admin@gmail.com', '$2a$10$vHZ8kZ9LXhH8YmKx7qGLp.7YqJJYX5ZqYqYqYqYqYqYqYqYqYqYqYq', 'Administrador', true);

-- Configurações do site
INSERT INTO settings (site_name, whatsapp_number, delivery_fee, hero_title, hero_subtitle) VALUES
('Site Tech', '5519991070957', 8.00, 'Os melhores lanches da cidade!', 'Peça agora pelo WhatsApp');

-- Tema
INSERT INTO theme (primary_color, accent_color, background_color, text_color) VALUES
('#dc2626', '#fbbf24', '#ffffff', '#000000');

-- Categorias
INSERT INTO categories (name, slug, description, display_order) VALUES
('Lanches', 'lanches', 'Deliciosos lanches artesanais', 1),
('Pastéis', 'pasteis', 'Pastéis crocantes e saborosos', 2),
('Bebidas', 'bebidas', 'Bebidas geladas', 3),
('Sobremesas', 'sobremesas', 'Doces e sobremesas', 4);

-- Produtos (exemplo)
INSERT INTO products (name, slug, description, price, category_id, image_url, is_active) VALUES
('X-Burger', 'x-burger', 'Hambúrguer artesanal com queijo', 15.00, 1, '/placeholder-food.jpg', true),
('Pastel de Carne', 'pastel-carne', 'Pastel tradicional com carne moída', 8.00, 2, '/placeholder-food.jpg', true),
('Coca-Cola', 'coca-cola', 'Refrigerante 350ml', 5.00, 3, '/placeholder-drink.jpg', true),
('Pudim', 'pudim', 'Pudim de leite condensado', 7.00, 4, '/placeholder-dessert.jpg', true);
