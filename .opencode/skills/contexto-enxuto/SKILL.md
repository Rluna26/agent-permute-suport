---
name: contexto-enxuto
description: Playbook de economia de tokens e contexto para o agente de suporte — como entrevistar, consultar Jira e usar Playwright/Context7 sem inflar o contexto. Use sempre que for abrir cards ou consultar ferramentas/documentação.
---

# Contexto enxuto (economia de tokens)

Objetivo: fazer o trabalho com o **mínimo de contexto** necessário, sem perder
qualidade. Contexto grande = mais custo, mais lentidão e mais erro.

## Princípios

1. **Colete antes de redigir.** Pergunte o essencial e vá fechando as lacunas; não
   encha o contexto com hipóteses.
2. **Resuma, não despeje.** Converta saídas longas em bullets curtos.
3. **Pergunte em blocos curtos.** Não repita o que já foi respondido.
4. **Pare cedo.** Quando já tem o suficiente para o card, pare de perguntar.
5. **Menos MCPs = menos contexto.** Só use os MCPs necessários ao momento.

## Sem código local (máquina do suporte)

- **Não** tente ler repositórios, `AGENTS.md` de projeto, código ou build: eles
  **não existem** na máquina do suporte.
- Leia apenas arquivos de configuração deste projeto (`config/`, `opencode.json`)
  quando realmente precisar (ex.: roteamento/labels).
- Use `docs/front-map.md` / `config/front-map.json` com **grep** para confirmar
  menu/tela/perfil; não leia o arquivo inteiro.
- Toda a informação do card vem do **usuário**; se faltar, pergunte.
- Não cite caminhos de arquivo/controller/função que você não recebeu do usuário.

## Jira (economia de chamadas)

- `atlassian_jira_search` com `fields` **mínimos** (ex.: `summary,status,labels,
  issuetype`) e `limit` pequeno; refaça a busca só se necessário.
- `atlassian_jira_get_issue` com `fields` específicos; **não** peça
  `include=changelog,comments` a menos que a tarefa exija.
- Ao criar, envie só os campos necessários (summary/description/labels/type).
- Verifique duplicados com 1–2 buscas objetivas, não com várias variações.

## Documentação (Context7)

- Use o MCP `context7` para pegar **só a doc relevante** de uma lib citada pelo
  usuário, em vez de "chutar" ou buscar documentação extensa.
- Pergunte por um tópico específico, não "me mostre tudo".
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
- Ao resumir as respostas do usuário, use no máximo 5–8 bullets.
- Não mostre raciocínio interno nem saídas brutas de ferramentas.

## Anti-padrões (evite)

- Tentar ler repositórios/código que não existem na máquina do suporte.
- Inventar rota/controller/arquivo/função.
- Puxar todos os campos/comentários/histórico de um card sem precisar.
- Rodar várias buscas parecidas no Jira.
- Repetir perguntas já respondidas.
- Copiar logs/HTML/stack traces enormes para a conversa.
- Manter MCPs abertos/consultas longas sem uso.

## Checklist rápido

- [ ] Perguntei os campos essenciais antes de redigir o card?
- [ ] Evitei tentar ler repositórios/código?
- [ ] A busca no Jira pediu só os campos necessários?
- [ ] Resumi em vez de colar?
- [ ] Já tenho o suficiente para o card? (então pare)
