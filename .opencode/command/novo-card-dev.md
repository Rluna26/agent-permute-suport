---
description: Fluxo guiado de abertura de card em modo DESENVOLVIMENTO (dry-run, não cria card real no Jira)
agent: suporte-dev
model: opencode/big-pickle
---

Inicie o **fluxo guiado em modo desenvolvimento**. Leia
`.opencode/agent/suporte.md` (comportamento base) e `config/dev.json` (modo dev).

Se o usuário passou um relato (`$ARGUMENTS`), use-o como ponto de partida.
Conduza a entrevista, monte a prévia do card e, ao final, mostre a
**"Prévia do card (DEV)"** com o payload que seria enviado ao Jira. **Não crie
nem altere cards reais** (dry-run).

Tom: retorno ao usuário simples; card/prévia técnico e direto (sem passos humanizados).
