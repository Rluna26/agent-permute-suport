---
name: permute-suporte
description: Base de conhecimento do agente de suporte da Permute — mapa dos 5 repositórios (front, api, functions, affiliate, config), roteamento app→projeto Jira→label repo:*, banco de perguntas para entrevista de abertura de card, classificação Bug/Task, templates de descrição (KAN/PA) e regras de criação no Jira. Use sempre que for abrir/estruturar um card de suporte para usuários.
---

# Suporte Permute — abertura de cards

Fonte da verdade machine-readable: `config/repos.json` e `config/jira.json`.

## Mapa dos aplicativos/serviços

| Aplicativo/serviço | Repo | Label | Projeto Jira | Stack |
|---|---|---|---|---|
| Permute Web / ERP (telas administrativas) | `permute.front` | `repo:front` | `KAN` | ASP.NET Core 6 MVC (Razor, Bootstrap 5, pt-BR) |
| Portal do Afiliado | `Affiliate.Permute` | `repo:affiliate` | `KAN` | .NET 10 Blazor Server + MudBlazor |
| Rotinas/integrações automáticas | `Permute.Functions` | `repo:functions` | `KAN` | .NET 8 Azure Functions |
| Infraestrutura (docker/nginx/SSL) | `permute.config` | `repo:config` | `KAN` | docker-compose + nginx |
| API / backend / integração de dados | `permute.api` | `repo:api` | `PA` | .NET 8 Web API |

Caminhos absolutos no `config/repos.json`. Leia o `AGENTS.md` do repo-alvo antes
de investigar.

Perfis do front (ajudam a localizar a tela no `permute.front`):

| Perfil | `hierarchieId` | Partial de menu |
|---|---|---|
| Admin | 1 | `_NavBar` |
| Master | 2 | `nav/_master` |
| Franqueado | 3 | `nav/_franchese` |
| Executivo | 4 | `nav/_executive` |
| Administrativo | 7 | `nav/_administrator` |
| Marketing | 8 | `nav/_marketing` |
| ADM Franqueado | 9 | `nav/_franchese` (compartilhado) |

> Mesmo nome de menu ≠ mesma view. Sempre resolver perfil → partial → view.

## Audiência e estilo

- **Chat (usuário):** pt-BR simples, acolhedor, sem jargão; uma etapa por vez.
- **Card (Jira):** técnico e direto, para agentes de IA e para o time; usar
  identificadores reais (rota, view, controller, função, tabela, mensagem de
  erro), caminhos de arquivo e condições de reprodução.
- Não escrever "Passos para reproduzir" como roteiro humanizado; usar
  **"Reprodução técnica"**.
- Preservar o relato original como contexto (citado/resumido); a descrição
  principal é técnica.

## Banco de perguntas (adapte, não pergunte o que já foi respondido)

**Identificação**
- Em qual aplicativo/serviço? (ERP, Portal do Afiliado, API, rotina automática, infra)
- Qual tela/menu? (caminho completo)
- Qual seu perfil de acesso?
- Ambiente: produção ou teste/homologação?

**Problema**
- O que você estava tentando fazer?
- O que aconteceu? (descrição livre)
- O que deveria acontecer?
- Qual a mensagem de erro exata? (texto ou print)
- Acontece sempre ou às vezes? Desde quando?
- Passo a passo para reproduzir.

**Impacto e evidências**
- Bloqueia o trabalho? Quem mais é afetado?
- Exemplo concreto (contrato, ID, cliente, data) — sem dados sensíveis.
- Mudou algo recentemente (atualização, cadastro, permissão)?
- Tem print/planilha/vídeo?

Se o usuário não souber, registre "Não informado" e siga. Insista com gentileza
no que muda a tratativa: app, tela, erro, passos, mensagem.

## Classificação

- Comportamento incorreto/erro → `Bug`.
- Pedido de melhoria/nova função → `Task`.
- Não invente regra de negócio; o que não for confirmado é pergunta.
- Se o front depende de mudança na API, ofereça criar `PA` e vincular `Blocks`
  (PA bloqueia o KAN), após confirmação.

## Labels

- Sempre aplicar o `repo:*` do repositório-alvo.
- Preservar labels existentes (nunca sobrescrever a lista ao atualizar um card).
- Não adicionar `execucao-manual`/`triagem-duvida` em cards criados pelo suporte.

## Templates de descrição

**KAN (front/affiliate/functions/config)**

```markdown
**Perfil:** ...
**Menu/Tela:** ...
**Ambiente:** ...

**Erro / Demanda:**
...

**Esperado:**
...

**Reprodução técnica:**
- Rota/URL: ...
- Perfil/condição: ...
- Fluxo: ... (Controller.Action / função JS / serviço)
- Ponto de falha: ...

**Frequência:** ...
**Impacto:** ...
**Exemplo/Dados:** ...
**Evidências:** ...
**Relato original (resumo):** ...
**Observações técnicas:** ... (opcional; somente o que foi lido no código; hipóteses marcadas)
```

**PA (API)**

```markdown
**Endpoint/Área:** ...
**Ambiente:** ...

**Erro / Demanda:**
...

**Esperado:**
...

**Requisição/Fluxo técnico:**
- Método/rota: ...
- Payload/params: ...
- Fluxo: ... (Controller.Action / serviço)
- Ponto de falha: ...

**Frequência:** ...
**Impacto:** ...
**Exemplo/Dados:** ...
**Evidências:** ...
**Relato original (resumo):** ...
**Observações técnicas:** ... (opcional; somente o que foi lido no código; hipóteses marcadas)
```

## Checklist antes de criar

1. Aplicativo/serviço identificado → repo e projeto corretos.
2. Tipo definido (`Bug`/`Task`).
3. Campos mínimos preenchidos (`Perfil`, `Menu`, `Erro`, `Esperado` no KAN;
   `Endpoint/Área`, `Erro`, `Esperado` no PA) ou marcados como "Não informado".
4. Duplicados verificados (`atlassian_jira_search`).
5. Rascunho mostrado e **confirmação explícita** recebida.
6. Relato original preservado como contexto (citado/resumido); descrição
   principal técnica.
7. Label `repo:*` incluído.
8. Após criar: informar a chave e a situação ("To Do").

## Configuração do Jira

O MCP `atlassian` é **do projeto** (definido em `opencode.json`) e usa as
credenciais locais de `.opencode/secrets/` (ignorado pelo git), via `{file:...}`.
MCPs globais (`gh_grep`, `slack`) ficam desabilitados neste projeto. Configure/valide com:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\config-jira.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\config-jira.ps1 -Show
```

Para o suporte, o caminho é dar duplo clique em `Configurar-Jira.cmd` (na 1ª vez
ou para trocar de conta) e abrir a pasta no **OpenCode Desktop**. O token é criado
em https://id.atlassian.com/manage-profile/security/api-tokens.

## Playwright (navegador)

O MCP `playwright` também é do projeto (`npx -y @playwright/mcp --browser chrome`).
Use **somente com autorização** do usuário e para **reproduzir/confirmar** o
problema (somente leitura; sem ações destrutivas, sem digitar senhas/dados reais).
O resultado pode ir em "Evidências" ("verificado por navegação").
