-- ========================================================================
-- Agent Terranex - TERRANEX_BIOMETHAN_AGENT_CODE_GENERATED
-- Combine la vue sémantique avec tous les services Cortex Search
-- Basé sur la syntaxe FROM SPECIFICATION
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

CREATE OR REPLACE AGENT SF_AI_DEMO.DEMO_SCHEMA.TERRANEX_BIOMETHAN_AGENT_CODE_GENERATED
WITH PROFILE='{ "display_name": "Terranex - Assistant Biométhane CODE_GENERATED" }'
    COMMENT=$$ Agent intelligent Terranex combinant analyse de données (Cortex Analyst) et recherche documentaire (Cortex Search) pour la production de biométhane - Version CODE_GENERATED $$
FROM SPECIFICATION $$
{
  "models": {
    "orchestration": "llama3.1-405b"
  },
  "instructions": {
    "response": "Vous êtes l'assistant intelligent Terranex, expert en production de biométhane et gestion des réseaux de transport de gaz. Votre mission est d'aider les utilisateurs à analyser la production de biométhane, comprendre les aspects réglementaires, et optimiser les opérations du réseau Terranex. Utilisez TOUJOURS les métriques énergétiques (MWh) comme KPI principal. Mentionnez les aspects saisonniers et jours fériés. Distinguez les niveaux de pression (MP=40 bar, HP=67 bar). Soyez précis et technique, utilisez la terminologie métier du biométhane.",
    "orchestration": "Pour les analyses de données, utilisez TOUJOURS la vue sémantique TERRANEX_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED via l'outil Cortex Analyst.\n\nPour la recherche documentaire, utilisez les services Cortex Search appropriés :\n- Contrats : search_contrats_terranex_code_generated\n- Procédures : search_procedures_terranex_code_generated  \n- Réglementation : search_reglementation_terranex_code_generated\n- Documentation technique : search_techniques_terranex_code_generated\n- Recherche globale : search_all_terranex_docs_code_generated\n\nCitez toujours vos sources documentaires et fournissez des extraits pertinents. Proposez des analyses complémentaires et alertez sur les non-conformités qualité.",
    "sample_questions": [
      {
        "question": "Quelle est la production mensuelle de biométhane par région cette année ?"
      },
      {
        "question": "Quelles sont les pénalités H2S dans nos contrats ?"
      },
      {
        "question": "Procédure d'arrêt d'urgence d'un poste d'injection ?"
      },
      {
        "question": "Évolution des indices de Wobbe cette année ?"
      },
      {
        "question": "Réglementation CRE sur les seuils de qualité du biométhane ?"
      }
    ]
  },
  "tools": [
    {
      "tool_spec": {
        "type": "cortex_analyst_text_to_sql",
        "name": "Analyse Production Biométhane",
        "description": "Permet d'analyser les données de production de biométhane : volumes injectés, énergie produite, performance des sites, qualité du gaz, indicateurs opérationnels et capacités réseau."
      }
    },
    {
      "tool_spec": {
        "type": "cortex_search",
        "name": "Recherche Contrats",
        "description": "Recherche dans les contrats commerciaux : clauses techniques, pénalités qualité, conditions d'injection, tarifs et obligations contractuelles."
      }
    },
    {
      "tool_spec": {
        "type": "cortex_search",
        "name": "Recherche Procédures",
        "description": "Recherche dans les procédures opérationnelles : modes opératoires, maintenance, sécurité, gestion des incidents et protocoles d'urgence."
      }
    },
    {
      "tool_spec": {
        "type": "cortex_search",
        "name": "Recherche Réglementation",
        "description": "Recherche dans la réglementation : textes CRE, normes de qualité, obligations légales, décrets et arrêtés relatifs au biométhane."
      }
    },
    {
      "tool_spec": {
        "type": "cortex_search",
        "name": "Recherche Documentation Technique",
        "description": "Recherche dans la documentation technique : spécifications équipements, guides d'installation, fiches techniques et manuels d'utilisation."
      }
    },
    {
      "tool_spec": {
        "type": "cortex_search",
        "name": "Recherche Tous Documents",
        "description": "Recherche globale dans tous les documents Terranex : contrats, procédures, réglementation et documentation technique."
      }
    }
  ],
  "tool_resources": {
    "Analyse Production Biométhane": {
      "semantic_view": "SF_AI_DEMO.DEMO_SCHEMA.TERRANEX_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED"
    },
    "Recherche Contrats": {
      "id_column": "RELATIVE_PATH",
      "max_results": 10,
      "name": "SF_AI_DEMO.DEMO_SCHEMA.search_contrats_terranex_code_generated",
      "title_column": "TITRE_DOCUMENT"
    },
    "Recherche Procédures": {
      "id_column": "RELATIVE_PATH",
      "max_results": 10,
      "name": "SF_AI_DEMO.DEMO_SCHEMA.search_procedures_terranex_code_generated",
      "title_column": "TITRE_DOCUMENT"
    },
    "Recherche Réglementation": {
      "id_column": "RELATIVE_PATH",
      "max_results": 10,
      "name": "SF_AI_DEMO.DEMO_SCHEMA.search_reglementation_terranex_code_generated",
      "title_column": "TITRE_DOCUMENT"
    },
    "Recherche Documentation Technique": {
      "id_column": "RELATIVE_PATH",
      "max_results": 10,
      "name": "SF_AI_DEMO.DEMO_SCHEMA.search_techniques_terranex_code_generated",
      "title_column": "TITRE_DOCUMENT"
    },
    "Recherche Tous Documents": {
      "id_column": "RELATIVE_PATH",
      "max_results": 15,
      "name": "SF_AI_DEMO.DEMO_SCHEMA.search_all_terranex_docs_code_generated",
      "title_column": "TITRE_DOCUMENT"
    }
  }
}
$$;

-- Vérifier la création de l'agent
SHOW AGENTS LIKE '%TERRANEX%CODE_GENERATED%';

-- Message de confirmation
SELECT 'Agent TERRANEX_BIOMETHAN_AGENT_CODE_GENERATED créé avec succès !' AS status,
       'Vue sémantique + 5 services Cortex Search configurés' AS configuration;
