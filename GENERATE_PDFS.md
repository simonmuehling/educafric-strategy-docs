# 📄 Génération des PDFs

Les documents sont disponibles en format Markdown (.md) et HTML (.html).

Pour générer des PDFs :

## Option 1 : En ligne
1. Visitez https://github.com/simonmuehling/educafric-strategy-docs
2. Téléchargez les fichiers .html
3. Ouvrez dans un navigateur et faites "Imprimer" → "Enregistrer au format PDF"

## Option 2 : Local avec Pandoc
```bash
# Installer pandoc et wkhtmltopdf
sudo apt-get install pandoc wkhtmltopdf

# Générer les PDFs
pandoc interview_ecoles_ivoiriennes.md -o interview_ecoles_ivoiriennes.pdf
pandoc business_model_canvas_educafric.md -o business_model_canvas_educafric.pdf  
pandoc roadmap_technique_educafric.md -o roadmap_technique_educafric.pdf
pandoc plan_deploiement_cote_divoire.md -o plan_deploiement_cote_divoire.pdf
```

## Option 3 : Utiliser les fichiers HTML
Les fichiers HTML sont pré-formatés et prêts pour conversion PDF via :
- Chrome/Edge: F12 → More tools → Print → Save as PDF
- Online converters: html2pdf.com, sejda.com/html-to-pdf

## Fichiers Disponibles

### 📋 Interview Template
- `interview_ecoles_ivoiriennes.md` - Format Markdown
- `interview_ecoles_ivoiriennes.html` - Format HTML prêt pour PDF

### 📊 Business Model Canvas  
- `business_model_canvas_educafric.md` - Format Markdown
- `business_model_canvas_educafric.html` - Format HTML prêt pour PDF

### 🏗️ Roadmap Technique
- `roadmap_technique_educafric.md` - Format Markdown
- `roadmap_technique_educafric.html` - Format HTML prêt pour PDF

### 🗺️ Plan de Déploiement
- `plan_deploiement_cote_divoire.md` - Format Markdown
- `plan_deploiement_cote_divoire.html` - Format HTML prêt pour PDF
