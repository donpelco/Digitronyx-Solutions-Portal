-- Crear tabla de usuarios admin
CREATE TABLE IF NOT EXISTS admin_users (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email TEXT NOT NULL UNIQUE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Habilitar RLS
ALTER TABLE admin_users ENABLE ROW LEVEL SECURITY;

-- Política: Cualquiera puede leer si es admin
CREATE POLICY "admin_users_select" ON admin_users FOR SELECT 
USING (auth.uid() IN (SELECT id FROM admin_users));

-- Política: Solo admin puede insertar
CREATE POLICY "admin_users_insert" ON admin_users FOR INSERT 
WITH CHECK (
  (SELECT (auth.jwt() -> 'user_metadata' ->> 'is_admin')::boolean) = true
);

-- Política: Solo admin puede actualizar
CREATE POLICY "admin_users_update" ON admin_users FOR UPDATE 
USING (
  (SELECT (auth.jwt() -> 'user_metadata' ->> 'is_admin')::boolean) = true
);

-- Política: Solo admin puede eliminar
CREATE POLICY "admin_users_delete" ON admin_users FOR DELETE 
USING (
  (SELECT (auth.jwt() -> 'user_metadata' ->> 'is_admin')::boolean) = true
);
