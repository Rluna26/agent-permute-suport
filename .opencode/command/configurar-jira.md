---
description: Verifica/orienta a configuração do acesso ao Jira (MCP atlassian do projeto) usada por este agente
agent: suporte
model: opencode/big-pickle
---

Ajude o usuário a configurar (ou conferir) o acesso ao Jira usado por este agente
(o MCP é do próprio projeto, salvo em `.opencode/secrets/`).

1. Rode `powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\config-jira.ps1 -Show`
   para exibir o status atual (URL, usuário e token mascarado).
2. Se não estiver configurado, oriente a dar **duplo clique em
   `Configurar-Jira.cmd`** (na pasta do projeto) e, em seguida, **reabrir o
   projeto no OpenCode Desktop**. Alternativa manual:
   `powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\config-jira.ps1`.
   Serão pedidos: URL do Jira, e-mail e API Token
   (criado em https://id.atlassian.com/manage-profile/security/api-tokens).
3. Explique em linguagem simples, sem expor o token. Nunca peça senha.
