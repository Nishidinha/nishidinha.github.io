# Ponto Claro — Dois links simples

**Para a irmã e o cunhado (sem senha, somente leitura):**
https://nishidinha.github.io/ponto-claro/

**Para registrar saídas e retornos (funcionário):**
https://nishidinha.github.io/ponto-claro/registrar.html

O código da interface e as permissões do banco já estão preparados no GitHub, mas o backend ainda **não foi criado**. Sem banco de dados sincronizado, o endereço público mostra claramente "Aguardando conexão"; o endereço de registro permanece em modo demonstração local.

## Para ativar a sincronização

1. Crie um projeto Supabase em sua organização, após conferir os custos do plano.
2. Em Authentication > Users, crie uma conta **somente para o funcionário**. Nunca publique a senha.
3. No SQL Editor do projeto execute `supabase.sql`, substituindo o e-mail de exemplo pelo e-mail do funcionário.
4. Em `config.js` informe a URL do projeto e a chave **publishable** (ou anon legada) obtida no Supabase. Nunca use a service_role ou secret key no navegador.
5. O público abre o link principal sem conta e vê os registros; somente o funcionário autenticado pode criar/alterar registros em `registrar.html`.

**Privacidade:** esse modo expõe os horários de saída e retorno de todos os dias a qualquer pessoa que consiga consultar a API pública. Se desejar restringir somente a sua irmã e cunhado, use login ou outro método de acesso. O link público pode ser repassado.

**Nota:** previsão de volta é informativa. Apenas horários reais da saída e retorno contam para o cálculo das horas a compensar. Sem conexão do banco os aparelhos não compartilham o estado.
