
#!/usr/bin/env bash

# Arrêter le script si une commande échoue
set -e

echo "=================================="
echo " Lancement des tests automatisés "
echo "=================================="

# Vérifier que npm est installé
if ! command -v npm &> /dev/null; then
    echo "Erreur : npm n'est pas installé."
    exit 1
fi

# Vérifier que package.json existe
if [ ! -f "package.json" ]; then
    echo "Erreur : package.json introuvable."
    exit 1
fi

# Vérifier que les dépendances sont installées
if [ ! -d "node_modules" ]; then
    echo "Erreur : dépendances manquantes."
    echo "Exécutez npm ci avant les tests."
    exit 1
fi

# Supprimer les anciens rapports
rm -rf test-results

# Créer le dossier des nouveaux rapports
mkdir -p test-results

# Indiquer à Jest où enregistrer le rapport JUnit
export JEST_JUNIT_OUTPUT_DIR="test-results"
export JEST_JUNIT_OUTPUT_NAME="junit.xml"

# Exécuter les tests
npm test -- --ci --reporters=default --reporters=jest-junit

echo "=================================="
echo " Tous les tests sont réussis ! "
echo "=================================="
