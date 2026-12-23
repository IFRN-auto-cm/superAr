# superAr

O projeto SuperAr possui dois submódulos sendo eles: [superAr_frontEnd](https://github.com/IFRN-auto-cm/superAr-backEnd) e o [superAr_backEnd](https://github.com/IFRN-auto-cm/superAr-frontEnd).

Portanto, para clonar o projeto trazendo os submódulos é necessário executar o comando:
```
git clone --recurse-submodules
```

Por causa dos submódulos existem 3 repositórios: superar, [superAr_frontEnd](https://github.com/IFRN-auto-cm/superAr-backEnd) e [superAr_backEnd](https://github.com/IFRN-auto-cm/superAr-frontEnd). O desenvolvimento está restrito aos repositórios [superAr_frontEnd](https://github.com/IFRN-auto-cm/superAr-backEnd) e [superAr_backEnd](https://github.com/IFRN-auto-cm/superAr-frontEnd) e, portanto, os commits e pushes deverão ser realizados dentro da pasta/repositorio dos submódulos

Como boa prática de projeto os desenvolvedores deverão fazer commits, push e merges para o branch master somente ao ter versões funcionais dos códigos. Enquanto o código estiver em desenvolvimento ou testes, os desenvolvedores deverão utilizar o branch desenvolvimento ou outros branchs. Por tanto após baixar o repo é interessante mudar para o branch de desenvolvimento para começar o trabalho.

Para trocar de um branch para o branch de desenvolvimento se utiliza o comando:

```
git checkout desenvolvimento
```

## Acesso por HTTPS

Todo acesso pelo navegador é criptografado (HTTPS). Em desenvolvimento, o serviço `proxy`
(nginx, pasta `proxy/`) é a única entrada:

- `https://localhost` → frontend; `/api/` → API Flask; `/socket.io/` → Socket.IO.
- `http://localhost` apenas redireciona para HTTPS.
- O frontend não publica mais a porta 3000, e a API só aceita a porta 5000 a partir da própria
  máquina (`127.0.0.1`), para depuração.
- Na primeira execução é gerado um certificado autoassinado em `proxy/certs/` (ignorado pelo git).
  O navegador mostrará um aviso; para evitá-lo, importe `proxy/certs/superar.crt` como autoridade
  confiável. Para acessar de outra máquina, informe o IP/nome em `PROXY_HOSTNAMES`, apague
  `proxy/certs/` e reinicie o proxy (`docker compose -f docker-compose.dev.yml up -d --force-recreate proxy`).
- No `.env`, use `REACT_APP_DATABASE_URL=/api` e `REACT_APP_SOCKET_URL=/monitoramento`.

Em produção o nginx do frontend escuta na 443 (a 80 redireciona) com HSTS. Coloque o certificado
do servidor (`fullchain.pem` e `privkey.pem`) na pasta indicada por `TLS_CERT_DIR` (padrão `./certs`).
