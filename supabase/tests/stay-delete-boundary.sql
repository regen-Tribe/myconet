-- An admin deletes a stay: out of the portal, kept in stays_deleted (20270128000000_stay_delete.sql), proven on a
-- local Postgres with made-up people. Run it with supabase/tests/run.sh stay-delete-boundary.sql (it
-- refuses any host but 127.0.0.1 / localhost). Everything happens in one transaction that is rolled back. Prints only
-- test names and counts.

\set ON_ERROR_STOP 1
begin;
-- The bookings → stays trigger is deferred to commit; here it fires after each statement, as it would at commit
set constraints all immediate;
set local timezone = 'UTC';

create schema if not exists tests;
grant usage on schema tests to anon, authenticated, service_role;
create table tests.results (n serial, label text, pass boolean);
grant insert, select on tests.results to anon, authenticated, service_role;
grant usage on sequence tests.results_n_seq to anon, authenticated, service_role;
create function tests.err(q text) returns text language plpgsql as $$
begin execute q; return 'ok'; exception when others then return sqlstate; end $$;
create function tests.ok(label text, pass boolean) returns void language sql as $$
  insert into tests.results (label, pass) values (label, coalesce(pass, false)) $$;
grant execute on all functions in schema tests to anon, authenticated, service_role;

-- ── Made-up people, rooms, stays and their room bookings ──────────────────────
insert into auth.users (id, email, raw_user_meta_data) values
  ('00000000-0000-0000-0000-00000000000a', 'a@example.test', '{"first_name":"Ada"}'),
  ('00000000-0000-0000-0000-00000000000b', 'h@example.test', '{"first_name":"Hal"}'),
  ('00000000-0000-0000-0000-00000000000d', 'm@example.test', '{"first_name":"Mia"}'),
  ('00000000-0000-0000-0000-00000000000f', 'o@example.test', '{"first_name":"Oli"}'),
  ('00000000-0000-0000-0000-000000000010', 'g@example.test', '{"first_name":"Gia","placeholder":true}');
insert into public.circles (slug, name) values ('hospitality', 'Hospitality') on conflict do nothing;
update public.circles set duties = '{hosting}' where slug = 'hospitality';
update public.user_profiles set role = 'admin' where id = '00000000-0000-0000-0000-00000000000a';
update public.user_profiles set role = 'circle_lead', lead_circles = '{hospitality}' where id = '00000000-0000-0000-0000-00000000000b';
update public.user_profiles set approved = false where id = '00000000-0000-0000-0000-000000000010';
update public.user_profiles set role = 'member' where id in ('00000000-0000-0000-0000-00000000000d', '00000000-0000-0000-0000-00000000000f');

select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000a', true);
insert into public.booking_items (id, name, category, requires_approval) values
  ('00000000-0000-0000-0000-0000000000a1', 'Room one', 'accommodation', false),
  ('00000000-0000-0000-0000-0000000000a2', 'Shared room', 'accommodation', false);
insert into public.bookings (id, item_id, user_id, starts_at, ends_at, note) values
  ('00000000-0000-0000-0000-0000000000e1', '00000000-0000-0000-0000-0000000000a1', '00000000-0000-0000-0000-000000000010', '2027-03-01 00:00Z', '2027-03-20 00:00Z', 'Stay 1'),
  ('00000000-0000-0000-0000-0000000000e2', '00000000-0000-0000-0000-0000000000a2', '00000000-0000-0000-0000-00000000000d', '2027-04-01 00:00Z', '2027-04-10 00:00Z', 'Stays 2 and 3');
update public.bookings set status = 'confirmed' where status <> 'confirmed';
delete from public.stays;
-- s1 alone in Room one; s2 and s3 share a room
insert into public.stays (id, booker_id, item_id, booking_id, check_in, check_out, stage, source_channel) values
  ('00000000-0000-0000-0000-0000000000b1', '00000000-0000-0000-0000-000000000010', '00000000-0000-0000-0000-0000000000a1', '00000000-0000-0000-0000-0000000000e1', '2027-03-01', '2027-03-20', 'confirmed', 'website'),
  ('00000000-0000-0000-0000-0000000000b2', '00000000-0000-0000-0000-00000000000d', '00000000-0000-0000-0000-0000000000a2', '00000000-0000-0000-0000-0000000000e2', '2027-04-01', '2027-04-10', 'confirmed', 'website'),
  ('00000000-0000-0000-0000-0000000000b3', '00000000-0000-0000-0000-00000000000f', '00000000-0000-0000-0000-0000000000a2', '00000000-0000-0000-0000-0000000000e2', '2027-04-01', '2027-04-10', 'confirmed', 'website');
insert into public.stay_people (id, stay_id, profile_id, is_booker, first_name, email) values
  ('00000000-0000-0000-0000-0000000000c1', '00000000-0000-0000-0000-0000000000b1', '00000000-0000-0000-0000-000000000010', true, 'Gia', 'g@example.test');
insert into public.stay_contacts (person_id, phone) values ('00000000-0000-0000-0000-0000000000c1', '+50600000000');
insert into public.stay_links (hash, person_id) values (repeat('a', 64), '00000000-0000-0000-0000-0000000000c1');
insert into public.stay_staff (stay_id, next_step) values ('00000000-0000-0000-0000-0000000000b1', 'Call');
insert into public.stay_charges (stay_id, kind, amount) values ('00000000-0000-0000-0000-0000000000b1', 'food', 140);
insert into public.stay_payments (stay_id, amount, claimed_at) values ('00000000-0000-0000-0000-0000000000b1', 100, now());

insert into public.stay_payments (stay_id, amount, checked_at) values ('00000000-0000-0000-0000-0000000000b3', 100, now());
insert into public.presence (profile_id, presence, starts_on, note) values ('00000000-0000-0000-0000-000000000010', 'on_site', current_date, 'here');
create function tests.del(n text) returns text language sql as $$ select tests.err(format('select public.stay_delete(%L)', '00000000-0000-0000-0000-0000000000' || n)) $$;
grant execute on function tests.del(text) to anon, authenticated;

-- ── Who may not ───────────────────────────────────────────────────────────────
set local role anon;
select tests.ok('visitor: cannot delete a stay', tests.del('b1') = '42501');
set local role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-000000000010', true);
select tests.ok('the guest: cannot delete their own stay', tests.del('b1') = '42501');
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000b', true);
select tests.ok('hospitality lead: cannot delete a stay', tests.del('b1') = '42501');
select tests.ok('  all three are still there', (select count(*) from public.stays) = 3);

-- ── An admin ──────────────────────────────────────────────────────────────────
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000a', true);
select tests.ok('admin: a stay that isn''t there', tests.del('99') = 'P0002');
select tests.ok('admin: refused when money came in', tests.del('b3') = '22023' and exists (select 1 from public.stays where id = '00000000-0000-0000-0000-0000000000b3'));
select tests.ok('admin: nobody is hidden yet', (select count(*) from public.stays_hidden_profiles()) = 0);
select tests.ok('admin: deletes a stay', tests.del('b1') = 'ok');
select tests.ok('  it is gone from the stays', not exists (select 1 from public.stays where id = '00000000-0000-0000-0000-0000000000b1'));
select tests.ok('  its room is free', (select status from public.bookings where id = '00000000-0000-0000-0000-0000000000e1') = 'cancelled');
select tests.ok('  the guest with no account is hidden', (select array_agg(h) from public.stays_hidden_profiles() h) = array['00000000-0000-0000-0000-000000000010'::uuid]);
select tests.ok('  and no longer marked on site', not exists (select 1 from public.presence where profile_id = '00000000-0000-0000-0000-000000000010'));
select tests.ok('  an admin cannot read the kept copy', tests.err('select * from public.stays_deleted') = '42501');
select tests.ok('admin: deletes one of two in a shared room', tests.del('b2') = 'ok');
select tests.ok('  the room stays booked for the other', (select status from public.bookings where id = '00000000-0000-0000-0000-0000000000e2') = 'confirmed'
  and (select stage from public.stays where id = '00000000-0000-0000-0000-0000000000b3') = 'confirmed');
select tests.ok('  a guest with an account is never hidden', (select count(*) from public.stays_hidden_profiles()) = 1);
select set_config('request.jwt.claim.sub', '00000000-0000-0000-0000-00000000000d', true);
select tests.ok('a member: sees no list of hidden guests', (select count(*) from public.stays_hidden_profiles()) = 0);
select tests.ok('a member: cannot read the kept copy', tests.err('select * from public.stays_deleted') = '42501');

-- ── What is kept ──────────────────────────────────────────────────────────────
reset role;
select tests.ok('kept: who deleted it, its people, next step, payment, charge, log and room booking', exists (
  select 1 from public.stays_deleted where stay_id = '00000000-0000-0000-0000-0000000000b1' and deleted_by = '00000000-0000-0000-0000-00000000000a'
    and data #>> '{stay,stage}' = 'confirmed' and data #>> '{people,0,first_name}' = 'Gia' and data #>> '{staff,next_step}' = 'Call'
    and (data #>> '{payments,0,amount}')::numeric = 100 and (data #>> '{charges,0,amount}')::numeric = 140
    and jsonb_array_length(data -> 'events') > 0 and data #>> '{booking,status}' = 'confirmed'
    and contacts #>> '{contacts,0,phone}' = '+50600000000'));
select tests.ok('kept: no private link, so the old one opens nothing', (select count(*) from public.stay_links) = 0
  and not exists (select 1 from public.stays_deleted where data::text like '%' || repeat('a', 64) || '%'));
select tests.ok('nothing of it is left in the live tables', (select count(*) from public.stay_people) + (select count(*) from public.stay_contacts)
  + (select count(*) from public.stay_staff) + (select count(*) from public.stay_charges)
  + (select count(*) from public.stay_payments where stay_id <> '00000000-0000-0000-0000-0000000000b3')
  + (select count(*) from public.stay_events where stay_id <> '00000000-0000-0000-0000-0000000000b3') = 0);
select tests.ok('the guest''s profile is kept', exists (select 1 from public.user_profiles where id = '00000000-0000-0000-0000-000000000010'));
update public.bookings set note = 'touched' where id = '00000000-0000-0000-0000-0000000000e1';
select tests.ok('the freed room does not bring the stay back', (select count(*) from public.stays) = 1);

-- They book again: shown again
savepoint again;
insert into public.stays (booker_id, check_in, check_out, source_channel) values ('00000000-0000-0000-0000-000000000010', '2027-08-01', '2027-08-05', 'website');
select count(*) = 0 as back from private.stays_hidden_profiles() \gset
rollback to savepoint again;
select tests.ok('a hidden guest who books again shows again', :'back' = 't');

-- The promise to guests: phone and emergency contact are forgotten in time, a declined request whole
update public.stays_deleted set contacts_purge_after = current_date where stay_id = '00000000-0000-0000-0000-0000000000b1';
update public.stays_deleted set purge_after = current_date where stay_id = '00000000-0000-0000-0000-0000000000b2';
select private.stays_forget() is not null as ran \gset
select tests.ok('forget: a deleted stay''s contacts go when due, the rest stays', (select contacts is null and data is not null from public.stays_deleted where stay_id = '00000000-0000-0000-0000-0000000000b1'));
select tests.ok('forget: a declined one goes whole', not exists (select 1 from public.stays_deleted where stay_id = '00000000-0000-0000-0000-0000000000b2'));

-- Safe to run again
\i supabase/migrations/20270128000000_stay_delete.sql
select tests.ok('the migration runs again', true);

-- ── Results ───────────────────────────────────────────────────────────────────
select (case when pass then 'pass  ' else 'FAIL  ' end) || label as result from tests.results order by n;
select count(*) filter (where pass) as passed, count(*) filter (where not pass) as failed from tests.results;
rollback;
