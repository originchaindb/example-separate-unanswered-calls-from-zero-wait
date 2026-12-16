-- Separate unanswered calls from zero wait
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.calls (id TEXT PRIMARY KEY, wait_sec BIGINT);

INSERT INTO unishop.calls VALUES ('A', 0), ('B', 30), ('C', NULL), ('D', 60);

SELECT COUNT(*) AS attempts, COUNT(wait_sec) AS answered
FROM unishop.calls;

SELECT AVG(wait_sec) AS mean_wait
FROM unishop.calls
WHERE wait_sec IS NOT NULL;
