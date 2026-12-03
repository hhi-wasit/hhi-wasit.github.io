-- Run this once in the Supabase SQL Editor for the project's public.staff table.
-- It adds lecturer profile links and allows the authenticated website admin UI
-- (which currently uses the public anon key) to persist edits and ordering.

ALTER TABLE public.staff
  ADD COLUMN IF NOT EXISTS profile_url text;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM pg_policies
    WHERE schemaname = 'public'
      AND tablename = 'staff'
      AND policyname = 'Allow public staff updates'
  ) THEN
    CREATE POLICY "Allow public staff updates"
      ON public.staff
      FOR UPDATE
      TO anon
      USING (true)
      WITH CHECK (true);
  END IF;
END
$$;
