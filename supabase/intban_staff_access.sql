begin;
 grant select, update on public.assistance_applications to authenticated;
 drop policy if exists "INTBAN staff can view all applications" on public.assistance_applications;
 create policy "INTBAN staff can view all applications" on public.assistance_applications for select to authenticated using ((auth.jwt() -> 'app_metadata' ->> 'intban_role') = 'staff');
 drop policy if exists "INTBAN staff can update application status" on public.assistance_applications;
 create policy "INTBAN staff can update application status" on public.assistance_applications for update to authenticated using ((auth.jwt() -> 'app_metadata' ->> 'intban_role') = 'staff') with check ((auth.jwt() -> 'app_metadata' ->> 'intban_role') = 'staff');
 commit;
