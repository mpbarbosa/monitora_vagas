#!/bin/bash
# Quick test script to verify folder merge

echo "═════════════════════════════════════════════════════════════"
echo "Testing Folder Merge (public/ → src/)"
echo "═════════════════════════════════════════════════════════════"
echo ""

# Test 1: Check if files exist
echo "Test 1: Checking if files exist in src/..."
files=("index.html" "sw.js" "favicon.ico" "vendor" "js" "styles" "services" "config")
all_ok=true

for file in "${files[@]}"; do
    if [ -e "src/$file" ]; then
        echo "  ✅ src/$file exists"
    else
        echo "  ❌ src/$file MISSING"
        all_ok=false
    fi
done

echo ""

# Test 2: Check index.html paths
echo "Test 2: Checking index.html has correct paths..."
if grep -q 'href="styles/main.css"' src/index.html; then
    echo "  ✅ CSS paths correct (no ../src/ prefix)"
else
    echo "  ❌ CSS paths incorrect"
    all_ok=false
fi

if grep -q 'src="js/global.js"' src/index.html; then
    echo "  ✅ JS paths correct (no ../src/ prefix)"
else
    echo "  ❌ JS paths incorrect"
    all_ok=false
fi

echo ""

# Test 3: Check vite.config
echo "Test 3: Checking vite.config.js..."
if grep -q "root: 'src'" vite.config.js; then
    echo "  ✅ vite.config.js root set to 'src'"
else
    echo "  ❌ vite.config.js root not updated"
    all_ok=false
fi

echo ""

# Test 4: Check package.json
echo "Test 4: Checking package.json..."
if grep -q '"version": "2.3.0"' package.json; then
    echo "  ✅ Version bumped to 2.3.0"
else
    echo "  ❌ Version not updated"
    all_ok=false
fi

if grep -q 'cd src && python3 -m http.server' package.json; then
    echo "  ✅ npm scripts updated to use src/"
else
    echo "  ❌ npm scripts not updated"
    all_ok=false
fi

echo ""

# Test 5: Run lint
echo "Test 5: Running ESLint..."
if npm run lint > /dev/null 2>&1; then
    echo "  ✅ ESLint passed"
else
    echo "  ❌ ESLint failed"
    all_ok=false
fi

echo ""
echo "═════════════════════════════════════════════════════════════"

if [ "$all_ok" = true ]; then
    echo "✅ ALL TESTS PASSED - Merge successful!"
    echo ""
    echo "Next steps:"
    echo "  1. Run: npm run dev"
    echo "  2. Open: http://localhost:8080/"
    echo "  3. Test the application manually"
    exit 0
else
    echo "❌ SOME TESTS FAILED - Review errors above"
    exit 1
fi
