-- MHA Version 54: Worker self-registration details for Supabase Auth.
-- Run once in Supabase SQL Editor. This does NOT delete or reset existing data.
-- The user is created by app signUp; this RPC stores their pending profile.
create or replace function public.mha_create_profile_request(
  p_user_id uuid,
  p_email text,
  p_requested_role text default 'booker',
  p_display_name text default '',
  p_phone text default ''
)
returns void
language plpgsql
security definer
set search_path = public, auth
as $$
begin
  if p_requested_role not in ('booker','admin') then
    raise exception 'Invalid requested role';
  end if;
  if not exists (
    select 1 from auth.users u
    where u.id=p_user_id and lower(u.email)=lower(p_email)
  ) then
    raise exception 'Auth account was not found for this email';
  end if;
  insert into public.mha_documents(collection,id,data,updated_at)
  values ('profiles',p_user_id::text,jsonb_build_object(
    'role','booker','requestedRole',p_requested_role,'status','pending',
    'email',lower(p_email),
    'displayName',coalesce(nullif(trim(p_display_name),''),split_part(lower(p_email),'@',1)),
    'phone',coalesce(p_phone,''),'createdAt',now()
  ),now())
  on conflict (collection,id) do update
    set data=excluded.data, updated_at=now()
    where public.mha_documents.data->>'status'='pending';
end;
$$;
grant execute on function public.mha_create_profile_request(uuid,text,text,text,text) to anon, authenticated;

-- Google OAuth must also be enabled in Supabase Dashboard:
-- Authentication > Providers > Google: enable and enter Google OAuth Client ID/Secret.
-- Authentication > URL Configuration: add the published MHA site URL to Site URL
-- and Redirect URLs (including the exact GitHub Pages path if applicable).
