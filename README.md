# QA Web & API — Playwright + TypeScript

Projeto completo de Engenharia de Qualidade simulando o fluxo real de trabalho (Web + API), seguindo o mesmo molde de documentação do repositório `qa-saucedemo-test-strategy` e evoluído com artefatos práticos do dia a dia (Mapa Mental, Azure Test Plans CSV, BDD/Gherkin, Playwright Web + API e CI/CD).

## Aplicações-Alvo
- **Web:** `https://automationexercise.com` (fluxos de Login e Cadastro)
- **API REST:** `https://dummyjson.com` (produtos e autenticação)

## Estrutura do Repositório
- `docs/Mind-Map.md` — Mapa Mental de cobertura (Web + API)
- `docs/Test-Plan.md` — Plano de Testes (escopo, matriz de risco, entrada/saída e Go/No-Go)
- `docs/Black-Box-Design.md` — Técnicas Caixa-Preta (EP, BVA e Tabela de Decisão)
- `docs/Test-Cases.md` — Caderno de Casos de Teste + Matriz de Rastreabilidade
- `docs/azure-test-plans.csv` — Casos no formato de importação do Azure DevOps
- `docs/features/` — Especificações em BDD/Gherkin (`# language: pt`)
- `docs/Bug-Reports.md` — Bug Reports no padrão Jira com severidade, prioridade e evidências
- `evidence/` — Prints, vídeos e logs de execução
- `tests/pages/` — Page Object Model (Web)
- `tests/web/` — Testes E2E Web em Playwright + TypeScript
- `tests/api/` — Testes de API REST com fixture `request` do Playwright
- `.github/workflows/playwright.yml` — Pipeline de CI no GitHub Actions

## Como Executar
```bash
npm install
npx playwright install chromium
npm run test:api
npm run test:web
npm run report
```
