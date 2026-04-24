# SearXNG Dockerfile - Fixed for Railway
FROM ghcr.io/searxng/searxng:latest

# Environment
ENV SEARXNG_BASE_URL=https://searxng-deploy.railway.app/
ENV SEARXNG_SECRET=change-this-to-a-random-secret
ENV SEARXNG_IMAGE_PROXY=true

# Bind to 0.0.0.0:80 (Railway expects port 80)
ENV PORT=80
ENV SEARXNG_PORT=80

# Expose port 80
EXPOSE 80

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD wget --no-verbose --tries=1 --spider http://localhost/ || exit 1

# Start with port 80
CMD ["searxng-web"]