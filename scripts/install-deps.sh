#!/bin/bash
set -e

echo "📦 Installing additional dependencies..."

pnpm add -D \
    typescript@5.8.3 \
    eslint@8.57.1 \
    prettier@3.3.3 \
    husky@9.1.7 \
    lint-staged@16.2.7 \
    @react-native/eslint-config@0.82.1 \
    @typescript-eslint/parser@8.15.0 \
    @typescript-eslint/eslint-plugin@8.15.0 \
    @types/react@19.1.1 \
    @types/react-test-renderer@19.1.0 \
    @types/jest@29.5.13

echo "⚙️ Setting up package.json scripts..."
npm pkg set scripts.lint="eslint ."
npm pkg set scripts.lint:fix="eslint . --fix"  
npm pkg set scripts.type-check="tsc --noEmit"
npm pkg set scripts.check-all="pnpm run type-check && pnpm run lint"
npm pkg set scripts.prepare="husky"

echo "⚙️ Setting up lint-staged configuration..."
# Use Node.js for reliable JSON manipulation
node -e "
const fs = require('fs');
const packageJson = JSON.parse(fs.readFileSync('package.json', 'utf8'));
packageJson['lint-staged'] = {
  '*.{ts,tsx}': [
    'eslint --fix',
    'bash -c \"pnpm run type-check\"'
  ]
};
fs.writeFileSync('package.json', JSON.stringify(packageJson, null, 2) + '\n');
"

echo "🪝 Setting up Git hooks..."
pnpm exec husky init
echo "pnpm exec lint-staged" > .husky/pre-commit

echo "✅ Dependencies installed and configured!"