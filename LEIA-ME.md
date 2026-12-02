# Escola Dominical online (Vercel + Supabase)

Site estático (um único `index.html`) com os dados guardados no Supabase. Cada professor entra com e-mail e senha.

## 1. Banco de dados (Supabase)
1. Crie um projeto em supabase.com (plano gratuito serve).
2. Abra **SQL Editor**, cole o conteúdo de `schema.sql` e clique em **Run**.
3. Em **Authentication**, desative o cadastro público de novos usuários (sign ups), para ninguém de fora criar conta.
4. Em **Authentication > Users**, crie os usuários (um e-mail e uma senha para cada professor ou secretário), marcando a opção de confirmar o e-mail automaticamente.
5. Em **Project Settings > API**, copie a **Project URL** e a chave **anon public**.

## 2. Configurar o site
No começo do `<script>` do `index.html`, troque:
```
var SB_URL='COLE_AQUI_A_URL_DO_PROJETO',SB_KEY='COLE_AQUI_A_CHAVE_ANON';
```
pela URL e pela chave anon. A chave anon pode ficar no código: quem protege os dados é a regra de acesso (RLS) criada no `schema.sql`. Nunca use a chave `service_role` aqui.

## 3. Publicar na Vercel
- Suba esta pasta para um repositório no GitHub e, na Vercel, escolha **Add New > Project** e importe o repositório. Framework: **Other**, sem comando de build.
- Ou, com a CLI: dentro da pasta, rode `npx vercel` e depois `npx vercel --prod`.
- Para endereço próprio: **Settings > Domains** no projeto da Vercel.

## Como funciona
- Todos os usuários logados veem e editam os mesmos dados.
- Se duas pessoas salvarem ao mesmo tempo, o app avisa e recarrega os dados mais recentes. Quem perdeu a alteração precisa refazê-la.
- Os dados da versão de teste (do navegador) não vão para cá: cadastre os alunos de novo, de preferência pela lista em lote.
