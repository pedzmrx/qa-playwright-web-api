# Especificação de Testes de Caixa-Preta (Black-Box Test Design)

| Documento | Versão | Referência | Técnicas Aplicadas |
| :--- | :---: | :---: | :--- |
| **BBD-001** | 1.0 | `TP-001` / `MM-001` | Partição de Equivalência (EP), Análise de Valor Limite (BVA) & Tabela de Decisão (DT) |

---

## 1. Resumo das Técnicas

* **Partição de Equivalência (EP):** divide entradas em classes válidas e inválidas, selecionando 1 dado representativo por classe.
* **Análise de Valor Limite (BVA):** testa as fronteiras exatas das faixas ordenáveis (`min-1`, `min`, `min+1` e extremos).
* **Tabela de Decisão (DT):** garante cobertura de combinações `SIM / NÃO` quando o comportamento depende de múltiplas condições ao mesmo tempo.

---

## 2. Frente Web — `automationexercise.com/login`

### 2.1 Partição de Equivalência (EP) — Login & Signup

| ID | Bloco | Parâmetro | Classe de Entrada | Dado Concreto de Teste | Tipo | Resultado Esperado |
| :---: | :--- | :--- | :--- | :--- | :---: | :--- |
| **EP-W01** | Login | Email / Password | Credenciais válidas e ativas | Conta QA válida (via env/setup) | **Válida** | Redireciona para `/` exibindo `Logged in as <Nome>` e link `Logout`. |
| **EP-W02** | Login | Password | E-mail válido + senha incorreta | `qa.existente@teste.com` / `SenhaErrada123` | **Inválida** | Permanece em `/login` e exibe `Your email or password is incorrect!`. |
| **EP-W03** | Login | Email | E-mail não cadastrado | `nao.existe.qa999@teste.com` / `Qualquer123` | **Inválida** | Permanece em `/login` e exibe `Your email or password is incorrect!`. |
| **EP-W04** | Login | Email | Campo obrigatório vazio | `""` / `Qualquer123` | **Inválida** | Validação HTML5 (`required`) bloqueia envio do formulário. |
| **EP-W05** | Login | Password | Campo obrigatório vazio | `qa.existente@teste.com` / `""` | **Inválida** | Validação HTML5 (`required`) bloqueia envio do formulário. |
| **EP-W06** | Login | Email | Formato inválido (sem `@`) | `pedro.teste.com` / `Qualquer123` | **Inválida** | Validação HTML5 (`type="email"`) bloqueia envio do formulário. |
| **EP-W07** | Signup | Name / Email | Nome válido + e-mail inédito | `Pedro QA` / `qa.<timestamp>@teste.com` | **Válida** | Avança para a tela `/signup` (`ENTER ACCOUNT INFORMATION`). |
| **EP-W08** | Signup | Email | E-mail já cadastrado | `Pedro QA` / `qa.existente@teste.com` | **Inválida** | Permanece em `/login` e exibe `Email Address already exist!`. |
| **EP-W09** | Signup | Name / Email | Campos vazios ou e-mail inválido | `""` / `email-sem-arroba` | **Inválida** | Validação HTML5 bloqueia envio do formulário. |

### 2.2 Valor Limite & Entradas de Borda (BVA / Edge) — Web

| ID | Bloco | Ponto de Borda | Dado Concreto de Teste | Classificação | Comportamento Esperado |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **BVA-W01** | Signup | `Name` apenas com espaços | `"   "` / `qa.<timestamp>@teste.com` | **Inválida** | Deve tratar como campo vazio e impedir avanço para `/signup`. *(Verificar comportamento real — candidato a Bug!)* |
| **BVA-W02** | Signup | `Name` com 1 caractere | `"A"` / `qa.<timestamp>@teste.com` | **Borda mínima** | Registrar comportamento real da aplicação (aceita ou exige mínimo). |

### 2.3 Tabela de Decisão (DT) — Bloco `Login`

| ID | E-mail preenchido? | E-mail válido (tem `@`)? | E-mail cadastrado? | Senha correta? | Resultado Esperado |
| :---: | :---: | :---: | :---: | :---: | :--- |
| **DT-W01** | NÃO | — | — | — | Bloqueio nativo do formulário (`EP-W04`). |
| **DT-W02** | SIM | NÃO | — | — | Bloqueio nativo de formato de e-mail (`EP-W06`). |
| **DT-W03** | SIM | SIM | NÃO | — | Erro: `Your email or password is incorrect!` (`EP-W03`). |
| **DT-W04** | SIM | SIM | SIM | NÃO | Erro: `Your email or password is incorrect!` (`EP-W02`). |
| **DT-W05** | SIM | SIM | SIM | SIM | Acesso liberado → redireciona para `/` (`EP-W01`). |

---

## 3. Frente API REST — `dummyjson.com`

### 3.1 Partição de Equivalência (EP) — API

| ID | Endpoint | Classe de Entrada | Dado / Header | Tipo | Resultado Esperado |
| :---: | :--- | :--- | :--- | :---: | :--- |
| **EP-A01** | `GET /products/1` | ID válido existente | Sem header especial | **Válida** | `HTTP 200 OK`, JSON com `id: 1`, `title`, `price` (número), `category` (string); tempo ≤ 1500 ms. |
| **EP-A02** | `GET /products/search?q=phone` | Termo com resultados | `q=phone` | **Válida** | `HTTP 200 OK`, `total > 0` e `products.length > 0`. |
| **EP-A03** | `GET /products/search?q=...` | Termo sem resultados | `q=termoinexistente123xyz` | **Válida (vazio)** | `HTTP 200 OK`, `total === 0` e `products` vazio (`[]`). |
| **EP-A04** | `GET /products/99999` | ID inexistente | `id = 99999` | **Inválida** | `HTTP 404 Not Found`, `message` indicando produto não encontrado. |
| **EP-A05** | `GET /auth/me` | Rota protegida sem token | Sem `Authorization` | **Inválida (Seg.)** | `HTTP 401 Unauthorized`, `message: "Access Token is required"`. |
| **EP-A06** | `GET /auth/me` | Token inválido/forjado | `Authorization: Bearer token-invalido` | **Inválida (Seg.)** | `HTTP 401 Unauthorized` (não retornar dados do usuário). |
| **EP-A07** | `POST /products/add` | JSON válido com campos | `{"title":"Smart TV 55","price":2500}` | **Válida** | `HTTP 201 Created`, retornando `id` numérico + `title` e `price` idênticos ao enviado. |
| **EP-A08** | `POST /products/add` | Body vazio / sem campos | `{}` | **Inválida** | Registrar comportamento real da API (API mock aceita ou retorna `400`). |

### 3.2 Análise de Valor Limite (BVA) — ID de Produto (`GET /products/:id`)

| ID | Fronteira | Valor | Classificação | Resultado Esperado |
| :---: | :--- | :---: | :---: | :--- |
| **BVA-A01** | Abaixo do mínimo | `-1` | **Inválida** | `HTTP 404 Not Found` (sem erro `500`). |
| **BVA-A02** | Limite zero | `0` | **Inválida** | `HTTP 404 Not Found` (sem erro `500`). |
| **BVA-A03** | Limite mínimo válido | `1` | **Válida** | `HTTP 200 OK` com objeto do produto `1` (`EP-A01`). |

### 3.3 Tabela de Decisão (DT) — Autenticação em Rotas da API

| ID | Rota protegida? | Header `Authorization` enviado? | Token válido? | Status Esperado |
| :---: | :---: | :---: | :---: | :---: |
| **DT-A01** | NÃO (`/products/1`) | NÃO | — | `200 OK` |
| **DT-A02** | SIM (`/auth/me`) | NÃO | — | `401 Unauthorized` (`EP-A05`) |
| **DT-A03** | SIM (`/auth/me`) | SIM | NÃO | `401 Unauthorized` (`EP-A06`) |
| **DT-A04** | SIM (`/auth/me`) | SIM | SIM | `200 OK` *(cobertura futura com fluxo de login)* |
