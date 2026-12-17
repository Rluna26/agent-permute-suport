---
name: print-seguro
description: Captura prints do ERP com segurança e tamanho reduzido — somente campo/área específica (sem o menu do ERP), dados sensíveis mascarados antes da captura, escala CSS e formato leve (WebP/JPEG). Use ao documentar telas/fluxos da Base de Conhecimento ou anexar prints a cards de suporte.
---

# Print seguro e otimizado do ERP

Complementa `knowledge-base-ticket`, `permute-suporte` e `AGENTS.md`. Objetivo:
gerar prints **pequenos, específicos e sem dados sensíveis**.

## Regras obrigatórias

1. **Sem menu do ERP:** não inclua menu lateral, barra superior, breadcrumb,
   cabeçalho/rodapé ou a página inteira.
2. **Somente o campo/área específica:** capture o menor elemento que ainda
   mostra o campo, botão, tabela, modal ou trecho descrito no passo. Se o passo
   tiver áreas separadas, gere vários prints pequenos.
3. **Mascarar dados sensíveis antes da captura:** nunca perguntar quais dados
   mascarar. Ocultar sempre: nomes de pessoas/afiliados/compradores/vendedores,
   saldo/valores financeiros, CPF/CNPJ, e-mail, telefone, tokens e senhas.
   - Use `playwright_browser_evaluate` para substituir o texto sensível por
     `Ocultado`/`Oculto` ou aplicar sobreposição/máscara sólida na tela, sem
     salvar alterações no ERP.
   - Preserve rótulos, cabeçalhos e ícones úteis para entender a área.
   - Se o dado continuar legível, não capture/anexe: corrija a máscara antes.
4. **Nunca incluir segredos** (senhas, tokens, credenciais, `appsettings*`,
   `.env`, chaves).
5. **Reduzir ao máximo o tamanho** sem perder legibilidade:
   - recorte justo na área relevante;
   - `scale: "css"` (não `device`);
   - preferir `type: "webp"` (ou `jpeg` se WebP não for aceito);
   - nunca usar `fullPage: true` nem captura da viewport inteira;
   - se disponível, otimizar com skill de imagem (ex.: `image-editing` ou
     `compress-images`) para cortar, converter e comprimir.

## Procedimento (MCP Playwright)

1. **Localizar o elemento:** use `playwright_browser_snapshot` (pode usar
   `boxes: true` se precisar) e obtenha o `ref`/seletor do elemento específico.
2. **Mascarar na página:** use `playwright_browser_evaluate` com o seletor/ref
   dos dados sensíveis para trocar o texto por `Ocultado` ou cobrir com máscara
   sólida. Exemplo de referência (adaptar seletores ao contexto):
   ```js
   () => {
     const mascarar = (el, texto = 'Ocultado') => {
       if (!el) return;
       el.textContent = texto;
       el.style.color = '#6c757d';
       el.style.background = '#f1f3f5';
       el.style.fontWeight = '600';
     };
     document.querySelectorAll('<seletor-dos-dados-sensiveis>').forEach(el => mascarar(el));
   }
   ```
   Para campos de formulário, cubra o controle com um overlay sólido ou
   substitua visualmente o valor; não salve/altere dados no servidor.
3. **Capturar somente o elemento:** use `playwright_browser_take_screenshot`
   com:
   - `target`: ref/seletor do elemento específico;
   - `element`: descrição humana do campo/área;
   - `scale: "css"`;
   - `type: "webp"` (ou `"jpeg"`);
   - `filename`: nome descritivo em kebab-case (ex.: `consulta-produtos-filtros.webp`).
   Se a área relevante não for um único elemento, capture os elementos
   individuais em prints separados.
4. **Conferir e otimizar:** abra/verifique a imagem gerada:
   - sem dado sensível legível;
   - sem menu do ERP;
   - apenas o campo/área descrita;
   - tamanho reduzido (se preciso, corte/converte/comprime com skill de imagem,
     ex.: `image-editing` com `--width`, `--quality` e `-o arquivo.webp`, ou
     `compress-images`).
5. **Anexar/salvar somente após conferir.** Se o usuário informou dados de
   teste, prefira-os; ainda assim, mascare os dados sensíveis conhecidos.

## Skills de imagem

- **image-editing** (instalada em `.opencode/skills/image-editing/`, MIT):
  cortar/redimensionar, converter para WebP/JPEG, ajustar `--quality` e limitar
  `--max-size` (MB). Requer `uv`. Exemplo:
  ```bash
  uv run .opencode/skills/image-editing/scripts/image_edit.py print.png \
    -o print.webp --width 1200 --quality 80 --max-size 0.2 --strip-exif
  ```
- Alternativas pesquisadas (não instaladas): `compress-images`
  (`meganursultan-hash/compress-images`) e `optimize-assets`
  (`pedrovelasquez9/optimize-assets`).

> Se a skill de imagem não estiver disponível, a captura por elemento +
> `scale: "css"` + WebP/JPEG já reduz significativamente o tamanho.

## Checklist

- [ ] O print mostra apenas o campo/área específica.
- [ ] Nenhum menu lateral/topo/breadcrumb/rodapé na imagem.
- [ ] Dados sensíveis mascarados antes da captura e sem nada legível.
- [ ] Nenhum segredo/token/senha na imagem.
- [ ] Formato leve (WebP/JPEG), `scale: "css"`, sem `fullPage`.
- [ ] Imagem conferida visualmente antes de anexar/salvar.
