-- Snapshot comparison and replacement are implemented in hap_commit (05).
-- Allocation reconciliation is computed by hap_balance against current tag and HD.
create function hap_negative() returns setof jsonb language sql stable security definer set search_path=public as $$select b from hap_master m cross join lateral hap_balance(m.key) b where m.kind='hd' and auth.uid() is not null and (b->>'original')::numeric<0$$;
