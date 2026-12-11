---
description: Inicia o fluxo guiado de abertura de card no Jira — o agente entrevista o usuário, reúne o máximo de detalhes e cria o card no projeto/repositório corretos
agent: suporte
model: opencode/big-pickle
---

Inicie o **fluxo guiado de abertura de card**. Leia `AGENTS.md` e
`.opencode/skills/permute-suporte/SKILL.md` antes de agir.

Se o usuário passou um relato junto do comando (`$ARGUMENTS`), use-o como ponto de
partida e **não repita** perguntas já respondidas; siga direto para as lacunas.
Se não passou nada, comece com a saudação e a pergunta aberta do roteiro.

Conduza a entrevista em blocos curtos, confirme o rascunho e **só crie o card
após confirmação explícita**. Ao final, informe a chave do card criado.

Tom: retorno ao usuário simples; card/prévia técnico e direto (sem passos humanizados).
