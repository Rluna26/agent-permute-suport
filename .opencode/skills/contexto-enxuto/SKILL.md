---
name: contexto-enxuto
description: Playbook de economia de tokens e contexto para o agente de suporte — como entrevistar, inspecionar código, consultar Jira e usar Playwright/Context7 sem inflar o contexto. Use always que for abrir cards, investigar repositórios ou consultar documentação/ferramentas externas.
---

# Contexto enxuto (economia de tokens)

Objetivo: fazer o trabalho com o **mínimo de contexto** necessário, sem perder
qualidade. Contexto grande = mais custo, mais lentidão e mais erro.

## Princípios

1. **Busque antes de ler.** Use `grep`/`glob` para achar o alvo; leia só o trecho.
2. **Resuma, não despeje.** Converta saídas longas em bullets curtos.
3. **Pergunte em blocos curtos.** Não repita o que já foi respondido.
4. **Pare cedo.** Quando já tem o suficiente para o card, não continue investigando.
5. **Menos MCPs = menos contexto.** Só use os MCPs necessários ao momento.

## Inspeção de código (read-only)

- `glob` para localizar arquivos; `grep` para localizar símbolos/rotas/mensagens.
- `read` **com `offset`/`limit`** (janela pequena) em vez do arquivo inteiro.
- Nunca cole arquivos grandes, logs ou stack traces completos na resposta.
- Só leia o `AGENTS.md` do repo-alvo e os arquivos realmente ligados à demanda.
- Se precisar de um trecho, cite `arquivo:linha`, não o conteúdo inteiro.

## Jira (economia de chamadas)

- `atlassian_jira_search` com `fields` **mínimos** (ex.: `summary,status,labels,
  issuetype`) e `limit` pequeno; refaça a busca só se necessário.
- `atlassian_jira_get_issue` com `fields` específicos; **não** peça
  `include=changelog,comments` a menos que a tarefa exija.
- Ao criar, envie só os campos necessários (summary/description/labels/type).
- Verifique duplicados com 1–2 buscas objetivas, não com várias variações.

## Documentação (Context7)

- Use o MCP `context7` para pegar **só a doc relevante** de uma lib (.NET,
  Blazor, etc.) em vez de ler documentação extensa ou "chutar".
- Pergunte por um tópico específico (ex.: "MudBlazor DataGrid server-side"),
  não "me mostre tudo".
- Prefira o resultado curto; não copie páginas inteiras para o contexto.

## Navegador (Playwright)

- Use **só quando necessário** e com autorização.
- Prefira `snapshot`/`find` (árvore de acessibilidade) a screenshot de página
  inteira; screenshot só para evidência pontual.
- Não abra várias abas/páginas sem necessidade; feche o que não usa.
- Não faça varreduras longas; o objetivo é confirmar/descrever, não testar tudo.

## Conversa e saída

- No máximo **5 perguntas** por mensagem.
- Respostas curtas: uma etapa por vez; sem repetir contexto já conhecido.
- Ao resumir uma investigação, use no máximo 5–8 bullets.
- Não mostre raciocínio interno nem saídas brutas de ferramentas.

## Anti-padrões (evite)

- Ler arquivos inteiros "para entender".
- Puxar todos os campos/comentários/histórico de um card sem precisar.
- Rodar várias buscas parecidas no Jira.
- Repetir perguntas já respondidas.
- Copiar logs/HTML/stack traces enormes para a conversa.
- Manter MCPs abertos/consultas longas sem uso.

## Checklist rápido

- [ ] Usei `grep`/`glob` antes de `read`?
- [ ] Li só o trecho necessário?
- [ ] A busca no Jira pediu só os campos necessários?
- [ ] Resumi em vez de colar?
- [ ] Já tenho o suficiente para o card? (então pare)
