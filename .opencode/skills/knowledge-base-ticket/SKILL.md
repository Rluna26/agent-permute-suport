---
name: knowledge-base-ticket
description: Coleta os dados no ERP (via navegador Playwright, com login manual do usuário) e monta um card de Jira com todas as informações e instruções necessárias para o time criar/atualizar um tema da Base de Conhecimento do permute.front. Use quando o usuário quiser documentar um fluxo do ERP para a Base de Conhecimento. Não altera código nem cria o tema diretamente; apenas coleta, organiza e cria o card no Jira após confirmação.
---

# Base de Conhecimento — coleta de dados para card no Jira

Esta skill complementa `AGENTS.md` e a skill `permute-suporte`. O agente de
suporte **não tem acesso ao código** dos repositórios: ele observa o ERP pelo
navegador, entrevista o usuário e abre o card no Jira com todas as instruções
para o time/agente de desenvolvimento criar ou atualizar o tema da Base de
Conhecimento no `permute.front`.

## Regras obrigatórias

- **Nunca** tentar ler código, repositórios (`C:\Users\rluna\develop`), rodar
  build ou editar arquivos.
- **Nunca** pedir senha no chat e **nunca** tentar burlar login/Turnstile/2FA.
  O usuário faz o login manualmente no navegador aberto.
- **Nunca** inventar regra de negócio, nome de campo, botão ou procedimento. Se
  houver qualquer dúvida sobre campo, tela ou fluxo, **pare e pergunte ao
  usuário** antes de continuar.
- Antes de executar ação com efeito real no ERP (salvar, excluir, gerar senha,
  pagar, alterar cadastro etc.), confirmar com o usuário. Preferir apenas
  leitura e dados de teste.
- **Nunca** criar o card no Jira sem mostrar o rascunho e receber confirmação
  explícita do usuário.
- **Não perguntar quais dados mascarar:** os dados sensíveis conhecidos devem
  ser sempre mascarados/protegidos: nomes de pessoas/afiliados/compradores/vendedores,
  saldo/valores financeiros, CPF/CNPJ, e-mail, telefone, tokens e senhas.

## Fluxo da skill

### 1. Abrir o navegador e aguardar o login

1. Abrir o navegador controlado (MCP Playwright) já na URL:
   `https://erp.permute.com.br`
2. Pedir ao usuário para fazer o login manualmente na janela aberta (incluindo
   Turnstile/2FA, se aparecer) e avisar quando estiver logado.
3. **Parar e aguardar a confirmação** do usuário. Não navegar nem coletar dados
   antes do login.

### 2. Perguntar o que deve ser documentado

Com o login confirmado, perguntar de forma objetiva (uma etapa/bloco curto por
vez, sem repetir o que já foi respondido):

1. Qual **tela/menu** deve ser documentada? Qual é o **caminho completo no menu**
   a partir do Dashboard (ex.: `Cadastro > Afiliado`)?
2. É para **criar um novo tema** ou **atualizar um tema existente**? Se for
   atualização, qual título/slug (ou como o usuário reconhece o tema)?
3. Qual é o **procedimento** que deve ser realizado, passo a passo, e qual é o
   **resultado esperado** ao final?
4. Qual **perfil de acesso** deve ser usado na documentação e qual
   usuário/dados de teste podem ser usados?
5. Qual **título, categoria e resumo curto** o tema deve ter (se o usuário não
   tiver, o agente pode sugerir e pedir confirmação).
6. Se há preferência de ícone/ordem ou se o agente pode sugerir.
7. Se devem ser usados prints já existentes ou se o agente deve capturar as
   telas pelo navegador.

Se faltar alguma informação essencial, perguntar antes de agir.

### 3. Navegar pelo ERP e coletar as informações

1. Navegar pelo menu informado usando o MCP Playwright (somente leitura sempre
   que possível), lendo os nomes exatos de menus, botões, campos, abas, filtros
   e mensagens exibidas na tela.
2. Confirmar com o usuário se cada tela/ação encontrada corresponde ao esperado.
   Se a tela divergir das instruções ou houver dúvida sobre campo/procedimento,
   **parar e perguntar**.
3. Coletar o passo a passo exato, incluindo:
   - caminho do menu;
   - campos/selects/abas e valores que devem ser preenchidos/selecionados;
   - botões clicados;
   - o que acontece após cada ação;
   - resultado esperado;
   - dicas, alertas, restrições e erros comuns.
4. Capturar prints das telas relevantes quando autorizado/solicitado
   (`playwright_browser_take_screenshot`), mantendo arquivos em pasta temporária
   local. Em prints, orientar/registrar a necessidade de mascarar os dados
   sensíveis conhecidos (não perguntar quais são).
5. Se for uma ação com efeito real, confirmar com o usuário antes de executar.

### 4. Montar o card de Jira

O card é uma **Task** no projeto **KAN**, label **`repo:front`**, com o resumo:

```text
[Base de Conhecimento] <título do tema>
```

Antes de criar, verificar duplicados com `atlassian_jira_search` (KAN,
`repo:front`, título/palavras-chave do tema). Mostrar o rascunho ao usuário e
pedir **confirmação explícita** antes de usar
`atlassian_jira_create_issue`.

Template de descrição do card (preencher com o que foi observado/informado;
o que não existir vira `Não informado`):

```markdown
**Tipo de demanda:** Documentação — Base de Conhecimento
**Ação no tema:** Criar novo tema | Atualizar tema existente
**Tema existente (se atualização):** <título/slug ou "Não se aplica">
**Título do tema:** ...
**Categoria:** ...
**Resumo curto:** ...
**Ícone sugerido:** ... (opcional)
**Ordem sugerida:** ... (opcional)

**Objetivo do tema:**
...

**Pré-requisitos:**
- ...

**Perfil destinado / perfil usado na coleta:** ...

**Menu/Tela:** <caminho completo, ex.: Cadastro > Afiliado>
**URL (se informada):** ...
**Ambiente:** <produção/teste/não informado>

**Procedimento passo a passo (validado no ERP):**
1. ...
2. ...

**Campos, botões e abas relevantes:**
- ...

**Resultado esperado:**
...

**Dicas / alertas / boas práticas:**
- ...

**Erros comuns / observações:**
- ...

**Imagens / prints necessários:**
1. <descrição da tela/trecho, em qual passo entra> — [ ] mascarar dados sensíveis
2. ...

**Instruções para criação do tema no permute.front:**
- Criar/atualizar o tema estático na Base de Conhecimento seguindo a skill
  `knowledge-base-docs` do `agent-permute`.
- Enviar/validar as imagens no container Azure Blob `knowledgebase` e referenciar
  no conteúdo com `Alt` e legenda.
- Registrar/atualizar o item em `KnowledgeBaseCatalog` com `Version`, `CreatedAt`
  e `UpdatedAt` (novo tema inicia em `v1`; atualização incrementa a versão e
  atualiza `UpdatedAt`, preservando `CreatedAt`).
- Validar com `dotnet build WebFront.Permute.sln` (0 erros).

**Dados sensíveis a mascarar nos prints:** nomes de pessoas/afiliados/compradores/vendedores,
saldo/valores financeiros, CPF/CNPJ, e-mail, telefone, tokens e senhas.

**Evidências:** <prints/anexos/observações da navegação>
**Relato original (resumo):** ...
**Observações:** ... (opcional; premissas marcadas como "Premissa (a confirmar)")
```

### 5. Após confirmar e criar

1. Criar o card com `atlassian_jira_create_issue`:
   - `project_key`: `KAN`
   - `issue_type`: `Task`
   - `summary`: `[Base de Conhecimento] <título>`
   - descrição conforme o template
   - `additional_fields`: `{"labels": ["repo:front"]}`
2. Se houver prints capturados e o usuário autorizar, anexar ao card criado
   usando o fluxo de anexos do agente (`atlassian_jira_update_issue` com
   `attachments`) — nunca anexar arquivos com segredos.
3. Informar ao usuário, em linguagem simples, a chave do card criado e que ele
   está em "To Do".

## Checklist antes de criar o card

- [ ] Navegador aberto em `https://erp.permute.com.br` e login feito pelo usuário.
- [ ] Tela/menu, perfil, ação (novo/atualizar), passo a passo e resultado esperado coletados.
- [ ] Dúvidas sobre campos/procedimentos resolvidas com o usuário.
- [ ] Título, categoria e resumo definidos.
- [ ] Imagens/prints necessários listados (e capturados/anexados quando aplicável).
- [ ] Texto do card técnico e baseado apenas no que foi observado/informado.
- [ ] Duplicados pesquisados no Jira.
- [ ] Rascunho mostrado e confirmação explícita recebida.
- [ ] Projeto `KAN`, tipo `Task` e label `repo:front`.
