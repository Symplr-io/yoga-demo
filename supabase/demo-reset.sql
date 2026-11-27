-- The yoga demo's backend, on the demo Supabase project. Run it once in the SQL editor
-- as postgres, on a project where the shared demo account demo@symplr.io already exists.
--
-- 1. The app's schema, with row-level security on every table: the public anon key reads
--    only rows marked is_sample, and a signed-in user reads only their own rows.
-- 2. The sample rows, kept in demo_admin.
-- 3. demo_admin.reset_yoga(), which puts the tables back to the sample every 30 minutes.
--
-- Afterwards, add symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f to PostgREST's exposed schemas (Settings > API).

create extension if not exists pg_cron with schema pg_catalog;

create schema if not exists symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f;
grant usage on schema symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f to anon, authenticated, service_role;
create table symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.classes (
  "id" uuid default gen_random_uuid() not null,
  "thumbnail_url" character varying(255),
  "created_at" timestamp with time zone default now() not null,
  "updated_at" timestamp with time zone default now() not null,
  "auth_user_id" uuid not null,
  "is_sample" boolean default false not null,
  constraint "classes_pkey" PRIMARY KEY (id)
);
alter table symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.classes enable row level security;
create policy "owner_delete" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.classes as permissive for delete to authenticated using ((auth.uid() = auth_user_id));
create policy "owner_insert" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.classes as permissive for insert to authenticated with check ((auth.uid() = auth_user_id));
create policy "owner_select" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.classes as permissive for select to authenticated using ((auth.uid() = auth_user_id));
create policy "owner_update" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.classes as permissive for update to authenticated using ((auth.uid() = auth_user_id)) with check ((auth.uid() = auth_user_id));
create policy "sample_select" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.classes as permissive for select to anon,authenticated using (is_sample);
grant select, insert, update, delete on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.classes to anon, authenticated, service_role;
create table symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.homes (
  "id" uuid default gen_random_uuid() not null,
  "image_url" character varying(255),
  "name" character varying(255),
  "subtitle" character varying(255),
  "category" character varying(255),
  "status" character varying(255),
  "created_at" timestamp with time zone default now() not null,
  "updated_at" timestamp with time zone default now() not null,
  "auth_user_id" uuid not null,
  "is_sample" boolean default false not null,
  constraint "homes_pkey" PRIMARY KEY (id)
);
alter table symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.homes enable row level security;
create policy "owner_delete" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.homes as permissive for delete to authenticated using ((auth.uid() = auth_user_id));
create policy "owner_insert" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.homes as permissive for insert to authenticated with check ((auth.uid() = auth_user_id));
create policy "owner_select" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.homes as permissive for select to authenticated using ((auth.uid() = auth_user_id));
create policy "owner_update" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.homes as permissive for update to authenticated using ((auth.uid() = auth_user_id)) with check ((auth.uid() = auth_user_id));
create policy "sample_select" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.homes as permissive for select to anon,authenticated using (is_sample);
grant select, insert, update, delete on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.homes to anon, authenticated, service_role;
create table symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.paywalls (
  "id" uuid default gen_random_uuid() not null,
  "image_url" character varying(255),
  "name" character varying(255),
  "created_at" timestamp with time zone default now() not null,
  "updated_at" timestamp with time zone default now() not null,
  "auth_user_id" uuid not null,
  "is_sample" boolean default false not null,
  constraint "paywalls_pkey" PRIMARY KEY (id)
);
alter table symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.paywalls enable row level security;
create policy "owner_delete" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.paywalls as permissive for delete to authenticated using ((auth.uid() = auth_user_id));
create policy "owner_insert" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.paywalls as permissive for insert to authenticated with check ((auth.uid() = auth_user_id));
create policy "owner_select" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.paywalls as permissive for select to authenticated using ((auth.uid() = auth_user_id));
create policy "owner_update" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.paywalls as permissive for update to authenticated using ((auth.uid() = auth_user_id)) with check ((auth.uid() = auth_user_id));
create policy "sample_select" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.paywalls as permissive for select to anon,authenticated using (is_sample);
grant select, insert, update, delete on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.paywalls to anon, authenticated, service_role;
create table symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.products (
  "id" uuid default gen_random_uuid() not null,
  "name" character varying(255),
  "image_url" character varying(255),
  "subtitle" character varying(255),
  "category" character varying(255),
  "price" character varying(255),
  "count" character varying(255),
  "created_at" timestamp with time zone default now() not null,
  "updated_at" timestamp with time zone default now() not null,
  "auth_user_id" uuid not null,
  "is_sample" boolean default false not null,
  constraint "products_pkey" PRIMARY KEY (id)
);
alter table symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.products enable row level security;
create policy "owner_delete" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.products as permissive for delete to authenticated using ((auth.uid() = auth_user_id));
create policy "owner_insert" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.products as permissive for insert to authenticated with check ((auth.uid() = auth_user_id));
create policy "owner_select" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.products as permissive for select to authenticated using ((auth.uid() = auth_user_id));
create policy "owner_update" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.products as permissive for update to authenticated using ((auth.uid() = auth_user_id)) with check ((auth.uid() = auth_user_id));
create policy "sample_select" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.products as permissive for select to anon,authenticated using (is_sample);
grant select, insert, update, delete on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.products to anon, authenticated, service_role;
create table symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.profiles (
  "id" uuid default gen_random_uuid() not null,
  "display_name" character varying(255),
  "email" character varying(255),
  "avatar_url" character varying(255),
  "created_at" timestamp with time zone default now() not null,
  "updated_at" timestamp with time zone default now() not null,
  "auth_user_id" uuid not null,
  "is_sample" boolean default false not null,
  constraint "profiles_auth_user_id_key" UNIQUE (auth_user_id),
  constraint "profiles_pkey" PRIMARY KEY (id)
);
alter table symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.profiles enable row level security;
create policy "owner_delete" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.profiles as permissive for delete to authenticated using ((auth.uid() = auth_user_id));
create policy "owner_insert" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.profiles as permissive for insert to authenticated with check ((auth.uid() = auth_user_id));
create policy "owner_select" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.profiles as permissive for select to authenticated using ((auth.uid() = auth_user_id));
create policy "owner_update" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.profiles as permissive for update to authenticated using ((auth.uid() = auth_user_id)) with check ((auth.uid() = auth_user_id));
create policy "sample_select" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.profiles as permissive for select to anon,authenticated using (is_sample);
grant select, insert, update, delete on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.profiles to anon, authenticated, service_role;
create table symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.settings (
  "id" uuid default gen_random_uuid() not null,
  "name" character varying(255),
  "image_url" character varying(255),
  "created_at" timestamp with time zone default now() not null,
  "updated_at" timestamp with time zone default now() not null,
  "auth_user_id" uuid not null,
  "is_sample" boolean default false not null,
  constraint "settings_pkey" PRIMARY KEY (id)
);
alter table symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.settings enable row level security;
create policy "owner_delete" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.settings as permissive for delete to authenticated using ((auth.uid() = auth_user_id));
create policy "owner_insert" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.settings as permissive for insert to authenticated with check ((auth.uid() = auth_user_id));
create policy "owner_select" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.settings as permissive for select to authenticated using ((auth.uid() = auth_user_id));
create policy "owner_update" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.settings as permissive for update to authenticated using ((auth.uid() = auth_user_id)) with check ((auth.uid() = auth_user_id));
create policy "sample_select" on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.settings as permissive for select to anon,authenticated using (is_sample);
grant select, insert, update, delete on symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.settings to anon, authenticated, service_role;
CREATE OR REPLACE FUNCTION symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f_classes_set_auth_us()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
       BEGIN
         IF NEW.auth_user_id IS NULL THEN
           NEW.auth_user_id := auth.uid();
         END IF;
         RETURN NEW;
       END;
       $function$;
CREATE OR REPLACE FUNCTION symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f_homes_set_auth_user()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
       BEGIN
         IF NEW.auth_user_id IS NULL THEN
           NEW.auth_user_id := auth.uid();
         END IF;
         RETURN NEW;
       END;
       $function$;
CREATE OR REPLACE FUNCTION symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f_paywalls_set_auth_u()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
       BEGIN
         IF NEW.auth_user_id IS NULL THEN
           NEW.auth_user_id := auth.uid();
         END IF;
         RETURN NEW;
       END;
       $function$;
CREATE OR REPLACE FUNCTION symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f_products_set_auth_u()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
       BEGIN
         IF NEW.auth_user_id IS NULL THEN
           NEW.auth_user_id := auth.uid();
         END IF;
         RETURN NEW;
       END;
       $function$;
CREATE OR REPLACE FUNCTION symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f_profiles_set_auth_u()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
       BEGIN
         IF NEW.auth_user_id IS NULL THEN
           NEW.auth_user_id := auth.uid();
         END IF;
         RETURN NEW;
       END;
       $function$;
CREATE OR REPLACE FUNCTION symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f_settings_set_auth_u()
 RETURNS trigger
 LANGUAGE plpgsql
 SECURITY DEFINER
AS $function$
       BEGIN
         IF NEW.auth_user_id IS NULL THEN
           NEW.auth_user_id := auth.uid();
         END IF;
         RETURN NEW;
       END;
       $function$;
CREATE TRIGGER trg_set_auth_user_id BEFORE INSERT ON symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.classes FOR EACH ROW EXECUTE FUNCTION symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f_classes_set_auth_us();
CREATE TRIGGER trg_set_auth_user_id BEFORE INSERT ON symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.homes FOR EACH ROW EXECUTE FUNCTION symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f_homes_set_auth_user();
CREATE TRIGGER trg_set_auth_user_id BEFORE INSERT ON symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.paywalls FOR EACH ROW EXECUTE FUNCTION symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f_paywalls_set_auth_u();
CREATE TRIGGER trg_set_auth_user_id BEFORE INSERT ON symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.products FOR EACH ROW EXECUTE FUNCTION symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f_products_set_auth_u();
CREATE TRIGGER trg_set_auth_user_id BEFORE INSERT ON symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.profiles FOR EACH ROW EXECUTE FUNCTION symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f_profiles_set_auth_u();
CREATE TRIGGER trg_set_auth_user_id BEFORE INSERT ON symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.settings FOR EACH ROW EXECUTE FUNCTION symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f_settings_set_auth_u();
create schema if not exists demo_admin;
revoke all on schema demo_admin from anon, authenticated, public;
create table demo_admin.yoga_seed_homes as select * from symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.homes with no data;
insert into demo_admin.yoga_seed_homes ("id", "name", "status", "category", "subtitle", "image_url", "is_sample", "created_at", "updated_at", "auth_user_id") values ('97772946-dfe3-4b72-9486-b9614d794ba5', 'Deep Stretch Release', null, 'All Levels', '25 min', 'https://wjvpjyvyavyapvrrmvjq.supabase.co/storage/v1/object/public/demo-assets/yoga/0ac642ce235852c3b01e58e7f23ae8fc558b2e40e4572221eb93c06f19d74952.png', true, '2026-11-23T16:33:11.70512+00:00', '2026-11-23T16:33:11.70512+00:00', 'dc9b81c8-0d95-4fec-9aeb-7bdb5a3f36dc');
insert into demo_admin.yoga_seed_homes ("id", "name", "status", "category", "subtitle", "image_url", "is_sample", "created_at", "updated_at", "auth_user_id") values ('ffd24859-0b4a-4233-86b4-30164ebb55f5', 'Gentle Morning Flow', null, 'Beginner', '15 min', 'https://wjvpjyvyavyapvrrmvjq.supabase.co/storage/v1/object/public/demo-assets/yoga/14604acdcf902709612441253a17e9bb910dc448b5b3fbc0a601ab4262b2b63a.png', true, '2026-11-23T16:33:11.70512+00:00', '2026-11-23T16:33:11.70512+00:00', 'dc9b81c8-0d95-4fec-9aeb-7bdb5a3f36dc');
create table demo_admin.yoga_seed_profiles as select * from symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.profiles with no data;
insert into demo_admin.yoga_seed_profiles ("id", "email", "is_sample", "avatar_url", "created_at", "updated_at", "auth_user_id", "display_name") values ('cb0ec548-0af9-4bb7-b416-a4aedc4c7994', 'sarah@email.com', true, null, '2026-11-23T16:33:24.972203+00:00', '2026-11-23T16:33:24.972203+00:00', 'dc9b81c8-0d95-4fec-9aeb-7bdb5a3f36dc', 'Sarah Mitchell');
create or replace function demo_admin.reset_yoga()
 returns void language plpgsql security definer set search_path to ''
as $function$
begin
  delete from symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.classes;
  delete from symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.homes;
  delete from symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.paywalls;
  delete from symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.products;
  delete from symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.profiles;
  delete from symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.settings;
  insert into symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.homes select * from demo_admin.yoga_seed_homes order by created_at;
  insert into symplr_44feb169_9030_4d3f_8bbd_4dce5605b98f.profiles select * from demo_admin.yoga_seed_profiles order by created_at;
end $function$;
revoke all on function demo_admin.reset_yoga() from public, anon, authenticated;
select demo_admin.reset_yoga();
select cron.schedule('yoga-reset', '*/30 * * * *', 'select demo_admin.reset_yoga()');
