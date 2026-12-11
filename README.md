# agent-permute-suport

Agente de **suporte** da Permute: conversa com o usuário em linguagem simples,
reúne o máximo de detalhes de um problema/demanda e **cria o card no Jira**
(KAN/PA) com o template e o label `repo:*` corretos.

Não altera código. Para correção/implementação, use o `agent-permute`.

Todos os MCPs são **do projeto** (definidos em `opencode.json`):
- `atlassian` — Jira (obrigatório para criar cards).
- `playwright` — navegador, para reproduzir/confirmar um problema (opcional).
- `context7` — documentação sob demanda (só o tópico necessário, economiza contexto).
- `gh_grep` e `slack` ficam **desabilitados** (não se usa MCP global).

Há ainda ajustes de economia de contexto no `opencode.json`: `compaction`
automática e `tool_output` limitado (500 linhas / 20 KB).

## Para o suporte (uso no OpenCode Desktop)

1. **(Uma vez) Configure o Jira:** dê **duplo clique em `Configurar-Jira.cmd`**.
   Ele pede a URL, o e-mail e o API Token da sua conta e salva em
   `.opencode/secrets/` (local, fora do git).
2. Abra a pasta deste projeto no **OpenCode Desktop**.
3. O agente **`suporte`** já vem selecionado. Conte o problema (ou use
   `/novo-card`).
4. O agente pergunta em blocos curtos, monta o rascunho e **só cria o card depois
   da sua confirmação**. Ao final informa a chave (ex.: `KAN-123`).
5. Se precisar **ver a tela** para descrever melhor o problema, o agente pode usar
   o Playwright (com sua autorização).

> Se a pasta `.opencode/secrets/` não existir (por exemplo, em um clone novo),
> rode `Configurar-Jira.cmd` **antes** de abrir o projeto no Desktop — ele cria os
> arquivos que o `opencode.json` lê.
>
> Para trocar de conta/credencial, repita o passo 1 e reabra o projeto no Desktop.

## Pré-requisitos

- **OpenCode Desktop** instalado.
- [`uv`/`uvx`](https://docs.astral.sh/uv/) no PATH (usado pelo `mcp-atlassian`).
- **Node.js/npx** no PATH (usado pelo Playwright MCP).
- Conta no Jira da Permute + API token
  (https://id.atlassian.com/manage-profile/security/api-tokens).

## Configurar/reconfigurar o Jira (administrador)

```powershell
# grava URL, e-mail e token em .opencode/secrets/ (nao versionado)
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\config-jira.ps1

# conferir (token mascarado)
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\config-jira.ps1 -Show
```

O script valida as credenciais contra o Jira e grava três arquivos em
`.opencode/secrets/` (`jira-url`, `jira-username`, `jira-token`), lidos pelo
`opencode.json` via `{file:...}`. Nada de token entra no repositório.

## Estrutura

```text
Configurar-Jira.cmd       configurar/reconfigurar o Jira (duplo clique)
Abrir-Suporte.cmd         opcional: abrir via opencode CLI (se existir)
AGENTS.md                 manual operacional do agente
opencode.json             config do opencode (agente suporte + MCPs do projeto)
config/repos.json         mapa dos 5 repositorios (paths, Jira, stack)
config/jira.json          projetos, tipos de issue, URL padrao do Jira
scripts/config-jira.ps1   configura/valida o acesso ao Jira (grava .opencode/secrets/)
scripts/abrir-suporte.ps1 abre o opencode CLI com o projeto (opcional)
.opencode/agent/suporte.md      agente principal (entrevista guiada)
.opencode/command/novo-card.md        /novo-card
.opencode/command/configurar-jira.md  /configurar-jira
.opencode/skills/permute-suporte/SKILL.md  base de conhecimento
.opencode/skills/contexto-enxuto/SKILL.md  economia de tokens/contexto
.opencode/secrets/        credenciais locais (IGNORADO pelo git)
```

## Observações

- MCPs globais: apenas `gh_grep` e `slack` são desabilitados aqui; `atlassian` e
  `playwright` são definidos pelo projeto. Se um novo MCP global existir na
  máquina, adicione `"enabled": false` para ele em `opencode.json`.
- Se o `uvx`/`mcp-atlassian` ou o `npx`/Playwright não estiverem disponíveis, o
  respectivo MCP não inicia; o `atlassian` é o essencial.
- Nunca commite tokens/segredos. `.opencode/secrets/` está no `.gitignore`.
