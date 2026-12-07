# Ponto Claro — SEM CHAVE OU LOGIN

Banco Supabase: `lrhfxugaxheypxaoaupz` (Free, sa-east-1).

## Links
- **Para sua irmã e cunhado (apenas leitura):** https://nishidinha.github.io/ponto-claro/
- **Para registrar saídas/retornos:** https://nishidinha.github.io/ponto-claro/registrar.html

Ambos os links abrem sem login ou senha. No segundo é possível registrar saída, modificar previsão e registrar retorno. A previsão não altera o cálculo. O tempo real fora do escritório (além de 1h por dia) é acrescido ao horário padrão das 17:00.

Os horários efetivos vêm do servidor Supabase e são compartilhados entre navegadores. A leitura pública da tabela `pausas` é permitida por RLS. Modificações diretas à tabela estão bloqueadas; as três funções RPC públicas alteram apenas as operações disponíveis no painel. O registro conta com histórico de cada movimentação.

**AVISO DE SEGURANÇA:** sem chave nem autenticação, QUALQUER PESSOA que conhecer o endereço de registro (ou as chamadas públicas do backend) também pode registrar horários. Não use como controle formal de ponto ou informação confidencial. Se quiser impedir que terceiros alterem os registros, será necessário implementar alguma autenticação.

As funções antigas com senha/chave foram removidas, assim como a tabela que guardava seu hash. A chave pública de acesso ao Supabase continua em `config.js` e não é segredo.

GitHub Pages: a configuração do Pages não foi verificada por esta integração. Se o endereço não abrir, ative **Settings > Pages > Deploy from a branch > main > / (root)** no repositório `Nishidinha/nishidinha.github.io`.
