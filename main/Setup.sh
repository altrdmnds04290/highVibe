#!/bin/bash
# PhoenixForge setup script

# Ensure folder
mkdir -p PhoenixForgeApp
cd PhoenixForgeApp

# Create root files
cat > package.json <<'EOF'
{ "name": "phoenixforgeapp", "version": "1.0.0", "private": true,
  "main": "index.js",
  "scripts": {
    "start": "expo start --tunnel",
    "android": "expo run:android",
    "ios": "expo run:ios",
    "web": "expo start --web",
    "forge": "node scripts/forge.js"
  },
  "dependencies": {
    "expo": "~51.0.21",
    "expo-file-system": "~16.0.9",
    "expo-secure-store": "~13.0.1",
    "expo-router": "^3.5.14",
    "react": "18.2.0",
    "react-native": "0.74.3",
    "zustand": "^4.5.2",
    "react-native-gesture-handler": "~2.16.1",
    "react-native-safe-area-context": "4.10.5",
    "react-native-reanimated": "~3.10.1",
    "react-native-screens": "~3.31.1"
  },
  "devDependencies": {
    "@babel/core": "^7.25.2",
    "babel-preset-expo": "^11.0.6",
    "typescript": "^5.4.5"
  }
}
EOF

cat > app.json <<'EOF'
{ "expo": { "name": "PhoenixForge Master Producer", "slug": "phoenixforge-master-producer",
  "scheme": "phoenixforge", "version": "1.0.0", "orientation": "portrait",
  "icon": "./assets/icon.png",
  "splash": { "image": "./assets/splash.png", "resizeMode": "contain", "backgroundColor": "#000000" },
  "updates": { "fallbackToCacheTimeout": 0 },
  "assetBundlePatterns": ["**/*"],
  "ios": { "supportsTablet": true },
  "android": { "adaptiveIcon": { "foregroundImage": "./assets/adaptive-icon.png", "backgroundColor": "#000000" }, "permissions": [] },
  "web": { "bundler": "metro", "output": "static" },
  "plugins": ["expo-router"], "experiments": { "typedRoutes": true } } }
EOF

echo "import 'expo-router/entry';" > index.js

cat > babel.config.js <<'EOF'
module.exports = function(api) {
  api.cache(true);
  return {
    presets: ['babel-preset-expo'],
    plugins: ['react-native-reanimated/plugin'],
  };
};
EOF

# Make folders
mkdir -p scripts src/lib src/state app/"(tabs)"

# Minimal script file
cat > scripts/forge.js <<'EOF'
console.log("PhoenixForge bootstrap ready");
EOF

echo "✅ PhoenixForge skeleton created"
