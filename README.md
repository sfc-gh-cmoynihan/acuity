# Agent Fleet - Agentic AI Platform for Financial Services

**By Acuity Analytics** | [acuityanalytics.com/agent-fleet](https://www.acuityanalytics.com/agent-fleet/)

Agent Fleet is a domain-led agentic AI platform designed for financial institutions. It embeds AI into day-to-day workflows across Asset Management, Private Markets, and Banking to deliver measurable business outcomes.

---

## Key Metrics

| Metric | Value |
|--------|-------|
| Teams using Acuity AI | 300+ |
| Financial workflows AI-enabled | 100+ |
| Faster turnaround | 30-40% |
| Accuracy with domain expertise | 100% |

---

## Data Product Contents

### Tables (DATA_SCHEMA)

| Table | Rows | Description |
|-------|------|-------------|
| AI_AGENTS | 15 | Domain-trained AI agents with capabilities, accuracy, and execution stats |
| WORKFLOWS | 10 | Automated financial workflows with ROI and turnaround metrics |
| PERFORMANCE_METRICS | 200 | Daily agent/workflow performance (executions, accuracy, cost savings) |
| CLIENT_ENGAGEMENTS | 10 | Client deployment data with efficiency gains and satisfaction |
| BUSINESS_GLOSSARY | 15 | Financial services AI terminology and definitions |
| DOMAIN_KNOWLEDGE_BASE | 10 | Platform documentation for Cortex Search |

### Secure Views (DATA_SCHEMA)

| View | Description |
|------|-------------|
| V_AI_AGENTS | Active agents with capabilities and performance |
| V_WORKFLOWS | Active workflows with cost reduction metrics |
| V_PERFORMANCE_METRICS | Daily performance data |
| V_CLIENT_ENGAGEMENTS | Client engagement overview (anonymised) |
| V_BUSINESS_GLOSSARY | Full glossary with definitions and context |
| V_DOMAIN_KNOWLEDGE | Searchable platform documentation |

### Semantic View (Cortex Analyst)

**AGENT_FLEET_SEMANTIC_VIEW** - Natural language analytics over 4 tables with:
- Facts: executions, accuracy, latency, cost savings, documents processed, AUM
- Dimensions: agent name/category, workflow name/industry, date, client sector/region
- Metrics: aggregated totals and averages

### Cortex Search Service

**AGENT_FLEET_SEARCH** - Natural language search over domain knowledge covering platform capabilities, industry use cases, architecture, security, and deployment.

### Functions (LOGIC_SCHEMA)

| Function | Signature | Description |
|----------|-----------|-------------|
| LOOKUP_GLOSSARY | (VARCHAR) | Returns definition for a financial services AI term |
| CALCULATE_WORKFLOW_ROI | (FLOAT, FLOAT, FLOAT) | Calculates ROI given manual hours, AI hours, hourly rate |
| GET_AGENT_INFO | (VARCHAR) | Returns agent details by name search |

### Notebook

**AGENT_FLEET_QUICKSTART.ipynb** - Interactive SQL notebook with pre-built queries to explore agents, workflows, performance, glossary, and functions.

---

## Installation (Consumer)

```sql
-- Install from listing
CREATE APPLICATION AGENT_FLEET FROM LISTING '<listing_id>';

-- Or install from package (same account)
CREATE APPLICATION AGENT_FLEET FROM APPLICATION PACKAGE AGENT_FLEET_PKG;

-- Verify
SHOW SCHEMAS IN APPLICATION AGENT_FLEET;
```

---

## Quick Start

```sql
-- Explore agents
SELECT * FROM AGENT_FLEET.DATA_SCHEMA.V_AI_AGENTS;

-- Explore workflows
SELECT * FROM AGENT_FLEET.DATA_SCHEMA.V_WORKFLOWS;

-- Lookup a glossary term
SELECT AGENT_FLEET.LOGIC_SCHEMA.LOOKUP_GLOSSARY('Agentic AI');

-- Calculate workflow ROI (manual_hours, ai_hours, hourly_rate)
SELECT AGENT_FLEET.LOGIC_SCHEMA.CALCULATE_WORKFLOW_ROI(72, 8, 150);

-- Get agent details
SELECT AGENT_FLEET.LOGIC_SCHEMA.GET_AGENT_INFO('Portfolio Monitor');

-- Performance by agent category
SELECT a.AGENT_CATEGORY,
       COUNT(DISTINCT a.AGENT_ID) AS NUM_AGENTS,
       SUM(m.EXECUTIONS) AS TOTAL_EXECUTIONS,
       ROUND(AVG(m.ACCURACY_SCORE), 3) AS AVG_ACCURACY,
       ROUND(SUM(m.COST_SAVINGS_USD), 0) AS TOTAL_SAVINGS
FROM AGENT_FLEET.DATA_SCHEMA.AI_AGENTS a
JOIN AGENT_FLEET.DATA_SCHEMA.PERFORMANCE_METRICS m ON a.AGENT_ID = m.AGENT_ID
GROUP BY 1
ORDER BY TOTAL_EXECUTIONS DESC;
```

---

## Industry Coverage

### Asset Management
- Earnings RiskLens, ESG Screening, DDQ/RFP Processor, Portfolio Monitor
- Municipal Analysis, Investment Commentary Writer

### Private Markets
- Company Research, Credit Memo Generator, Deal Origination Scanner
- Transaction Comps, LP Report Generator, Valuation Support

### Banking
- Regulatory Filing Analyst, Credit Agreement Reviewer, Adverse Media Monitor

---

## App Roles

| Role | Access |
|------|--------|
| app_user | Views, semantic view, search, functions, notebook |
| app_admin | Full access including base tables |

---

## Architecture

```
AGENT_FLEET (Application)
├── DATA_SCHEMA (shared-by-reference)
│   ├── Tables (6)
│   ├── Secure Views (6)
│   ├── Semantic View (1) - Cortex Analyst
│   └── Cortex Search Service (1)
├── LOGIC_SCHEMA (shared-by-copy)
│   └── Functions (3)
└── Notebook (1) - AGENT_FLEET_QUICKSTART.ipynb
```

---

## Provider Details

- **Package**: AGENT_FLEET_PKG (TYPE=DATA)
- **Source Database**: AGENT_FLEET_DB
- **Listing**: AGENT_FLEET_LISTING
- **Target Account**: SFSEEUROPE.COLM_USWEST
- **State**: PUBLISHED

---

## Links

- [Agent Fleet Platform](https://www.acuityanalytics.com/agent-fleet/)
- [Asset Management](https://www.acuityanalytics.com/agent-fleet/agentic-ai-for-asset-management/)
- [Private Markets](https://www.acuityanalytics.com/agent-fleet/agentic-ai-for-private-markets/)
- [Contact](mailto:contact@acuityanalytics.com)
