# nutrithiagoferreira.com.br

Site institucional (uma página, estático) do nutricionista Thiago Ferreira —
Campo Grande, MS.

## Estrutura

```
site/                 conteúdo servido como está (document root do nginx)
  index.html          página única: HTML + CSS inline + JSON-LD
  404.html            página de erro
  robots.txt          libera tudo e aponta o sitemap
  sitemap.xml         uma URL
  site.webmanifest    ícones e cores para "adicionar à tela de início"
  fonts/*.woff2       Bricolage Grotesque, DM Mono e Source Serif 4 (subconjunto latino)
  img/                retrato (webp + jpg) e imagem de compartilhamento (Open Graph)
nginx/
  default.conf        cache, gzip e rotas
  headers.conf        cabeçalhos de segurança (CSP, HSTS, nosniff…)
Dockerfile            nginx:1.27-alpine + arquivos estáticos
```

## Deploy

Coolify (aplicação `nutrithiagoferreira-site`), build pack **dockerfile**,
com auto-deploy ligado: **todo push na branch `main` publica em produção**.
O TLS é emitido pelo Traefik do Coolify (Let's Encrypt).
`www` redireciona para o domínio sem `www`.

DNS na DigitalOcean: `@` e `www` apontam para o servidor do Coolify.

## Como alterar o conteúdo

O texto todo está em `site/index.html`. Ao mudar uma informação que também
aparece no JSON-LD (endereço, telefone, horários, perguntas frequentes),
alterar **nos dois lugares** — o bloco `<script type="application/ld+json">`
fica no fim do arquivo.

## Pendências

- **Registro no CRN-3**: o rodapé foi publicado sem o número. Quando tiver,
  incluir no rodapé e como `identifier` do nó `Person` no JSON-LD.
- Rua grafada como "Metello" (grafia dos Correios para o CEP 79040-830). Se o
  perfil do Google Meu Negócio usar "Metelo", vale padronizar os dois.
