FROM nginx:1.27-alpine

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
