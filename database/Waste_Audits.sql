-- Waste_Audits.sql table destructors
drop table if exists waste_measurement_audit;
drop table if exists waste_audit_details;
drop table if exists building_waste_audit;

-- Waste_Audits.sql table constructors
create table building_waste_audit (
    building_id varchar(64) PRIMARY KEY,
    building_name varchar(64) not null unique,
    site_category varchar(64) not null check (site_category in ("Campus Building","Landfill Station"))
);

create table waste_audit_details (
    audit_id varchar(64) PRIMARY KEY,
    building_id varchar(64) not null,
    record_type varchar(64) not null check (record_type in ("Real Data","Synthetic")),
    audit_type varchar(64) not null check (audit_type in ("Landfill Audit","Building Audit")),
    audit_week varchar(64) not null check (audit_week in null or audit_week GLOBAL IN '[0-9][0-9][0-9][0-9]-W[0-9][0-9]'),
    comments varchar(256) not null,
    foreign key (building_id) references building_waste_audit(building_id)
    on update cascade 
);

create table waste_measurement_audit (
    measurement_id int PRIMARY KEY auto_increment,
    audit_id varchar(64) not null,
    waste_type varchar(64) not null check (waste_type in ("Recycle","Compost","Landfill", "Other")),
    weight_lbs float not null check (weight_lbs >= 0),
    volume_pct float not null check (volume_pct >= 0 and volume_pct <= 100),
    unique (audit_id, waste_type),
    foreign key (audit_id) references waste_audit_details(audit_id)
    on update cascade
);
