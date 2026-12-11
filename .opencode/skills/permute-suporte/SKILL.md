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

Caminhos absolutos no `config/repos.json` são **referência**. Na máquina do
suporte **não há código dos repositórios**: use o mapa só para rotear
(app → repo → projeto → label). **Nunca** tente ler `AGENTS.md`, código ou build.

Perfis do front (ajudam a localizar a tela no `permute.front`):

| Perfil | `hierarchieId` | Partial de menu | Consulta (perfil) |
|---|---|---|---|
| Admin | 1 | `_NavBar` | `docs/front-map/admin.md` |
| Master | 2 | `nav/_master` | `docs/front-map/master.md` |
| Franqueado | 3 | `nav/_franchese` | `docs/front-map/franqueado.md` |
| Executivo | 4 | `nav/_executive` | `docs/front-map/executivo.md` |
| Administrativo | 7 | `nav/_administrator` | `docs/front-map/administrativo.md` |
| Marketing | 8 | `nav/_marketing` | `docs/front-map/marketing.md` |
| ADM Franqueado | 9 | `nav/_franchese` (compartilhado) | `docs/front-map/adm-franqueado.md` |

> Mesmo nome de menu ≠ mesma view. Sempre resolver perfil → partial → view.

## Mapa de telas do front (fonte local)

Arquivos no projeto de suporte (gerados do `permute.front`):
- `docs/front-map/<perfil>.md` — **por perfil** (use este primeiro).
- `docs/front-map.md` — visão geral (todos os perfis + telas/controllers).
- `config/front-map.json` — machine-readable (`profiles`, `controllers`,
  `screens`).
- `scripts/refresh-front-map.ps1` — regenera o mapa (na máquina de dev).

Origem de cada menu: **Admin** em `Views/Shared/_NavBar.cshtml`; os demais em
`Views/Shared/nav/*.cshtml`; **ADM Franqueado** compartilha `_franchese.cshtml`
com Franqueado.

Como consultar (nesta ordem):
1. Identifique o **perfil** do usuário (pergunte se não souber).
2. Abra/`grep` o arquivo do perfil na tabela acima pelo **nome do menu** ou URL.
3. Use o `Caminho completo` + `controller/action` para **confirmar** com o
   usuário (ex.: "É em Relatórios > Contratos?").
4. Se não achar, use `docs/front-map.md` (visão geral) ou confirme perfil/menu.
- **Não** carregue o JSON inteiro: faça busca pontual e leia só o trecho.
- O mapa é referência local (não é código).
- Para atualizar: `scripts/refresh-front-map.ps1` (na máquina de dev com o
  `permute.front`).

## Audiência e estilo

- **Chat (usuário):** pt-BR simples, acolhedor, sem jargão; uma etapa por vez.
- **Card (Jira):** técnico e direto, usando **os dados que o usuário forneceu**
  (tela/URL, perfil, passos, mensagem exata, dados de exemplo, horário, browser).
- **Não invente** rota/controller/view/arquivo/função: sem código local, descreva
  o comportamento observado.
- Usar **"Reprodução (informada pelo usuário)"**, com passos concretos.
- Preservar o relato original como contexto (citado/resumido).
- O que faltar vira "Não informado".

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

**Detalhes técnicos (quando souber)**
- URL da tela (barra de endereço), sem dados sensíveis.
- Nome exato do botão/campo/aba.
- Valores informados/selecionados (tipo, status, data, filtro).
- Navegador/dispositivo.
- Horário e se consegue reproduzir.
- API: operação, método/rota, payload, resposta/status, correlation/timestamp.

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
**URL (se informada):** ...
**Ambiente:** ...

**Erro / Demanda:**
...

**Esperado:**
...

**Reprodução (informada pelo usuário):**
1. ...

- **Onde falha:** ...
- **Mensagem de erro:** ... (texto exato, se houver)
- **Navegador/Dispositivo:** ... (se informado)

**Frequência:** ...
**Impacto:** ...
**Exemplo/Dados:** ...
**Evidências:** ...
**Relato original (resumo):** ...
**Observações:** ... (opcional; somente o que o usuário informou; hipóteses marcadas como "Premissa")
```

**PA (API)**

```markdown
**Endpoint/Área:** ...
**Ambiente:** ...

**Erro / Demanda:**
...

**Esperado:**
...

**Requisição/Fluxo (informado pelo usuário):**
- **Operação/ação:** ...
- **Método/rota:** ... (se souber)
- **Payload/params:** ... (se souber)
- **Resposta/status:** ... (se souber)
- **Correlation/timestamp:** ... (se souber)
- **Ponto de falha:** ...

**Frequência:** ...
**Impacto:** ...
**Exemplo/Dados:** ...
**Evidências:** ...
**Relato original (resumo):** ...
**Observações:** ... (opcional; somente o que o usuário informou; hipóteses marcadas como "Premissa")
```

## Checklist antes de criar

1. **Sem código local:** não tente acessar repositórios (`C:\Users\rluna\develop`).
2. Aplicativo/serviço identificado → repo e projeto corretos.
3. Tipo definido (`Bug`/`Task`).
4. Campos essenciais preenchidos (`Perfil`, `Menu`, `Erro`, `Esperado` no KAN;
   `Endpoint/Área`, `Erro`, `Esperado` no PA) ou "Não informado".
5. Passos, mensagem de erro e exemplo concreto coletados (ou "Não informado").
6. Duplicados verificados (`atlassian_jira_search`).
7. Rascunho mostrado e **confirmação explícita** recebida.
8. Relato original preservado; descrição técnica baseada **só** no que foi informado.
9. Label `repo:*` incluído.
10. Após criar: informar a chave e a situação ("To Do").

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
