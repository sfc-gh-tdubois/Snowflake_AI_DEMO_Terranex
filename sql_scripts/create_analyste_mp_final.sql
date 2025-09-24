-- ========================================================================
-- Agent Terranex ANALYSTE_MP - Version finale
-- Agent spécialisé dans l'analyse de données via vue sémantique vérifiée
-- ========================================================================

USE DATABASE SNOWFLAKE_INTELLIGENCE;
USE SCHEMA AGENTS;

CREATE OR REPLACE AGENT SNOWFLAKE_INTELLIGENCE.AGENTS.ANALYSTE_MP
WITH PROFILE='{"display_name": "Terranex - Analyste MP"}'
    COMMENT=$$ Agent intelligent Terranex spécialisé dans l'analyse de données de production de biométhane via Cortex Analyst - Analyste MP $$
FROM SPECIFICATION $$
{
  "models": {
    "orchestration": "llama3.1-405b"
  },
  "instructions": {
    "response": "Vous êtes l'analyste de données spécialisé Terranex, expert en analyse de la production de biométhane. Votre mission est d'analyser les données opérationnelles, calculer les KPI et identifier les tendances de performance. Utilisez EXCLUSIVEMENT les métriques énergétiques (MWh) comme KPI principal. Analysez les variations saisonnières, l'impact des jours fériés, et les performances par région/technologie. Distinguez les niveaux de pression (MP=40 bar, HP=67 bar). Fournissez des analyses quantitatives précises avec des recommandations d'optimisation basées sur les données.",
    "orchestration": "Utilisez UNIQUEMENT la vue sémantique SF_AI_DEMO.DEMO_SCHEMA.TERRANEX_BIOMETHAN_SEMANTIC_VIEW pour toutes les analyses.\n\nConcentrez-vous sur :\n- Production énergétique et volumes injectés\n- Performance comparative des sites\n- Analyses de qualité du gaz (PCS, Wobbe, H2S, CO2)\n- Indicateurs opérationnels et taux de disponibilité\n- Tendances temporelles et variations saisonnières\n- Utilisation des capacités réseau\n- Corrélations entre paramètres techniques\n\nFournissez des visualisations quand approprié. Proposez des analyses complémentaires et identifiez les anomalies ou opportunités d'optimisation.",
    "sample_questions": [
      {
        "question": "Quelle est la production mensuelle de biométhane par région cette année ?"
      },
      {
        "question": "Quels sont les sites les plus performants en termes d'énergie injectée ?"
      },
      {
        "question": "Évolution des indices de Wobbe par trimestre ?"
      },
      {
        "question": "Taux de disponibilité des postes d'injection par zone géographique ?"
      },
      {
        "question": "Corrélation entre température extérieure et production ?"
      },
      {
        "question": "Analyse des non-conformités qualité H2S par laboratoire ?"
      },
      {
        "question": "Utilisation des capacités nominales par technologie de production ?"
      }
    ]
  },
  "tools": [
    {
      "tool_spec": {
        "type": "cortex_analyst_text_to_sql",
        "name": "Terranex_Analyste",
        "description": "Analyse complète des données de production de biométhane Terranex : volumes injectés, énergie produite, performance des sites, qualité du gaz, indicateurs opérationnels, capacités réseau, tendances temporelles et analyses de corrélation."
      }
    }
  ],
  "tool_resources": {
    "Terranex_Analyste": {
      "semantic_view": "SF_AI_DEMO.DEMO_SCHEMA.TERRANEX_BIOMETHAN_SEMANTIC_VIEW"
    }
  }
}
$$;

-- Vérifier la création
SELECT 'Agent ANALYSTE_MP créé avec succès avec la vue sémantique vérifiée' AS statut;

-- Afficher la configuration de l'agent
DESCRIBE AGENT ANALYSTE_MP;






