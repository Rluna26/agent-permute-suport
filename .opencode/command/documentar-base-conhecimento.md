---
description: Abre o ERP no navegador, aguarda o login manual do usuário, coleta os dados e cria um card no Jira (KAN) documentando um fluxo da Base de Conhecimento — com prints mascarados, focados na área específica (sem o menu do ERP) e otimizados
agent: suporte
model: opencode/big-pickle
---

Leia `AGENTS.md`, a skill `permute-suporte`, a skill `knowledge-base-ticket` e a
skill `print-seguro` antes de agir. Siga o fluxo de coleta de dados para
documentação da Base de Conhecimento.

## Escopo

- Este comando **cria um único card novo no Jira (projeto KAN)** com as
  instruções para o time/agente de desenvolvimento criar ou atualizar o tema no
  `permute.front`.
- **Não** trate/gerencie cards existentes: não atualize descrição, não comente,
  não transicione e não substitua anexos de cards já existentes. Se encontrar
  card parecido, mostre ao usuário e pergunte antes de prosseguir; só crie um
  card novo após confirmação explícita.

## Regras iniciais

- **Não** tente acessar código/repositórios, rodar build ou editar arquivos.
- **Nunca** peça senha no chat nem tente burlar login/Turnstile/2FA.
- Se houver qualquer dúvida sobre campo, tela, comportamento ou procedimento,
  **pare e pergunte ao usuário** antes de continuar.
- Antes de qualquer ação com efeito real no ERP (salvar, excluir, gerar senha,
  pagar, alterar cadastro etc.), confirme com o usuário.
- Só crie o card no Jira depois de mostrar o rascunho e receber **confirmação
  explícita** do usuário.

## Segurança — ocultar dados sensíveis (obrigatório)

- **Não pergunte quais dados mascarar.** Sempre oculte/masque os dados
  sensíveis conhecidos antes de salvar, anexar ou compartilhar qualquer print:
  - nomes de pessoas, afiliados, compradores e vendedores;
  - saldo, valores financeiros, totais e números financeiros;
  - CPF/CNPJ, e-mail, telefone, endereço e outros dados pessoais;
  - tokens, senhas, chaves e credenciais.
- **Mascarar antes de capturar o print:** use sobreposição/máscara sólida ou
  blur no próprio navegador (ex.: `playwright_browser_evaluate` aplicando CSS
  na tela) ou substitua o texto sensível na página apenas para a captura, sem
  salvar/alterações no ERP. O dado sensível não pode ficar legível na imagem.
- Se o print já existente tiver dado sensível visível, **não use**: mascare ou
  substitua antes de anexar/salvar.
- **Nunca** inclua senhas, tokens, segredos, `appsettings*`, `.env`, chaves ou
  credenciais no texto ou nas imagens.
- Ao mascarar, preserve cabeçalhos, rótulos e ícones necessários para entender
  o campo/área documentada (ex.: escreva `Ocultado`/`Oculto` em cinza).

## Prints — específicos, sem menu e leves (obrigatório)

- **Não inclua o menu do ERP** (menu lateral, barra superior, breadcrumb,
  cabeçalho/rodapé do sistema) nos prints.
- Capture **apenas o campo ou a área específica** do passo documentado (ex.:
  um grupo de campo, um formulário, uma tabela, um modal ou um botão). Mantenha
  a imagem o **mais específica possível**.
- Se o passo envolver áreas separadas, gere **vários prints pequenos**, cada um
  da sua área, em vez de um print amplo da tela.
- Use o MCP Playwright com captura por elemento: primeiro localize o elemento
  com `playwright_browser_snapshot` (pegue o `ref`/seletor) e capture com
  `playwright_browser_take_screenshot` informando `target` (ref/seletor) e
  `element` (descrição), com `scale: "css"`.
  - **Nunca** use `fullPage: true` e **nunca** capture a viewport/página inteira.
- **Reduza ao máximo o tamanho da imagem**, mantendo a legibilidade:
  - recorte justo (somente a área relevante);
  - use `scale: "css"` (não `device`);
  - prefira formato leve (`type: "webp"`; use `jpeg` se WebP não for aceito);
  - se disponível no ambiente, use uma skill de edição/otimização de imagens
    (ex.: `image-editing` ou `compress-images`) para cortar, redimensionar,
    converter para WebP e comprimir com qualidade adequada.
- Antes de anexar/salvar, confira visualmente cada print: sem dado sensível
  legível, sem menu do ERP, na tela/aba correta e no menor tamanho possível.

## Passos

1. **Abrir o navegador no ERP:** abra o navegador controlado (MCP Playwright) já
   na URL `https://erp.permute.com.br`.
2. **Pedir o login do usuário:** peça para o usuário fazer o login manualmente na
   janela aberta (incluindo Turnstile/2FA, se aparecer) e avisar quando estiver
   logado. **Aguarde a confirmação** antes de navegar.
3. **Perguntar o que documentar:** de forma objetiva e em blocos curtos, pergunte:
   - qual tela/menu será documentada e o caminho completo no menu a partir do Dashboard;
   - se é para criar um novo tema ou atualizar um existente (e qual);
   - qual procedimento deve ser realizado, passo a passo, e o resultado esperado;
   - qual perfil de acesso e dados de teste devem ser usados;
   - título, categoria e resumo curto do tema (ou autorize sugerir);
   - se há preferência de ícone/ordem ou se o agente pode sugerir;
   - se deve capturar prints pelo navegador ou usar imagens existentes.
   **Não pergunte quais dados mascarar.**
4. **Checar duplicidade no Jira (somente leitura):** pesquise no `KAN` por cards
   relacionados (`labels = "base-de-conhecimento"` e/ou palavras-chave do
   título/tela; campos mínimos, limite pequeno). Se encontrar card equivalente,
   mostre chave/título/status ao usuário e pergunte se deseja prosseguir com um
   novo card; **não atualize/comente o card existente**.
5. **Navegar e coletar:** siga o fluxo pelo menu usando o navegador, confirme os
   nomes exatos de menus, botões, campos, abas e mensagens, capture os prints
   seguindo as regras acima e valide cada etapa com o usuário. Pare e pergunte
   se algo divergir ou ficar ambíguo. Valide segurança e tamanho dos prints
   antes de anexar.
6. **Montar o rascunho do card:** monte uma `Task` no `KAN` com labels
   `repo:front` e `base-de-conhecimento`, summary
   `[Base de Conhecimento] <título do tema>` e descrição seguindo o template da
   skill `knowledge-base-ticket` (incluindo as orientações de prints focados,
   sem menu, mascarados e leves).
7. **Confirmar e criar:** mostre o rascunho ao usuário, peça confirmação
   explícita e só então crie o card com `atlassian_jira_create_issue`. Anexe
   prints somente se autorizados, mascarados, específicos e corretos.
8. **Informar:** após criar, informe ao usuário a chave do card e que ele está
   em **To Do**, de forma simples. Se algo do card criado ficar incorreto ou
   exposto, corrija antes de informar a conclusão.
