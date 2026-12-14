# Capturas de Tela (Evidências do Laboratório)

Evidências capturadas durante a execução do laboratório entre **Kali Linux** e **Metasploitable 2 / DVWA** no VirtualBox:

- `01-lab-virtualbox-nmap.jpg` — VMs em execução no VirtualBox (Host-Only) e varredura Nmap identificando FTP (21), SSH (22), HTTP (80) e SMB (139/445).
- `02-medusa-ftp.jpg` — Execução do Medusa no módulo `ftp` encontrando a credencial `msfadmin:msfadmin`.
- `03-ftp-validacao.jpg` — Validação do acesso FTP com `ftp 192.168.56.102` (`230 Login successful`).
- `04-dvwa-login-devtools.png` — Inspeção da tela de login do DVWA e requisições na aba *Network* do DevTools.
- `05-dvwa-autenticado.jpg` — Sessão autenticada no DVWA (`Você fez login como 'admin'`).
- `06-smb-enum4linux.jpg` — Enumeração SMB com `enum4linux` identificando `WORKGROUP`, `METASPLOITABLE` e sessão nula.
- `07-medusa-smb-spray.jpg` — Execução de *password spraying* com Medusa (`-M smbnt`) encontrando `msfadmin:msfadmin` com acesso a `ADMIN$`.
- `08-smb-validacao.jpg` — Validação de acesso aos compartilhamentos SMB com `smbclient -L //192.168.56.102 -U msfadmin`.
