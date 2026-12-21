-- Umami prod data: 1 website, 50k sessions, 200k page views
INSERT INTO website (website_id, name, domain)
VALUES ('11111111-1111-1111-1111-111111111111', 'Demo', 'demo.example');
INSERT INTO session (session_id, website_id, browser, os, device, country, created_at)
SELECT md5('s' || i)::uuid, '11111111-1111-1111-1111-111111111111',
       (ARRAY['chrome','firefox','safari'])[1 + i % 3], (ARRAY['linux','mac','windows','ios'])[1 + i % 4],
       (ARRAY['desktop','mobile'])[1 + i % 2], (ARRAY['FR','US','DE','GB'])[1 + i % 4],
       now() - (i % 90) * interval '1 day'
FROM generate_series(1, 50000) i;
INSERT INTO website_event (event_id, website_id, session_id, visit_id, created_at,
                           url_path, url_query, page_title, event_type, hostname)
SELECT gen_random_uuid(), '11111111-1111-1111-1111-111111111111', md5('s' || (1 + i % 50000))::uuid,
       md5('v' || (i / 5))::uuid, now() - (i % 7776000) * interval '1 second',
       '/page/' || (i % 500), CASE WHEN i % 4 = 0 THEN 'utm_source=newsletter' END,
       'Page ' || (i % 500), 1, 'demo.example'
FROM generate_series(1, 200000) i;
ANALYZE;
