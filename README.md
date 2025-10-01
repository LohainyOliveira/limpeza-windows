# Limpeza Windows

Este repositório contém um **script em batch** para automatizar a limpeza de arquivos temporários e cache do Windows Update.

## Como funciona
- Deleta arquivos temporários do usuário (`%TEMP%`) e do sistema (`C:\Windows\Temp`)
- Para os serviços de atualização (`wuauserv` e `bits`) para limpar o cache do Windows Update
- Remove a pasta `SoftwareDistribution` e reinicia os serviços
- Mantém o computador mais rápido e organizado

## ⚠️ Avisos de segurança
- Execute **somente se souber o que está fazendo**
- Pode deletar arquivos importantes se usado incorretamente
- Recomenda-se **testar em uma máquina virtual** antes

## Uso
1. Clone o repositório:
2. Execute o arquivo .bat como administrador
3. Só aguardar a finalização da empresa
