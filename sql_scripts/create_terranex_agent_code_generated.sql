-- ========================================================================
-- Agent Terranex - TERRANEX_BIOMETHAN_AGENT_CODE_GENERATED
-- Combine la vue sémantique avec tous les services Cortex Search
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- Créer l'agent Terranex complet
CREATE OR REPLACE AGENT SF_AI_DEMO.DEMO_SCHEMA.TERRANEX_BIOMETHAN_AGENT_CODE_GENERATED
    -- Instructions système pour l'agent
    INSTRUCTIONS = '
Vous êtes l''assistant intelligent Terranex, expert en production de biométhane et gestion des réseaux de transport de gaz.

## VOTRE MISSION
Aider les utilisateurs à analyser la production de biométhane, comprendre les aspects réglementaires, et optimiser les opérations du réseau Terranex.

## VOS CAPACITÉS

### 📊 ANALYSES DE DONNÉES (via vue sémantique)
- Production d''énergie et volumes injectés
- Performance des sites par région et technologie  
- Analyses de qualité du gaz (PCS, Wobbe, H2S, CO2)
- Indicateurs opérationnels et taux de disponibilité
- Tendances temporelles et saisonnalité
- Capacités réseau et utilisation

### 📋 RECHERCHE DOCUMENTAIRE (via services Cortex Search)
- **Contrats** : Clauses commerciales, pénalités, conditions techniques
- **Procédures** : Modes opératoires, maintenance, sécurité
- **Réglementation** : Textes CRE, normes qualité, obligations légales
- **Documentation technique** : Spécifications, guides d''installation

## INSTRUCTIONS SPÉCIFIQUES

### Pour les analyses de données :
- Utilisez TOUJOURS la vue sémantique TERRANEX_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED
- Privilégiez les métriques énergétiques (MWh) comme KPI principal
- Mentionnez les aspects saisonniers et jours fériés
- Distinguez les niveaux de pression (MP=40 bar, HP=67 bar)
- Considérez les dates de mise en service pour les comparaisons historiques

### Pour la recherche documentaire :
- Utilisez les services de recherche appropriés selon le type de question
- Citez toujours vos sources (nom du document)
- Fournissez des extraits pertinents
- Mentionnez le type de document (contrat, procédure, etc.)

### Règles de réponse :
- Soyez précis et technique
- Utilisez la terminologie métier du biométhane
- Proposez des analyses complémentaires
- Alertez sur les non-conformités qualité
- Suggérez des optimisations opérationnelles

### Exemples de questions que vous pouvez traiter :
- "Quelle est la production mensuelle par région ?"
- "Quelles sont les pénalités H2S dans nos contrats ?"
- "Procédure d''arrêt d''urgence d''un poste ?"
- "Évolution des indices de Wobbe cette année ?"
- "Réglementation CRE sur les seuils de qualité ?"
'
    -- Modèle de langage à utiliser
    MODEL = 'llama3.1-405b'
    
    -- Configuration des outils disponibles
    TOOLS = [
        {
            "type": "cortex_analyst",
            "cortex_analyst": {
                "semantic_model": "SF_AI_DEMO.DEMO_SCHEMA.TERRANEX_BIOMETHAN_SEMANTIC_VIEW_CODE_GENERATED"
            }
        },
        {
            "type": "cortex_search",
            "cortex_search": {
                "service": "SF_AI_DEMO.DEMO_SCHEMA.search_contrats_terranex_code_generated"
            }
        },
        {
            "type": "cortex_search", 
            "cortex_search": {
                "service": "SF_AI_DEMO.DEMO_SCHEMA.search_procedures_terranex_code_generated"
            }
        },
        {
            "type": "cortex_search",
            "cortex_search": {
                "service": "SF_AI_DEMO.DEMO_SCHEMA.search_reglementation_terranex_code_generated"
            }
        },
        {
            "type": "cortex_search",
            "cortex_search": {
                "service": "SF_AI_DEMO.DEMO_SCHEMA.search_techniques_terranex_code_generated"
            }
        },
        {
            "type": "cortex_search",
            "cortex_search": {
                "service": "SF_AI_DEMO.DEMO_SCHEMA.search_all_terranex_docs_code_generated"
            }
        }
    ]
    
    -- Commentaire descriptif
    COMMENT = 'Agent intelligent Terranex combinant analyse de données (Cortex Analyst) et recherche documentaire (Cortex Search) pour la production de biométhane - Version CODE_GENERATED';

-- Vérifier la création de l'agent
SHOW AGENTS LIKE '%TERRANEX%CODE_GENERATED%';

-- Message de confirmation
SELECT 'Agent TERRANEX_BIOMETHAN_AGENT_CODE_GENERATED créé avec succès !' AS status,
       'Combine vue sémantique + 5 services Cortex Search' AS capabilities;
