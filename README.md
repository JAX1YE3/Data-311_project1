# Campus Waste Audit Data System

**Ryan · Joey · Katayoon · Justin**

A data system for Cal Poly Humboldt to record waste audits, track how much waste goes to landfill, recycling and compost, and test whether interventions (new bins, signage, worm composting) change those amounts.

| Role | Member |
|---|---|
| Project Manager | Ryan |
| Technical Lead | Joey |
| Quality Assurance | Katayoon |
| Domain Expert | Justin | 


## Repository map

```
.
├── README.md
├── report/
│   ├── waste_audit_report.qmd    Quarto source of the final report
│   └── waste_audit_report.docx   Rendered client report (Word)
├── data/
│   ├── landfill_recyc_comp_audit.xlsx   2 real audits + 100 synthetic records (sheet: Audit_Records)
├── database/
│   ├── Waste_Audits.sql          Creates the tables (schema)
│   ├── Waste_Insertion.sql       Inserts real and sample synthetic records
│   └── Waste_Query.sql           Example summary and data-check queries
├── spreadsheet/
│   └── spreadsheet_prototype.xlsx
├── analysis/
│   ├── sample_size_calculation.ipynb   Power simulation for audit size
│   └── synthetic_data_py.py      Generates the 100 synthetic records
├── metrics/
│   ├── environmental_metric.md   Compost diversion rate
│   └── financial_metric.md
├── special_focus/
│   └── special_focus_deliverable.pdf
└── images/                       Audit photos used in the report
    ├── waste_audit_1.jpeg        Field sheet, Library landfill audit A
    └── waste_audit_2.jpeg        Field sheet, Library landfill audit B
```
- **Environmental — compost diversion rate:** compost weight ÷ (compost weight + landfill weight), in lb. Higher is better.
- **Financial:** see [`metrics/financial_metric.md`](metrics/financial_metric.md).
