-- Restrict push-token rotation RPCs to authenticated callers.
-- These functions mutate device tokens tied to authenticated school users.
-- Keep authenticated and service_role grants unchanged.
REVOKE EXECUTE ON FUNCTION public.bn_rotate_teacher_period_alert_token(uuid, uuid, text) FROM anon;
REVOKE EXECUTE ON FUNCTION public.bn_rotate_urgent_circular_token(uuid, text, uuid, text) FROM anon;
