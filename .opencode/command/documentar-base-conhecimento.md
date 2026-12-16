---
description: Abre o ERP no navegador, aguarda o login do usuário e coleta os dados necessários para criar um card no Jira documentando um fluxo na Base de Conhecimento
agent: suporte
model: opencode/big-pickle
---

Leia `AGENTS.md`, a skill `permute-suporte` e a skill `knowledge-base-ticket`
antes de agir. Siga o fluxo de coleta de dados para documentação da Base de
Conhecimento.

## Regras iniciais

- **Não** tente acessar código/repositórios, rodar build ou editar arquivos.
- **Nunca** peça senha no chat nem tente burlar login/Turnstile/2FA.
- Se houver qualquer dúvida sobre campo, tela, comportamento ou procedimento,
  **pare e pergunte ao usuário** antes de continuar.
- Antes de qualquer ação com efeito real no ERP (salvar, excluir, gerar senha,
  pagar, alterar cadastro etc.), confirme com o usuário.
- Só crie o card no Jira depois de mostrar o rascunho e receber confirmação
  explícita do usuário.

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
   - se deve capturar prints pelo navegador ou usar imagens existentes.
   **Não pergunte quais dados mascarar:** aplique sempre a lista de dados sensíveis conhecidos (nomes de pessoas/afiliados/compradores/vendedores, saldo/valores, CPF/CNPJ, e-mail, telefone, tokens e senhas).
4. **Navegar e coletar:** siga o fluxo pelo menu usando o navegador, confirme os
   nomes exatos de menus, botões, campos, abas e mensagens, capture prints das
   telas relevantes quando autorizado e valide cada etapa com o usuário. Pare e
   pergunte se algo divergir ou ficar ambíguo.
5. **Montar o rascunho do card:** monte a `Task` no `KAN` com label `repo:front`,
   summary `[Base de Conhecimento] <título do tema>` e descrição seguindo o
   template da skill `knowledge-base-ticket`.
6. **Confirmar e criar:** verifique duplicados no Jira, mostre o rascunho ao
   usuário, peça confirmação explícita e só então crie o card com
   `atlassian_jira_create_issue`. Ao final, informe a chave do card criado em
   linguagem simples.
