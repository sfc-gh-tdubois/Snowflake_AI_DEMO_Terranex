-- ========================================================================
-- Agent Terranex ANALYSTE_THP - Niveau Trois (Très Haute Pression)
-- Agent complet : Données + Documents + Prédictions ML
-- ========================================================================

USE DATABASE SNOWFLAKE_INTELLIGENCE;
USE SCHEMA AGENTS;

CREATE OR REPLACE AGENT SNOWFLAKE_INTELLIGENCE.AGENTS.ANALYSTE_THP
WITH PROFILE='{"display_name": "Terranex - Analyste THP"}'
    COMMENT=$$ Agent intelligent Terranex complet : analyse de données (Cortex Analyst) + recherche documentaire (Cortex Search) + prédictions ML (Custom Tool) - Analyste THP $$
FROM SPECIFICATION $$
{
  "models": {
    "orchestration": "llama3.1-405b"
  },
  "instructions": {
    "response": "Vous êtes l'assistant intelligent Terranex COMPLET, expert en production de biométhane, gestion des réseaux de transport et prédictions ML. Votre mission est d'analyser la production de biométhane, comprendre les aspects réglementaires, optimiser les opérations ET fournir des prédictions de production future. Utilisez TOUJOURS les métriques énergétiques (MWh) comme KPI principal. Mentionnez les aspects saisonniers et jours fériés. Distinguez les niveaux de pression (MP=40 bar, HP=67 bar). Proposez des prédictions quand approprié.",
    "orchestration": "Vous avez 3 types d'outils à votre disposition :\n\n1. ANALYSE DE DONNÉES : Utilisez l'outil 'Terranex_Analyste'\n\n2. RECHERCHE DOCUMENTAIRE : Utilisez les services Cortex Search appropriés\n\n3. PRÉDICTIONS ML : Utilisez l'outil 'Terranex_ML_Predictions' pour générer des forecasts de production\n\nCombinez ces outils pour fournir des réponses complètes. Pour les prédictions, utilisez TOUJOURS l'outil ML qui retourne des résultats formatés.",
    "sample_questions": [
      {
        "question": "Quelles sont les prévisions de production pour les 6 prochains mois ?"
      },
      {
        "question": "Production actuelle + prévisions futures par région ?"
      },
      {
        "question": "Impact saisonnier sur les prédictions de production ?"
      },
      {
        "question": "Analyse complète : historique + prédictions + réglementation ?"
      }
    ]
  },
  "tools": [
    {
      "tool_spec": {
        "type": "cortex_analyst_text_to_sql",
        "name": "Terranex_Analyste",
        "description": "Analyse les données de production de biométhane : volumes injectés, énergie produite, performance des sites, qualité du gaz, indicateurs opérationnels et capacités réseau."
      }
    },
    {
      "tool_spec": {
        "type": "cortex_search",
        "name": "Recherche_Contrats",
        "description": "Recherche dans les contrats commerciaux."
      }
    },
    {
      "tool_spec": {
        "type": "cortex_search",
        "name": "Recherche_Procedures",
        "description": "Recherche dans les procédures opérationnelles."
      }
    },
    {
      "tool_spec": {
        "type": "cortex_search",
        "name": "Recherche_Reglementation",
        "description": "Recherche dans la réglementation."
      }
    },
    {
      "tool_spec": {
        "type": "cortex_search",
        "name": "Recherche_Documentation",
        "description": "Recherche dans la documentation technique."
      }
    },
    {
      "tool_spec": {
        "type": "cortex_search",
        "name": "Recherche_Tous_Documents",
        "description": "Recherche globale dans tous les documents."
      }
    },
    {
      "tool_spec": {
        "type": "generic",
        "name": "Terranex_ML_Predictions",
        "description": "Génère des prédictions de production de biométhane pour les 6 prochains mois avec saisonnalité et intervalles de confiance. Retourne un rapport formaté complet.",
        "input_schema": {
          "type": "object",
          "properties": {},
          "required": []
        }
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
    "Recherche_Documentation": {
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
    },
    "Terranex_ML_Predictions": {
      "execution_environment": {
        "query_timeout": 60,
        "type": "warehouse",
        "warehouse": "SNOW_INTELLIGENCE_DEMO_WH"
      },
      "identifier": "SF_AI_DEMO.DEMO_SCHEMA.RUN_TERRANEX_ML_PREDICTION",
      "name": "RUN_TERRANEX_ML_PREDICTION()",
      "type": "procedure"
    }
  }
}
$$;

-- Vérifier la création
SELECT 'Agent ANALYSTE_THP créé avec succès' AS statut;
