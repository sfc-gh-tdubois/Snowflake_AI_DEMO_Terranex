-- ========================================================================
-- Delete COMPANY_CHATBOT_AGENT_RETAIL agent from Snowflake Intelligence
-- This script removes the existing agent using accountadmin role
-- ========================================================================

-- Switch to accountadmin role to have necessary privileges for agent operations
USE ROLE accountadmin;

-- Drop the Snowflake Intelligence agent
DROP AGENT IF EXISTS SNOWFLAKE_INTELLIGENCE.AGENTS.COMPANY_CHATBOT_AGENT_RETAIL;

-- Verify the agent has been deleted by showing remaining agents
SHOW AGENTS IN SCHEMA SNOWFLAKE_INTELLIGENCE.AGENTS;
