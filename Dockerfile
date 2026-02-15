FROM python:3.11.7-slim
WORKDIR /app
# Generic framework - minimal Dockerfile
# AI or user should customize this for your specific framework
COPY . .
EXPOSE 3000
CMD ["node", "backend/server.js"]

HEALTHCHECK --interval=30s --timeout=3s --start-period=40s --retries=3 \
  CMD node -e "require('http').get('http://localhost:3000', (r) => {if (r.statusCode !== 200) throw new Error(r.statusCode)})"
