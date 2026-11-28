-- Migration: fix_sync_rpc_and_egress_security
-- Aplicada no projeto Supabase: imhktwwrbmtbokrjmvwz
-- Objetivo: Garantir compatibilidade de chaves em get_user_sync_state, eliminar blobs Base64 pesados na comunidade,
-- suportar ambos os parâmetros em increment_playlist_play e aplicar SECURITY INVOKER + search_path fixo.

ALTER FUNCTION public.set_updated_at_column() SET search_path = public;
ALTER FUNCTION public.handle_new_user() SET search_path = public;

REVOKE ALL ON FUNCTION public.set_updated_at_column() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.handle_new_user() FROM PUBLIC, anon, authenticated;

CREATE OR REPLACE FUNCTION public.get_community_trending_playlists(p_limit integer DEFAULT 12)
RETURNS TABLE(
  id uuid,
  name text,
  description text,
  cover_image_url text,
  track_count integer,
  play_count integer,
  likes_count integer,
  created_at timestamp with time zone,
  owner_id uuid,
  owner_username text,
  owner_display_name text,
  owner_avatar_url text
)
LANGUAGE sql
SECURITY INVOKER
SET search_path TO 'public'
AS $function$
  SELECT
    p.id,
    p.name,
    p.description,
    p.cover_image_url,
    p.track_count,
    COALESCE(p.play_count, 0) as play_count,
    COALESCE(p.likes_count, 0) as likes_count,
    p.created_at,
    pr.id as owner_id,
    pr.username as owner_username,
    pr.display_name as owner_display_name,
    CASE
      WHEN pr.avatar_url IS NOT NULL AND length(pr.avatar_url) > 2048 THEN ''
      ELSE COALESCE(pr.avatar_url, '')
    END as owner_avatar_url
  FROM public.cloud_playlists p
  LEFT JOIN public.profiles pr ON p.user_id = pr.id
  WHERE p.visibility = 'public'
  ORDER BY COALESCE(p.play_count, 0) DESC, COALESCE(p.likes_count, 0) DESC, p.created_at DESC
  LIMIT p_limit;
$function$;

CREATE OR REPLACE FUNCTION public.increment_playlist_play(
  playlist_id uuid DEFAULT NULL::uuid,
  p_playlist_id uuid DEFAULT NULL::uuid
)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path TO 'public'
AS $function$
DECLARE
  v_id uuid;
BEGIN
  v_id := COALESCE(playlist_id, p_playlist_id);
  IF v_id IS NOT NULL THEN
    UPDATE public.cloud_playlists
    SET play_count = COALESCE(play_count, 0) + 1
    WHERE id = v_id;
  END IF;
END;
$function$;

CREATE OR REPLACE FUNCTION public.get_user_sync_state(p_user_id uuid)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path TO 'public'
AS $function$
BEGIN
  IF auth.uid() IS NULL OR auth.uid() != p_user_id THEN
    RAISE EXCEPTION 'Acesso negado: você só pode consultar o estado da sua própria biblioteca.';
  END IF;

  RETURN jsonb_build_object(
    'last_library_update', (SELECT MAX(updated_at) FROM public.user_library_tracks WHERE user_id = p_user_id),
    'user_library_tracks_last_updated', (SELECT MAX(updated_at) FROM public.user_library_tracks WHERE user_id = p_user_id),
    'library_count', (SELECT COUNT(*) FROM public.user_library_tracks WHERE user_id = p_user_id),
    'user_library_tracks_count', (SELECT COUNT(*) FROM public.user_library_tracks WHERE user_id = p_user_id),
    'last_playlists_update', (
      SELECT MAX(p.updated_at)
      FROM public.cloud_playlists p
      LEFT JOIN public.playlist_follows pf ON pf.playlist_id = p.id
      WHERE p.user_id = p_user_id OR pf.user_id = p_user_id
    ),
    'cloud_playlists_last_updated', (
      SELECT MAX(p.updated_at)
      FROM public.cloud_playlists p
      LEFT JOIN public.playlist_follows pf ON pf.playlist_id = p.id
      WHERE p.user_id = p_user_id OR pf.user_id = p_user_id
    ),
    'playlists_count', (
      SELECT COUNT(DISTINCT p.id)
      FROM public.cloud_playlists p
      LEFT JOIN public.playlist_follows pf ON pf.playlist_id = p.id
      WHERE p.user_id = p_user_id OR pf.user_id = p_user_id
    ),
    'cloud_playlists_count', (
      SELECT COUNT(DISTINCT p.id)
      FROM public.cloud_playlists p
      LEFT JOIN public.playlist_follows pf ON pf.playlist_id = p.id
      WHERE p.user_id = p_user_id OR pf.user_id = p_user_id
    ),
    'user_favorites_count', (SELECT COUNT(*) FROM public.user_favorites WHERE user_id = p_user_id),
    'user_history_count', (SELECT COUNT(*) FROM public.user_history WHERE user_id = p_user_id),
    'last_settings_update', (SELECT updated_at FROM public.user_settings WHERE user_id = p_user_id LIMIT 1),
    'settings_last_updated', (SELECT updated_at FROM public.user_settings WHERE user_id = p_user_id LIMIT 1)
  );
END;
$function$;

REVOKE ALL ON FUNCTION public.get_user_sync_state(uuid) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.get_user_sync_state(uuid) TO authenticated;

