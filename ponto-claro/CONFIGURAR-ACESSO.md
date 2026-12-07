# Ponto Claro — sistema conectado
O banco está criado no projeto Supabase `lrhfxugaxheypxaoaupz`, região São Paulo, plano Free.

## Links
- **Acompanhamento público (irmã e cunhado):** https://nishidinha.github.io/ponto-claro/
- **Registro privado (funcionário):** https://nishidinha.github.io/ponto-claro/registrar.html

## Como funciona
O primeiro link não tem login: mostra situação, previsão de retorno e compensação, buscando os registros da tabela `public.pausas` a cada 20 segundos. O segundo link exige a chave privada de registro (NÃO armazenada no GitHub), validada por `verificar_chave`. A chave está armazenada apenas como SHA-256 na tabela interna `private.office_admin_secret`. A chave de API em `config.js` é apenas a publicável do Supabase.

Os três comandos de registro são as funções `registrar_saida`, `registrar_retorno` e `atualizar_previsao`, que exigem a chave privada. As operações usam horários do servidor. A previsão não muda o cálculo.

**Privacidade:** as movimentações registradas ficam públicas para consulta pela API e pelo painel. Não use dados pessoais/sensíveis adicionais. Mantenha a chave privada em segredo; se ela for exposta, troque-a no banco e não a inclua em arquivos versionados.

## Situação
- Supabase online, tabelas e funções aplicadas.
- RLS habilitada; `anon` pode consultar, mas não inserir/alterar diretamente.
- A publicação via GitHub Pages depende de Pages estar habilitado para o branch `main` na raiz `/ (root)` do repositório `nishidinha.github.io`; essa configuração não foi confirmada pela integração.
