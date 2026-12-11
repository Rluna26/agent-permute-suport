# agent-permute-suport

Agente de **suporte** da Permute: conversa com o usuário em linguagem simples,
reúne o máximo de detalhes de um problema/demanda e **cria o card no Jira**
(KAN/PA) com o template e o label `repo:*` corretos. A conversa no chat é simples
e acolhedora; o card é técnico e direto, pensado para agentes de IA e para o time.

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
   O retorno no chat é simples; o card é técnico e direto (para agentes de IA).
5. Se precisar **ver a tela** para descrever melhor o problema, o agente pode usar
   o Playwright (com sua autorização).

> Na máquina do suporte **não há código dos projetos**: o agente **não inspeciona
> repositórios**. Por isso ele faz perguntas detalhadas e pede evidências (print,
> mensagem de erro, URL, passos, dados de exemplo) para o card ficar completo.

> Se a pasta `.opencode/secrets/` não existir (por exemplo, em um clone novo),
> rode `Configurar-Jira.cmd` **antes** de abrir o projeto no Desktop — ele cria os
> arquivos que o `opencode.json` lê.
>
> Para trocar de conta/credencial, repita o passo 1 e reabra o projeto no Desktop.

## Desenvolvimento / teste local (dev)

Para testar o fluxo **sem criar cards reais no Jira**:

- **OpenCode Desktop:** selecione o agente **`suporte-dev`** (ou use
  `/novo-card-dev`).
- **CLI:** duplo clique em `Abrir-Suporte-Dev.cmd` (ou
  `scripts/abrir-suporte.ps1 -Agent suporte-dev`).

Comportamento (definido em `config/dev.json`):
- `dryRun: true` (padrão): **não cria/altera/comenta** nada; ao final mostra a
  **"Prévia do card (DEV)"** com o payload que seria enviado ao Jira.
- Nunca cria em `KAN`/`PA` no modo dev.
- Leitura no Jira (`search`/`get`) é permitida para testar a checagem de
  duplicados.
- **Sandbox opcional:** preencha `testProject` (ex.: projeto de teste) e mude
  `dryRun` para `false`; então ele cria **somente** nesse projeto, com o prefixo
  `[TESTE] ` e os labels `teste`/`dev`.
- As ferramentas de escrita do Jira ficam **bloqueadas por permissão** no agente
  dev (mesmo que algo dê errado, não escreve em produção).

## Mapa de telas (Permute Web)

O agente usa o mapa **por perfil** para confirmar **perfil → menu → tela**
(controller/action/view) antes de perguntar/classificar:

- `docs/front-map/<perfil>.md` — por perfil (`admin`, `master`, `franqueado`,
  `executivo`, `administrativo`, `marketing`, `adm-franqueado`).
- `docs/front-map.md` — visão geral (todos os perfis + telas/controllers).
- `config/front-map.json` — dados completos (machine-readable).

Fluxo: identifique o perfil → abra/grep o arquivo do perfil pelo menu → confirme o
caminho completo com o usuário. O mapa é uma referência local — não é acesso ao
código.

Para (re)gerar (na máquina de dev que tem o `permute.front`):

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\refresh-front-map.ps1
# ou: -Repo C:\caminho\do\permute.front
```

Saída: `config/front-map.json`, `docs/front-map.md` e `docs/front-map/<perfil>.md`.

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
Abrir-Suporte-Dev.cmd     abrir em modo desenvolvimento (dry-run) via CLI
Abrir-Suporte.cmd         opcional: abrir via opencode CLI (se existir)
AGENTS.md                 manual operacional do agente
opencode.json             config do opencode (agente suporte + MCPs do projeto)
config/repos.json         mapa dos 5 repositorios (paths, Jira, stack)
config/jira.json          projetos, tipos de issue, URL padrao do Jira
config/dev.json           regras do modo desenvolvimento (dry-run/sandbox)
config/front-map.json     mapa de menus/telas do Permute Web (gerado)
docs/front-map.md         visao geral do mapa do front
docs/front-map/           mapa por perfil (admin.md, master.md, ...)
scripts/refresh-front-map.ps1  regenera o mapa a partir do permute.front
scripts/config-jira.ps1   configura/valida o acesso ao Jira (grava .opencode/secrets/)
scripts/abrir-suporte.ps1 abre o opencode CLI com o projeto (opcional)
.opencode/agent/suporte.md      agente principal (entrevista guiada)
.opencode/agent/suporte-dev.md  agente de desenvolvimento (dry-run)
.opencode/command/novo-card.md        /novo-card
.opencode/command/novo-card-dev.md    /novo-card-dev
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
