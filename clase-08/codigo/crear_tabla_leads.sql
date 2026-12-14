-- Tabla de leads del Estudio Rivas (Clase 8)
create table leads (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  first_name text not null,
  last_name text,
  email text not null unique,
  phone text,
  company_name text,
  company_size text,
  industry text,
  message text,
  source text not null default 'formulario_lovable',
  status text not null default 'nuevo',
  score integer not null default 0,
  grade text
);

-- Permiso para la API solo al rol de la Secret Key (n8n). La clave publicable no recibe ninguno.
grant select, insert, update, delete on table leads to service_role;

-- Seguridad por filas: sin reglas, nadie más lee ni escribe. La página nunca entra directo.
alter table leads enable row level security;
