# QG TAF CBM-RR

PWA em JavaScript para acompanhar treinos, semanas, simulados, peso e evolução para o TAF do CBM-RR.

## Supabase exclusivo

1. Crie um projeto novo no Supabase.
2. No **SQL Editor**, execute `supabase-setup.sql`.
3. Em **Project Settings → API**, copie a URL do projeto e a chave pública (`anon`/`publishable`).
4. Preencha somente esses dois valores em `supabase-config.js`.
5. Em **Authentication → URL Configuration**, use:
   - Site URL: `https://sylenovitorr-ux.github.io/qg-taf-cbm-rr/`
   - Redirect URL: `https://sylenovitorr-ux.github.io/qg-taf-cbm-rr/**`

A chave pública pode ficar no PWA. Nunca coloque a chave `service_role` no GitHub ou no navegador. A proteção dos dados é feita pelas regras RLS do arquivo SQL.

## GitHub Pages

Publique a raiz da branch `main` pelo GitHub Pages. O aplicativo ficará em:

`https://sylenovitorr-ux.github.io/qg-taf-cbm-rr/`
