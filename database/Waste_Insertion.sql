-- building_waste_audit table insertion
insert into building_waste_audit (building_id, building_name, site_category) values
('Library', 'Main Building', 'Campus Building'),
('depot', 'Annex Building', 'Campus Building'),
('Landfill Station 1', 'Landfill Station 1', 'Landfill Station'),
('Landfill Station 2', 'Landfill Station 2', 'Landfill Station');

-- waste_audit_details table insertion
insert into waste_audit_details (audit_id, building_id, record_type, audit_type, audit_week, comments) values

('S-AUD-001', 'Library', 'Synthetic', 'Building Audit', '2024-W02', 'Synthetic data for testing'),
('S-AUD-002', 'Landfill Station 1', 'Synthetic', 'Landfill Audit', '2024-W03', 'Audit of landfill station 1'),
('S-AUD-003', 'Landfill Station 2', 'Synthetic', 'Landfill Audit', '2024-W04', 'Audit of landfill station 2');

-- waste_measurement_audit table insertion
insert into waste_measurement_audit (audit_id, waste_type, weight_lbs, volume_pct) values
('S-AUD-001', 'Recycle', 150.5, 30.0),
('S-AUD-002', 'Compost', 75.0, 15.0),
('S-AUD-002', 'Landfill', 200.0, 40.0),
('S-AUD-003', 'Recycle', 100.0, 25.0),
('S-AUD-003', 'Compost', 50.0, 10.0),
('S-AUD-001', 'Landfill', 300.0, 60.0);

