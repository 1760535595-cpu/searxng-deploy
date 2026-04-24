# SearXNG Dockerfile - Fixed for Railway
FROM ghcr.io/searxng/searxng:latest

# Environment
ENV SEARXNG_BASE_URL=https://searxng-deploy.railway.app/
ENV SEARXNG_SECRET=change-this-to-a-random-secret
ENV SEARXNG_IMAGE_PROXY=true

# Let Railway set PORT dynamically, SearXNG uses 8080 internally
ENV SEARXNG_PORT=8080

# Expose internal port
EXPOSE 8080

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD wget --no-verbose --tries=1 --spider http://localhost/ || exit 1

# Start SearXNG
CMD ["searxng-web"]