-- Crear tabla de productos
CREATE TABLE IF NOT EXISTS products (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  specs TEXT NOT NULL,
  price NUMERIC NOT NULL,
  badge TEXT,
  badge_variant TEXT DEFAULT 'default',
  image TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Habilitar RLS
ALTER TABLE products ENABLE ROW LEVEL SECURITY;

-- Politica: Todos pueden leer productos
CREATE POLICY "products_select_all" ON products FOR SELECT USING (true);

-- Politica: Solo admins pueden insertar
CREATE POLICY "products_insert_admin" ON products FOR INSERT 
WITH CHECK (
  (SELECT (auth.jwt() -> 'user_metadata' ->> 'is_admin')::boolean) = true
);

-- Politica: Solo admins pueden actualizar
CREATE POLICY "products_update_admin" ON products FOR UPDATE 
USING (
  (SELECT (auth.jwt() -> 'user_metadata' ->> 'is_admin')::boolean) = true
);

-- Politica: Solo admins pueden eliminar
CREATE POLICY "products_delete_admin" ON products FOR DELETE 
USING (
  (SELECT (auth.jwt() -> 'user_metadata' ->> 'is_admin')::boolean) = true
);

-- Seed inicial de productos
INSERT INTO products (name, category, specs, price, badge, badge_variant, image) VALUES
('MacBook Pro 16"', 'Laptops', 'M3 Max, 36GB RAM, 1TB SSD', 3499, 'Nuevo', 'default', '/placeholder.svg?height=300&width=300'),
('ThinkPad X1 Carbon', 'Laptops', 'i7-1365U, 32GB RAM, 512GB', 1899, 'Popular', 'secondary', '/placeholder.svg?height=300&width=300'),
('ROG Zephyrus G14', 'Laptops', 'Ryzen 9, RTX 4090, 32GB', 2199, NULL, 'default', '/placeholder.svg?height=300&width=300'),
('RTX 4090 Ti', 'Componentes', '24GB GDDR6X, Ray Tracing', 1999, 'Premium', 'default', '/placeholder.svg?height=300&width=300'),
('Ryzen 9 7950X3D', 'Componentes', '16 Cores, 5.7GHz, 144MB Cache', 699, 'Gaming', 'secondary', '/placeholder.svg?height=300&width=300'),
('DDR5 64GB Kit', 'Componentes', '6400MHz, CL32, RGB', 299, NULL, 'default', '/placeholder.svg?height=300&width=300'),
('Dell PowerEdge R750', 'Servidores', 'Dual Xeon, 512GB, 8TB NVMe', 12999, 'Enterprise', 'default', '/placeholder.svg?height=300&width=300'),
('HPE ProLiant DL380', 'Servidores', 'Xeon Gold, 256GB, RAID', 8999, NULL, 'default', '/placeholder.svg?height=300&width=300'),
('Supermicro 4U', 'Servidores', 'AMD EPYC, 1TB RAM, 100TB', 24999, 'Data Center', 'secondary', '/placeholder.svg?height=300&width=300');
