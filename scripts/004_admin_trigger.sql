-- Función y trigger para auto-crear admin_user cuando el usuario tiene is_admin=true
CREATE OR REPLACE FUNCTION public.handle_new_admin_user()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  -- Verifica si el usuario tiene metadata is_admin = true
  IF (new.raw_user_meta_data ->> 'is_admin')::boolean = true THEN
    INSERT INTO public.admin_users (id, email)
    VALUES (new.id, new.email)
    ON CONFLICT (id) DO NOTHING;
  END IF;
  RETURN new;
END;
$$;

-- Eliminar trigger si existe
DROP TRIGGER IF EXISTS on_auth_user_created_admin ON auth.users;

-- Crear trigger
CREATE TRIGGER on_auth_user_created_admin
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION public.handle_new_admin_user();
