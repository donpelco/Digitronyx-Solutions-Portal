-- Crear usuario admin con email y metadata
-- NOTA: Este script crea el usuario. Debes configurar la contraseña desde el panel de Supabase
-- o usar "Olvide mi contraseña" para establecerla

-- Crear entrada en admin_users (esto requiere que el usuario auth.users ya exista)
INSERT INTO public.admin_users (id, email, created_at)
SELECT id, email, now()
FROM auth.users
WHERE email = 'admin@digitronyx.com'
ON CONFLICT (id) DO NOTHING;
