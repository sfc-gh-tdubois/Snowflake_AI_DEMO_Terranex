#!/usr/bin/env python3
"""
Script simple pour créer des fichiers PDF de test et les uploader vers Snowflake
"""

import os
from pathlib import Path
import subprocess

def create_simple_pdf_files(count=100, output_dir="./natran_pdfs"):
    """Crée des fichiers PDF simples pour tester l'upload"""
    
    output_path = Path(output_dir)
    output_path.mkdir(exist_ok=True)
    
    # Types de documents Terranex
    doc_types = [
        "rapport_site_production",
        "analyse_qualite_mensuelle", 
        "maintenance_reseau",
        "conformite_reglementaire",
        "performance_injection",
        "audit_securite",
        "bilan_energetique",
        "controle_technique"
    ]
    
    regions = ["Nord", "Est", "Ouest", "Sud", "Centre", "Bretagne", "PACA", "Rhone-Alpes"]
    
    created_files = []
    
    print(f"🏭 Création de {count} fichiers PDF Terranex...")
    
    for i in range(count):
        # Générer nom de fichier réaliste
        doc_type = doc_types[i % len(doc_types)]
        region = regions[i % len(regions)]
        year = 2023 + (i % 3)  # 2023-2025
        month = (i % 12) + 1
        
        filename = f"natran_{doc_type}_{region}_{year}_{month:02d}_{i:04d}.pdf"
        filepath = output_path / filename
        
        # Contenu PDF simple avec echo (pour démo rapide)
        content = f"""Terranex - Document {doc_type.replace('_', ' ').title()}
        
Région: {region}
Période: {year}-{month:02d}
Document ID: {i:04d}
Type: {doc_type}

Ce document contient des informations techniques sur la production 
de biométhane pour la région {region}.

Données de performance:
- Production mensuelle: {1000 + (i * 50)} MWh
- Taux d'utilisation: {70 + (i % 25)}%
- Conformité qualité: {85 + (i % 15)}%

Généré automatiquement le {Path(__file__).stat().st_mtime}
        """
        
        # Créer un fichier texte simple (pour démo)
        # En production, utilisez reportlab ou weasyprint pour de vrais PDFs
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(content)
        
        created_files.append(filepath)
        
        if (i + 1) % 20 == 0:
            print(f"✅ Créé {i + 1}/{count} fichiers...")
    
    print(f"🎉 {len(created_files)} fichiers créés dans {output_path}")
    return created_files

def upload_to_snowflake_via_cli(files_list, stage_name="@INTERNAL_DATA_STAGE"):
    """Upload les fichiers vers Snowflake via Snow CLI"""
    
    print(f"\n📤 Upload de {len(files_list)} fichiers vers {stage_name}...")
    
    # Créer le répertoire de destination dans le stage
    setup_commands = [
        "snow sql -q \"USE ROLE SF_Intelligence_Demo;\"",
        "snow sql -q \"USE DATABASE SF_AI_DEMO;\"", 
        "snow sql -q \"USE SCHEMA DEMO_SCHEMA;\"",
        f"snow sql -q \"CREATE STAGE IF NOT EXISTS natran_documents_stage DIRECTORY = (ENABLE = TRUE);\""
    ]
    
    for cmd in setup_commands:
        try:
            result = subprocess.run(cmd, shell=True, capture_output=True, text=True)
            if result.returncode != 0:
                print(f"⚠️ Commande échouée: {cmd}")
                print(f"Erreur: {result.stderr}")
        except Exception as e:
            print(f"❌ Erreur: {e}")
    
    # Upload par batch pour éviter les timeouts
    batch_size = 10
    uploaded_count = 0
    
    for i in range(0, len(files_list), batch_size):
        batch = files_list[i:i+batch_size]
        
        for filepath in batch:
            try:
                # Commande PUT pour uploader vers le stage
                put_command = f"snow sql -q \"PUT 'file://{filepath.absolute()}' @natran_documents_stage/natran_docs/ AUTO_COMPRESS=FALSE;\""
                
                result = subprocess.run(put_command, shell=True, capture_output=True, text=True)
                
                if result.returncode == 0:
                    uploaded_count += 1
                else:
                    print(f"❌ Échec upload {filepath.name}: {result.stderr}")
                    
            except Exception as e:
                print(f"❌ Erreur upload {filepath.name}: {e}")
        
        if uploaded_count % 20 == 0:
            print(f"✅ Uploadé {uploaded_count}/{len(files_list)} fichiers...")
    
    print(f"\n🎉 Upload terminé ! {uploaded_count}/{len(files_list)} fichiers uploadés")
    
    # Vérifier les fichiers dans le stage
    try:
        list_command = "snow sql -q \"LS @natran_documents_stage/natran_docs/;\""
        result = subprocess.run(list_command, shell=True, capture_output=True, text=True)
        if result.returncode == 0:
            print("📁 Fichiers présents dans le stage:")
            print(result.stdout)
    except Exception as e:
        print(f"⚠️ Impossible de lister les fichiers: {e}")

def main():
    """Fonction principale"""
    print("🚀 Générateur de PDFs Terranex pour Snowflake")
    print("=" * 50)
    
    # Demander le nombre de fichiers à générer
    try:
        count = int(input("📊 Combien de fichiers PDF voulez-vous générer ? (défaut: 100): ") or "100")
    except ValueError:
        count = 100
    
    # Créer les fichiers
    files = create_simple_pdf_files(count)
    
    # Statistiques
    total_size = sum(f.stat().st_size for f in files) / (1024*1024)  # MB
    print(f"\n📊 Statistiques:")
    print(f"   - Fichiers créés: {len(files)}")
    print(f"   - Taille totale: {total_size:.2f} MB")
    print(f"   - Répertoire: {files[0].parent}")
    
    # Proposer l'upload
    upload = input("\n📤 Uploader vers Snowflake ? (y/n): ").lower()
    if upload == 'y':
        upload_to_snowflake_via_cli(files)
    else:
        print("💾 Fichiers sauvegardés localement uniquement.")
        print(f"📁 Localisation: {files[0].parent}")
        print("\n💡 Pour uploader manuellement:")
        print("   snow sql -q \"PUT 'file://path/to/files/*' @INTERNAL_DATA_STAGE/natran_docs/;\"")

if __name__ == "__main__":
    main()
