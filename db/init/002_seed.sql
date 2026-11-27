-- Phase 1 seed data: 6 users, 24 bookmarks.
-- Timestamps are fixed (not now()) so query results are reproducible.

INSERT INTO users (email, created_at) VALUES
    ('alice@example.com', '2026-01-05 09:00:00+00'),
    ('bob@example.com',   '2026-01-12 14:30:00+00'),
    ('carol@example.org', '2026-02-03 08:15:00+00'),
    ('dave@example.org',  '2026-02-20 17:45:00+00'),
    ('erin@example.net',  '2026-03-08 11:00:00+00'),
    ('frank@example.net', '2026-03-15 19:20:00+00');

INSERT INTO bookmarks (user_id, title, url, is_read, created_at) VALUES
    -- alice (1): 6 bookmarks
    (1, 'PostgreSQL Documentation',        'https://www.postgresql.org/docs/',                    true,  '2026-01-06 10:00:00+00'),
    (1, 'Use The Index, Luke',             'https://use-the-index-luke.com',                      false, '2026-01-07 11:30:00+00'),
    (1, 'SQLBolt',                         'https://sqlbolt.com',                                 true,  '2026-01-09 08:45:00+00'),
    (1, 'Select Star SQL',                 'https://selectstarsql.com',                           false, '2026-01-15 20:10:00+00'),
    (1, 'Mode SQL Tutorial',               'https://mode.com/sql-tutorial/',                      false, '2026-02-01 07:00:00+00'),
    (1, 'PostgreSQL Exercises',            'https://pgexercises.com',                             true,  '2026-02-14 13:25:00+00'),
    -- bob (2): 5 bookmarks
    (2, 'Tour of Go',                      'https://go.dev/tour/',                                true,  '2026-01-13 09:00:00+00'),
    (2, 'Effective Go',                    'https://go.dev/doc/effective_go',                     false, '2026-01-14 16:40:00+00'),
    (2, 'Go Blog: Context',                'https://go.dev/blog/context',                         false, '2026-01-20 12:00:00+00'),
    (2, 'Gin Web Framework',               'https://gin-gonic.com',                               true,  '2026-02-02 18:30:00+00'),
    (2, 'pgx PostgreSQL Driver',           'https://github.com/jackc/pgx',                        false, '2026-02-10 21:05:00+00'),
    -- carol (3): 4 bookmarks
    (3, 'FastAPI Documentation',           'https://fastapi.tiangolo.com',                        true,  '2026-02-04 09:10:00+00'),
    (3, 'Pydantic Documentation',          'https://docs.pydantic.dev',                           false, '2026-02-05 10:20:00+00'),
    (3, 'SQLAlchemy Documentation',        'https://docs.sqlalchemy.org',                         false, '2026-02-18 15:55:00+00'),
    (3, 'Alembic Migrations Tutorial',     'https://alembic.sqlalchemy.org',                      false, '2026-03-01 08:00:00+00'),
    -- dave (4): 3 bookmarks
    (4, 'Spring Boot Reference',           'https://docs.spring.io/spring-boot/reference/',       true,  '2026-02-21 10:30:00+00'),
    (4, 'Baeldung: Spring Data JPA',       'https://www.baeldung.com/the-persistence-layer-with-spring-data-jpa', false, '2026-02-25 14:00:00+00'),
    (4, 'Flyway Documentation',            'https://documentation.red-gate.com/fd',               false, '2026-03-05 09:45:00+00'),
    -- erin (5): 3 bookmarks
    (5, 'React Documentation',             'https://react.dev',                                   true,  '2026-03-09 12:15:00+00'),
    (5, 'TanStack Query',                  'https://tanstack.com/query/latest',                   false, '2026-03-10 17:30:00+00'),
    (5, 'MDN: HTTP Overview',              'https://developer.mozilla.org/en-US/docs/Web/HTTP',   true,  '2026-03-20 08:50:00+00'),
    -- frank (6): 3 bookmarks
    (6, 'Kubernetes Documentation',        'https://kubernetes.io/docs/',                         false, '2026-03-16 20:00:00+00'),
    (6, 'Prometheus Documentation',        'https://prometheus.io/docs/',                         false, '2026-03-22 11:11:00+00'),
    (6, 'GitHub Actions Documentation',    'https://docs.github.com/actions',                     true,  '2026-04-01 16:00:00+00');
