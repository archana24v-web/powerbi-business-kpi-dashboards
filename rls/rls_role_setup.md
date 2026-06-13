# Row-Level Security (RLS) Setup

## Overview

Implemented RLS for **30 user roles** across 3 business domains (Sales, Finance, Operations), ensuring each role only sees authorized data.

## Role Hierarchy

```
C-Suite          → ALL data (no filter)
Sales Director   → ALL regions
Regional Mgr     → Specific region only
Finance Director → ALL cost centers
Finance Analyst  → Specific cost center
Ops Director     → ALL operations
Ops Manager      → Specific operations unit
```

## DAX RLS Filters

### Sales Region Filter
```dax
[Region] = LOOKUPVALUE(
    UserRoles[Region],
    UserRoles[Email], USERPRINCIPALNAME()
)
```

### Finance Cost Center Filter
```dax
[CostCenter] IN
    CALCULATETABLE(
        VALUES(UserRoles[CostCenter]),
        UserRoles[Email] = USERPRINCIPALNAME()
    )
```

### Dynamic Hierarchy Filter (C-Suite bypass)
```dax
VAR userRole = LOOKUPVALUE(UserRoles[Role], UserRoles[Email], USERPRINCIPALNAME())
RETURN
    IF(
        userRole = "C-Suite",
        TRUE(),
        [Region] = LOOKUPVALUE(UserRoles[Region], UserRoles[Email], USERPRINCIPALNAME())
    )
```

## Testing RLS
- Use **View as Role** in Power BI Desktop
- Validate each of 30 roles sees correct data subset
- Document expected vs actual row counts per role
