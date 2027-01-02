# NEIP Analytics Chart Plan

**Role:** Frontend Developer (Analytics)  
**Project:** Nigeria Energy Intelligence Platform  
**Status:** Proposed for team review

## 1. Objective

This document proposes the chart visualizations for the NEIP analytics dashboard. The objective is to make energy data easier to understand, compare and interpret across Nigeria's 36 states and the FCT.

## 2. Proposed Chart Set

### 1. Electricity Access
- Bar chart: Electricity access percentage by state.
- Horizontal bar chart: Top and bottom performing states.
- Comparative bar chart: Electricity access across selected states.

### 2. Grid Reliability
- Bar chart: Grid reliability indicators by state.
- Comparative chart: Grid reliability across selected states.
- Ranking chart: States with the highest and lowest reliability.

### 3. Clean Cooking
- Bar chart: Clean cooking access by state.
- Comparative chart: Clean cooking access across states.
- Ranking chart: States with the highest and lowest access.

### 4. Energy Projects
- Bar chart: Number of energy projects by state.
- Doughnut chart: Project distribution by category.
- Bar chart: Project distribution by status.

### 5. Additional Energy Data Theme
- Bar chart: Comparison of the available indicator across states.
- Comparative chart: Performance across selected states.
- Ranking chart: Highest and lowest performing states.

The fifth theme and its specific indicators will be aligned with the approved indicator catalogue and database schema.

## 3. Visualization Guidelines

- Use Recharts for chart implementation.
- Ensure all charts are responsive across desktop, tablet and mobile.
- Retrieve chart data from the existing backend API.
- Avoid hardcoded statistical values.
- Include meaningful chart titles, labels, legends and tooltips.
- Handle loading, empty and error states.
- Use consistent colours in line with NEIP branding.
- Clearly identify synthetic data as demo data, not official statistics.

## 4. Data Integration

The proposed charts will use the existing API endpoints where applicable:

- `/api/indicators`
- `/api/states`
- `/api/compare`
- `/api/projects`

The frontend will transform API responses into the appropriate chart data structures.

## 5. Expected Outcome

The proposed visualizations will help users understand state-level energy indicators, identify geographical differences and compare energy project distribution.

Final chart selection will be subject to the available indicators, data completeness and team review.

**Prepared by:** Frontend Developer (Analytics)
