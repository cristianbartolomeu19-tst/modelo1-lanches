-- Script completo para criar todas as tabelas
-- Execute no PostgreSQL do VPS

-- Tabela de sessões
CREATE TABLE IF NOT EXISTS sessions (
  sid VARCHAR PRIMARY KEY,
  sess JSONB NOT NULL,
  expire TIMESTAMP NOT NULL
);
CREATE INDEX IF NOT EXISTS IDX_session_expire ON sessions(expire);

-- Tabela de usuários (autenticação)
CREATE TABLE IF NOT EXISTS users (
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
CREATE TABLE IF NOT EXISTS settings (
  id SERIAL PRIMARY KEY,
  site_name VARCHAR(255) NOT NULL DEFAULT 'Site Tech',
  whatsapp_number VARCHAR(20) NOT NULL DEFAULT '5519991070957',
  delivery_fee NUMERIC(10, 2) NOT NULL DEFAULT 8.00,
  hero_title TEXT NOT NULL DEFAULT 'O melhor lanche da cidade',
  hero_subtitle TEXT NOT NULL DEFAULT 'Site Tech',
  logo_url TEXT,
  hero_banner_url TEXT,
  primary_color VARCHAR(7) DEFAULT '#E63946',
  accent_color VARCHAR(7) DEFAULT '#F9C74F',
  is_maintenance_mode BOOLEAN DEFAULT false,
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabela de categorias
CREATE TABLE IF NOT EXISTS categories (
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
CREATE TABLE IF NOT EXISTS products (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  slug VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  price NUMERIC(10, 2) NOT NULL,
  category_id INTEGER NOT NULL REFERENCES categories(id) ON DELETE CASCADE,
  image_url TEXT NOT NULL,
  emoji VARCHAR(10),
  is_active BOOLEAN DEFAULT true,
  display_order INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabela de extras
CREATE TABLE IF NOT EXISTS extras (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  price NUMERIC(10, 2) NOT NULL,
  description TEXT,
  is_active BOOLEAN DEFAULT true,
  display_order INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabela de relação produto-extras
CREATE TABLE IF NOT EXISTS product_extras (
  id SERIAL PRIMARY KEY,
  product_id INTEGER NOT NULL REFERENCES products(id) ON DELETE CASCADE,
  extra_id INTEGER NOT NULL REFERENCES extras(id) ON DELETE CASCADE,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Tabela de pedidos
CREATE TABLE IF NOT EXISTS orders (
  id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(id) ON DELETE SET NULL,
  total NUMERIC(10, 2) NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'sent',
  items_data JSONB NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);

-- Tabela de banners
CREATE TABLE IF NOT EXISTS banners (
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

-- Tabela de tema
CREATE TABLE IF NOT EXISTS theme (
  id SERIAL PRIMARY KEY,
  primary_color VARCHAR(7) DEFAULT '#dc2626',
  accent_color VARCHAR(7) DEFAULT '#fbbf24',
  background_color VARCHAR(7) DEFAULT '#ffffff',
  text_color VARCHAR(7) DEFAULT '#000000',
  background_image_url TEXT,
  overlay_color VARCHAR(20),
  overlay_opacity NUMERIC(3, 2) DEFAULT 0.5,
  custom_css TEXT,
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Tabela de promoções
CREATE TABLE IF NOT EXISTS promotions (
  id SERIAL PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  description TEXT,
  discount_type VARCHAR(20) NOT NULL DEFAULT 'percentage',
  discount_value NUMERIC(10, 2) NOT NULL,
  min_order_value NUMERIC(10, 2),
  max_discount_amount NUMERIC(10, 2),
  promo_code VARCHAR(50) UNIQUE,
  start_date TIMESTAMP NOT NULL,
  end_date TIMESTAMP NOT NULL,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

-- Inserir configuração padrão de tema (se não existir)
INSERT INTO theme (primary_color, accent_color, background_color, text_color)
SELECT '#dc2626', '#fbbf24', '#ffffff', '#000000'
WHERE NOT EXISTS (SELECT 1 FROM theme LIMIT 1);

-- Inserir configuração padrão do site (se não existir)
INSERT INTO settings (site_name, whatsapp_number, delivery_fee, hero_title, hero_subtitle)
SELECT 'Site Tech', '5519991070957', 8.00, 'O melhor lanche da cidade', 'Site Tech'
WHERE NOT EXISTS (SELECT 1 FROM settings LIMIT 1);
