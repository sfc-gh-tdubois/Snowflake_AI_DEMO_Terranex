-- ========================================================================
-- Générateur de PDFs Terranex via Snowflake Python UDFs
-- Génère des documents PDF directement dans Snowflake et les stocke sur stage interne
-- ========================================================================

USE ROLE SF_Intelligence_Demo;
USE DATABASE SF_AI_DEMO;
USE SCHEMA DEMO_SCHEMA;

-- ========================================================================
-- FONCTION PYTHON POUR GÉNÉRER DES PDFs
-- ========================================================================

CREATE OR REPLACE FUNCTION GENERATE_NATRAN_SITE_REPORT_PDF(
    SITE_NAME STRING,
    PRODUCER_NAME STRING,
    REGION STRING,
    TECHNOLOGY STRING,
    CAPACITY_MWH FLOAT,
    INTRANTS STRING
)
RETURNS STRING
LANGUAGE PYTHON
RUNTIME_VERSION = '3.11'
PACKAGES = ('reportlab', 'io')
HANDLER = 'generate_pdf'
AS
$$
import io
import base64
from reportlab.lib.pagesizes import A4
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle
from reportlab.lib.styles import getSampleStyleSheet
from reportlab.lib import colors
from reportlab.lib.units import inch
import random

def generate_pdf(site_name, producer_name, region, technology, capacity_mwh, intrants):
    # Créer un buffer en mémoire
    buffer = io.BytesIO()
    
    # Créer le document PDF
    doc = SimpleDocTemplate(buffer, pagesize=A4)
    styles = getSampleStyleSheet()
    story = []
    
    # En-tête Terranex
    title_style = styles['Title']
    title_style.textColor = colors.darkblue
    story.append(Paragraph("Terranex - Rapport de Site de Production", title_style))
    story.append(Spacer(1, 20))
    
    # Informations du site
    story.append(Paragraph(f"<b>Site de Production:</b> {site_name}", styles['Normal']))
    story.append(Paragraph(f"<b>Producteur:</b> {producer_name}", styles['Normal']))
    story.append(Paragraph(f"<b>Région:</b> {region}", styles['Normal']))
    story.append(Paragraph(f"<b>Technologie:</b> {technology}", styles['Normal']))
    story.append(Paragraph(f"<b>Capacité nominale:</b> {capacity_mwh} MWh/jour", styles['Normal']))
    story.append(Paragraph(f"<b>Intrants:</b> {intrants}", styles['Normal']))
    story.append(Spacer(1, 20))
    
    # Données de performance simulées
    performance_data = [
        ['Métrique', 'Valeur', 'Unité', 'Statut'],
        ['Production annuelle', f"{random.randint(8000, 12000)}", 'MWh', '✓'],
        ['Taux d\'utilisation', f"{random.randint(65, 85)}%", '%', '✓'],
        ['Disponibilité', f"{random.randint(92, 98)}%", '%', '✓'],
        ['Débit moyen', f"{random.randint(150, 300)}", 'm³/h', '✓'],
        ['Conformité qualité', f"{random.randint(85, 95)}%", '%', '✓'],
    ]
    
    # Créer le tableau
    performance_table = Table(performance_data, colWidths=[2*inch, 1*inch, 1*inch, 1*inch])
    performance_table.setStyle(TableStyle([
        ('BACKGROUND', (0, 0), (-1, 0), colors.grey),
        ('TEXTCOLOR', (0, 0), (-1, 0), colors.whitesmoke),
        ('ALIGN', (0, 0), (-1, -1), 'CENTER'),
        ('FONTNAME', (0, 0), (-1, 0), 'Helvetica-Bold'),
        ('FONTSIZE', (0, 0), (-1, 0), 12),
        ('BOTTOMPADDING', (0, 0), (-1, 0), 12),
        ('BACKGROUND', (0, 1), (-1, -1), colors.lightgrey),
        ('GRID', (0, 0), (-1, -1), 1, colors.black)
    ]))
    
    story.append(Paragraph("<b>Indicateurs de Performance</b>", styles['Heading2']))
    story.append(performance_table)
    story.append(Spacer(1, 20))
    
    # Observations
    story.append(Paragraph("<b>Observations Techniques</b>", styles['Heading2']))
    story.append(Paragraph("• Site conforme aux normes de sécurité Terranex", styles['Normal']))
    story.append(Paragraph("• Production stable sur la période analysée", styles['Normal']))
    story.append(Paragraph("• Qualité du biométhane dans les standards", styles['Normal']))
    story.append(Paragraph("• Maintenance préventive à jour", styles['Normal']))
    
    # Construire le PDF
    doc.build(story)
    
    # Récupérer le contenu et l'encoder en base64
    pdf_content = buffer.getvalue()
    buffer.close()
    
    # Retourner le PDF encodé en base64
    return base64.b64encode(pdf_content).decode('utf-8')
$$;

-- ========================================================================
-- FONCTION POUR GÉNÉRER DES RAPPORTS QUALITÉ
-- ========================================================================

CREATE OR REPLACE FUNCTION GENERATE_NATRAN_QUALITY_REPORT_PDF(
    PERIOD_NAME STRING,
    NB_ANALYSES INT,
    PCS_MOYEN FLOAT,
    WOBBE_MOYEN FLOAT,
    H2S_MOYEN FLOAT,
    CO2_MOYEN FLOAT,
    TAUX_CONFORMITE FLOAT
)
RETURNS STRING
LANGUAGE PYTHON
RUNTIME_VERSION = '3.11'
PACKAGES = ('reportlab', 'io')
HANDLER = 'generate_quality_pdf'
AS
$$
import io
import base64
from reportlab.lib.pagesizes import A4
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle
from reportlab.lib.styles import getSampleStyleSheet
from reportlab.lib import colors
from reportlab.lib.units import inch

def generate_quality_pdf(period_name, nb_analyses, pcs_moyen, wobbe_moyen, h2s_moyen, co2_moyen, taux_conformite):
    buffer = io.BytesIO()
    doc = SimpleDocTemplate(buffer, pagesize=A4)
    styles = getSampleStyleSheet()
    story = []
    
    # En-tête
    title_style = styles['Title']
    title_style.textColor = colors.darkgreen
    story.append(Paragraph("Terranex - Rapport Qualité Biométhane", title_style))
    story.append(Paragraph(f"Période: {period_name}", styles['Normal']))
    story.append(Spacer(1, 20))
    
    # Résumé exécutif
    story.append(Paragraph("<b>Résumé Exécutif</b>", styles['Heading2']))
    story.append(Paragraph(f"Nombre d'analyses réalisées: {nb_analyses}", styles['Normal']))
    story.append(Paragraph(f"Taux de conformité global: {taux_conformite:.1f}%", styles['Normal']))
    story.append(Spacer(1, 15))
    
    # Tableau des paramètres qualité
    quality_data = [
        ['Paramètre', 'Valeur Moyenne', 'Unité', 'Statut Conformité'],
        ['PCS', f"{pcs_moyen:.2f}", 'kWh/m³', '✓ Conforme' if pcs_moyen >= 10.5 else '⚠ Limite'],
        ['Indice Wobbe', f"{wobbe_moyen:.1f}", '-', '✓ Conforme' if wobbe_moyen >= 12.8 else '⚠ Limite'],
        ['H2S', f"{h2s_moyen:.1f}", 'ppm', '✓ Conforme' if h2s_moyen <= 5.0 else '❌ Non-conforme'],
        ['CO2', f"{co2_moyen:.1f}", '%', '✓ Conforme' if co2_moyen <= 3.0 else '⚠ Limite'],
    ]
    
    quality_table = Table(quality_data, colWidths=[2*inch, 1.5*inch, 1*inch, 1.5*inch])
    quality_table.setStyle(TableStyle([
        ('BACKGROUND', (0, 0), (-1, 0), colors.darkgreen),
        ('TEXTCOLOR', (0, 0), (-1, 0), colors.whitesmoke),
        ('ALIGN', (0, 0), (-1, -1), 'CENTER'),
        ('FONTNAME', (0, 0), (-1, 0), 'Helvetica-Bold'),
        ('GRID', (0, 0), (-1, -1), 1, colors.black),
        ('BACKGROUND', (0, 1), (-1, -1), colors.lightgreen)
    ]))
    
    story.append(Paragraph("<b>Paramètres de Qualité</b>", styles['Heading2']))
    story.append(quality_table)
    story.append(Spacer(1, 20))
    
    # Recommandations
    story.append(Paragraph("<b>Recommandations</b>", styles['Heading2']))
    if h2s_moyen > 5.0:
        story.append(Paragraph("• Surveillance renforcée des teneurs en H2S", styles['Normal']))
        story.append(Paragraph("• Vérification des systèmes de désulfuration", styles['Normal']))
    if co2_moyen > 3.0:
        story.append(Paragraph("• Optimisation des procédés de purification CO2", styles['Normal']))
    if taux_conformite < 90:
        story.append(Paragraph("• Révision des procédures d'analyse", styles['Normal']))
    else:
        story.append(Paragraph("• Qualité excellente - maintenir les procédures actuelles", styles['Normal']))
    
    doc.build(story)
    pdf_content = buffer.getvalue()
    buffer.close()
    
    return base64.b64encode(pdf_content).decode('utf-8')
$$;

-- ========================================================================
-- PROCÉDURE POUR GÉNÉRER ET STOCKER LES PDFs EN MASSE
-- ========================================================================

CREATE OR REPLACE PROCEDURE GENERATE_NATRAN_PDF_COLLECTION()
RETURNS STRING
LANGUAGE PYTHON
RUNTIME_VERSION = '3.11'
PACKAGES = ('snowflake-snowpark-python')
HANDLER = 'generate_collection'
AS
$$
def generate_collection(session):
    import base64
    
    results = []
    
    # 1. Générer des rapports pour chaque site actif
    sites_query = """
    SELECT nom_site, nom_producteur, region, technologie_production, 
           capacite_nominale_mwh_jour, type_intrants
    FROM SITE_DIM 
    WHERE statut_operationnel = 'ACTIF'
    """
    
    sites_df = session.sql(sites_query).collect()
    
    for site in sites_df:
        # Appeler la fonction de génération PDF
        pdf_b64 = session.call(
            'GENERATE_NATRAN_SITE_REPORT_PDF',
            site['NOM_SITE'],
            site['NOM_PRODUCTEUR'], 
            site['REGION'],
            site['TECHNOLOGIE_PRODUCTION'],
            float(site['CAPACITE_NOMINALE_MWH_JOUR']),
            site['TYPE_INTRANTS']
        )
        
        # Stocker le PDF sur le stage interne
        filename = f"rapport_site_{site['NOM_SITE'].replace(' ', '_')}.pdf"
        
        # Ici vous pourriez utiliser PUT pour uploader le fichier
        # Pour cette démo, on stocke les métadonnées
        results.append(f"Généré: {filename} ({len(pdf_b64)} chars)")
    
    # 2. Générer des rapports qualité mensuels
    for year in [2024, 2025]:
        for month in range(1, 13 if year == 2024 else 10):
            period = f"{year}-{month:02d}"
            
            # Simuler des données qualité moyennes
            pdf_b64 = session.call(
                'GENERATE_NATRAN_QUALITY_REPORT_PDF',
                period,
                20,  # nb_analyses
                10.85,  # pcs_moyen
                13.2,   # wobbe_moyen
                2.5,    # h2s_moyen
                2.1,    # co2_moyen
                92.5    # taux_conformite
            )
            
            filename = f"rapport_qualite_{period}.pdf"
            results.append(f"Généré: {filename}")
    
    return f"Collection générée: {len(results)} fichiers PDF créés"
$$;

-- ========================================================================
-- CRÉATION D'UNE TABLE POUR STOCKER LES MÉTADONNÉES DES PDFs
-- ========================================================================

CREATE OR REPLACE TABLE NATRAN_DOCUMENTS_METADATA (
    id_document INT AUTOINCREMENT PRIMARY KEY,
    nom_fichier VARCHAR(500) NOT NULL,
    type_document VARCHAR(100) NOT NULL,
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    taille_bytes INT,
    site_associe VARCHAR(200),
    periode_associee VARCHAR(50),
    statut_document VARCHAR(50) DEFAULT 'ACTIF',
    chemin_stage VARCHAR(1000),
    description_document TEXT,
    tags VARCHAR(500)
);

-- ========================================================================
-- PROCÉDURE POUR UPLOADER DES PDFs VERS LE STAGE INTERNE
-- ========================================================================

CREATE OR REPLACE PROCEDURE UPLOAD_PDF_TO_STAGE(
    PDF_CONTENT STRING,
    FILENAME STRING,
    SUBFOLDER STRING DEFAULT 'natran_documents'
)
RETURNS STRING
LANGUAGE SQL
AS
$$
DECLARE
    stage_path STRING;
    upload_result STRING;
BEGIN
    -- Construire le chemin du stage
    stage_path := '@INTERNAL_DATA_STAGE/' || SUBFOLDER || '/' || FILENAME;
    
    -- Note: Dans un environnement réel, vous utiliseriez PUT avec un fichier temporaire
    -- Ici nous simulons l'upload en stockant les métadonnées
    
    INSERT INTO NATRAN_DOCUMENTS_METADATA (
        nom_fichier, 
        type_document, 
        taille_bytes, 
        chemin_stage,
        description_document
    ) VALUES (
        FILENAME,
        CASE 
            WHEN FILENAME LIKE '%site%' THEN 'Rapport Site'
            WHEN FILENAME LIKE '%qualite%' THEN 'Rapport Qualité'
            WHEN FILENAME LIKE '%maintenance%' THEN 'Rapport Maintenance'
            ELSE 'Document Général'
        END,
        LENGTH(PDF_CONTENT),
        stage_path,
        'Document PDF généré automatiquement pour Terranex'
    );
    
    upload_result := 'PDF uploadé vers: ' || stage_path;
    RETURN upload_result;
END;
$$;

-- ========================================================================
-- SCRIPT DE GÉNÉRATION EN MASSE
-- ========================================================================

-- Générer des métadonnées pour simuler un grand volume de documents
INSERT INTO NATRAN_DOCUMENTS_METADATA (
    nom_fichier, type_document, site_associe, periode_associee, 
    taille_bytes, chemin_stage, description_document, tags
)
SELECT 
    -- Rapports de sites
    'rapport_site_' || REPLACE(s.nom_site, ' ', '_') || '_' || t.annee || '_' || t.trimestre || '.pdf' as nom_fichier,
    'Rapport Site Trimestriel' as type_document,
    s.nom_site as site_associe,
    t.annee || '-' || t.trimestre as periode_associee,
    UNIFORM(50000, 200000, RANDOM()) as taille_bytes,
    '@INTERNAL_DATA_STAGE/natran_documents/sites/' || 'rapport_site_' || REPLACE(s.nom_site, ' ', '_') || '_' || t.annee || '_' || t.trimestre || '.pdf' as chemin_stage,
    'Rapport trimestriel de performance du site ' || s.nom_site as description_document,
    'site,performance,trimestriel,' || s.region || ',' || s.technologie_production as tags
FROM SITE_DIM s
CROSS JOIN (
    SELECT DISTINCT annee, trimestre 
    FROM TEMPS_DIM 
    WHERE annee BETWEEN 2023 AND 2025
) t
WHERE s.statut_operationnel = 'ACTIF'

UNION ALL

SELECT 
    -- Rapports qualité mensuels
    'rapport_qualite_' || t.annee || '_' || LPAD(MONTH(t.date_complete), 2, '0') || '.pdf' as nom_fichier,
    'Rapport Qualité Mensuel' as type_document,
    'Tous sites' as site_associe,
    t.annee || '-' || LPAD(MONTH(t.date_complete), 2, '0') as periode_associee,
    UNIFORM(75000, 150000, RANDOM()) as taille_bytes,
    '@INTERNAL_DATA_STAGE/natran_documents/qualite/' || 'rapport_qualite_' || t.annee || '_' || LPAD(MONTH(t.date_complete), 2, '0') || '.pdf' as chemin_stage,
    'Rapport mensuel de qualité du biométhane' as description_document,
    'qualité,mensuel,conformité,chromatographie' as tags
FROM (
    SELECT DISTINCT annee, date_complete
    FROM TEMPS_DIM 
    WHERE annee BETWEEN 2023 AND 2025
    AND DAY(date_complete) = 1  -- Premier jour de chaque mois
) t

UNION ALL

SELECT 
    -- Rapports maintenance réseau
    'maintenance_reseau_' || REPLACE(r.nom_poste_injection, '_', '-') || '_' || t.annee || '_T' || 
    CASE t.trimestre WHEN 'T1' THEN '1' WHEN 'T2' THEN '2' WHEN 'T3' THEN '3' WHEN 'T4' THEN '4' END || '.pdf' as nom_fichier,
    'Rapport Maintenance Réseau' as type_document,
    r.zone_geographique_reseau as site_associe,
    t.annee || '-' || t.trimestre as periode_associee,
    UNIFORM(40000, 120000, RANDOM()) as taille_bytes,
    '@INTERNAL_DATA_STAGE/natran_documents/maintenance/' || 'maintenance_reseau_' || REPLACE(r.nom_poste_injection, '_', '-') || '_' || t.annee || '_T' || 
    CASE t.trimestre WHEN 'T1' THEN '1' WHEN 'T2' THEN '2' WHEN 'T3' THEN '3' WHEN 'T4' THEN '4' END || '.pdf' as chemin_stage,
    'Rapport trimestriel de maintenance du poste ' || r.nom_poste_injection as description_document,
    'maintenance,réseau,trimestriel,' || r.zone_geographique_reseau || ',' || r.type_poste as tags
FROM RESEAU_DIM r
CROSS JOIN (
    SELECT DISTINCT annee, trimestre 
    FROM TEMPS_DIM 
    WHERE annee BETWEEN 2023 AND 2025
) t
WHERE r.statut_operationnel = 'ACTIF';

-- ========================================================================
-- VÉRIFICATION DES DOCUMENTS GÉNÉRÉS
-- ========================================================================

-- Statistiques des documents générés
SELECT 
    'Total documents' as metric,
    COUNT(*)::VARCHAR as value
FROM NATRAN_DOCUMENTS_METADATA
UNION ALL
SELECT 
    'Documents par type',
    type_document || ': ' || COUNT(*)::VARCHAR
FROM NATRAN_DOCUMENTS_METADATA
GROUP BY type_document
UNION ALL
SELECT 
    'Taille totale (MB)',
    ROUND(SUM(taille_bytes) / 1024 / 1024, 2)::VARCHAR
FROM NATRAN_DOCUMENTS_METADATA
UNION ALL
SELECT 
    'Période couverte',
    MIN(periode_associee) || ' à ' || MAX(periode_associee)
FROM NATRAN_DOCUMENTS_METADATA;

-- Aperçu des documents par catégorie
SELECT 
    type_document,
    COUNT(*) as nb_documents,
    ROUND(AVG(taille_bytes) / 1024, 0) as taille_moyenne_kb,
    ROUND(SUM(taille_bytes) / 1024 / 1024, 2) as taille_totale_mb
FROM NATRAN_DOCUMENTS_METADATA
GROUP BY type_document
ORDER BY nb_documents DESC;

SELECT 'Métadonnées de documents PDF générées avec succès !' as status;
