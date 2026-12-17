---
name: knowledge-base-ticket
description: Coleta os dados no ERP (via navegador Playwright, com login manual do usuário) e cria um card no Jira com as informações e instruções necessárias para o time criar/atualizar um tema da Base de Conhecimento do permute.front. Use quando o usuário quiser documentar um fluxo do ERP para a Base de Conhecimento. Não altera código, não cria o tema diretamente e não gerencia cards existentes; apenas coleta, organiza e cria o card no Jira após confirmação, com prints mascarados, específicos (sem menu do ERP) e leves.
---

# Base de Conhecimento — coleta de dados para card no Jira

Esta skill complementa `AGENTS.md`, a skill `permute-suporte` e a skill
`print-seguro`. O agente de suporte **não tem acesso ao código** dos
repositórios: ele observa o ERP pelo navegador, entrevista o usuário e **cria um
card novo no Jira** com as instruções para o time/agente de desenvolvimento
criar ou atualizar o tema da Base de Conhecimento no `permute.front`.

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
- **Não trate cards existentes:** não atualize, comente, transicione nem
  substitua anexos de cards já existentes. Apenas pesquise duplicidade (leitura)
  e crie um card novo após confirmação.
- **Não perguntar quais dados mascarar:** os dados sensíveis conhecidos devem
  ser sempre ocultados/mascarados antes de salvar, anexar ou compartilhar:
  nomes de pessoas/afiliados/compradores/vendedores, saldo/valores financeiros,
  CPF/CNPJ, e-mail, telefone, tokens e senhas. Nunca incluir senhas, tokens,
  segredos, `appsettings*`, `.env` ou chaves.
- **Mascarar antes de capturar:** oculte os dados sensíveis no próprio navegador
  (CSS/overlay/blur/substituição visual via `playwright_browser_evaluate`) antes
  do print, preservando rótulos/cabeçalhos. Se o dado continuar legível, refaça.
- **Prints sem menu do ERP:** o print deve conter **apenas o campo ou a área
  específica** do passo (o mais específico possível), nunca o menu lateral,
  topo, breadcrumb, cabeçalho/rodapé ou a página inteira.
- **Reduzir o tamanho ao máximo:** capturar por elemento (`target`), escala CSS,
  formato leve (`webp`/`jpeg`); se disponível, usar skill de edição/compressão
  de imagens (`image-editing`, `compress-images`) para cortar, converter e
  otimizar sem perder legibilidade.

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

### 3. Checar duplicidade no Jira (somente leitura)

1. Pesquisar com `atlassian_jira_search` no `KAN` por cards relacionados ao
   tema (palavras-chave do título/tela; priorizar
   `labels = "base-de-conhecimento"`), com campos mínimos
   (`summary,status,labels,issuetype`) e limite pequeno.
2. Mostrar ao usuário os cards encontrados (chave, título, status). Se houver
   card muito parecido, perguntar se ele quer mesmo prosseguir criando um novo
   card; **não atualizar nem comentar o card existente**.
3. Se não houver duplicidade relevante, seguir para a coleta.

### 4. Navegar pelo ERP e coletar as informações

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
4. **Capturar prints seguindo a skill `print-seguro`** (quando autorizado):
   - localizar o elemento específico com `playwright_browser_snapshot`;
   - ocultar dados sensíveis na tela via `playwright_browser_evaluate` antes
     da captura;
   - capturar **somente o campo/área específica** com
     `playwright_browser_take_screenshot` usando `target` + `element` e
     `scale: "css"`, em formato leve (`webp`/`jpeg`), **sem `fullPage`** e sem
     incluir o menu do ERP;
   - se o passo tiver áreas separadas, gerar vários prints pequenos;
   - se disponível, usar skill de edição/compressão de imagens para cortar,
     converter e reduzir o tamanho ao máximo mantendo a legibilidade;
   - conferir visualmente cada print (sem dado sensível legível, sem menu, área
     correta e leve) antes de anexar/salvar.
5. Se for uma ação com efeito real, confirmar com o usuário antes de executar.

### 5. Montar o card de Jira

O card é uma **Task** no projeto **KAN**, labels **`repo:front`** e
**`base-de-conhecimento`**, com o resumo:

```text
[Base de Conhecimento] <título do tema>
```

Mostrar o rascunho ao usuário e pedir **confirmação explícita** antes de usar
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
1. <descrição apenas do campo/área específica, em qual passo entra; sem menu do ERP> — [ ] mascarar dados sensíveis e otimizar tamanho
2. ...

**Regras das imagens/prints:**
- Capturar somente o campo/área específica (sem menu lateral, topo, breadcrumb ou página inteira).
- Ocultar dados sensíveis (nomes/afiliados/compradores/vendedores, saldo/valores financeiros, CPF/CNPJ, e-mail, telefone, tokens e senhas) antes de salvar/anexar.
- Reduzir o tamanho ao máximo (recorte justo, escala CSS, WebP/JPEG, compressão) mantendo a legibilidade.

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

### 6. Após confirmar e criar

1. Criar o card com `atlassian_jira_create_issue`:
   - `project_key`: `KAN`
   - `issue_type`: `Task`
   - `summary`: `[Base de Conhecimento] <título>`
   - descrição conforme o template
   - `additional_fields`: `{"labels": ["repo:front", "base-de-conhecimento"]}`
2. Se houver prints capturados, mascarados, específicos e o usuário autorizar,
   anexar ao card criado seguindo o fluxo de anexos do agente — nunca anexar
   arquivos com segredos, com dados sensíveis legíveis ou com o menu do ERP.
3. Informar ao usuário, em linguagem simples, a chave do card criado e que ele
   está em **To Do**. Não atualizar/comentar/transicionar outros cards.

## Checklist antes de criar o card

- [ ] Navegador aberto em `https://erp.permute.com.br` e login feito pelo usuário.
- [ ] Tela/menu, perfil, ação (novo/atualizar), passo a passo e resultado esperado coletados.
- [ ] Dúvidas sobre campos/procedimentos resolvidas com o usuário.
- [ ] Título, categoria e resumo definidos.
- [ ] Duplicidade pesquisada no Jira (somente leitura); nenhum card existente alterado.
- [ ] Prints validados: dados sensíveis mascarados antes da captura, somente campo/área específica, sem menu do ERP, tamanho reduzido.
- [ ] Texto do card técnico e baseado apenas no que foi observado/informado.
- [ ] Rascunho mostrado e confirmação explícita recebida.
- [ ] Projeto `KAN`, tipo `Task` e labels `repo:front` + `base-de-conhecimento`.
- [ ] Chave do card informada ao usuário (status `To Do`).
