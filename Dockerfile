# SearXNG Dockerfile - Simplified deployment
# Based on official dist.dockerfile

FROM ghcr.io/searxng/searxng:latest

# Environment
ENV SEARXNG_BASE_URL=http://localhost:8080/
ENV SEARXNG_SECRET=change-this-secret-in-production
ENV SEARXNG_IMAGE_PROXY=true

# Expose port
EXPOSE 8080

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD wget --no-verbose --tries=1 --spider http://localhost:8080/ || exit 1

# Start
CMD ["searxng-web"]