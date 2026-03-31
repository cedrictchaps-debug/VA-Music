#!/bin/bash
echo "╔══════════════════════════════════════════════════════╗"
echo "║  🎵 Vanister Enama — Installation                  ║"
echo "╚══════════════════════════════════════════════════════╝"
echo ""

# Vérifier Node.js
if ! command -v node &> /dev/null; then
    echo "❌ Node.js n'est pas installé."
    echo "   Téléchargez-le ici : https://nodejs.org"
    exit 1
fi
echo "✅ Node.js trouvé : $(node -v)"

# Créer .env.local si besoin
if [ ! -f .env.local ]; then
    mkdir -p db
    echo 'DATABASE_URL="file:./db/vanister.db"' > .env.local
    echo 'ADMIN_PASSWORD="vanister2024"' >> .env.local
    echo "✅ .env.local créé"
fi

echo ""
echo "📦 Installation des dépendances..."
npm install --legacy-peer-deps
echo "✅ Dépendances installées"

echo "🗄️  Génération Prisma..."
npx prisma generate
echo "✅ Prisma prêt"

echo "💾 Création base de données..."
npx prisma db push
echo "✅ Base créée"

echo ""
echo "╔══════════════════════════════════════════════════════╗"
echo "║  ✅ Installation terminée !                         ║"
echo "╚══════════════════════════════════════════════════════╝"
echo ""
echo "  Tapez : npm run dev"
echo "  Ouvrez : http://localhost:3000"
echo "  🔐 Admin : vanister2024"
echo ""
