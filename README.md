# Deploy SearXNG to Free Platforms

This folder contains deployment configs for SearXNG on free hosting platforms.

## Quick Deploy

### Railway (Recommended)
1. Fork this repo to your GitHub
2. Go to https://railway.app → Connect GitHub → New Project → Deploy from GitHub
3. Select this repo
4. Done! Railway auto-detects Dockerfile.

### Render
1. Fork this repo
2. Go to https://render.com → Create Web Service
3. Connect your GitHub and select this repo
4. Use settings:
   - **Build Command:** (leave empty - uses Dockerfile)
   - **Start Command:** (leave empty)

### Fly.io
1. Install `flyctl`
2. `fly launch` (select existing app name: searxng)
3. `fly deploy`

## Files
- `Dockerfile` - Main container config
- `railway.toml` - Railway deployment
- `render.yaml` - Render deployment
- `fly.toml` - Fly.io deployment

## Post-Deploy Setup
After deployment, configure your SearXNG instance:
1. Access your deployed SearXNG
2. Go to Settings → Privacy & Security
3. Enable engines you need
4. Set base URL

## Files Updated
- Added `Dockerfile` for container builds
- Added `railway.toml` for Railway
- Added `render.yaml` for Render
- Added `fly.toml` for Fly.io

Original SearXNG repo: https://github.com/searxng/searxng