USE cmms_demo;

-- 1. Open work orders by priority
SELECT priority, COUNT(*) AS open_count
FROM work_orders
WHERE status IN ('open','in_progress')
GROUP BY priority
ORDER BY FIELD(priority,'critical','high','medium','low');

-- 2. Overdue work orders
SELECT wo_id, title, status, priority, due_at
FROM work_orders
WHERE status IN ('open','in_progress')
  AND due_at < NOW();

-- 3. Mean Time To Resolve (MTTR) in hours
SELECT
  ROUND(AVG(TIMESTAMPDIFF(MINUTE, created_at, resolved_at)) / 60, 2) AS avg_resolution_hours
FROM work_orders
WHERE resolved_at IS NOT NULL;

-- 4. Assets with most work orders
SELECT a.asset_tag, a.asset_name, COUNT(*) AS wo_count
FROM work_orders w
JOIN assets a ON a.asset_id = w.asset_id
GROUP BY a.asset_id
ORDER BY wo_count DESC;

-- 5. Invalid email format check
SELECT user_id, full_name, email
FROM users
WHERE email NOT LIKE '%_@__%.__%';

-- 6. Resolved before created (data validation)
SELECT wo_id, title, created_at, resolved_at
FROM work_orders
WHERE resolved_at IS NOT NULL
  AND resolved_at < created_at;
