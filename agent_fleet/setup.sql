-- ============================================================================
-- AGENT FLEET BY ACUITY ANALYTICS - Complete Setup Script
-- ============================================================================
-- This script creates the complete Agent Fleet data product including:
--   1. Database and schemas
--   2. Tables with sample data
--   3. Secure views
--   4. Semantic view
--   5. Cortex Search service
--   6. Functions
--   7. Application package (TYPE=DATA)
--   8. Listing
-- ============================================================================

-- ============================================================================
-- SECTION 1: DATABASE AND SCHEMAS
-- ============================================================================

CREATE OR REPLACE DATABASE AGENT_FLEET_DB;
CREATE OR REPLACE SCHEMA AGENT_FLEET_DB.DATA_SCHEMA;
CREATE OR REPLACE SCHEMA AGENT_FLEET_DB.LOGIC_SCHEMA;

USE DATABASE AGENT_FLEET_DB;
USE SCHEMA DATA_SCHEMA;

-- ============================================================================
-- SECTION 2: TABLES
-- ============================================================================

CREATE OR REPLACE TABLE AI_AGENTS (
    AGENT_ID VARCHAR(50),
    AGENT_NAME VARCHAR(200),
    AGENT_CATEGORY VARCHAR(100),
    INDUSTRY_VERTICAL VARCHAR(100),
    DESCRIPTION VARCHAR(2000),
    CAPABILITIES VARIANT,
    STATUS VARCHAR(50),
    CREATED_DATE DATE,
    LAST_UPDATED TIMESTAMP_NTZ(9),
    VERSION VARCHAR(20),
    ACCURACY_RATE FLOAT,
    AVG_RESPONSE_TIME_SECONDS FLOAT,
    TOTAL_EXECUTIONS NUMBER(38,0),
    DEPLOYMENT_MODEL VARCHAR(50) DEFAULT 'CLOUD',
    GOVERNANCE_LEVEL VARCHAR(50) DEFAULT 'ENTERPRISE',
    DATA_SOURCES VARIANT,
    OUTPUT_FORMAT VARCHAR(200),
    HUMAN_OVERSIGHT_REQUIRED BOOLEAN DEFAULT TRUE,
    SCALABILITY VARCHAR(50) DEFAULT 'HIGH',
    COMPLIANCE_STANDARDS VARCHAR(500)
);

CREATE OR REPLACE TABLE WORKFLOWS (
    WORKFLOW_ID VARCHAR(50),
    WORKFLOW_NAME VARCHAR(200),
    INDUSTRY VARCHAR(100),
    DEPARTMENT VARCHAR(100),
    DESCRIPTION VARCHAR(2000),
    AGENT_IDS VARIANT,
    COMPLEXITY_LEVEL VARCHAR(50),
    AVG_TURNAROUND_HOURS FLOAT,
    MANUAL_TURNAROUND_HOURS FLOAT,
    COST_REDUCTION_PERCENT FLOAT,
    STATUS VARCHAR(50),
    CREATED_DATE DATE,
    TOTAL_RUNS NUMBER(38,0)
);

CREATE OR REPLACE TABLE PERFORMANCE_METRICS (
    METRIC_ID VARCHAR(50),
    AGENT_ID VARCHAR(50),
    WORKFLOW_ID VARCHAR(50),
    METRIC_DATE DATE,
    EXECUTIONS NUMBER(38,0),
    SUCCESSFUL_EXECUTIONS NUMBER(38,0),
    AVG_LATENCY_MS FLOAT,
    TOKENS_CONSUMED NUMBER(38,0),
    DOCUMENTS_PROCESSED NUMBER(38,0),
    HUMAN_OVERRIDES NUMBER(38,0),
    ACCURACY_SCORE FLOAT,
    COST_SAVINGS_USD FLOAT
);

CREATE OR REPLACE TABLE CLIENT_ENGAGEMENTS (
    ENGAGEMENT_ID VARCHAR(50),
    CLIENT_NAME VARCHAR(200),
    CLIENT_SECTOR VARCHAR(100),
    REGION VARCHAR(100),
    ENGAGEMENT_TYPE VARCHAR(100),
    START_DATE DATE,
    STATUS VARCHAR(50),
    WORKFLOWS_DEPLOYED NUMBER(38,0),
    AGENTS_ACTIVE NUMBER(38,0),
    MONTHLY_EXECUTIONS NUMBER(38,0),
    EFFICIENCY_GAIN_PERCENT FLOAT,
    CLIENT_SATISFACTION_SCORE FLOAT,
    AUM_MANAGED_BILLIONS FLOAT
);

CREATE OR REPLACE TABLE BUSINESS_GLOSSARY (
    TERM_ID VARCHAR(50),
    TERM VARCHAR(200),
    DEFINITION VARCHAR(2000),
    CATEGORY VARCHAR(100),
    RELATED_TERMS VARCHAR(1000),
    INDUSTRY_CONTEXT VARCHAR(500),
    EXAMPLE_USAGE VARCHAR(1000),
    SOURCE VARCHAR(200)
);

CREATE OR REPLACE TABLE DOMAIN_KNOWLEDGE_BASE (
    DOC_ID VARCHAR(50),
    TITLE VARCHAR(500),
    CONTENT VARCHAR(16000),
    CATEGORY VARCHAR(100),
    SUBCATEGORY VARCHAR(100),
    INDUSTRY VARCHAR(100),
    SOURCE VARCHAR(200),
    LAST_UPDATED DATE,
    RELEVANCE_SCORE FLOAT
);

CREATE OR REPLACE TABLE BUSINESS_NEEDS (
    NEED_ID VARCHAR(50),
    INDUSTRY VARCHAR(100),
    CHALLENGE VARCHAR(500),
    SOLUTION VARCHAR(500),
    WORKFLOW_IMPACT VARCHAR(200),
    BEFORE_STATE VARCHAR(300),
    AFTER_STATE VARCHAR(300),
    TIME_SAVING_PERCENT FLOAT,
    COST_SAVING_PERCENT FLOAT,
    RISK_REDUCTION VARCHAR(200),
    TARGET_PERSONA VARCHAR(200),
    PRIORITY VARCHAR(50)
);

-- ============================================================================
-- SECTION 3: INSERT SAMPLE DATA
-- ============================================================================

-- AI_AGENTS
INSERT INTO AI_AGENTS (AGENT_ID, AGENT_NAME, AGENT_CATEGORY, INDUSTRY_VERTICAL, DESCRIPTION, CAPABILITIES, STATUS, CREATED_DATE, LAST_UPDATED, VERSION, ACCURACY_RATE, AVG_RESPONSE_TIME_SECONDS, TOTAL_EXECUTIONS, DEPLOYMENT_MODEL, GOVERNANCE_LEVEL, DATA_SOURCES, OUTPUT_FORMAT, HUMAN_OVERSIGHT_REQUIRED, SCALABILITY, COMPLIANCE_STANDARDS)
VALUES
('AGT001', 'Earnings RiskLens', 'Research & Analysis', 'Asset Management', 'Analyzes earnings reports and identifies risk factors, sentiment shifts, and material changes in financial performance across portfolio holdings.', 'earnings_analysis,risk_identification,sentiment_scoring,peer_comparison', 'ACTIVE', '2025-03-15', '2026-06-01 08:00:00', '2.4', 0.97, 4.2, 45200, 'CLOUD', 'ENTERPRISE', 'Earnings filings,SEC/FCA filings,Market data feeds,News sources', 'Structured report, Risk score, Alerts', TRUE, 'HIGH', 'SOC 2 Type II, GDPR, MiFID II'),
('AGT002', 'DDQ/RFP Processor', 'Client Services', 'Asset Management', 'Automates Due Diligence Questionnaire and Request for Proposal responses by matching questions against approved knowledge bases with full audit trails.', 'question_matching,answer_generation,compliance_check,document_assembly', 'ACTIVE', '2025-01-20', '2026-05-28 14:30:00', '3.1', 0.99, 3.8, 12800, 'CLOUD', 'ENTERPRISE', 'Knowledge bases,Client DDQs,Compliance policies,Historical responses', 'Completed questionnaire, Audit trail', TRUE, 'HIGH', 'SOC 2 Type II, GDPR, FCA COBS'),
('AGT003', 'Company Research Agent', 'Research & Analysis', 'Private Markets', 'Generates comprehensive company profiles including business overview, competitive positioning, financial analysis, and market opportunity assessment.', 'company_profiling,competitive_analysis,financial_modeling,market_sizing', 'ACTIVE', '2025-02-10', '2026-06-05 10:15:00', '2.8', 0.95, 8.5, 38600, 'CLOUD', 'ENTERPRISE', 'Earnings filings,SEC/FCA filings,Market data feeds,News sources', 'Structured report, Risk score, Alerts', TRUE, 'HIGH', 'SOC 2 Type II, GDPR, MiFID II'),
('AGT004', 'Credit Memo Generator', 'Investment Process', 'Private Markets', 'Produces structured credit memos including business quality assessment, financial analysis, risk factors, and investment recommendation.', 'credit_analysis,financial_ratio_analysis,risk_scoring,memo_generation', 'ACTIVE', '2025-04-01', '2026-06-03 16:45:00', '2.2', 0.94, 12.3, 8900, 'CLOUD', 'ENTERPRISE', 'Transaction databases,Market multiples,Financial models,CIMs', 'Valuation models, Comparable analysis, IC memos', TRUE, 'HIGH', 'SOC 2 Type II, GDPR'),
('AGT005', 'ESG Screening Agent', 'Compliance & Governance', 'Asset Management', 'Performs ESG scoring and screening across portfolio holdings, monitoring environmental controversies, social risks, and governance quality.', 'esg_scoring,controversy_monitoring,carbon_footprint,governance_assessment', 'ACTIVE', '2025-05-12', '2026-06-08 09:00:00', '1.9', 0.96, 5.1, 67300, 'CLOUD', 'ENTERPRISE', 'Regulatory filings,ESG data providers,News feeds,Sanctions lists', 'Compliance alerts, ESG scores, Risk reports', TRUE, 'HIGH', 'SOC 2 Type II, GDPR, MiFID II, SFDR, FATF'),
('AGT006', 'Portfolio Monitor', 'Portfolio Management', 'Asset Management', 'Continuously monitors portfolio positions against investment theses, covenants, and KPIs, generating alerts for material deviations.', 'covenant_monitoring,performance_tracking,alert_generation,attribution_analysis', 'ACTIVE', '2025-01-05', '2026-06-10 07:30:00', '3.5', 0.98, 2.1, 156000, 'CLOUD', 'ENTERPRISE', 'Portfolio systems,Market data,Covenant schedules,Risk models', 'Dashboard alerts, Performance attribution, NAV reports', TRUE, 'HIGH', 'SOC 2 Type II, GDPR, AIFMD'),
('AGT007', 'Transaction Comps Agent', 'Valuation', 'Private Markets', 'Identifies and analyzes comparable transactions for M&A valuation, including deal multiples, premiums, and market conditions context.', 'deal_screening,multiple_analysis,premium_calculation,market_context', 'ACTIVE', '2025-06-01', '2026-06-07 11:20:00', '1.7', 0.93, 6.8, 15400, 'CLOUD', 'ENTERPRISE', 'Transaction databases,Market multiples,Financial models,CIMs', 'Valuation models, Comparable analysis, IC memos', TRUE, 'HIGH', 'SOC 2 Type II, GDPR'),
('AGT008', 'Regulatory Filing Analyst', 'Compliance & Governance', 'Banking', 'Processes and analyzes regulatory filings to extract material disclosures, flag compliance risks, and track regulatory changes.', 'filing_extraction,compliance_flagging,change_tracking,disclosure_analysis', 'ACTIVE', '2025-03-20', '2026-06-04 13:00:00', '2.6', 0.97, 7.2, 28700, 'CLOUD', 'ENTERPRISE', 'Regulatory filings,ESG data providers,News feeds,Sanctions lists', 'Compliance alerts, ESG scores, Risk reports', TRUE, 'HIGH', 'SOC 2 Type II, GDPR, MiFID II, SFDR, FATF'),
('AGT009', 'LP Report Generator', 'Client Reporting', 'Private Markets', 'Automates Limited Partner reporting including fund performance, portfolio company updates, capital calls, and distribution summaries.', 'performance_calculation,narrative_generation,chart_production,distribution_tracking', 'ACTIVE', '2025-07-15', '2026-06-02 15:45:00', '1.5', 0.96, 15.6, 4200, 'CLOUD', 'ENTERPRISE', 'Portfolio data,Market commentary,House views,Performance data', 'Investment commentary, LP reports, Client communications', TRUE, 'HIGH', 'SOC 2 Type II, GDPR, FCA COBS'),
('AGT010', 'Municipal Analysis Agent', 'Research & Analysis', 'Asset Management', 'Generates municipal bond tear sheets by synthesizing CAFR data, demographic trends, revenue diversity, and debt capacity analysis.', 'cafr_parsing,demographic_analysis,revenue_assessment,debt_analysis', 'ACTIVE', '2025-08-01', '2026-06-09 10:30:00', '1.3', 0.95, 9.4, 11200, 'CLOUD', 'ENTERPRISE', 'Earnings filings,SEC/FCA filings,Market data feeds,News sources', 'Structured report, Risk score, Alerts', TRUE, 'HIGH', 'SOC 2 Type II, GDPR, MiFID II'),
('AGT011', 'Deal Origination Scanner', 'Deal Sourcing', 'Private Markets', 'Screens and scores potential acquisition targets based on configurable investment criteria, market positioning, and financial health indicators.', 'target_screening,criteria_matching,scoring,market_analysis', 'ACTIVE', '2025-04-15', '2026-06-06 08:15:00', '2.1', 0.91, 11.2, 22300, 'CLOUD', 'ENTERPRISE', 'Transaction databases,Market multiples,Financial models,CIMs', 'Valuation models, Comparable analysis, IC memos', TRUE, 'HIGH', 'SOC 2 Type II, GDPR'),
('AGT012', 'Credit Agreement Reviewer', 'Legal & Compliance', 'Banking', 'Reviews credit agreements and loan documentation to extract key terms, covenants, conditions precedent, and compliance requirements.', 'term_extraction,covenant_identification,compliance_mapping,risk_flagging', 'ACTIVE', '2025-09-01', '2026-06-01 14:20:00', '1.2', 0.94, 18.5, 6800, 'CLOUD', 'ENTERPRISE', 'Credit agreements,Loan documentation,Legal filings', 'Term extraction, Covenant summaries, Risk flags', TRUE, 'HIGH', 'SOC 2 Type II, GDPR, FCA'),
('AGT013', 'Investment Commentary Writer', 'Client Communications', 'Asset Management', 'Generates investment commentary and market outlook pieces based on portfolio positioning, market data, and house views.', 'market_analysis,commentary_generation,outlook_synthesis,performance_narrative', 'ACTIVE', '2025-05-20', '2026-06-08 16:00:00', '2.0', 0.92, 22.1, 9500, 'CLOUD', 'ENTERPRISE', 'Portfolio data,Market commentary,House views,Performance data', 'Investment commentary, LP reports, Client communications', TRUE, 'HIGH', 'SOC 2 Type II, GDPR, FCA COBS'),
('AGT014', 'Adverse Media Monitor', 'Compliance & Governance', 'Financial Services', 'Continuously screens global media sources for adverse news, sanctions changes, and reputational risks across portfolio entities and counterparties.', 'media_screening,entity_resolution,risk_scoring,alert_generation', 'ACTIVE', '2025-02-28', '2026-06-10 06:00:00', '3.2', 0.98, 1.8, 892000, 'CLOUD', 'ENTERPRISE', 'Regulatory filings,ESG data providers,News feeds,Sanctions lists', 'Compliance alerts, ESG scores, Risk reports', TRUE, 'HIGH', 'SOC 2 Type II, GDPR, MiFID II, SFDR, FATF'),
('AGT015', 'Valuation Support Agent', 'Valuation', 'Private Markets', 'Assists with DCF and LBO model construction, sensitivity analysis, and scenario modeling for investment evaluation.', 'dcf_modeling,lbo_analysis,sensitivity_testing,scenario_generation', 'ACTIVE', '2025-10-01', '2026-06-05 12:00:00', '1.1', 0.93, 25.4, 5600, 'CLOUD', 'ENTERPRISE', 'Transaction databases,Market multiples,Financial models,CIMs', 'Valuation models, Comparable analysis, IC memos', TRUE, 'HIGH', 'SOC 2 Type II, GDPR');

-- WORKFLOWS
INSERT INTO WORKFLOWS (WORKFLOW_ID, WORKFLOW_NAME, INDUSTRY, DEPARTMENT, DESCRIPTION, AGENT_IDS, COMPLEXITY_LEVEL, AVG_TURNAROUND_HOURS, MANUAL_TURNAROUND_HOURS, COST_REDUCTION_PERCENT, STATUS, CREATED_DATE, TOTAL_RUNS)
VALUES
('WF001', 'Earnings Analysis Pipeline', 'Asset Management', 'Front Office', 'End-to-end earnings analysis from filing detection to risk-adjusted scoring and portfolio impact assessment.', 'AGT001,AGT006', 'HIGH', 2.5, 16, 42, 'ACTIVE', '2025-03-15', 12400),
('WF002', 'DDQ Response Workflow', 'Asset Management', 'Client Services', 'Automated DDQ processing including question parsing, answer matching, compliance review, and document assembly.', 'AGT002', 'MEDIUM', 4, 40, 55, 'ACTIVE', '2025-01-20', 3200),
('WF003', 'Company Deep Dive Research', 'Private Markets', 'Deal Team', 'Comprehensive company research combining public data, filings, news, and market intelligence into structured profiles.', 'AGT003,AGT005,AGT014', 'HIGH', 6, 48, 38, 'ACTIVE', '2025-02-10', 8900),
('WF004', 'Credit Underwriting Pipeline', 'Banking', 'Credit Risk', 'Full credit assessment workflow from data gathering through financial analysis to memo generation and scoring.', 'AGT004,AGT012,AGT008', 'CRITICAL', 8, 72, 45, 'ACTIVE', '2025-04-01', 2100),
('WF005', 'ESG Portfolio Screening', 'Asset Management', 'ESG & Sustainability', 'Systematic ESG assessment across portfolio holdings with controversy monitoring and regulatory compliance checks.', 'AGT005,AGT014', 'MEDIUM', 3, 24, 50, 'ACTIVE', '2025-05-12', 18700),
('WF006', 'M&A Target Screening', 'Private Markets', 'Deal Team', 'Automated deal sourcing combining criteria-based screening, financial analysis, and comparable transaction identification.', 'AGT011,AGT007,AGT003', 'HIGH', 12, 80, 35, 'ACTIVE', '2025-06-01', 4600),
('WF007', 'LP Quarterly Reporting', 'Private Markets', 'Investor Relations', 'Automated LP report generation including performance calculations, portfolio updates, and narrative commentary.', 'AGT009,AGT013', 'HIGH', 5, 60, 58, 'ACTIVE', '2025-07-15', 1800),
('WF008', 'Regulatory Change Monitoring', 'Banking', 'Compliance', 'Continuous monitoring of regulatory changes with impact assessment and compliance action tracking.', 'AGT008,AGT014', 'CRITICAL', 1, 8, 40, 'ACTIVE', '2025-03-20', 45200),
('WF009', 'Municipal Bond Analysis', 'Asset Management', 'Fixed Income', 'Automated municipal credit analysis combining CAFR processing, demographic trends, and debt capacity assessment.', 'AGT010', 'MEDIUM', 4.5, 32, 44, 'ACTIVE', '2025-08-01', 5600),
('WF010', 'Investment Committee Preparation', 'Private Markets', 'Investment Committee', 'Full IC preparation workflow from research compilation through memo generation to presentation assembly.', 'AGT003,AGT004,AGT007,AGT015', 'CRITICAL', 10, 96, 40, 'ACTIVE', '2025-09-01', 1400);

-- CLIENT_ENGAGEMENTS
INSERT INTO CLIENT_ENGAGEMENTS (ENGAGEMENT_ID, CLIENT_NAME, CLIENT_SECTOR, REGION, ENGAGEMENT_TYPE, START_DATE, STATUS, WORKFLOWS_DEPLOYED, AGENTS_ACTIVE, MONTHLY_EXECUTIONS, EFFICIENCY_GAIN_PERCENT, CLIENT_SATISFACTION_SCORE, AUM_MANAGED_BILLIONS)
VALUES
('ENG001', 'Global Asset Partners', 'Asset Management', 'EMEA', 'Enterprise', '2025-01-15', 'ACTIVE', 8, 12, 45000, 38.5, 4.7, 85.2),
('ENG002', 'Nordic Capital Advisors', 'Private Equity', 'Nordics', 'Enterprise', '2025-03-01', 'ACTIVE', 6, 9, 22000, 42, 4.8, 12.5),
('ENG003', 'Pacific Credit Holdings', 'Credit Fund', 'APAC', 'Growth', '2025-04-10', 'ACTIVE', 4, 6, 15000, 35, 4.5, 8.3),
('ENG004', 'Atlantic Investment Bank', 'Banking', 'Americas', 'Enterprise', '2025-02-20', 'ACTIVE', 10, 14, 78000, 40, 4.6, NULL),
('ENG005', 'Sterling Wealth Management', 'Asset Management', 'UK', 'Mid-Market', '2025-05-01', 'ACTIVE', 5, 7, 18000, 33, 4.4, 22.1),
('ENG006', 'Continental PE Partners', 'Private Equity', 'DACH', 'Enterprise', '2025-06-15', 'ACTIVE', 7, 10, 32000, 45, 4.9, 18.7),
('ENG007', 'Sovereign Wealth Advisors', 'Sovereign Wealth', 'Middle East', 'Strategic', '2025-01-01', 'ACTIVE', 12, 15, 95000, 50, 4.8, 420),
('ENG008', 'Metro Municipal Fund', 'Fixed Income', 'Americas', 'Growth', '2025-08-01', 'ACTIVE', 3, 4, 8000, 30, 4.3, 5.6),
('ENG009', 'Heritage Family Office', 'Multi-Family Office', 'UK', 'Mid-Market', '2025-09-01', 'ACTIVE', 4, 5, 12000, 36, 4.6, 3.2),
('ENG010', 'Apex Infrastructure Fund', 'Infrastructure', 'EMEA', 'Growth', '2025-10-15', 'ACTIVE', 5, 8, 20000, 37, 4.5, 15.8);

-- BUSINESS_GLOSSARY
INSERT INTO BUSINESS_GLOSSARY (TERM_ID, TERM, DEFINITION, CATEGORY, RELATED_TERMS, INDUSTRY_CONTEXT, EXAMPLE_USAGE, SOURCE)
VALUES
('BG001', 'Agentic AI', 'AI systems that can autonomously plan, execute, and adapt complex multi-step tasks with minimal human intervention, combining reasoning, tool use, and memory to achieve goals in dynamic environments.', 'AI Technology', 'LLM, Multi-Agent Systems, Autonomous AI', 'Financial Services', 'Agent Fleet uses agentic AI to automate investment research workflows end-to-end.', 'Acuity Analytics'),
('BG002', 'Agent Fleet', 'Acuity Analytics domain-led agentic AI platform designed for financial institutions, enabling workflow transformation across asset management, private markets, and banking.', 'Product', 'Agentic AI, Workflow Automation, Domain AI', 'Financial Services', 'Agent Fleet Pro supports 100+ common financial workflows with AI-enabled automation.', 'Acuity Analytics'),
('BG003', 'Human-in-the-Loop (HITL)', 'A design pattern where AI systems include structured checkpoints for human review, validation, and override, ensuring accuracy and compliance in regulated environments.', 'AI Governance', 'AI Oversight, Compliance, Quality Control', 'Financial Services', 'Agent Fleet incorporates HITL at critical decision points in credit underwriting workflows.', 'Acuity Analytics'),
('BG004', 'Alpha Generation', 'The process of identifying investment opportunities that may produce returns exceeding a market benchmark, often through proprietary research and analysis.', 'Investment Management', 'Portfolio Management, Active Management, Investment Research', 'Asset Management', 'AI agents accelerate alpha generation by processing earnings, filings, and market signals 10x faster.', 'CFA Institute'),
('BG005', 'Credit Information Memorandum (CIM)', 'A detailed document prepared by the sell-side to present a company investment opportunity, including business description, financials, market position, and growth strategy.', 'Private Markets', 'Deal Origination, Investment Banking, M&A', 'Private Markets', 'Agent Fleet processes CIMs in minutes rather than hours, extracting key financial metrics and risk factors.', 'Industry Standard'),
('BG006', 'Due Diligence', 'Comprehensive investigation and analysis of a business or investment opportunity before entering into a transaction, covering financial, legal, operational, and commercial aspects.', 'Investment Process', 'M&A, Transaction Advisory, Risk Assessment', 'Private Markets', 'AI-powered due diligence agents cross-reference data rooms with public filings to identify discrepancies.', 'Industry Standard'),
('BG007', 'Portfolio Monitoring', 'Ongoing tracking and analysis of portfolio company performance against investment thesis, financial covenants, and operational KPIs.', 'Investment Management', 'Performance Attribution, Risk Monitoring, NAV Calculation', 'Asset Management', 'Automated portfolio monitoring agents flag covenant breaches and performance deviations in real-time.', 'Industry Standard'),
('BG008', 'ESG Integration', 'The systematic inclusion of Environmental, Social, and Governance factors into investment analysis and decision-making to manage risk and identify opportunities.', 'Sustainable Finance', 'ESG Scoring, Impact Investing, Sustainability', 'Asset Management', 'Agent Fleet provides automated ESG scoring and adverse media monitoring across portfolio holdings.', 'UN PRI'),
('BG009', 'RFP/DDQ Automation', 'AI-driven processing of Request for Proposals and Due Diligence Questionnaires, matching questions to pre-approved answers from institutional knowledge bases.', 'Client Services', 'Client Onboarding, Compliance, Knowledge Management', 'Asset Management', 'Automated DDQ processing reduces response time from weeks to days with 100% answer traceability.', 'Acuity Analytics'),
('BG010', 'Workflow Orchestration', 'The coordination and sequencing of multiple AI agents and human tasks within a structured business process, managing dependencies, handoffs, and quality gates.', 'Operations', 'Process Automation, BPM, Task Management', 'Financial Services', 'Agent Fleet orchestrates multi-step research workflows combining data extraction, analysis, and reporting.', 'Acuity Analytics'),
('BG011', 'LBO Model', 'Leveraged Buyout Model - A financial model used in private equity to evaluate the potential return of acquiring a company primarily using debt financing.', 'Financial Modelling', 'DCF, Valuation, Private Equity', 'Private Markets', 'AI agents assist in building and stress-testing LBO models with automated sensitivity analysis.', 'Industry Standard'),
('BG012', 'IC Memo', 'Investment Committee Memorandum - A formal document presenting an investment recommendation to a firms decision-making body, including thesis, risks, and valuation.', 'Investment Process', 'Investment Decision, Risk Assessment, Deal Approval', 'Private Markets', 'Agent Fleet generates draft IC memos from research inputs, reducing preparation time by 60%.', 'Industry Standard'),
('BG013', 'Target Lag', 'The maximum acceptable delay between when source data changes and when the processed output reflects those changes in downstream systems.', 'Data Engineering', 'Data Freshness, Latency, Real-time Analytics', 'Technology', 'Agent Fleet maintains a target lag of under 5 minutes for market-sensitive workflows.', 'Snowflake'),
('BG014', 'Municipal Tear Sheet', 'A concise summary document for municipal bond analysis covering credit quality, revenue sources, debt structure, and key financial ratios.', 'Fixed Income', 'Municipal Bonds, Credit Analysis, Fixed Income Research', 'Asset Management', 'AI-generated municipal tear sheets consolidate CAFR data, demographics, and economic indicators.', 'Industry Standard'),
('BG015', 'Adverse Media Monitoring', 'Continuous screening of news and media sources to identify negative coverage, legal proceedings, or reputational risks associated with entities in a portfolio or watchlist.', 'Compliance', 'KYC, AML, Risk Screening, Sanctions', 'Financial Services', 'Automated adverse media agents screen 10,000+ sources daily with ML-based relevance filtering.', 'FATF');

-- DOMAIN_KNOWLEDGE_BASE
INSERT INTO DOMAIN_KNOWLEDGE_BASE (DOC_ID, TITLE, CONTENT, CATEGORY, SUBCATEGORY, INDUSTRY, SOURCE, LAST_UPDATED, RELEVANCE_SCORE)
VALUES
('DOC001', 'Agent Fleet Platform Overview', 'Agent Fleet by Acuity Analytics is a domain-led agentic AI platform designed for financial institutions. It embeds AI into day-to-day workflows, improves speed and consistency, combines AI execution with human expertise and oversight, integrates across systems and data, and scales AI from isolated pilots into broader operational adoption. The platform supports 100+ common financial workflows across asset management, private markets, and banking. With 300+ teams using Acuity AI, organisations achieve 30-40% faster turnaround with 100% accuracy backed by domain expertise.', 'Platform', 'Overview', 'Financial Services', 'Acuity Analytics', '2026-06-01', 1.0),
('DOC002', 'Asset Management AI Capabilities', 'Agent Fleet for Asset Management transforms investment workflows across front, middle, and back office operations. Front office applications include Earnings RiskLens, DDQ/RFP review, company research, earnings analysis, industry analysis, issuer intelligence, credit earnings notes, tear sheets, business quality analysis, and ESG overview. The platform delivers 10x faster research and reporting, 50% reduction in operational costs, with 25+ scalable AI agents and 6000+ domain experts.', 'Capabilities', 'Asset Management', 'Asset Management', 'Acuity Analytics', '2026-05-15', 0.98),
('DOC003', 'Private Markets AI Capabilities', 'Agent Fleet for Private Markets supports the investment lifecycle end-to-end including company profiles, market and competitor analysis, credit memos and IC memos, credit agreement reviews, target screening and transaction comps, and valuation support including DCF and LBO modelling. For portfolio and IR teams, it automates LP reporting, portfolio monitoring, and investor communications.', 'Capabilities', 'Private Markets', 'Private Markets', 'Acuity Analytics', '2026-05-15', 0.97),
('DOC004', 'Banking AI Capabilities', 'Agent Fleet for Banking improves execution across Investment Banking, Lending, and Research workflows spanning deal origination, credit underwriting, portfolio monitoring, financial research, and modelling. The platform handles regulatory filing analysis, compliance monitoring, and credit agreement review with built-in governance and audit trails.', 'Capabilities', 'Banking', 'Banking', 'Acuity Analytics', '2026-05-15', 0.96),
('DOC005', 'Human-in-the-Loop Design', 'Agent Fleet incorporates human-in-the-loop design at every critical decision point. Domain experts with deep financial services knowledge validate AI outputs, ensure regulatory compliance, and provide oversight for complex judgement calls. This approach delivers 100% accuracy with auditability, combining the speed of AI with the expertise of 6000+ domain specialists.', 'Architecture', 'Governance', 'Financial Services', 'Acuity Analytics', '2026-04-20', 0.95),
('DOC006', 'Workflow Orchestration Engine', 'The Agent Fleet workflow orchestration engine coordinates multiple AI agents within structured business processes. It manages dependencies between tasks, handles handoffs between AI and human reviewers, enforces quality gates, and maintains full audit trails. Workflows can be configured per client, with custom routing rules and SLA-driven prioritisation.', 'Architecture', 'Technical', 'Financial Services', 'Acuity Analytics', '2026-04-10', 0.94),
('DOC007', 'Security and Governance', 'Agent Fleet implements enterprise-grade security including data encryption at rest and in transit, role-based access controls, SOC 2 Type II compliance, and data residency options. All AI outputs are traceable to source documents with full provenance chains. The platform supports deployment within client infrastructure for maximum data security.', 'Security', 'Compliance', 'Financial Services', 'Acuity Analytics', '2026-03-15', 0.93),
('DOC008', 'Deployment and Onboarding', 'Agent Fleet deployment follows a structured approach: Deploy and Enable (configure workflows, align stakeholders, define success metrics), Adopt and Embed (support adoption, remove operational barriers), Drive Impact (track outcomes, measure business impact), Scale and Expand (extend into adjacent workflows), Monitor and Optimise (performance monitoring, workflow updates, governance maintenance).', 'Operations', 'Deployment', 'Financial Services', 'Acuity Analytics', '2026-03-01', 0.92),
('DOC009', 'Integration Architecture', 'Agent Fleet integrates with existing financial services ecosystems including Bloomberg terminals, FactSet, Refinitiv, internal data warehouses, document management systems, and CRM platforms. The platform is LLM model-agnostic, supporting multiple large language models with the ability to select optimal models per task. An App Store provides reusable workflow templates.', 'Architecture', 'Integration', 'Financial Services', 'Acuity Analytics', '2026-02-20', 0.91),
('DOC010', 'Performance Benchmarks', 'Agent Fleet performance across deployments: Average 30-40% reduction in workflow turnaround time, 50% reduction in operational costs, 10x faster research and reporting output, 100% accuracy with domain expert validation, 97%+ client satisfaction scores across enterprise deployments. The platform handles 892,000+ daily adverse media screenings and processes 156,000+ portfolio monitoring events monthly.', 'Performance', 'Benchmarks', 'Financial Services', 'Acuity Analytics', '2026-06-01', 0.99);

-- BUSINESS_NEEDS
INSERT INTO BUSINESS_NEEDS (NEED_ID, INDUSTRY, CHALLENGE, SOLUTION, WORKFLOW_IMPACT, BEFORE_STATE, AFTER_STATE, TIME_SAVING_PERCENT, COST_SAVING_PERCENT, RISK_REDUCTION, TARGET_PERSONA, PRIORITY)
VALUES
('BN001', 'Asset Management', 'Too much data, too little insight - Investment teams must process earnings, filings, market data and news under tight timelines', 'Earnings RiskLens agent processes filings in real-time, extracting risk factors and sentiment shifts automatically', 'Front Office Research', 'Manual review of 50+ earnings reports per quarter taking 3-5 hours each', 'AI-processed in minutes with risk-scored summaries and alerts', 85, 50, 'Reduced missed signals and delayed reactions to material events', 'Portfolio Manager, Research Analyst', 'CRITICAL'),
('BN002', 'Asset Management', 'Rising regulatory and reputational risk - Sanctions screening, adverse media monitoring and compliance checks are continuous requirements', 'Adverse Media Monitor screens 10,000+ sources daily with ML-based relevance filtering and entity resolution', 'Middle Office Compliance', '12-24 hour lag in detecting adverse media, manual screening of alerts', 'Real-time screening with automated relevance scoring and instant alerts', 90, 45, 'Near-zero lag in adverse event detection, full audit trail', 'Compliance Officer, Risk Manager', 'CRITICAL'),
('BN003', 'Asset Management', 'Fragmented workflows across teams - Research, portfolio, risk and compliance functions operate in silos leading to duplication and misaligned decisions', 'Agent Fleet orchestrates multi-agent workflows with structured handoffs between AI and human reviewers', 'Cross-functional Operations', 'Disconnected teams duplicating research and analysis efforts', 'Unified workflow with shared context, automated handoffs, quality gates', 40, 38, 'Eliminated duplication and reduced decision-making delays', 'COO, Head of Operations', 'HIGH'),
('BN004', 'Asset Management', 'Low trust in generic AI - Traditional AI tools lack financial context, auditability and transparency', 'Domain-trained agents with human-in-the-loop validation, full source provenance, and audit trails', 'Governance & Trust', 'Reluctance to adopt AI due to lack of explainability and accuracy concerns', '100% traceable outputs with domain expert validation at critical checkpoints', 30, 25, 'Full regulatory compliance with auditable AI decision chains', 'CTO, Head of Risk, Compliance', 'HIGH'),
('BN005', 'Private Markets', 'High volumes of unstructured data - Deal teams must process CIMs, financials, data rooms, filings under time pressure', 'Company Research Agent and Credit Memo Generator process documents 10x faster with structured outputs', 'Deal Team Research', 'Analysts spending 2-3 days per company profile, 1 week per IC memo', 'AI-generated first drafts in hours, analyst review and refinement only', 75, 42, 'Faster deal execution with consistent quality standards', 'Investment Analyst, Deal Lead', 'CRITICAL'),
('BN006', 'Private Markets', 'Fragmented deal-to-portfolio lifecycle - Origination, diligence, monitoring and reporting are disconnected', 'End-to-end workflow orchestration from deal screening through IC prep to portfolio monitoring', 'Investment Lifecycle', 'Separate tools and teams for each stage, manual data transfer between stages', 'Connected pipeline with automated data flow from origination to reporting', 45, 40, 'Reduced information loss between deal stages', 'Managing Director, Portfolio Manager', 'HIGH'),
('BN007', 'Private Markets', 'Increasing reporting and compliance demands - LP reporting, regulatory requirements and portfolio monitoring grow continuously', 'LP Report Generator automates quarterly reporting with performance calculations and narrative generation', 'Investor Relations', 'IR teams spending 3-4 weeks per quarter on LP report production', 'Automated draft reports in days, human review and customisation only', 58, 55, 'Consistent on-time delivery with reduced manual errors', 'Head of IR, Fund Controller', 'HIGH'),
('BN008', 'Private Markets', 'Limited scalability of manual processes - Traditional operating models struggle to scale without increasing headcount', 'Scalable AI agents handle increasing deal flow and portfolio size without proportional headcount growth', 'Operational Scale', 'Linear relationship between deal volume and analyst headcount', 'Sub-linear scaling - 2x deal flow handled with 20% more resources', 60, 50, 'Maintained quality at scale without proportional cost increases', 'COO, CFO', 'CRITICAL'),
('BN009', 'Banking', 'Complex credit underwriting requiring manual analysis of extensive documentation', 'Credit Agreement Reviewer and Credit Memo Generator automate extraction and analysis of loan documentation', 'Credit Risk', 'Senior analysts spending 3-5 days per credit assessment with manual document review', 'AI-assisted underwriting in hours with automated term extraction and risk flagging', 70, 45, 'Consistent credit assessment standards across the book', 'Credit Analyst, Head of Lending', 'CRITICAL'),
('BN010', 'Banking', 'Regulatory change management across multiple jurisdictions creating compliance overhead', 'Regulatory Filing Analyst monitors changes across SEC, FCA, MiFID with automated impact assessment', 'Compliance & Regulatory', 'Manual monitoring of regulatory updates with quarterly review cycles', 'Real-time change detection with automated impact assessment and action tracking', 80, 40, 'Reduced regulatory breach risk with proactive change management', 'Head of Compliance, Regulatory Affairs', 'CRITICAL'),
('BN011', 'Asset Management', 'DDQ and RFP responses consuming disproportionate client services time with inconsistent quality', 'DDQ/RFP Processor matches questions to pre-approved answers with compliance validation and full audit trail', 'Client Services', 'Teams spending 2-4 weeks per DDQ with inconsistent answer quality', 'Automated first-pass responses in days with 99% answer matching accuracy', 55, 50, 'Faster client onboarding with consistent, compliant responses', 'Client Services Director, RFP Manager', 'HIGH'),
('BN012', 'Asset Management', 'ESG integration requirements growing but data fragmented across multiple providers and formats', 'ESG Screening Agent consolidates data from multiple providers into unified scoring with controversy monitoring', 'ESG & Sustainability', 'Manual ESG data aggregation from 3-5 providers with quarterly updates', 'Unified real-time ESG scoring with automated controversy alerts', 50, 35, 'Comprehensive ESG coverage with reduced greenwashing risk', 'Head of ESG, Portfolio Manager', 'HIGH');

-- PERFORMANCE_METRICS (sample 20 rows)
INSERT INTO PERFORMANCE_METRICS (METRIC_ID, AGENT_ID, WORKFLOW_ID, METRIC_DATE, EXECUTIONS, SUCCESSFUL_EXECUTIONS, AVG_LATENCY_MS, TOKENS_CONSUMED, DOCUMENTS_PROCESSED, HUMAN_OVERRIDES, ACCURACY_SCORE, COST_SAVINGS_USD)
VALUES
('PM0', 'AGT001', 'WF001', '2026-06-10', 62, 293, 1728, 10891, 94, 5, 0.91, 9980),
('PM1', 'AGT002', 'WF002', '2026-06-09', 297, 423, 20985, 13318, 57, 10, 0.97, 8045),
('PM2', 'AGT003', 'WF003', '2026-06-08', 72, 372, 15335, 17680, 38, 0, 0.97, 8095),
('PM3', 'AGT004', 'WF004', '2026-06-07', 355, 154, 3364, 15180, 85, 4, 0.95, 14709),
('PM4', 'AGT005', 'WF005', '2026-06-06', 146, 463, 22929, 30589, 178, 0, 0.95, 6732),
('PM5', 'AGT006', 'WF006', '2026-06-05', 169, 111, 1362, 15734, 68, 9, 0.96, 3807),
('PM6', 'AGT007', 'WF007', '2026-06-04', 159, 256, 6670, 24424, 160, 7, 0.93, 5183),
('PM7', 'AGT008', 'WF008', '2026-06-03', 400, 380, 4870, 43996, 40, 13, 0.93, 2626),
('PM8', 'AGT009', 'WF009', '2026-06-02', 442, 199, 15443, 25750, 124, 14, 0.89, 13903),
('PM9', 'AGT010', 'WF010', '2026-06-01', 460, 193, 3650, 9987, 73, 11, 0.91, 2172),
('PM10', 'AGT011', 'WF001', '2026-05-31', 229, 238, 10478, 37020, 124, 6, 0.93, 3784),
('PM11', 'AGT012', 'WF002', '2026-05-30', 107, 470, 2122, 13387, 140, 10, 0.92, 13078),
('PM12', 'AGT013', 'WF003', '2026-05-29', 440, 88, 9596, 20874, 29, 8, 0.91, 2935),
('PM13', 'AGT014', 'WF004', '2026-05-28', 122, 322, 13659, 40979, 78, 11, 0.97, 12049),
('PM14', 'AGT015', 'WF005', '2026-05-27', 223, 308, 4165, 21686, 30, 11, 0.90, 1270),
('PM15', 'AGT001', 'WF006', '2026-05-26', 378, 145, 17632, 22053, 199, 10, 0.94, 9409),
('PM16', 'AGT002', 'WF007', '2026-05-25', 351, 154, 5379, 18715, 112, 12, 0.96, 3665),
('PM17', 'AGT003', 'WF008', '2026-05-24', 374, 126, 20343, 46436, 52, 12, 0.97, 14360),
('PM18', 'AGT004', 'WF009', '2026-05-23', 238, 205, 8820, 24032, 185, 15, 0.98, 7740),
('PM19', 'AGT005', 'WF010', '2026-05-22', 113, 258, 12497, 45130, 153, 3, 0.91, 10436);

-- ============================================================================
-- SECTION 4: SECURE VIEWS
-- ============================================================================

CREATE OR REPLACE SECURE VIEW V_AI_AGENTS (
    AGENT_ID, AGENT_NAME, AGENT_CATEGORY, INDUSTRY_VERTICAL, DESCRIPTION,
    CAPABILITIES, STATUS, VERSION, ACCURACY_RATE, AVG_RESPONSE_TIME_SECONDS, TOTAL_EXECUTIONS
) AS
SELECT AGENT_ID, AGENT_NAME, AGENT_CATEGORY, INDUSTRY_VERTICAL, DESCRIPTION,
       CAPABILITIES, STATUS, VERSION, ACCURACY_RATE, AVG_RESPONSE_TIME_SECONDS, TOTAL_EXECUTIONS
FROM AGENT_FLEET_DB.DATA_SCHEMA.AI_AGENTS
WHERE STATUS = 'ACTIVE';

CREATE OR REPLACE SECURE VIEW V_WORKFLOWS (
    WORKFLOW_ID, WORKFLOW_NAME, INDUSTRY, DEPARTMENT, DESCRIPTION,
    COMPLEXITY_LEVEL, AVG_TURNAROUND_HOURS, MANUAL_TURNAROUND_HOURS,
    COST_REDUCTION_PERCENT, STATUS, TOTAL_RUNS
) AS
SELECT WORKFLOW_ID, WORKFLOW_NAME, INDUSTRY, DEPARTMENT, DESCRIPTION,
       COMPLEXITY_LEVEL, AVG_TURNAROUND_HOURS, MANUAL_TURNAROUND_HOURS,
       COST_REDUCTION_PERCENT, STATUS, TOTAL_RUNS
FROM AGENT_FLEET_DB.DATA_SCHEMA.WORKFLOWS
WHERE STATUS = 'ACTIVE';

CREATE OR REPLACE SECURE VIEW V_PERFORMANCE_METRICS (
    METRIC_ID, AGENT_ID, WORKFLOW_ID, METRIC_DATE, EXECUTIONS,
    SUCCESSFUL_EXECUTIONS, AVG_LATENCY_MS, DOCUMENTS_PROCESSED,
    ACCURACY_SCORE, COST_SAVINGS_USD
) AS
SELECT METRIC_ID, AGENT_ID, WORKFLOW_ID, METRIC_DATE, EXECUTIONS,
       SUCCESSFUL_EXECUTIONS, AVG_LATENCY_MS, DOCUMENTS_PROCESSED,
       ACCURACY_SCORE, COST_SAVINGS_USD
FROM AGENT_FLEET_DB.DATA_SCHEMA.PERFORMANCE_METRICS;

CREATE OR REPLACE SECURE VIEW V_CLIENT_ENGAGEMENTS (
    ENGAGEMENT_ID, CLIENT_SECTOR, REGION, ENGAGEMENT_TYPE, STATUS,
    WORKFLOWS_DEPLOYED, AGENTS_ACTIVE, MONTHLY_EXECUTIONS,
    EFFICIENCY_GAIN_PERCENT, CLIENT_SATISFACTION_SCORE
) AS
SELECT ENGAGEMENT_ID, CLIENT_SECTOR, REGION, ENGAGEMENT_TYPE, STATUS,
       WORKFLOWS_DEPLOYED, AGENTS_ACTIVE, MONTHLY_EXECUTIONS,
       EFFICIENCY_GAIN_PERCENT, CLIENT_SATISFACTION_SCORE
FROM AGENT_FLEET_DB.DATA_SCHEMA.CLIENT_ENGAGEMENTS;

CREATE OR REPLACE SECURE VIEW V_BUSINESS_GLOSSARY (
    TERM_ID, TERM, DEFINITION, CATEGORY, RELATED_TERMS,
    INDUSTRY_CONTEXT, EXAMPLE_USAGE, SOURCE
) AS
SELECT TERM_ID, TERM, DEFINITION, CATEGORY, RELATED_TERMS,
       INDUSTRY_CONTEXT, EXAMPLE_USAGE, SOURCE
FROM AGENT_FLEET_DB.DATA_SCHEMA.BUSINESS_GLOSSARY;

CREATE OR REPLACE SECURE VIEW V_DOMAIN_KNOWLEDGE (
    DOC_ID, TITLE, CONTENT, CATEGORY, SUBCATEGORY, INDUSTRY, LAST_UPDATED
) AS
SELECT DOC_ID, TITLE, CONTENT, CATEGORY, SUBCATEGORY, INDUSTRY, LAST_UPDATED
FROM AGENT_FLEET_DB.DATA_SCHEMA.DOMAIN_KNOWLEDGE_BASE;

CREATE OR REPLACE SECURE VIEW V_BUSINESS_NEEDS (
    NEED_ID, INDUSTRY, CHALLENGE, SOLUTION, WORKFLOW_IMPACT,
    BEFORE_STATE, AFTER_STATE, TIME_SAVING_PERCENT, COST_SAVING_PERCENT,
    RISK_REDUCTION, TARGET_PERSONA, PRIORITY
) AS
SELECT NEED_ID, INDUSTRY, CHALLENGE, SOLUTION, WORKFLOW_IMPACT,
       BEFORE_STATE, AFTER_STATE, TIME_SAVING_PERCENT, COST_SAVING_PERCENT,
       RISK_REDUCTION, TARGET_PERSONA, PRIORITY
FROM AGENT_FLEET_DB.DATA_SCHEMA.BUSINESS_NEEDS;

-- ============================================================================
-- SECTION 5: SEMANTIC VIEW
-- ============================================================================

CREATE OR REPLACE SEMANTIC VIEW AGENT_FLEET_SEMANTIC_VIEW
    TABLES (
        AGENTS AS AGENT_FLEET_DB.DATA_SCHEMA.AI_AGENTS PRIMARY KEY (AGENT_ID) WITH SYNONYMS=('agents','AI agents','bots') COMMENT='Agent Fleet AI agents with capabilities and performance data',
        AGENT_FLEET_DB.DATA_SCHEMA.WORKFLOWS PRIMARY KEY (WORKFLOW_ID) WITH SYNONYMS=('workflows','processes','pipelines') COMMENT='Automated financial workflows powered by AI agents',
        METRICS AS AGENT_FLEET_DB.DATA_SCHEMA.PERFORMANCE_METRICS PRIMARY KEY (METRIC_ID) WITH SYNONYMS=('metrics','performance','stats') COMMENT='Daily performance metrics for agents and workflows',
        ENGAGEMENTS AS AGENT_FLEET_DB.DATA_SCHEMA.CLIENT_ENGAGEMENTS PRIMARY KEY (ENGAGEMENT_ID) WITH SYNONYMS=('clients','engagements','deployments') COMMENT='Client engagement data including efficiency gains'
    )
    RELATIONSHIPS (
        METRICS(AGENT_ID) REFERENCES AGENTS(AGENT_ID),
        METRICS(WORKFLOW_ID) REFERENCES WORKFLOWS(WORKFLOW_ID)
    )
    FACTS (
        AGENTS.TOTAL_EXECUTIONS AS AGENTS.TOTAL_EXECUTIONS WITH SYNONYMS=('total agent runs') COMMENT='Total agent executions',
        AGENTS.ACCURACY_RATE AS AGENTS.ACCURACY_RATE WITH SYNONYMS=('agent accuracy') COMMENT='Agent accuracy rate',
        WORKFLOWS.TOTAL_RUNS AS WORKFLOWS.TOTAL_RUNS WITH SYNONYMS=('workflow runs') COMMENT='Total workflow executions',
        WORKFLOWS.COST_REDUCTION_PERCENT AS WORKFLOWS.COST_REDUCTION_PERCENT WITH SYNONYMS=('cost savings pct') COMMENT='Cost reduction percentage',
        METRICS.EXECUTIONS AS METRICS.EXECUTIONS WITH SYNONYMS=('runs','calls') COMMENT='Daily execution count',
        METRICS.SUCCESSFUL_EXECUTIONS AS METRICS.SUCCESSFUL_EXECUTIONS WITH SYNONYMS=('successes') COMMENT='Successful execution count',
        METRICS.AVG_LATENCY_MS AS METRICS.AVG_LATENCY_MS WITH SYNONYMS=('latency','response time') COMMENT='Average latency in milliseconds',
        METRICS.DOCUMENTS_PROCESSED AS METRICS.DOCUMENTS_PROCESSED WITH SYNONYMS=('docs processed') COMMENT='Documents processed count',
        METRICS.HUMAN_OVERRIDES AS METRICS.HUMAN_OVERRIDES WITH SYNONYMS=('overrides') COMMENT='Human override count',
        METRICS.ACCURACY_SCORE AS METRICS.ACCURACY_SCORE WITH SYNONYMS=('accuracy') COMMENT='Accuracy score 0 to 1',
        METRICS.COST_SAVINGS_USD AS METRICS.COST_SAVINGS_USD WITH SYNONYMS=('savings','cost reduction') COMMENT='Cost savings in USD',
        ENGAGEMENTS.MONTHLY_EXECUTIONS AS ENGAGEMENTS.MONTHLY_EXECUTIONS WITH SYNONYMS=('monthly runs') COMMENT='Monthly execution volume',
        ENGAGEMENTS.EFFICIENCY_GAIN_PERCENT AS ENGAGEMENTS.EFFICIENCY_GAIN_PERCENT WITH SYNONYMS=('efficiency','gain') COMMENT='Efficiency gain percentage',
        ENGAGEMENTS.CLIENT_SATISFACTION_SCORE AS ENGAGEMENTS.CLIENT_SATISFACTION_SCORE WITH SYNONYMS=('satisfaction','NPS') COMMENT='Client satisfaction 0-5',
        ENGAGEMENTS.AUM_MANAGED_BILLIONS AS ENGAGEMENTS.AUM_MANAGED_BILLIONS WITH SYNONYMS=('AUM','assets') COMMENT='AUM in billions USD'
    )
    DIMENSIONS (
        AGENTS.AGENT_NAME AS AGENTS.AGENT_NAME WITH SYNONYMS=('agent','bot name') COMMENT='Agent display name',
        AGENTS.AGENT_CATEGORY AS AGENTS.AGENT_CATEGORY WITH SYNONYMS=('category','type') COMMENT='Agent category',
        AGENTS.INDUSTRY_VERTICAL AS AGENTS.INDUSTRY_VERTICAL WITH SYNONYMS=('industry','vertical') COMMENT='Target industry',
        AGENTS.STATUS AS AGENTS.STATUS WITH SYNONYMS=('agent status') COMMENT='Agent operational status',
        WORKFLOWS.WORKFLOW_NAME AS WORKFLOWS.WORKFLOW_NAME WITH SYNONYMS=('workflow','process name') COMMENT='Workflow name',
        WORKFLOWS.INDUSTRY AS WORKFLOWS.INDUSTRY WITH SYNONYMS=('workflow industry') COMMENT='Workflow industry',
        WORKFLOWS.DEPARTMENT AS WORKFLOWS.DEPARTMENT WITH SYNONYMS=('dept','team') COMMENT='Department served',
        WORKFLOWS.COMPLEXITY_LEVEL AS WORKFLOWS.COMPLEXITY_LEVEL WITH SYNONYMS=('complexity') COMMENT='MEDIUM, HIGH, or CRITICAL',
        METRICS.METRIC_DATE AS METRICS.METRIC_DATE WITH SYNONYMS=('date','day') COMMENT='Measurement date',
        ENGAGEMENTS.CLIENT_SECTOR AS ENGAGEMENTS.CLIENT_SECTOR WITH SYNONYMS=('sector','client type') COMMENT='Client industry sector',
        ENGAGEMENTS.REGION AS ENGAGEMENTS.REGION WITH SYNONYMS=('geography','location') COMMENT='Client geographic region',
        ENGAGEMENTS.ENGAGEMENT_TYPE AS ENGAGEMENTS.ENGAGEMENT_TYPE WITH SYNONYMS=('tier','size') COMMENT='Engagement type'
    )
    METRICS (
        SUM_EXECUTIONS AS SUM(METRICS.EXECUTIONS) WITH SYNONYMS=('total runs') COMMENT='Total executions across all dates',
        SUM_COST_SAVINGS AS SUM(METRICS.COST_SAVINGS_USD) WITH SYNONYMS=('total savings') COMMENT='Total cost savings USD',
        AVG_ACCURACY AS AVG(METRICS.ACCURACY_SCORE) WITH SYNONYMS=('mean accuracy') COMMENT='Average accuracy score',
        SUM_DOCS AS SUM(METRICS.DOCUMENTS_PROCESSED) WITH SYNONYMS=('documents total') COMMENT='Total documents processed',
        AVG_SATISFACTION AS AVG(ENGAGEMENTS.CLIENT_SATISFACTION_SCORE) WITH SYNONYMS=('avg NPS') COMMENT='Average client satisfaction',
        SUM_AUM AS SUM(ENGAGEMENTS.AUM_MANAGED_BILLIONS) WITH SYNONYMS=('total assets') COMMENT='Total AUM managed in billions'
    )
    COMMENT='Agent Fleet agentic AI platform analytics - agents, workflows, performance metrics, and client engagements';

-- ============================================================================
-- SECTION 6: CORTEX SEARCH SERVICE
-- ============================================================================

CREATE OR REPLACE CORTEX SEARCH SERVICE AGENT_FLEET_DB.DATA_SCHEMA.AGENT_FLEET_SEARCH
    ON CONTENT
    ATTRIBUTES CATEGORY, SUBCATEGORY, INDUSTRY
    WAREHOUSE = SMALL_WH
    TARGET_LAG = '1 hour'
    AS (
        SELECT
            DOC_ID,
            TITLE,
            CONTENT,
            CATEGORY,
            SUBCATEGORY,
            INDUSTRY,
            SOURCE,
            LAST_UPDATED
        FROM AGENT_FLEET_DB.DATA_SCHEMA.DOMAIN_KNOWLEDGE_BASE
    );

-- ============================================================================
-- SECTION 7: FUNCTIONS (LOGIC_SCHEMA)
-- ============================================================================

USE SCHEMA AGENT_FLEET_DB.LOGIC_SCHEMA;

CREATE OR REPLACE FUNCTION LOOKUP_GLOSSARY(SEARCH_TERM VARCHAR)
RETURNS VARCHAR
LANGUAGE SQL
AS
$$
  SELECT COALESCE(
    (SELECT TERM || ': ' || DEFINITION || ' [Category: ' || CATEGORY || ', Industry: ' || INDUSTRY_CONTEXT || ']'
     FROM AGENT_FLEET_DB.DATA_SCHEMA.BUSINESS_GLOSSARY
     WHERE UPPER(TERM) LIKE '%' || UPPER(SEARCH_TERM) || '%'
     LIMIT 1),
    'Term not found in glossary. Try: Agentic AI, Agent Fleet, HITL, Alpha Generation, CIM, Due Diligence, Portfolio Monitoring, ESG, RFP Automation, Workflow Orchestration, LBO Model, IC Memo, Municipal Tear Sheet, Adverse Media Monitoring'
  )
$$;

CREATE OR REPLACE FUNCTION CALCULATE_WORKFLOW_ROI(MANUAL_HOURS FLOAT, AI_HOURS FLOAT, HOURLY_RATE FLOAT)
RETURNS OBJECT
LANGUAGE SQL
AS
$$
  OBJECT_CONSTRUCT(
    'time_saved_hours', MANUAL_HOURS - AI_HOURS,
    'time_saved_percent', ROUND(((MANUAL_HOURS - AI_HOURS) / MANUAL_HOURS) * 100, 1),
    'cost_saved_per_run', ROUND((MANUAL_HOURS - AI_HOURS) * HOURLY_RATE, 2),
    'annual_savings_100_runs', ROUND((MANUAL_HOURS - AI_HOURS) * HOURLY_RATE * 100, 2)
  )
$$;

CREATE OR REPLACE FUNCTION GET_AGENT_INFO(AGENT_NAME_INPUT VARCHAR)
RETURNS VARCHAR
LANGUAGE SQL
AS
$$
  SELECT COALESCE(
    (SELECT AGENT_NAME || ' (' || AGENT_CATEGORY || ') - ' || DESCRIPTION || ' | Accuracy: ' || ACCURACY_RATE * 100 || '% | Avg Response: ' || AVG_RESPONSE_TIME_SECONDS || 's'
     FROM AGENT_FLEET_DB.DATA_SCHEMA.AI_AGENTS
     WHERE UPPER(AGENT_NAME) LIKE '%' || UPPER(AGENT_NAME_INPUT) || '%'
     LIMIT 1),
    'Agent not found. Available agents: Earnings RiskLens, DDQ/RFP Processor, Company Research Agent, Credit Memo Generator, ESG Screening Agent, Portfolio Monitor, Transaction Comps Agent, Regulatory Filing Analyst, LP Report Generator, Municipal Analysis Agent, Deal Origination Scanner, Credit Agreement Reviewer, Investment Commentary Writer, Adverse Media Monitor, Valuation Support Agent'
  )
$$;

-- ============================================================================
-- SECTION 8: APPLICATION PACKAGE (TYPE=DATA)
-- ============================================================================

USE SCHEMA AGENT_FLEET_DB.DATA_SCHEMA;

CREATE APPLICATION PACKAGE IF NOT EXISTS AGENT_FLEET_PKG TYPE = DATA
    COMMENT = 'Agent Fleet by Acuity Analytics - Domain-led agentic AI for financial services';

-- Grant usage on database and schemas to the package
GRANT USAGE ON DATABASE AGENT_FLEET_DB TO APPLICATION PACKAGE AGENT_FLEET_PKG;
GRANT USAGE ON SCHEMA AGENT_FLEET_DB.DATA_SCHEMA TO APPLICATION PACKAGE AGENT_FLEET_PKG;
GRANT USAGE ON SCHEMA AGENT_FLEET_DB.LOGIC_SCHEMA TO APPLICATION PACKAGE AGENT_FLEET_PKG;

-- Grant SELECT on all views to the package
GRANT SELECT ON VIEW AGENT_FLEET_DB.DATA_SCHEMA.V_AI_AGENTS TO APPLICATION PACKAGE AGENT_FLEET_PKG;
GRANT SELECT ON VIEW AGENT_FLEET_DB.DATA_SCHEMA.V_WORKFLOWS TO APPLICATION PACKAGE AGENT_FLEET_PKG;
GRANT SELECT ON VIEW AGENT_FLEET_DB.DATA_SCHEMA.V_PERFORMANCE_METRICS TO APPLICATION PACKAGE AGENT_FLEET_PKG;
GRANT SELECT ON VIEW AGENT_FLEET_DB.DATA_SCHEMA.V_CLIENT_ENGAGEMENTS TO APPLICATION PACKAGE AGENT_FLEET_PKG;
GRANT SELECT ON VIEW AGENT_FLEET_DB.DATA_SCHEMA.V_BUSINESS_GLOSSARY TO APPLICATION PACKAGE AGENT_FLEET_PKG;
GRANT SELECT ON VIEW AGENT_FLEET_DB.DATA_SCHEMA.V_DOMAIN_KNOWLEDGE TO APPLICATION PACKAGE AGENT_FLEET_PKG;
GRANT SELECT ON VIEW AGENT_FLEET_DB.DATA_SCHEMA.V_BUSINESS_NEEDS TO APPLICATION PACKAGE AGENT_FLEET_PKG;

-- Grant usage on semantic view
GRANT USAGE ON SEMANTIC VIEW AGENT_FLEET_DB.DATA_SCHEMA.AGENT_FLEET_SEMANTIC_VIEW TO APPLICATION PACKAGE AGENT_FLEET_PKG;

-- Grant usage on Cortex Search service
GRANT USAGE ON CORTEX SEARCH SERVICE AGENT_FLEET_DB.DATA_SCHEMA.AGENT_FLEET_SEARCH TO APPLICATION PACKAGE AGENT_FLEET_PKG;

-- Grant usage on functions
GRANT USAGE ON FUNCTION AGENT_FLEET_DB.LOGIC_SCHEMA.LOOKUP_GLOSSARY(VARCHAR) TO APPLICATION PACKAGE AGENT_FLEET_PKG;
GRANT USAGE ON FUNCTION AGENT_FLEET_DB.LOGIC_SCHEMA.CALCULATE_WORKFLOW_ROI(FLOAT, FLOAT, FLOAT) TO APPLICATION PACKAGE AGENT_FLEET_PKG;
GRANT USAGE ON FUNCTION AGENT_FLEET_DB.LOGIC_SCHEMA.GET_AGENT_INFO(VARCHAR) TO APPLICATION PACKAGE AGENT_FLEET_PKG;

-- ============================================================================
-- SECTION 9: UPLOAD MANIFEST AND NOTEBOOKS
-- ============================================================================
-- Run these PUT commands from SnowSQL or the Snowflake CLI:
--
-- PUT file:///path/to/manifest.yml @AGENT_FLEET_PKG.PUBLIC.METADATA AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
-- PUT file:///path/to/AGENT_FLEET_QUICKSTART.ipynb @AGENT_FLEET_PKG.PUBLIC.NOTEBOOKS AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
-- PUT file:///path/to/acuity_listing_logo.png @AGENT_FLEET_PKG.PUBLIC.METADATA AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
--
-- Example with absolute paths:
-- PUT file:///Users/cmoynihan/Documents/code/acuity/agent_fleet/manifest.yml @AGENT_FLEET_PKG.PUBLIC.METADATA AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
-- PUT file:///Users/cmoynihan/Documents/code/acuity/agent_fleet/AGENT_FLEET_QUICKSTART.ipynb @AGENT_FLEET_PKG.PUBLIC.NOTEBOOKS AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
-- PUT file:///Users/cmoynihan/Documents/code/acuity/agent_fleet/acuity_listing_logo.png @AGENT_FLEET_PKG.PUBLIC.METADATA AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- ============================================================================
-- SECTION 10: RELEASE LIVE VERSION
-- ============================================================================

ALTER APPLICATION PACKAGE AGENT_FLEET_PKG
    ADD LIVE VERSION
    USING '@AGENT_FLEET_PKG.PUBLIC.METADATA';

-- Set the release directive to LIVE
ALTER APPLICATION PACKAGE AGENT_FLEET_PKG
    SET DEFAULT RELEASE DIRECTIVE
    VERSION = LIVE;

-- ============================================================================
-- SECTION 11: CREATE LISTING
-- ============================================================================

CREATE LISTING IF NOT EXISTS AGENT_FLEET_LISTING
    FOR APPLICATION PACKAGE AGENT_FLEET_PKG;

ALTER LISTING AGENT_FLEET_LISTING SET
    TITLE = 'Agent Fleet by Acuity Analytics'
    SUBTITLE = 'Domain-led Agentic AI for Financial Services'
    DESCRIPTION = 'Agent Fleet is Acuity Analytics domain-led agentic AI platform designed for financial institutions. It embeds AI into day-to-day workflows, improves speed and consistency, combines AI execution with human expertise and oversight, integrates across systems and data, and scales AI from isolated pilots into broader operational adoption.

The platform supports 100+ common financial workflows across asset management, private markets, and banking with 15 specialised AI agents.

Includes:
- Secure views for agents, workflows, performance metrics, client engagements, business glossary, domain knowledge, and business needs
- Semantic view for natural language analytics via Cortex Analyst
- Cortex Search service for domain knowledge retrieval
- SQL functions for glossary lookup, workflow ROI calculation, and agent information
- Quickstart notebook for interactive exploration

Visit https://www.acuityanalytics.com/agent-fleet/ to learn more.'
    TERMS_OF_SERVICE_LINK = 'https://www.acuityanalytics.com/terms'
    DOCUMENTATION_LINK = 'https://www.acuityanalytics.com/agent-fleet/'
    LISTING_DISPLAY_CONTENT = (
        CATEGORIES = ('Financial Services', 'AI/ML')
    );

-- Add target accounts (adjust as needed)
-- ALTER LISTING AGENT_FLEET_LISTING ADD ACCOUNTS SFSEEUROPE.COLM_USWEST;

-- Publish the listing
ALTER LISTING AGENT_FLEET_LISTING PUBLISH;

-- ============================================================================
-- VERIFICATION QUERIES
-- ============================================================================

-- Verify tables
SELECT 'TABLES' AS SECTION, TABLE_NAME, ROW_COUNT
FROM AGENT_FLEET_DB.INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'DATA_SCHEMA' AND TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

-- Verify views
SELECT 'VIEWS' AS SECTION, TABLE_NAME
FROM AGENT_FLEET_DB.INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'DATA_SCHEMA' AND TABLE_TYPE = 'VIEW'
ORDER BY TABLE_NAME;

-- Test functions
SELECT AGENT_FLEET_DB.LOGIC_SCHEMA.LOOKUP_GLOSSARY('Agentic AI') AS GLOSSARY_TEST;
SELECT AGENT_FLEET_DB.LOGIC_SCHEMA.CALCULATE_WORKFLOW_ROI(40, 4, 150) AS ROI_TEST;
SELECT AGENT_FLEET_DB.LOGIC_SCHEMA.GET_AGENT_INFO('Earnings') AS AGENT_TEST;
