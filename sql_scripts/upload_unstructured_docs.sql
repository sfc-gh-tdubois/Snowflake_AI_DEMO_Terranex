-- ========================================================================
-- CHARGEMENT DOCUMENTS NON STRUCTURÉS TERRANEX
-- Propriétaire: SF_Intelligence_Demo
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- ========================================================================
-- 1. CHARGEMENT DES DOCUMENTS FINANCE
-- ========================================================================

-- Fichiers PDF Finance
PUT file://unstructured_docs/finance/Expense_Policy_2025.pdf @TERRANEX_DOCUMENTS_STAGE/finance/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/finance/Q4_2024_Financial_Report.pdf @TERRANEX_DOCUMENTS_STAGE/finance/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/finance/Q4_2024_Financial_Results.pdf @TERRANEX_DOCUMENTS_STAGE/finance/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/finance/Vendor_Management_Policy.pdf @TERRANEX_DOCUMENTS_STAGE/finance/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- Fichiers DOCX Finance
PUT file://unstructured_docs/finance/Expense_Policy_2025.docx @TERRANEX_DOCUMENTS_STAGE/finance/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/finance/Q4_2024_Financial_Report.docx @TERRANEX_DOCUMENTS_STAGE/finance/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/finance/Vendor_Management_Policy.docx @TERRANEX_DOCUMENTS_STAGE/finance/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- Fichiers MD Finance
PUT file://unstructured_docs/finance/Expense_Policy_2025.md @TERRANEX_DOCUMENTS_STAGE/finance/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/finance/Q4_2024_Financial_Report.md @TERRANEX_DOCUMENTS_STAGE/finance/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/finance/Vendor_Management_Policy.md @TERRANEX_DOCUMENTS_STAGE/finance/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- ========================================================================
-- 2. CHARGEMENT DES CONTRATS VENDOR
-- ========================================================================

-- Contrats PDF
PUT file://unstructured_docs/finance/vendor_contracts/Global_Logistics_Partners_Contract.pdf @TERRANEX_DOCUMENTS_STAGE/finance/contrats/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/finance/vendor_contracts/Marketing_Dynamics_Inc_Contract.pdf @TERRANEX_DOCUMENTS_STAGE/finance/contrats/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/finance/vendor_contracts/Office_Solutions_Pro_Contract.pdf @TERRANEX_DOCUMENTS_STAGE/finance/contrats/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/finance/vendor_contracts/Professional_Services_LLC_Contract.pdf @TERRANEX_DOCUMENTS_STAGE/finance/contrats/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/finance/vendor_contracts/TechCorp_Solutions_Contract.pdf @TERRANEX_DOCUMENTS_STAGE/finance/contrats/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- Contrats DOCX
PUT file://unstructured_docs/finance/vendor_contracts/Global_Logistics_Partners_Contract.docx @TERRANEX_DOCUMENTS_STAGE/finance/contrats/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/finance/vendor_contracts/Marketing_Dynamics_Inc_Contract.docx @TERRANEX_DOCUMENTS_STAGE/finance/contrats/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/finance/vendor_contracts/Office_Solutions_Pro_Contract.docx @TERRANEX_DOCUMENTS_STAGE/finance/contrats/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/finance/vendor_contracts/Professional_Services_LLC_Contract.docx @TERRANEX_DOCUMENTS_STAGE/finance/contrats/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/finance/vendor_contracts/TechCorp_Solutions_Contract.docx @TERRANEX_DOCUMENTS_STAGE/finance/contrats/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- ========================================================================
-- 3. CHARGEMENT DES DOCUMENTS HR
-- ========================================================================

-- Fichiers PDF HR
PUT file://unstructured_docs/hr/Employee_Handbook_2025.pdf @TERRANEX_DOCUMENTS_STAGE/hr/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/hr/HR_Department_Overview_2025.pdf @TERRANEX_DOCUMENTS_STAGE/hr/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/hr/Performance_Review_Guidelines.pdf @TERRANEX_DOCUMENTS_STAGE/hr/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- Fichiers DOCX HR
PUT file://unstructured_docs/hr/Employee_Handbook_2025.docx @TERRANEX_DOCUMENTS_STAGE/hr/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/hr/Performance_Review_Guidelines.docx @TERRANEX_DOCUMENTS_STAGE/hr/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- Fichiers MD HR
PUT file://unstructured_docs/hr/Employee_Handbook_2025.md @TERRANEX_DOCUMENTS_STAGE/hr/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/hr/Performance_Review_Guidelines.md @TERRANEX_DOCUMENTS_STAGE/hr/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- ========================================================================
-- 4. CHARGEMENT DES DOCUMENTS MARKETING
-- ========================================================================

-- Fichiers PDF Marketing
PUT file://unstructured_docs/marketing/2025_Marketing_Strategy.pdf @TERRANEX_DOCUMENTS_STAGE/marketing/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/marketing/Campaign_Performance_Report.pdf @TERRANEX_DOCUMENTS_STAGE/marketing/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/marketing/Marketing_Strategy_2025.pdf @TERRANEX_DOCUMENTS_STAGE/marketing/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- Fichiers DOCX Marketing
PUT file://unstructured_docs/marketing/2025_Marketing_Strategy.docx @TERRANEX_DOCUMENTS_STAGE/marketing/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/marketing/Campaign_Performance_Report.docx @TERRANEX_DOCUMENTS_STAGE/marketing/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- Fichiers MD Marketing
PUT file://unstructured_docs/marketing/2025_Marketing_Strategy.md @TERRANEX_DOCUMENTS_STAGE/marketing/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/marketing/Campaign_Performance_Report.md @TERRANEX_DOCUMENTS_STAGE/marketing/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- ========================================================================
-- 5. CHARGEMENT DES DOCUMENTS SALES
-- ========================================================================

-- Fichiers PDF Sales
PUT file://unstructured_docs/sales/Customer_Success_Stories.pdf @TERRANEX_DOCUMENTS_STAGE/sales/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/sales/Sales_Performance_Q4_2024.pdf @TERRANEX_DOCUMENTS_STAGE/sales/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/sales/Sales_Playbook_2025.pdf @TERRANEX_DOCUMENTS_STAGE/sales/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- Fichiers DOCX Sales
PUT file://unstructured_docs/sales/Customer_Success_Stories.docx @TERRANEX_DOCUMENTS_STAGE/sales/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/sales/Sales_Playbook_2025.docx @TERRANEX_DOCUMENTS_STAGE/sales/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- Fichiers MD Sales
PUT file://unstructured_docs/sales/Customer_Success_Stories.md @TERRANEX_DOCUMENTS_STAGE/sales/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;
PUT file://unstructured_docs/sales/Sales_Playbook_2025.md @TERRANEX_DOCUMENTS_STAGE/sales/ AUTO_COMPRESS=FALSE OVERWRITE=TRUE;

-- ========================================================================
-- 6. VÉRIFICATION DU CHARGEMENT
-- ========================================================================

-- Lister tous les fichiers chargés
LIST @TERRANEX_DOCUMENTS_STAGE;

-- Compter les fichiers par répertoire
SELECT 
    REGEXP_SUBSTR(relative_path, '^[^/]+') AS repertoire,
    COUNT(*) AS nb_fichiers
FROM DIRECTORY(@TERRANEX_DOCUMENTS_STAGE)
GROUP BY REGEXP_SUBSTR(relative_path, '^[^/]+')
ORDER BY repertoire;

SELECT 'Chargement des documents non structurés terminé !' AS status;


