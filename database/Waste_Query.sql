-- QUERY 1: Audit-Level Summary & Diversion Rate (Mirrors Spreadsheet Row View)
-- Diversion Rate = (Compost + Recycling) / Total Weight 
SELECT
    s.audit_id,
    s.record_type,
    s.audit_type,
    b.building_name,
    COALESCE(s.audit_week, 'Unrecorded') AS audit_week,
    ROUND(SUM(CASE WHEN m.stream_type = 'Compost'   THEN m.weight_lbs ELSE 0 END), 2) AS compost_wt_lbs,
    ROUND(SUM(CASE WHEN m.stream_type = 'Landfill'  THEN m.weight_lbs ELSE 0 END), 2) AS landfill_wt_lbs,
    ROUND(SUM(CASE WHEN m.stream_type = 'Recycling' THEN m.weight_lbs ELSE 0 END), 2) AS recycling_wt_lbs,
    ROUND(SUM(CASE WHEN m.stream_type = 'Other'     THEN m.weight_lbs ELSE 0 END), 2) AS other_wt_lbs,
    ROUND(SUM(m.weight_lbs), 2) AS total_wt_lbs,
    ROUND(
        100.0 * SUM(CASE WHEN m.stream_type IN ('Compost', 'Recycling') THEN m.weight_lbs ELSE 0 END)
        / NULLIF(SUM(m.weight_lbs), 0),
    2) AS diversion_rate_pct
FROM audit_sessions s
JOIN buildings b ON s.building_id = b.building_id
JOIN waste_measurements m ON s.audit_id = m.audit_id
GROUP BY s.audit_id, s.record_type, s.audit_type, b.building_name, s.audit_week
ORDER BY s.record_type, s.audit_id;


-- QUERY 2: Real vs. Synthetic Summary Comparison (Validation Check)
SELECT
    s.record_type,
    COUNT(DISTINCT s.audit_id) AS total_audits,
    ROUND(SUM(m.weight_lbs), 2) AS total_weight_lbs,
    ROUND(SUM(CASE WHEN m.stream_type = 'Compost'   THEN m.weight_lbs ELSE 0 END), 2) AS total_compost_lbs,
    ROUND(SUM(CASE WHEN m.stream_type = 'Landfill'  THEN m.weight_lbs ELSE 0 END), 2) AS total_landfill_lbs,
    ROUND(SUM(CASE WHEN m.stream_type = 'Recycling' THEN m.weight_lbs ELSE 0 END), 2) AS total_recycling_lbs,
    ROUND(
        100.0 * SUM(CASE WHEN m.stream_type IN ('Compost', 'Recycling') THEN m.weight_lbs ELSE 0 END)
        / NULLIF(SUM(m.weight_lbs), 0),
    2) AS overall_diversion_pct
FROM audit_sessions s
JOIN waste_measurements m ON s.audit_id = m.audit_id
GROUP BY s.record_type;


-- QUERY 3: Building-Level Performance Summary (Real Audits Only)
SELECT
    b.building_name,
    b.site_category,
    COUNT(DISTINCT s.audit_id) AS audit_count,
    ROUND(SUM(m.weight_lbs), 2) AS total_wt_lbs,
    ROUND(
        100.0 * SUM(CASE WHEN m.stream_type IN ('Compost', 'Recycling') THEN m.weight_lbs ELSE 0 END)
        / NULLIF(SUM(m.weight_lbs), 0),
    2) AS avg_diversion_pct
FROM audit_sessions s
JOIN buildings b ON s.building_id = b.building_id
JOIN waste_measurements m ON s.audit_id = m.audit_id
WHERE s.record_type = 'Real Data'
GROUP BY b.building_name, b.site_category;


-- QUERY 4: Data Integrity Check — Flag Audits Where Recorded Volume != 100%
SELECT
    s.audit_id,
    s.record_type,
    ROUND(SUM(COALESCE(m.volume_pct, 0)), 1) AS total_recorded_vol_pct
FROM audit_sessions s
JOIN waste_measurements m ON s.audit_id = m.audit_id
GROUP BY s.audit_id, s.record_type
HAVING ABS(SUM(COALESCE(m.volume_pct, 0)) - 100.0) > 0.01;

