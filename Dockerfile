# NGINX fixado em 1.31.9 (digest) — corrige CVE-2026-123007 (HTTP/2), CVE-2026-123634 (resolver) e demais avisos de 2026-11 (nginx.org/en/security_advisories.html). Rebuild = atualizar tag+digest.
FROM nginx:1.31.9-alpine@sha256:fb4658584bd9a916ffb6f6e365f97c25cfdb2923801f551ea08356e695f14ff7

# Só arquivos estáticos: nenhum runtime, nenhuma dependência de build.
RUN mkdir -p /etc/nginx/snippets
COPY nginx/headers.conf /etc/nginx/snippets/headers.conf
COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY site/ /usr/share/nginx/html/

# Falha o build (e não o deploy) se a configuração estiver inválida.
RUN nginx -t

EXPOSE 80

HEALTHCHECK --interval=15s --timeout=5s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/healthz || exit 1
