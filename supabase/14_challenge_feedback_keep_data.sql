-- Non-destructive upgrade of challenge_feedback. Keeps existing rows.
-- Safe to re-run.

ALTER TABLE public.challenge_feedback
  ADD COLUMN IF NOT EXISTS student_id uuid references public.profiles(id) on delete cascade,
  ADD COLUMN IF NOT EXISTS difficulty text check (difficulty in ('easy', 'medium', 'hard')),
  ADD COLUMN IF NOT EXISTS clarity text check (clarity in ('clear', 'somewhat', 'confusing')),
  ADD COLUMN IF NOT EXISTS enjoyment text check (enjoyment in ('loved', 'liked', 'okay', 'struggled')),
  ADD COLUMN IF NOT EXISTS comment text check (length(comment) <= 500),
  ADD COLUMN IF NOT EXISTS submitted_at timestamptz not null default now();

CREATE INDEX IF NOT EXISTS challenge_feedback_challenge_idx ON public.challenge_feedback (challenge_id);
CREATE INDEX IF NOT EXISTS challenge_feedback_student_idx ON public.challenge_feedback (student_id);

-- Needed by the app's upsert onConflict: 'challenge_id,student_id'.
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint
    WHERE conrelid = 'public.challenge_feedback'::regclass
      AND conname = 'one_feedback_per_student'
  ) THEN
    ALTER TABLE public.challenge_feedback
      ADD CONSTRAINT one_feedback_per_student UNIQUE (challenge_id, student_id);
  END IF;
END $$;

ALTER TABLE public.challenge_feedback ENABLE ROW LEVEL SECURITY;

GRANT SELECT, INSERT, UPDATE ON public.challenge_feedback TO authenticated;

DROP POLICY IF EXISTS "feedback: students submit for own classes" ON public.challenge_feedback;
CREATE POLICY "feedback: students submit for own classes"
  ON public.challenge_feedback for insert to authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM public.challenges ch
      JOIN public.enrollments e ON e.class_id = ch.class_id
      WHERE ch.id = challenge_feedback.challenge_id
        AND e.student_id = auth.uid()
        AND ch.feedback_enabled
    )
  );

DROP POLICY IF EXISTS "feedback: students update own" ON public.challenge_feedback;
CREATE POLICY "feedback: students update own"
  ON public.challenge_feedback for update to authenticated
  USING (student_id = auth.uid())
  WITH CHECK (student_id = auth.uid());

DROP POLICY IF EXISTS "feedback: teachers read own classes" ON public.challenge_feedback;
CREATE POLICY "feedback: teachers read own classes"
  ON public.challenge_feedback for select to authenticated
  USING (
    EXISTS (
      SELECT 1 FROM public.challenges ch
      JOIN public.classes c ON c.id = ch.class_id
      WHERE ch.id = challenge_feedback.challenge_id
        AND c.teacher_id = auth.uid()
    )
  );

-- Legacy policies from the original schema key on user_id, which the app never
-- writes. Upserts check SELECT visibility of the proposed row, so they must
-- match student_id. Replace them; existing rows and columns are kept.
DROP POLICY IF EXISTS "feedback: user adds own" ON public.challenge_feedback;
DROP POLICY IF EXISTS "feedback: user edits own" ON public.challenge_feedback;
DROP POLICY IF EXISTS "feedback: user deletes own" ON public.challenge_feedback;
DROP POLICY IF EXISTS "feedback: user reads own or teacher reads own challenges" ON public.challenge_feedback;

DROP POLICY IF EXISTS "feedback: students read own" ON public.challenge_feedback;
CREATE POLICY "feedback: students read own"
  ON public.challenge_feedback for select to authenticated
  USING (student_id = auth.uid());

NOTIFY pgrst, 'reload schema';
