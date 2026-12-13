# Configuração do ranking online — Doce Natal

O ranking online do jogo foi conectado ao projeto Supabase `psicofonica-arcade` e usa uma chave publishable no HTML. A tabela `public.game_scores` foi criada no banco, com RLS ativo, leitura pública e permissão de inserir pontuações com nome entre 1 e 10 caracteres.

A chave publishable pode ser exposta no navegador; a chave secret nunca deve ser adicionada ao HTML ou ao GitHub. As políticas e a tabela estão descritas em `leaderboard-supabase.sql`.

Para atualizar o jogo no futuro, publique o arquivo `index.html` atualizado na raiz do repositório GitHub Pages. As pontuações ficam compartilhadas entre todos os visitantes.

Limitação do placar: como o jogo é anônimo e público, o banco restringe o formato dos registros, mas não consegue provar que uma pontuação foi obtida legitimamente no jogo. Um ranking competitivo exigiria validação em um backend/Edge Function.
