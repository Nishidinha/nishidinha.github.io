# Acesso da irmã — Ponto Claro

O site já possui dois perfis:

- **funcionario** — registra saída, retorno e altera a previsão.
- **visualizador** — acompanha a presença, a previsão, o histórico e a compensação. Não registra nem edita horários.

## O que falta para ativar de verdade

1. Conectar ou criar um projeto Supabase, que guarda os horários para todos os aparelhos.
2. Em **Authentication > Users**, criar uma conta para o funcionário e outra para a irmã (e opcionalmente para o cunhado); use senhas privadas, nunca coloque senhas neste repositório.
3. Editar `supabase.sql` trocando os e-mails de exemplo pelos e-mails dessas contas. Executar o arquivo no **SQL Editor**.
4. Em **Project Settings > API / Connect**, copiar a URL do projeto e a chave **publishable/anon** para `config.js` no GitHub. **Não colocar a chave secret/service_role**.
5. Compartilhar https://nishidinha.github.io/ponto-claro/ com a irmã. Ela entra usando o próprio e-mail e senha do Supabase e só vê o painel.

**Observação:** o GitHub Pages não sincroniza dados sozinho. Até o Supabase estar configurado, os registros ficam somente no navegador e a irmã não terá acesso remoto. O arquivo `supabase.sql` apenas prepara a configuração; enviar este arquivo ao GitHub não cria um banco de dados nem contas automaticamente.

Segurança: leitura dos registros limitada a usuários autenticados e autorizados; alterações são feitas só pelo funcionário via funções no Supabase. Não abra o cadastro público sem avaliar as permissões.
