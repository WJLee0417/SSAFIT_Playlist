-- Synthetic fixtures for a fresh local MySQL database, loaded after schema.sql.
-- All accounts, tracks, running observations, reviews, and meeting places are fictional.
-- The demo accounts use the documented local-only password with separate salts.
-- Spotify links, exports, tokens, recommendation history, and reports start empty.
SET NAMES utf8mb4;
SET @demo_today = CURRENT_DATE();

START TRANSACTION;

INSERT INTO members (id, login_id, password_hash, email, nickname)
VALUES
    (1, 'demo_runner',
     'pbkdf2_sha256$210000$c3NhZml0LXJ1bm5lci12MQ==$gjnL43ZrWOgbWiohPLNfn5qE+WkLf845NAC1r/Liks0=',
     'runner@example.test', '데모 러너'),
    (2, 'demo_pacer',
     'pbkdf2_sha256$210000$c3NhZml0LXBhY2Vycy12MQ==$foJdsB3CmI4FplljMrvjq2PdEioCLzDxdzkEctMs/20=',
     'pacer@example.test', '데모 페이서');

INSERT INTO running_profiles (
    member_id, age, estimated_max_heart_rate_bpm,
    target_cadence_min, target_cadence_max
)
VALUES (1, 28, 188, 162, 174);

-- Eight recent runs exercise trend, cadence, and heart-rate summaries.
INSERT INTO running_records (
    member_id, record_date, distance_km, duration_seconds, pace_seconds_per_km,
    average_cadence, average_heart_rate_bpm, memo
)
VALUES
    (1, DATE_SUB(@demo_today, INTERVAL 19 DAY), 3.00, 1260, 420, 158, 141, '합성 기록: 편안한 시작'),
    (1, DATE_SUB(@demo_today, INTERVAL 16 DAY), 3.50, 1442, 412, 160, 142, NULL),
    (1, DATE_SUB(@demo_today, INTERVAL 13 DAY), 4.00, 1616, 404, 162, 143, NULL),
    (1, DATE_SUB(@demo_today, INTERVAL 10 DAY), 4.25, 1700, 400, 164, 144, '합성 기록: 일정한 페이스'),
    (1, DATE_SUB(@demo_today, INTERVAL 8 DAY), 4.50, 1764, 392, 166, 145, NULL),
    (1, DATE_SUB(@demo_today, INTERVAL 6 DAY), 5.00, 1925, 385, 168, 146, NULL),
    (1, DATE_SUB(@demo_today, INTERVAL 4 DAY), 5.25, 1995, 380, 170, 147, NULL),
    (1, DATE_SUB(@demo_today, INTERVAL 2 DAY), 5.50, 2068, 376, 172, 148, '합성 기록: 마지막 지속주');

-- Tempo and energy coverage for local recommendation and workout segments.
INSERT INTO music (id, title, artist, genre, bpm, duration_ms, music_energy_level, source_type)
VALUES
    ( 1, '느린 궤도', '데모 악단 A', 'INDIE',       86, 226000, 'CALM',      'SEED'),
    ( 2, '모래 시계', '데모 악단 A', 'POP',         92, 211000, 'CALM',      'SEED'),
    ( 3, '유리 파도', '데모 악단 A', 'ELECTRONIC',   96, 219000, 'CALM',      'SEED'),
    ( 4, '첫 번째 구간', '데모 악단 A', 'ROCK',      100, 208000, 'CALM',      'SEED'),
    ( 5, '작은 등불', '데모 악단 A', 'INDIE',      104, 232000, 'CALM',      'SEED'),
    ( 6, '구름 계단', '데모 악단 A', 'ELECTRONIC',  108, 207000, 'CALM',      'SEED'),
    ( 7, '바람 눈금', '데모 악단 A', 'POP',        112, 223000, 'CALM',      'SEED'),
    ( 8, '원형 트랙', '데모 악단 B', 'ELECTRONIC',  116, 247000, 'STEADY',    'SEED'),
    ( 9, '두 번째 신호', '데모 악단 B', 'POP',      120, 214000, 'STEADY',    'SEED'),
    (10, '가벼운 착지', '데모 악단 B', 'INDIE',     124, 231000, 'STEADY',    'SEED'),
    (11, '평행선', '데모 악단 B', 'ROCK',          128, 228000, 'STEADY',    'SEED'),
    (12, '초록 구간', '데모 악단 B', 'POP',        132, 216000, 'STEADY',    'SEED'),
    (13, '네모 박자', '데모 악단 B', 'ELECTRONIC',  136, 243000, 'STEADY',    'SEED'),
    (14, '리듬 전환', '데모 악단 B', 'ROCK',        140, 229000, 'STEADY',    'SEED'),
    (15, '긴 직선', '데모 악단 C', 'INDIE',        146, 218000, 'ENERGETIC', 'SEED'),
    (16, '위쪽 화살표', '데모 악단 C', 'ROCK',      150, 234000, 'ENERGETIC', 'SEED'),
    (17, '맑은 진동', '데모 악단 C', 'ELECTRONIC',  154, 240000, 'ENERGETIC', 'SEED'),
    (18, '세 번째 표식', '데모 악단 C', 'POP',      158, 221000, 'ENERGETIC', 'SEED'),
    (19, '속도 눈금', '데모 악단 C', 'ELECTRONIC',  162, 236000, 'ENERGETIC', 'SEED'),
    (20, '실험용 질주', '데모 악단 C', 'ROCK',      166, 214000, 'ENERGETIC', 'SEED'),
    (21, '푸른 경계', '데모 악단 C', 'POP',        170, 227000, 'ENERGETIC', 'SEED'),
    (22, '빠른 회전', '데모 악단 D', 'ELECTRONIC',  174, 224000, 'PEAK',      'SEED'),
    (23, '가속 연습', '데모 악단 D', 'ROCK',        178, 209000, 'PEAK',      'SEED'),
    (24, '간격 실험', '데모 악단 D', 'POP',        182, 215000, 'PEAK',      'SEED'),
    (25, '작은 스프린트', '데모 악단 D', 'ELECTRONIC', 186, 237000, 'PEAK',   'SEED'),
    (26, '높은 파형', '데모 악단 D', 'ROCK',        192, 213000, 'PEAK',      'SEED'),
    (27, '마지막 직선', '데모 악단 D', 'INDIE',     196, 204000, 'PEAK',      'SEED'),
    (28, '결승 표식', '데모 악단 D', 'ELECTRONIC',  202, 201000, 'PEAK',      'SEED');

INSERT INTO music_reviews (member_id, music_id, preference_score, running_fit_score, review_content)
VALUES
    (1, 12, 5, 4, '합성 리뷰: 일정한 템포'),
    (1, 19, 4, 5, '합성 리뷰: 케이던스와 잘 맞음'),
    (2, 19, 5, 5, '합성 리뷰: 빠른 구간용');

INSERT INTO playlists (
    id, owner_id, playlist_type, source_type, visibility,
    title, description, spotify_export_status
)
VALUES
    (1, NULL, 'OFFICIAL', 'OFFICIAL', 'PUBLIC', '데모 워밍업',
     '가상 곡으로 구성한 워밍업 플레이리스트', 'NOT_EXPORTED'),
    (2, 1, 'USER', 'MANUAL', 'PRIVATE', '데모 지속주',
     '가상 곡으로 구성한 개인 플레이리스트', 'NOT_EXPORTED');

INSERT INTO playlist_items (playlist_id, music_id, order_no)
VALUES (1, 1, 1), (1, 5, 2), (1, 8, 3), (2, 12, 1), (2, 19, 2), (2, 21, 3);

INSERT INTO playlist_saves (member_id, playlist_id)
VALUES (1, 1);

INSERT INTO running_sessions (
    host_member_id, title, description, meeting_place, scheduled_at,
    capacity, target_distance_km, target_pace_seconds_per_km
)
VALUES (
    2, '데모 지속주 모임', '모임 화면 확인용 합성 일정', '가상 집결지 A',
    TIMESTAMP(DATE_ADD(@demo_today, INTERVAL 2 DAY), '19:30:00'), 8, 5.00, 400
);

COMMIT;
