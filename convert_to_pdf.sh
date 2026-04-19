#!/bin/bash
# Script pour convertir les documents Educafric en PDF

echo "📚 Conversion des documents Educafric en PDF"
echo "============================================="

# Vérifier si pandoc est installé
if ! command -v pandoc &> /dev/null; then
    echo "❌ Pandoc n'est pas installé."
    echo "Installez-le avec: sudo apt-get install pandoc wkhtmltopdf"
    exit 1
fi

# Liste des fichiers à convertir
FILES=(
    "interview_ecoles_ivoiriennes.md:Interview Template - Écoles Ivoiriennes"
    "business_model_canvas_educafric.md:Business Model Canvas - Educafric"
    "roadmap_technique_educafric.md:Roadmap Technique - Educafric"
    "plan_deploiement_cote_divoire.md:Plan de Déploiement - Côte d'Ivoire"
)

echo ""
echo "📄 Fichiers à convertir:"
for item in "${FILES[@]}"; do
    filename="${item%%:*}"
    title="${item##*:}"
    echo "  • $filename → $title.pdf"
done

echo ""
read -p "Voulez-vous générer les PDFs ? (o/n): " -n 1 -r
echo ""
if [[ ! $REPLY =~ ^[Oo]$ ]]; then
    echo "❌ Conversion annulée."
    exit 0
fi

echo ""
echo "🔄 Conversion en cours..."

for item in "${FILES[@]}"; do
    filename="${item%%:*}"
    title="${item##*:}"
    output="${filename%.md}.pdf"
    
    if [ -f "$filename" ]; then
        echo "  Converting $filename..."
        pandoc "$filename" \
            -o "$output" \
            --pdf-engine=wkhtmltopdf \
            -V title="$title" \
            -V author="Hermès pour King Broximo" \
            -V date="$(date +'%d %B %Y')" \
            -V geometry="margin=2cm" \
            --template=default
        
        if [ $? -eq 0 ]; then
            echo "  ✅ $output créé avec succès"
        else
            echo "  ❌ Erreur lors de la conversion de $filename"
        fi
    else
        echo "  ❌ Fichier $filename non trouvé"
    fi
done

echo ""
echo "🎉 Conversion terminée !"
echo ""
echo "📋 Fichiers générés:"
ls -la *.pdf 2>/dev/null || echo "Aucun fichier PDF généré"
echo ""
echo "📌 Pour une meilleure qualité, utilisez les fichiers HTML et imprimez depuis un navigateur."
