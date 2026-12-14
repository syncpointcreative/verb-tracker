-- Add Cambio Roasters client.
-- No confirmed monthly minimum yet (per Seth, 2026-12-14) — tracks_deliveries
-- is false so the delivery counter stays hidden until a quota is set, same
-- pattern as Biom/Momofuku. Flip to true and set default_quota once Seth
-- confirms a minimum.
INSERT INTO clients (name, slug, color_hex, tracks_deliveries)
VALUES ('Cambio Roasters', 'cambio-roasters', '#78350F', false)
ON CONFLICT (slug) DO NOTHING;

-- Add Cambio Roasters flavors
INSERT INTO products (client_id, name, sort_order)
SELECT c.id, p.name, p.sort_order
FROM clients c
CROSS JOIN (VALUES
  ('Colombian',    1),
  ('Special Dark', 2),
  ('Hazelnut',     3),
  ('Donut',        4)
) AS p(name, sort_order)
WHERE c.slug = 'cambio-roasters'
ON CONFLICT (client_id, name) DO NOTHING;
