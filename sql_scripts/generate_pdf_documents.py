#!/usr/bin/env python3
"""
Script pour générer un grand volume de fichiers PDF pour Terranex
et les uploader vers un stage interne Snowflake
"""

import os
import pandas as pd
import snowflake.connector
from reportlab.lib.pagesizes import letter, A4
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib.units import inch
from reportlab.lib import colors
from datetime import datetime, timedelta
import random
from pathlib import Path

# Configuration Snowflake (à adapter selon votre environnement)
SNOWFLAKE_CONFIG = {
    'account': 'YOUR_ACCOUNT',
    'user': 'YOUR_USER',
    'private_key_path': 'path/to/your/private_key.p8',
    'role': 'SF_Intelligence_Demo',
    'database': 'SF_AI_DEMO',
    'schema': 'DEMO_SCHEMA',
    'warehouse': 'Snow_Intelligence_demo_wh'
}

class NaTranPDFGenerator:
    def __init__(self, output_dir="./generated_pdfs"):
        self.output_dir = Path(output_dir)
        self.output_dir.mkdir(exist_ok=True)
        self.styles = getSampleStyleSheet()
        
        # Style personnalisé Terranex
        self.natran_title = ParagraphStyle(
            'NaTranTitle',
            parent=self.styles['Heading1'],
            fontSize=16,
            spaceAfter=30,
            textColor=colors.darkblue
        )
        
    def generate_site_report(self, site_data):
        """Génère un rapport PDF pour un site de production"""
        filename = f"rapport_site_{site_data['nom_site'].replace(' ', '_')}_{datetime.now().strftime('%Y%m%d')}.pdf"
        filepath = self.output_dir / filename
        
        doc = SimpleDocTemplate(str(filepath), pagesize=A4)
        story = []
        
        # En-tête
        story.append(Paragraph("Terranex - Rapport de Site de Production", self.natran_title))
        story.append(Spacer(1, 12))
        
        # Informations générales
        story.append(Paragraph(f"<b>Site:</b> {site_data['nom_site']}", self.styles['Normal']))
        story.append(Paragraph(f"<b>Producteur:</b> {site_data['nom_producteur']}", self.styles['Normal']))
        story.append(Paragraph(f"<b>Région:</b> {site_data['region']}", self.styles['Normal']))
        story.append(Paragraph(f"<b>Technologie:</b> {site_data['technologie_production']}", self.styles['Normal']))
        story.append(Paragraph(f"<b>Capacité nominale:</b> {site_data['capacite_nominale_mwh_jour']} MWh/jour", self.styles['Normal']))
        story.append(Spacer(1, 12))
        
        # Données de performance (simulées)
        performance_data = [
            ['Métrique', 'Valeur', 'Unité'],
            ['Production annuelle', f"{random.randint(8000, 12000)}", 'MWh'],
            ['Taux d\'utilisation', f"{random.randint(65, 85)}%", '%'],
            ['Disponibilité', f"{random.randint(92, 98)}%", '%'],
            ['Débit moyen', f"{random.randint(150, 300)}", 'm³/h'],
        ]
        
        performance_table = Table(performance_data)
        performance_table.setStyle(TableStyle([
            ('BACKGROUND', (0, 0), (-1, 0), colors.grey),
            ('TEXTCOLOR', (0, 0), (-1, 0), colors.whitesmoke),
            ('ALIGN', (0, 0), (-1, -1), 'CENTER'),
            ('FONTNAME', (0, 0), (-1, 0), 'Helvetica-Bold'),
            ('FONTSIZE', (0, 0), (-1, 0), 14),
            ('BOTTOMPADDING', (0, 0), (-1, 0), 12),
            ('BACKGROUND', (0, 1), (-1, -1), colors.beige),
            ('GRID', (0, 0), (-1, -1), 1, colors.black)
        ]))
        
        story.append(Paragraph("<b>Performance du Site</b>", self.styles['Heading2']))
        story.append(performance_table)
        story.append(Spacer(1, 12))
        
        # Commentaires techniques
        story.append(Paragraph("<b>Observations Techniques</b>", self.styles['Heading2']))
        story.append(Paragraph(f"Intrants utilisés: {site_data['type_intrants']}", self.styles['Normal']))
        story.append(Paragraph(f"Mise en service: {site_data['date_mise_en_service']}", self.styles['Normal']))
        story.append(Paragraph(f"Coordonnées GPS: {site_data['coordonnees_gps']}", self.styles['Normal']))
        
        doc.build(story)
        return filepath

    def generate_quality_report(self, date_str):
        """Génère un rapport qualité mensuel"""
        filename = f"rapport_qualite_mensuel_{date_str}.pdf"
        filepath = self.output_dir / filename
        
        doc = SimpleDocTemplate(str(filepath), pagesize=A4)
        story = []
        
        # En-tête
        story.append(Paragraph("Terranex - Rapport Qualité Mensuel", self.natran_title))
        story.append(Paragraph(f"Période: {date_str}", self.styles['Normal']))
        story.append(Spacer(1, 12))
        
        # Données qualité simulées
        quality_data = [
            ['Paramètre', 'Valeur Moyenne', 'Min', 'Max', 'Conformité'],
            ['PCS (kWh/m³)', f"{random.uniform(10.7, 10.9):.2f}", '10.65', '10.95', '✓'],
            ['Indice Wobbe', f"{random.uniform(12.8, 13.5):.1f}", '12.7', '13.5', '✓'],
            ['H2S (ppm)', f"{random.uniform(1.5, 3.0):.1f}", '1.5', '12.5', '⚠️'],
            ['CO2 (%)', f"{random.uniform(1.8, 2.5):.1f}", '1.4', '5.8', '✓'],
        ]
        
        quality_table = Table(quality_data)
        quality_table.setStyle(TableStyle([
            ('BACKGROUND', (0, 0), (-1, 0), colors.darkblue),
            ('TEXTCOLOR', (0, 0), (-1, 0), colors.whitesmoke),
            ('ALIGN', (0, 0), (-1, -1), 'CENTER'),
            ('FONTNAME', (0, 0), (-1, 0), 'Helvetica-Bold'),
            ('FONTSIZE', (0, 0), (-1, 0), 12),
            ('BOTTOMPADDING', (0, 0), (-1, 0), 12),
            ('BACKGROUND', (0, 1), (-1, -1), colors.lightblue),
            ('GRID', (0, 0), (-1, -1), 1, colors.black)
        ]))
        
        story.append(quality_table)
        story.append(Spacer(1, 12))
        
        # Analyses détaillées
        story.append(Paragraph("<b>Analyses Détaillées</b>", self.styles['Heading2']))
        story.append(Paragraph(f"Nombre d'analyses réalisées: {random.randint(15, 25)}", self.styles['Normal']))
        story.append(Paragraph(f"Taux de conformité: {random.randint(85, 95)}%", self.styles['Normal']))
        story.append(Paragraph(f"Laboratoires impliqués: {random.randint(3, 5)}", self.styles['Normal']))
        
        doc.build(story)
        return filepath

    def generate_network_maintenance_report(self, poste_data):
        """Génère un rapport de maintenance réseau"""
        filename = f"maintenance_reseau_{poste_data['nom_poste'].replace('_', '-')}_{datetime.now().strftime('%Y%m%d')}.pdf"
        filepath = self.output_dir / filename
        
        doc = SimpleDocTemplate(str(filepath), pagesize=A4)
        story = []
        
        # En-tête
        story.append(Paragraph("Terranex - Rapport de Maintenance Réseau", self.natran_title))
        story.append(Spacer(1, 12))
        
        # Informations poste
        story.append(Paragraph(f"<b>Poste:</b> {poste_data['nom_poste']}", self.styles['Normal']))
        story.append(Paragraph(f"<b>Zone:</b> {poste_data['zone_reseau']}", self.styles['Normal']))
        story.append(Paragraph(f"<b>Pression:</b> {poste_data['pression']} bars", self.styles['Normal']))
        story.append(Paragraph(f"<b>Équipe:</b> {poste_data['equipe']}", self.styles['Normal']))
        story.append(Spacer(1, 12))
        
        # Interventions (simulées)
        interventions_data = [
            ['Date', 'Type Intervention', 'Durée', 'Statut'],
            ['2025-09-15', 'Maintenance préventive', '4h', 'Terminé'],
            ['2025-09-10', 'Contrôle pression', '2h', 'Terminé'],
            ['2025-09-05', 'Nettoyage filtres', '3h', 'Terminé'],
        ]
        
        interventions_table = Table(interventions_data)
        interventions_table.setStyle(TableStyle([
            ('BACKGROUND', (0, 0), (-1, 0), colors.green),
            ('TEXTCOLOR', (0, 0), (-1, 0), colors.whitesmoke),
            ('ALIGN', (0, 0), (-1, -1), 'CENTER'),
            ('FONTNAME', (0, 0), (-1, 0), 'Helvetica-Bold'),
            ('GRID', (0, 0), (-1, -1), 1, colors.black)
        ]))
        
        story.append(Paragraph("<b>Interventions Récentes</b>", self.styles['Heading2']))
        story.append(interventions_table)
        
        doc.build(story)
        return filepath

def generate_natran_pdf_collection():
    """Génère une collection complète de documents PDF pour Terranex"""
    
    generator = NaTranPDFGenerator()
    generated_files = []
    
    print("🏭 Génération des rapports de sites...")
    
    # Sites fictifs basés sur notre modèle
    sites_data = [
        {'nom_site': 'Toulouse Méthan', 'nom_producteur': 'Occitanie BioGas', 'region': 'Occitanie', 
         'technologie_production': 'Pyrogazéification', 'capacite_nominale_mwh_jour': 41.2,
         'type_intrants': 'Déchets urbains, biodéchets', 'date_mise_en_service': '2018-06-14',
         'coordonnees_gps': '43.6047,1.4442'},
        {'nom_site': 'Normandie BioGaz', 'nom_producteur': 'Normandie Méthanisation', 'region': 'Normandie',
         'technologie_production': 'Méthanisation voie liquide', 'capacite_nominale_mwh_jour': 35.2,
         'type_intrants': 'Déchets laitiers, fumiers bovins', 'date_mise_en_service': '2017-05-18',
         'coordonnees_gps': '49.1829,-0.3707'},
        {'nom_site': 'Rhône BioGaz', 'nom_producteur': 'Rhône-Alpes Energies', 'region': 'Auvergne-Rhône-Alpes',
         'technologie_production': 'Méthanisation infiniment mélangé', 'capacite_nominale_mwh_jour': 33.1,
         'type_intrants': 'Déchets laitiers, fumiers bovins', 'date_mise_en_service': '2017-11-03',
         'coordonnees_gps': '45.7640,4.8357'},
    ]
    
    # Générer rapports de sites
    for site in sites_data:
        filepath = generator.generate_site_report(site)
        generated_files.append(filepath)
        print(f"✅ Généré: {filepath.name}")
    
    print("\n🧪 Génération des rapports qualité...")
    
    # Rapports qualité mensuels
    for year in [2023, 2024, 2025]:
        for month in range(1, 13 if year < 2025 else 10):  # 2025 jusqu'en septembre
            date_str = f"{year}-{month:02d}"
            filepath = generator.generate_quality_report(date_str)
            generated_files.append(filepath)
            if len(generated_files) % 10 == 0:
                print(f"✅ Généré {len(generated_files)} fichiers...")
    
    print("\n🌐 Génération des rapports maintenance réseau...")
    
    # Rapports maintenance réseau
    postes_data = [
        {'nom_poste': 'POSTE_TOULOUSE_METROPOLE', 'zone_reseau': 'Zone Sud', 'pression': 67.0, 'equipe': 'Equipe Exploitation Sud'},
        {'nom_poste': 'POSTE_PARIS_PERIPHERIE_EST', 'zone_reseau': 'Zone Ile-de-France', 'pression': 67.0, 'equipe': 'Equipe Exploitation Ile-de-France'},
        {'nom_poste': 'POSTE_LYON_CONFLUENCE', 'zone_reseau': 'Zone Rhône-Alpes', 'pression': 67.0, 'equipe': 'Equipe Exploitation Rhône-Alpes'},
        {'nom_poste': 'POSTE_MARSEILLE_METROPOLE', 'zone_reseau': 'Zone Sud-Est', 'pression': 67.0, 'equipe': 'Equipe Exploitation Sud-Est'},
    ]
    
    # Générer rapports maintenance pour chaque trimestre
    for year in [2023, 2024, 2025]:
        for quarter in range(1, 5 if year < 2025 else 4):  # 2025 jusqu'au T3
            for poste in postes_data:
                poste_copy = poste.copy()
                poste_copy['periode'] = f"{year}-T{quarter}"
                filepath = generator.generate_network_maintenance_report(poste_copy)
                generated_files.append(filepath)
    
    print(f"\n🎉 Génération terminée ! {len(generated_files)} fichiers PDF créés.")
    return generated_files

def upload_to_snowflake_stage(files_list, stage_name="@INTERNAL_DATA_STAGE"):
    """Upload les fichiers PDF vers un stage interne Snowflake"""
    
    print(f"\n📤 Upload vers le stage Snowflake {stage_name}...")
    
    try:
        # Connexion Snowflake (à adapter selon votre configuration)
        conn = snowflake.connector.connect(
            account=SNOWFLAKE_CONFIG['account'],
            user=SNOWFLAKE_CONFIG['user'],
            private_key_path=SNOWFLAKE_CONFIG['private_key_path'],
            role=SNOWFLAKE_CONFIG['role'],
            database=SNOWFLAKE_CONFIG['database'],
            schema=SNOWFLAKE_CONFIG['schema'],
            warehouse=SNOWFLAKE_CONFIG['warehouse']
        )
        
        cursor = conn.cursor()
        
        # Créer le répertoire dans le stage si nécessaire
        cursor.execute(f"CREATE STAGE IF NOT EXISTS {stage_name}/natran_documents/")
        
        uploaded_count = 0
        for filepath in files_list:
            try:
                # Upload du fichier
                put_command = f"PUT 'file://{filepath}' {stage_name}/natran_documents/ AUTO_COMPRESS=FALSE"
                cursor.execute(put_command)
                uploaded_count += 1
                
                if uploaded_count % 20 == 0:
                    print(f"✅ Uploadé {uploaded_count}/{len(files_list)} fichiers...")
                    
            except Exception as e:
                print(f"❌ Erreur upload {filepath.name}: {e}")
        
        print(f"\n🎉 Upload terminé ! {uploaded_count}/{len(files_list)} fichiers uploadés vers {stage_name}")
        
        # Vérifier les fichiers uploadés
        cursor.execute(f"LS {stage_name}/natran_documents/")
        result = cursor.fetchall()
        print(f"📁 {len(result)} fichiers présents dans le stage")
        
        cursor.close()
        conn.close()
        
    except Exception as e:
        print(f"❌ Erreur connexion Snowflake: {e}")
        print("💡 Veuillez configurer vos paramètres Snowflake dans SNOWFLAKE_CONFIG")

def main():
    """Fonction principale"""
    print("🚀 Démarrage de la génération PDF Terranex...")
    print("📊 Génération basée sur le modèle en étoile créé...")
    
    # Générer les PDFs
    generated_files = generate_natran_pdf_collection()
    
    # Afficher statistiques
    total_size = sum(f.stat().st_size for f in generated_files) / (1024*1024)  # MB
    print(f"\n📊 Statistiques:")
    print(f"   - Fichiers générés: {len(generated_files)}")
    print(f"   - Taille totale: {total_size:.2f} MB")
    print(f"   - Répertoire: {generated_files[0].parent}")
    
    # Option d'upload vers Snowflake
    response = input("\n📤 Voulez-vous uploader vers Snowflake ? (y/n): ")
    if response.lower() == 'y':
        upload_to_snowflake_stage(generated_files)
    else:
        print("💾 Fichiers sauvegardés localement uniquement.")
        print(f"📁 Localisation: {generated_files[0].parent}")

if __name__ == "__main__":
    # Vérifier les dépendances
    try:
        import reportlab
        import snowflake.connector
        main()
    except ImportError as e:
        print("❌ Dépendances manquantes:")
        print("pip install reportlab snowflake-connector-python pandas")
        print(f"Erreur: {e}")
