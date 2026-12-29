# Plano de Testes (Test Plan) — Web & API

| Documento | Versão | Status | Aplicações-Alvo |
| :--- | :---: | :---: | :--- |
| **TP-001** | 1.0 | Em execução | [AutomationExercise (Web)](https://automationexercise.com/login) & [DummyJSON (API REST)](https://dummyjson.com/) |

---

## 1. Objetivo

Definir a estratégia, o escopo, os riscos, os critérios de entrada/saída e as regras de parecer (*Go / No-Go*) para a validação funcional, de contrato, de segurança básica e de desempenho dos fluxos críticos **Web** (`Login` e `New User Signup!`) e **API REST** (`Products` e `Auth`).

---

## 2. Escopo dos Testes

### 2.1 Dentro do Escopo (*In-Scope*)

* **Frente Web — `https://automationexercise.com/login`**
  * **Login (`Login to your account`):** credenciais válidas, senha incorreta, e-mail não cadastrado, campos obrigatórios vazios e formato inválido de e-mail.
  * **Cadastro Inicial (`New User Signup!`):** nome + e-mail novo válido (avanço para `/signup`), e-mail já cadastrado, campos vazios e formato inválido.
  * **Usabilidade / Segurança básica:** máscara no campo `Password`, navegação por teclado (`Tab`) e preservação de estado.
* **Frente API REST — `https://dummyjson.com`**
  * **Produtos (`GET /products/:id`, `GET /products/search`, `POST /products/add`):** validação de *Status Code*, estrutura/tipos do JSON de resposta, valores enviados × retornados e limite de latência (`≤ 1500 ms`).
  * **Autenticação (`GET /auth/me`):** bloqueio sem token (`401`) e com token inválido (`401`).
  * **Fronteiras de ID:** `0`, `-1`, `1` e `99999`.

### 2.2 Fora do Escopo (*Out-of-Scope*)

* Fluxos de carrinho, checkout e pagamento no AutomationExercise (fora desta entrega).
* Testes de carga/estresse massivos (ex.: milhares de requisições simultâneas).
* Testes ofensivos de segurança (*PenTest* completo, SQL Injection avançado).
* Execução em navegadores legados (Internet Explorer) ou dispositivos móveis físicos.

---

## 3. Matriz de Riscos (`Impacto × Probabilidade`)

| ID | Risco Mapeado | Frente | Impacto | Probabilidade | Nível | Mitigação / Prioridade de Teste |
| :---: | :--- | :---: | :---: | :---: | :---: | :--- |
| **R-01** | Rota protegida `/auth/me` responder `200` sem token ou com token inválido | API | Alto | Média | 🔴 **Crítico** | Testar primeiro e automatizar como *Smoke* de segurança (`401 Unauthorized`). |
| **R-02** | Login aceitar senha errada ou bloquear usuário válido | Web | Alto | Média | 🔴 **Crítico** | Cobrir caminho feliz e negativos em `LoginPage` + CI. |
| **R-03** | Cadastro permitir duplicidade de e-mail já existente | Web | Alto | Baixa | 🟠 **Alto** | Validar mensagem `"Email Address already exist!"` e bloqueio de avanço. |
| **R-04** | API retornar `201 Created` sem gravar os campos enviados (`title`, `price`) | API | Alto | Média | 🟠 **Alto** | Validar *Body JSON* completo, nunca apenas o *Status Code*. |
| **R-05** | Formulários aceitarem campos preenchidos apenas com espaços (`"   "`) | Web | Médio | Alta | 🟡 **Médio** | Incluir cenários de espaço em branco na modelagem Caixa-Preta (`EP`/`BVA`). |
| **R-06** | Instabilidade ou latência alta em APIs/ambientes públicos externos | Ambos | Médio | Média | 🟡 **Médio** | Checar tempo de resposta (`ms`), usar *retries: 1* no CI e reter *trace*/vídeo em falhas. |

---

## 4. Critérios de Entrada e Saída (*Entry / Exit Criteria*)

### 4.1 Critérios de Entrada (*posso iniciar os testes?*)
* Ambientes públicos acessíveis (`automationexercise.com/login` e `dummyjson.com` respondendo `HTTP 200`).
* Dependências locais instaladas (`Playwright` + `Chromium`) e contas de teste definidas (sem credenciais reais expostas no repositório).
* Escopo e cenários modelados em `MM-001` e `BBD-001`.

### 4.2 Critérios de Saída (*posso liberar / encerrar?*)
* 100% dos casos planejados em `TC-001` executados (Web e API).
* Zero defeitos **Blocker** ou **Críticos** abertos nos fluxos principais sem tratamento/documentação.
* Defeitos encontrados registrados em `BR-001` com passos reproduzíveis, severidade × prioridade e evidências.
* Pipeline no GitHub Actions executando sem falhas inesperadas (cenários com bug conhecido em API/site público devidamente sinalizados).

---

## 5. Estratégia de Execução & Ferramentas

| Camada | Ferramenta / Artefato | Objetivo |
| :--- | :--- | :--- |
| **Cobertura** | `docs/Mind-Map.md` (`MM-001`) | Mapeamento visual inicial dos 4 ramos por frente. |
| **Modelagem** | `docs/Black-Box-Design.md` (`BBD-001`) | Partição de Equivalência, Valor Limite e Tabela de Decisão. |
| **Gestão** | `docs/Test-Cases.md` (`TC-001`) & `docs/azure-test-plans.csv` | Roteiros passo a passo rastreáveis e importáveis no Azure DevOps. |
| **BDD** | `docs/features/auth-and-api.feature` | Cenários declarativos em português (`# language: pt`). |
| **Automação** | Playwright + TypeScript (`POM` + `request` fixture) | Regressão rápida Web e API no mesmo projeto. |
| **CI/CD** | GitHub Actions (`.github/workflows/playwright.yml`) | Execução automática em `push`/`PR` com publicação de HTML Report e *traces*. |

---

## 6. Regra de Parecer Técnico (*Quality Gate*)

* **GO:** Todos os fluxos de risco Crítico/Alto aprovados, sem defeitos Blocker/Críticos abertos.
* **GO com ressalvas:** Fluxos críticos operando; existem defeitos Médios/Baixos ou itens não executados explicitamente listados e aceitos.
* **NO-GO:** Qualquer defeito Blocker/Crítico aberto em autenticação, segurança (`401`) ou contrato de dados.
