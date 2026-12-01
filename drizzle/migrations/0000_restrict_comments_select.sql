DROP POLICY IF EXISTS "Anyone authenticated can view comments" ON public.comments;
REVOKE SELECT ON public.comments FROM anon;
CREATE POLICY "Signed-in users can view comments" ON public.comments FOR SELECT TO authenticated USING ((select auth.uid()) IS NOT NULL);