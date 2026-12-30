# Ajude um Focinho

Aplicacao completa de vaquinha online para animais abandonados, criada com React, Vite, Node.js, Express e SQLite local.

## Executar no Windows

1. Instale Node.js 20 ou superior.
2. Execute `iniciar.bat`.
3. Configure o arquivo `.env`.
4. Acesse `http://localhost:5173`.

Para executar manualmente:

```bat
npm install
copy .env.example .env
npm run dev
```

O frontend roda em `http://localhost:5173` e o backend em `http://localhost:3001`.

## Configuracao da AmploPay

Preencha no `.env`:

- `AMPL0PAY_PUBLIC_KEY`
- `AMPL0PAY_SECRET_KEY`

Nunca coloque a chave secreta em arquivos do frontend. O backend envia as duas credenciais no cabecalho da API.

## Pagamentos

Cada pedido recebe um identificador `FOCINHO-...` unico. O backend cria o Pix pela AmploPay e retorna o QR Code recebido em `pix.image` ou gera uma imagem local a partir de `pix.code`.

## Banco de dados

O ambiente local usa SQLite em `data/campaign.db`. O arquivo `server/schema.sql` contem um esquema PostgreSQL equivalente para implantacoes que usem um banco gerenciado.

Dados guardados: identificador, identificacao da transacao, valor, nome, e-mail, telefone opcional, codigo Pix, validade e status. Senhas administrativas nao ficam no banco.

## Administracao

Configure em `.env`:

- `ADMIN_EMAIL`
- `ADMIN_PASSWORD`
- `JWT_SECRET`

O painel fica em `/admin`.

## Transparencia

Nao existem instituicoes parceiras, resgatados ou comprovantes ficticios no projeto. Utilize o painel para informar o organizador real, finalidade, formas de uso dos recursos, prestacao de contas, contato, privacidade e termos.

## Testes

Os testes verificam identificadores, comunicacao com o gateway usando mock local, QR Code, Pix copia e cola por resposta do gateway, assinatura HMAC e classificacao de status. Nao aprovam pagamentos automaticamente em producao.

```bat
npm test
npm run build
```
