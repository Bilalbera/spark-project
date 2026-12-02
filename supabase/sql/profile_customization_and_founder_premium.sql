-- Apply to the existing external site database; do not replace accounts or data.
ALTER TABLE public.profiles
 ADD COLUMN IF NOT EXISTS premium_until timestamptz,
 ADD COLUMN IF NOT EXISTS premium_title text,
 ADD COLUMN IF NOT EXISTS profile_theme text NOT NULL DEFAULT 'standard',
 ADD COLUMN IF NOT EXISTS accent_color text NOT NULL DEFAULT 'default',
 ADD COLUMN IF NOT EXISTS avatar_frame text NOT NULL DEFAULT 'diamond',
 ADD COLUMN IF NOT EXISTS chat_theme text NOT NULL DEFAULT 'standard',
 ADD COLUMN IF NOT EXISTS profile_music text,
 ADD COLUMN IF NOT EXISTS showcase_episode_id uuid REFERENCES public.episodes(id),
 ADD COLUMN IF NOT EXISTS showcase_series_id uuid REFERENCES public.series(id);
CREATE OR REPLACE FUNCTION public.grant_premium_days(_user_id uuid, _days integer)
RETURNS timestamptz LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE result timestamptz;
BEGIN
 IF auth.uid() IS NULL OR NOT public.has_role(auth.uid(), 'founder') THEN
  RAISE EXCEPTION 'Premium verme yetkisi yalnızca kurucuya aittir' USING ERRCODE = '42501';
 END IF;
 IF _days IS NULL OR _days <= 0 THEN RAISE EXCEPTION 'Süre pozitif bir tam gün sayısı olmalıdır'; END IF;
 UPDATE public.profiles SET premium_until = statement_timestamp() + make_interval(days => _days)
 WHERE id = _user_id RETURNING premium_until INTO result;
 IF result IS NULL THEN RAISE EXCEPTION 'Kullanıcı bulunamadı'; END IF;
 RETURN result;
END;
$$;
REVOKE ALL ON FUNCTION public.grant_premium_days(uuid, integer) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.grant_premium_days(uuid, integer) TO authenticated;
NOTIFY pgrst, 'reload schema';