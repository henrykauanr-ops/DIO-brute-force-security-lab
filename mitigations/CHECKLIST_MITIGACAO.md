# Checklist de Mitigação e Prevenção

Medidas recomendadas para defender ambientes reais contra ataques de força bruta e *password spraying*:

## 1. Controles Gerais de Autenticação
- [ ] **Autenticação Multifator (MFA):** Impede o acesso mesmo que a senha seja comprometida.
- [ ] **Política de Senhas Fortes:** Exigir comprimento mínimo (12+ caracteres), bloqueio de senhas comuns/vazadas (ex.: listas Have I Been Pwned) e proibição de senhas padrão de fábrica (`msfadmin`, `admin`, `root`).
- [ ] **Bloqueio de Conta (Account Lockout) + Rate Limiting:** Limitar tentativas por usuário e por IP, combinando com atraso progressivo (*exponential backoff*).

## 2. Serviço FTP (Porta 21)
- [ ] Substituir **FTP** por **SFTP** (sobre SSH) ou **FTPS** (TLS), pois o FTP trafega credenciais e dados em texto claro.
- [ ] Desabilitar login anônimo (`anonymous_enable=NO` no `vsftpd.conf`).
- [ ] Proteger o serviço com **Fail2Ban** (veja `fail2ban-jail.local`).

## 3. Aplicações Web (DVWA / Formulários de Login)
- [ ] Implementar **Rate Limiting** no servidor web / WAF / reverse proxy (ex.: Nginx `limit_req`).
- [ ] Utilizar **CAPTCHA** após N tentativas malsucedidas.
- [ ] Garantir proteção contra **CSRF** (tokens anti-CSRF validados no servidor) e usar `HttpOnly` + `Secure` + `SameSite` nos cookies de sessão.
- [ ] Nunca retornar mensagens de erro genéricas diferentes para usuário inexistente vs. senha incorreta (prevenção de enumeração de usuários).

## 4. Serviço SMB (Portas 139/445)
- [ ] Desabilitar **SMBv1** (`server min protocol = SMB2`).
- [ ] Habilitar **SMB Signing** obrigatório (`server signing = mandatory`).
- [ ] Bloquear acesso anônimo (`restrict anonymous = 2`) para impedir enumeração com ferramentas como `enum4linux`.
- [ ] Restringir portas 139/445 no firewall para apenas sub-redes internas confiáveis (nunca expor SMB diretamente à internet).
