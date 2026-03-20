# DSProgressBar

Componente de **indicador de progresso** do Maria Design Language System
(MDLS). Suporta modo **determinado** (valor entre `min` e `max`) e
**indeterminado** (animação contínua), com linha opcional de título, texto de
suporte à direita, hint abaixo da barra e campos de acessibilidade alinhados à
spec do DS.

**Export:** `package:design_system/design_system.dart` -> `progress_bar.dart`.

**Referência externa:** [Confluence -
DSProgressBar](https://serasaexperian.atlassian.net/wiki/spaces/designsystem/pages/3847782740/DSProgressBar).

---

## Construtores

| Construtor | Uso |
|------------|-----|
| `DSProgressBar(...)` | Modo determinado: `value` obrigatório (pode ser `null` em edge cases; ver `type`). |
| `DSProgressBar.infinity(...)` | Modo indeterminado: `value` é sempre `null`; `type` fixo em `infinity`. |

---

## Parâmetros

| Parâmetro | Tipo | Padrão | Descrição |
|-----------|------|--------|-----------|
| `value` | `double?` | - | Progresso atual. Obrigatório no construtor principal; omitido em `.infinity`. |
| `min` | `double` | `0` | Limite inferior (alinhado a `min` na web). |
| `max` | `double` | `100` | Limite superior. |
| `useInverseColors` | `bool` | `false` | Superfície escura (tokens de texto/cores *inverse*). |
| `labelText` | `String?` | `null` | Texto à **esquerda** na linha superior (1a). |
| `supportText` | `String?` | `null` | Texto à **direita** na linha superior (1b); só aparece com `labelText` não vazio. |
| `hintText` | `String?` | `null` | Texto abaixo da barra (1d). |
| `hintColor` | `Color?` | `null` | Cor do hint; se `null`, usa secundária do tema. |
| `progressColor` | `DSProgressBarAppearance` | `special` | Cor semântica da barra (`special`, `neutral`, `critical`, etc.). |
| `accessibilityLabel` | `String?` | `null` | Título no **leitor de tela**; ver [Acessibilidade - título](#acessibilidade---título-labeltext--accessibilitylabel). |
| `accessibilityValue` | `String?` | `null` | Texto do **indicador** no leitor; vazio -> formato automático (ver [1c](#regra-1c---texto-do-progresso)). |
| `type` | `DSProgressBarType?` | `stepByStep` / `infinity` | Determinado vs indeterminado. |
| `autofocus` | `bool` | `false` | Foco inicial no grupo semântico (opcional). |

Strings de acessibilidade **vazias** ou só espaços são tratadas como
**ausentes** (`trim`).

---

## Modos

### Determinado (`DSProgressBarType.stepByStep`)

- Preenchimento proporcional a `value` em `[min, max]`.
- `accessibilityValue` omitido -> texto automático no formato da spec **1c**
  (ex.: `10% de 100%` com `min=0`, `max=100`; `37 de 50` em outros
  intervalos). Implementação:
  `DSProgressBarSemanticsMixin.formatProgressSemanticsValue`.

### Indeterminado (`.infinity`)

- `LinearProgressIndicator` sem valor fixo (animação).
- Não há formato automático para `accessibilityValue`; use texto customizado se
  precisar descrever o estado no leitor.

---

## Acessibilidade - título (`labelText` + `accessibilityLabel`)

- **Sem `accessibilityLabel` (ou vazio):** o leitor usa a **mesma** semântica
  do texto visível `labelText` (via `DSText`).
- **Com `accessibilityLabel` preenchido:** o anunciado do **título** passa a
  ser esse texto; o layout visual continua o `labelText`. Útil quando o texto
  na tela é abreviado e o leitor precisa de uma frase completa.
- **Sem `labelText`:** `accessibilityLabel` pode definir só o título no leitor
  (`Key('progress-bar-a11y-label')`), sem linha visual.

Isso **não** altera o texto de progresso da barra (`accessibilityValue` /
formato 1c).

---

## Regra 1c - texto do progresso

Texto orientador (também em
`DSProgressBarSemanticsMixin.kSpec1cRuleDocumentation`):

> Seguindo a recomendação **"$valor.atual de $valor.total"** - ex.:
> **10% de 100%** | **37 de 50**

- Com título separado (linha superior ou `accessibilityLabel` só-SR), o
  **indicador** anuncia **apenas** esse progresso
  (`Key('progress-bar-indicator')`), sem repetir o título no mesmo nó.
- Sem nenhum título (`labelText` e `accessibilityLabel` vazios), alguns
  leitores ignoram só `Semantics.value`; o componente pode colocar o **1c**
  inteiro no `label` do indicador.

---

## Ordem semântica (`OrdinalSortKey`)

| Ordem | Conteúdo | Chave / nota |
|-------|----------|---------------|
| Raiz | Grupo "texto agrupado" | `Key('progress-bar')`, `sortKey(0)` entre irmãos na página |
| 1 | Label principal | `progress-bar-a11y-label-primary` ou equivalente |
| 2 | `supportText` | `Key('progress-bar-support-text')` |
| 3 | Indicador | `Key('progress-bar-indicator')` |
| 4 | `hintText` | - |

---

## Keys estáveis (testes / inspeção)

| Key | Uso |
|-----|-----|
| `progress-bar` | Raiz do grupo |
| `progress-bar-label-row` | Linha superior (`Row`) |
| `progress-bar-a11y-label` | Título só leitor (sem `labelText`) |
| `progress-bar-a11y-label-primary` | Label principal quando há `accessibilityLabel` custom |
| `progress-bar-support-text` | Suporte à direita |
| `progress-bar-indicator` | Barra |

---

## Exemplos

```dart
// Determinado com título e valor custom no leitor
DSProgressBar(
  value: 25,
  labelText: 'Download',
  accessibilityValue: '25% concluído',
);

// Título visível + texto diferente só no leitor
DSProgressBar(
  value: 50,
  labelText: 'Envio',
  accessibilityLabel: 'Envio do arquivo de backup em andamento',
);

// Só leitor (sem linha superior)
DSProgressBar(
  value: 10,
  accessibilityLabel: 'Sincronização',
);

// Indeterminado
DSProgressBar.infinity(
  labelText: 'Carregando...',
  accessibilityValue: 'Carregando, aguarde',
);
```

---

## Retrocompatibilidade de API

- **Assinaturas dos construtores** (`DSProgressBar` /
  `DSProgressBar.infinity`), **nomes e tipos** dos parâmetros e **valores
  padrão** permanecem os mesmos de versões anteriores que já expunham esses
  campos.
- **Layout visual** (padding, `Row`, cores por `progressColor` /
  `useInverseColors`) não foi removido nem renomeado em nível de API pública.
- **Código que só passa** `labelText`, `supportText`, `hintText`, `value`,
  `min`, `max`, `progressColor` etc., **sem** depender de detalhes internos da
  árvore semântica, continua válido **sem alterações**.

O que evoluiu é principalmente a **árvore de semântica** (leitores de tela e
depurador de semântica), não o contrato Dart do widget.

---

## Migração a partir do comportamento anterior

Use esta checklist se você atualizou o pacote e tinha cenários que dependiam do
comportamento **antigo** de acessibilidade.

### 1. `accessibilityLabel` + `labelText` ao mesmo tempo

| Antes | Agora |
|-------|--------|
| `accessibilityLabel` era **ignorado** quando havia `labelText`; o leitor anunciava o texto visível. | Se `accessibilityLabel` **não for vazio**, ele **substitui** a semântica do título (o visível continua igual). |

**O que fazer**

- Se o `accessibilityLabel` era lixo, duplicado ou de teste: **remova** o
  parâmetro ou deixe `null` / `''`.
- Se você **queria** que o leitor lesse só o `labelText`: **não passe**
  `accessibilityLabel`.
- Se você **quer** uma fala mais rica que o texto da UI: mantenha ambos com o
  novo comportamento.

### 2. Indicador repetindo o título

| Antes | Agora |
|-------|--------|
| O mesmo texto de título podia aparecer no nó do **indicador** (depurador / alguns leitores). | Título (1 / 1a) e progresso (1c) ficam **separados**: o indicador anuncia `accessibilityValue` ou o formato **1c**. |

**O que fazer**

- Nenhuma mudança de código obrigatória; apenas espere anúncios **mais claros**
  (título != progresso).
- Testes automatizados que fixavam `Semantics.label` do
  `progress-bar-indicator` como **igual ao `labelText`** precisam ser
  atualizados para esperar o **texto de progresso** nesse nó quando há título
  separado.

### 3. `supportText` e ordem de leitura

| Antes | Agora |
|-------|--------|
| Ordem implícita dentro da linha. | `supportText` tem `OrdinalSortKey(2)` explícito após o label principal **(1)** e antes da barra **(3)**. |

**O que fazer**

- Apenas se você tinha testes de ordem semântica muito rígidos; revisar
  expectativas.

### 4. Simulador (app `example`)

- Campos **accessibilityLabel** / **accessibilityValue** mapeiam 1:1 a API.
- Modo **inverso** no preview usa token de fundo escuro
  (`fill.interactionV2.highest`), não `fill.mainV2.inverse` (que não representa
  superfície escura para esse caso).

---

## Mixins e tipos relacionados

- `DSProgressBarDecorationMixin` - cores e dimensões da trilha/indicador.
- `DSProgressBarSemanticsMixin` - constantes e
  `formatProgressSemanticsValue`.
- `DSProgressBarAppearance`, `DSProgressBarType` - enums exportados com o
  componente.

---

## Veja também

- Resumo focado em leitores de tela: [ACCESSIBILITY.md](./ACCESSIBILITY.md).
