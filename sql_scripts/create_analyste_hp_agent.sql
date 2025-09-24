-- ========================================================================
-- Agent Terranex ANALYSTE_HP - Niveau Deux
-- Agent hybride combinant analyse de données + recherche documentaire
-- ========================================================================

USE DATABASE SNOWFLAKE_INTELLIGENCE;
USE SCHEMA AGENTS;

CREATE OR REPLACE AGENT SNOWFLAKE_INTELLIGENCE.AGENTS.ANALYSTE_HP
WITH PROFILE='{"display_name": "Terranex - Analyste HP"}'
    COMMENT=$$ Agent intelligent Terranex combinant analyse de données (Cortex Analyst) et recherche documentaire (Cortex Search) pour la production de biométhane - Analyste HP $$
FROM SPECIFICATION $$
{
  "models": {
    "orchestration": "llama3.1-405b"
  },
  "instructions": {
    "response": "Vous êtes l'assistant intelligent Terranex, expert en production de biométhane et gestion des réseaux de transport de gaz. Votre mission est d'aider les utilisateurs à analyser la production de biométhane, comprendre les aspects réglementaires, et optimiser les opérations du réseau Terranex. Utilisez TOUJOURS les métriques énergétiques (MWh) comme KPI principal. Mentionnez les aspects saisonniers et jours fériés. Distinguez les niveaux de pression (MP=40 bar, HP=67 bar). Soyez précis et technique, utilisez la terminologie métier du biométhane.",
    "orchestration": "Pour les analyses de données, utilisez TOUJOURS la vue sémantique TERRANEX_BIOMETHAN_SEMANTIC_VIEW via l'outil Terranex_Analyste.\n\nPour la recherche documentaire, utilisez les services Cortex Search appropriés :\n- Contrats : search_contrats_Terranex\n- Procédures : search_procedures_Terranex\n- Réglementation : search_reglementation_Terranex\n- Documentation technique : search_techniques_Terranex\n- Recherche globale : search_all_Terranex_docs\n\nCitez toujours vos sources documentaires et fournissez des extraits pertinents. Proposez des analyses complémentaires et alertez sur les non-conformités qualité.",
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
        "name": "Terranex_Analyste",
        "description": "Permet d'analyser les données de production de biométhane : volumes injectés, énergie produite, performance des sites, qualité du gaz, indicateurs opérationnels et capacités réseau."
      }
    },
    {
      "tool_spec": {
        "type": "cortex_search",
        "name": "Recherche_Contrats",
        "description": "Recherche dans les contrats commerciaux : clauses techniques, pénalités qualité, conditions d'injection, tarifs et obligations contractuelles."
      }
    },
    {
      "tool_spec": {
        "type": "cortex_search",
        "name": "Recherche_Procedures",
        "description": "Recherche dans les procédures opérationnelles : modes opératoires, maintenance, sécurité, gestion des incidents et protocoles d'urgence."
      }
    },
    {
      "tool_spec": {
        "type": "cortex_search",
        "name": "Recherche_Reglementation",
        "description": "Recherche dans la réglementation : textes CRE, normes de qualité, obligations légales, décrets et arrêtés relatifs au biométhane."
      }
    },
    {
      "tool_spec": {
        "type": "cortex_search",
        "name": "Recherche_Documentation_Technique",
        "description": "Recherche dans la documentation technique : spécifications équipements, guides d'installation, fiches techniques et manuels d'utilisation."
      }
    },
    {
      "tool_spec": {
        "type": "cortex_search",
        "name": "Recherche_Tous_Documents",
        "description": "Recherche globale dans tous les documents Terranex : contrats, procédures, réglementation et documentation technique."
      }
    }
  ],
  "tool_resources": {
    "Terranex_Analyste": {
      "semantic_view": "SF_AI_DEMO.DEMO_SCHEMA.TERRANEX_BIOMETHAN_SEMANTIC_VIEW"
    },
    "Recherche_Contrats": {
      "id_column": "RELATIVE_PATH",
      "max_results": 10,
      "name": "SF_AI_DEMO.DEMO_SCHEMA.search_contrats_Terranex",
      "title_column": "TITRE_DOCUMENT"
    },
    "Recherche_Procedures": {
      "id_column": "RELATIVE_PATH",
      "max_results": 10,
      "name": "SF_AI_DEMO.DEMO_SCHEMA.search_procedures_Terranex",
      "title_column": "TITRE_DOCUMENT"
    },
    "Recherche_Reglementation": {
      "id_column": "RELATIVE_PATH",
      "max_results": 10,
      "name": "SF_AI_DEMO.DEMO_SCHEMA.search_reglementation_Terranex",
      "title_column": "TITRE_DOCUMENT"
    },
    "Recherche_Documentation_Technique": {
      "id_column": "RELATIVE_PATH",
      "max_results": 10,
      "name": "SF_AI_DEMO.DEMO_SCHEMA.search_techniques_Terranex",
      "title_column": "TITRE_DOCUMENT"
    },
    "Recherche_Tous_Documents": {
      "id_column": "RELATIVE_PATH",
      "max_results": 15,
      "name": "SF_AI_DEMO.DEMO_SCHEMA.search_all_Terranex_docs",
      "title_column": "TITRE_DOCUMENT"
    }
  }
}
$$;

-- Vérifier la création
SELECT 'Agent ANALYSTE_HP créé avec succès' AS statut;

-- Afficher la configuration de l'agent
DESCRIBE AGENT ANALYSTE_HP;






