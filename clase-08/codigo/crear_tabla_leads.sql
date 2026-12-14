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

-- Solo n8n, con la Secret Key, puede leer y escribir: la página nunca entra directo.
alter table leads enable row level security;
