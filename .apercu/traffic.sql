\set s random(1, 50000)
INSERT INTO website_event (event_id, website_id, session_id, visit_id, url_path, event_type, hostname)
VALUES (gen_random_uuid(), '11111111-1111-1111-1111-111111111111', md5('s' || :s)::uuid, gen_random_uuid(), '/live', 1, 'demo.example');
