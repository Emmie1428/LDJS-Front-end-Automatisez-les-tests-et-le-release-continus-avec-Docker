#!/usr/bin/env bash
set -e

if ! command -v npm &> /dev/null; then
    echo "Erreur : npm n'est pas installé."
    exit 1
fi

if [ ! -f "package.json" ]; then
    echo "Erreur : package.json introuvable."
    exit 1
fi

if [ ! -d "node_modules" ]; then
    echo "Erreur : dépendances manquantes."
    echo "Exécutez npm ci avant les tests."
    exit 1
fi

rm -rf test-results

mkdir -p test-results

export JEST_JUNIT_OUTPUT_DIR="test-results"
export JEST_JUNIT_OUTPUT_NAME="junit.xml"

npm test -- --ci --reporters=default --reporters=jest-junit
