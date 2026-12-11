# Escala Copa

App de escalas (Estácio Copacabana) com login e banco de dados no Supabase.
Cada administrador vê somente a própria equipe e as próprias escalas.

## Configuração
1. Crie um projeto em supabase.com.
2. SQL Editor > New query: cole o conteúdo de `supabase.sql` e clique em Run.
3. Authentication > Providers > Email: para testar mais rápido, desative "Confirm email".
4. Project Settings > API: copie a Project URL e a chave anon public para o `config.js`.
5. Faça commit e push. A Vercel publica sozinha.

Cada pessoa cria a própria conta em "Criar conta" na tela de login.

## Equipe (líderes e colaboradores)
Rode também o `supabase-equipe.sql` no SQL Editor. Depois, em Equipe, convide pelo e-mail: Líder monta a escala; Colaborador só consulta.

## Acesso por setor
Rode o `supabase-setores.sql`. Em Equipe, ao convidar, escolha o setor: a pessoa só vê e cadastra os colaboradores desse setor.
