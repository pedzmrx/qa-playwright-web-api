# Estratégia de QA, Automação Web & API e CI/CD — Playwright + TypeScript

| Projeto | Framework & Linguagem | Padrão de Arquitetura | Esteira CI/CD | Aplicações-Alvo |
| :--- | :--- | :--- | :--- | :--- |
| **QA Web & API** | Playwright + TypeScript | Page Object Model (POM) | GitHub Actions | [AutomationExercise](https://automationexercise.com/login) & [DummyJSON API](https://dummyjson.com/) |

---

## 1. Visão Geral & Contexto de Engenharia

Este repositório documenta o ciclo completo de **Engenharia de Qualidade de Software (QA)** aplicado a duas frentes — **Web (E2E)** e **API REST** — reunindo planejamento, modelagem, gestão de testes, automação e CI/CD em um único projeto:

* **Planejamento & Riscos:** Plano de Testes (`TP-001`) com critérios de entrada/saída e parecer *Go / No-Go*.
* **Cobertura Visual & Caixa-Preta:** Mapa Mental de cobertura (`MM-001`) + Partição de Equivalência (EP), Análise de Valor Limite (BVA) e Tabela de Decisão (`BBD-001`).
* **Gestão de Testes:** Caderno de Casos de Teste com **Matriz de Rastreabilidade** (`TC-001`), exportação pronta para **Azure Test Plans** (`.csv`) e especificações em **BDD / Gherkin** (`.feature`).
* **Automação Web & API:** Suíte em **Playwright + TypeScript** com **Page Object Model (POM)**, fixture `request` para testes de contrato/segurança/latência e pipeline automatizada no **GitHub Actions** com geração de *HTML Report*, *screenshots*, vídeos e *Trace Viewer*.

---

## 2. Arquitetura da Documentação & Navegação Rápida

A estrutura segue a ordem natural do ciclo de vida de testes (*STLC - Software Testing Life Cycle*):

| Ordem | Artefato / Documento | Código | Foco Técnico e Entregáveis | Status |
| :---: | :--- | :---: | :--- | :---: |
| **01** | [**Plano de Testes (Test Plan)**](./docs/Test-Plan.md) | `TP-001` | Escopo (*In-Scope* / *Out-of-Scope*), Matriz de Riscos, Critérios de Entrada/Saída e *Quality Gate*. | 🔵 Em revisão |
| **02** | [**Mapa Mental de Cobertura**](./docs/Mind-Map.md) | `MM-001` | Mapeamento rápido dos 4 ramos (Caminho Feliz, Validações/Bordas, Erros e Segurança/UX) para Web e API. | 🔵 Em revisão |
| **03** | [**Design de Caixa-Preta**](./docs/Black-Box-Design.md) | `BBD-001` | Partição de Equivalência (EP), Análise de Valor Limite (BVA) e Tabela de Decisão. | 🔵 Em revisão |
| **04** | [**Caderno de Casos de Teste**](./docs/Test-Cases.md) | `TC-001` | Casos passo a passo (`1 Passo = 1 Esperado`) e Matriz de Rastreabilidade 100% fechada. | 🔵 Em revisão |
| **05** | [**Azure Test Plans (CSV)**](./docs/azure-test-plans.csv) | `AZ-001` | Planilha estruturada no formato nativo de importação do **Azure DevOps**. | 🔵 Em revisão |
| **06** | [**Especificações BDD (Gherkin)**](./docs/features/) | `BDD-001` | Arquivos `.feature` declarativos em português (`# language: pt`) com tags (`@smoke`, `@positivo`, `@negativo`). | 🔵 Em revisão |
| **07** | [**Relatório de Defeitos (Bug Reports)**](./docs/Bug-Reports.md) | `BR-001` | Defeitos reais no padrão **Jira**, com *Severidade × Prioridade*, passos reproduzíveis e evidências. | 🟡 Pendente |

### Estrutura de Diretórios do Repositório

* 📁 **`.github/workflows/`** — Esteira de Integração Contínua (CI/CD):
  * ⚙️ [`playwright.yml`](./.github/workflows/playwright.yml) — Executa suíte de API e Web no GitHub Actions e publica relatório HTML e *traces* como artefatos.
* 📁 **`docs/`** — Documentação técnica e especificações de QA:
  * 📄 `Test-Plan.md` | `Mind-Map.md` | `Black-Box-Design.md` | `Test-Cases.md` | `azure-test-plans.csv` | `Bug-Reports.md`
  * 📁 `features/` — Cenários BDD/Gherkin (`.feature`)
* 📁 **`evidence/`** — Capturas de tela, vídeos e logs comprovando anomalias e execuções.
* 📁 **`tests/`** — Suíte automatizada em Playwright + TypeScript:
  * 📁 `pages/` — Camada de **Page Object Model** (seletores `data-qa` e ações encapsuladas)
  * 📁 `web/` — Testes E2E Web (`*.spec.ts`) em `automationexercise.com`
  * 📁 `api/` — Testes de API REST (`*.spec.ts`) em `dummyjson.com`
* 📄 **`playwright.config.ts`** — Projetos separados (`web` e `api`), `baseURL`, *retries* em CI e retenção de *screenshot*, vídeo e *trace* em falhas.
* 📄 **`tsconfig.json`** — Tipagem estrita (`strict: true`) do TypeScript.
* 📄 **`package.json`** — Dependências e scripts de execução.

---

## 3. Painel Executivo de Resultados (QA Metrics)

*(Atualizado ao final da execução dos testes manuais e da esteira CI/CD.)*

| Métrica Avaliada | Resultado | Detalhe |
| :--- | :---: | :--- |
| **Casos de Teste Planejados (Web + API)** | `—` | A definir em `TC-001` |
| **Casos Aprovados (Passed)** | `—` | — |
| **Casos Reprovados (Failed)** | `—` | — |
| **Defeitos Reportados (Bugs)** | `—` | Detalhes em `BR-001` |
| **Status da Pipeline CI/CD** | 🟡 Em construção | GitHub Actions configurado em `playwright.yml` |

---

## 4. Como Executar o Projeto Localmente

### Pré-requisitos
* **Node.js** (v18 ou superior) e **NPM** instalados.
* **Git** instalado.

### Comandos de Execução

| Ordem | Comando no Terminal | Descrição da Ação |
| :---: | :--- | :--- |
| **01** | `npm install` | Instala as dependências do Playwright e TypeScript. |
| **02** | `npx playwright install chromium` | Baixa o navegador Chromium usado nos testes Web. |
| **03** | `npm run test:api` | Executa apenas os testes de API REST (`dummyjson.com`). |
| **04** | `npm run test:web` | Executa apenas os testes E2E Web (`automationexercise.com`). |
| **05** | `npm test` | Executa ambas as suítes (`api` + `web`) em modo *headless*. |
| **06** | `npm run test:ui` | Abre o **UI Mode** interativo do Playwright para depuração visual. |
| **07** | `npm run report` | Abre o relatório HTML consolidado (`playwright-report/`). |

> **Nota (Windows PowerShell):** caso a política de execução bloqueie `npm.ps1`, utilize `npm.cmd` e `npx.cmd` nos comandos acima.

---

## 5. Tecnologias & Boas Práticas Aplicadas

* **Playwright + TypeScript (`strict: true`)** para testes Web E2E e testes de API REST (`request` fixture) no mesmo repositório.
* **Page Object Model (POM)** isolando seletores resilientes (`data-qa`) e ações de página das asserções.
* **Rastreabilidade Ponta a Ponta** ligando Mapa Mental → Caixa-Preta (EP/BVA/Decisão) → Casos de Teste / CSV Azure → BDD → Automação → Bug Reports.
* **Observabilidade de Falhas** com `screenshot: 'only-on-failure'`, `video: 'retain-on-failure'` e `trace: 'retain-on-failure'`.
* **GitHub Actions (CI/CD)** com execução em nuvem a cada *push* / *Pull Request* na `main` e *upload* automático dos artefatos de evidência.
