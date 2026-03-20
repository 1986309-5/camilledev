# Acessibilidade do DSProgressBar

Resumo focado em leitores de tela e na árvore de semântica do `DSProgressBar`.

## Título anunciado

- Quando `labelText` existe e `accessibilityLabel` está vazio, o leitor usa a
  mesma semântica do texto visível.
- Quando `accessibilityLabel` está preenchido, ele substitui a semântica do
  título sem alterar o layout visual.
- Quando `labelText` não existe, `accessibilityLabel` pode definir um título
  exclusivo para leitor de tela.

## Valor anunciado

- No modo determinado, `accessibilityValue` vazio gera texto automático no
  formato da regra 1c: `valor atual de valor total`.
- Exemplos:
  - `10% de 100%`
  - `37 de 50`
- No modo indeterminado, não existe formato automático; use um texto
  personalizado se precisar descrever o estado.

## Separação entre título e progresso

- Quando existe título separado, o indicador anuncia apenas o valor de
  progresso.
- Quando não existe nenhum título, o componente pode promover o texto da regra
  1c para o `label` do indicador para melhorar a compatibilidade com leitores
  de tela.

## Ordem semântica esperada

1. Título principal
2. `supportText`
3. Indicador
4. `hintText`

## Keys relevantes

- `progress-bar`
- `progress-bar-a11y-label`
- `progress-bar-a11y-label-primary`
- `progress-bar-support-text`
- `progress-bar-indicator`
