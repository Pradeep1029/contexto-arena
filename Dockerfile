# Contexto Arena — production image built from the prebuilt game bundle.
# The app (server + src + public + prebuilt word vectors for 11 languages) is
# fetched as a zip, unpacked, and only the runtime dependency (ws) is installed.
FROM node:22-alpine
WORKDIR /app
RUN apk add --no-cache curl unzip
ARG APP_ZIP_URL=https://tmpfiles.org/dl/1798010564.77973203b8cead98/w4AZ4casujN3/contexto-arena-v3.zip
RUN curl -fsSL --retry 3 --retry-delay 2 -o /tmp/app.zip "$APP_ZIP_URL" \
 && unzip -q /tmp/app.zip -d /tmp/src \
 && cp -a /tmp/src/contexto-arena-v3/. /app/ \
 && rm -rf /tmp/src /tmp/app.zip
ENV NODE_ENV=production
RUN npm ci --omit=dev --no-audit --no-fund \
 && chown -R node:node /app \
 && chmod -R u+rwX,go+rX /app
ENV PORT=3000
EXPOSE 3000
USER node
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s CMD wget -qO- http://127.0.0.1:${PORT}/healthz >/dev/null || exit 1
CMD ["node", "server.mjs"]
