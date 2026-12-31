# Caderno de Casos de Teste (Test Cases) — Web & API

| Documento | Versão | Referências | Status |
| :--- | :---: | :---: | :---: |
| **TC-001** | 1.0 | `TP-001` / `MM-001` / `BBD-001` | Em revisão (pronto para execução) |

---

## 1. Convenções Aplicadas

* **`1 Passo = 1 Esperado`:** cada linha de passo contém uma única ação verificável e seu resultado esperado correspondente.
* **Pré-condição ≠ Passo 1:** o estado inicial fica separado da primeira ação.
* **Rastreabilidade 100% fechada:** todo ID modelado em [`Black-Box-Design.md`](./Black-Box-Design.md) está vinculado a pelo menos um caso de teste (`CT-01` a `CT-16`).
* **Execução:** os casos marcados como `⏳ Pendente` serão atualizados após a execução real da suíte em Playwright + verificação manual.

---

## 2. Frente Web — `https://automationexercise.com/login`

### CT-01 — [Login/Web] Autenticar usuário com credenciais válidas
* **Ref. Caixa-Preta:** `EP-W01` | `DT-W05` • **Tags:** `smoke`, `web`, `login`, `positivo` • **Prioridade:** `1`
* **Pré-condição:** Usuário deslogado; conta QA válida configurada em ambiente (`TEST_EMAIL` / `TEST_PASSWORD`).

| Passo | Ação | Resultado Esperado |
| :---: | :--- | :--- |
| 1 | Acessar `https://automationexercise.com/login`. | Tela carregada exibindo o bloco `"Login to your account"` com `Email Address`, `Password` e botão `Login`. |
| 2 | Preencher `Email Address` com a conta QA válida e `Password` com a senha correspondente. | Campos exibem os valores preenchidos, com a senha mascarada (`type="password"`). |
| 3 | Clicar no botão `Login`. | Redireciona para `/` exibindo `"Logged in as <Nome>"` e o link `"Logout"` no menu superior. |

### CT-02 — [Login/Web] Bloquear login com senha incorreta para e-mail cadastrado
* **Ref. Caixa-Preta:** `EP-W02` | `DT-W04` • **Tags:** `web`, `login`, `negativo`, `seguranca` • **Prioridade:** `1`
* **Pré-condição:** Usuário deslogado; e-mail `qa.existente@teste.com` previamente cadastrado com outra senha.

| Passo | Ação | Resultado Esperado |
| :---: | :--- | :--- |
| 1 | Acessar `https://automationexercise.com/login`. | Bloco `"Login to your account"` exibido. |
| 2 | Preencher `Email Address` com `qa.existente@teste.com` e `Password` com `SenhaErrada123`. | Campos preenchidos com senha mascarada. |
| 3 | Clicar no botão `Login`. | Permanece em `/login` e exibe a mensagem `"Your email or password is incorrect!"`. |

### CT-03 — [Login/Web] Bloquear login com e-mail não cadastrado
* **Ref. Caixa-Preta:** `EP-W03` | `DT-W03` • **Tags:** `web`, `login`, `negativo` • **Prioridade:** `2`
* **Pré-condição:** Usuário deslogado; e-mail `nao.existe.qa999@teste.com` não cadastrado no sistema.

| Passo | Ação | Resultado Esperado |
| :---: | :--- | :--- |
| 1 | Acessar `https://automationexercise.com/login`. | Bloco `"Login to your account"` exibido. |
| 2 | Preencher `Email Address` com `nao.existe.qa999@teste.com` e `Password` com `Qualquer123`. | Campos preenchidos com senha mascarada. |
| 3 | Clicar no botão `Login`. | Permanece em `/login` e exibe mensagem genérica `"Your email or password is incorrect!"`. |

### CT-04 — [Login/Web] Validar obrigatoriedade e formato de e-mail no formulário de Login
* **Ref. Caixa-Preta:** `EP-W04` | `EP-W05` | `EP-W06` | `DT-W01` | `DT-W02` • **Tags:** `web`, `login`, `negativo`, `validacao` • **Prioridade:** `2`
* **Pré-condição:** Usuário deslogado.
* **Massa de teste:** *(a)* `""` / `Qualquer123` • *(b)* `qa.existente@teste.com` / `""` • *(c)* `pedro.teste.com` / `Qualquer123`

| Passo | Ação | Resultado Esperado |
| :---: | :--- | :--- |
| 1 | Acessar `https://automationexercise.com/login`. | Bloco `"Login to your account"` exibido. |
| 2 | Preencher `Email Address` e `Password` conforme cada combinação *(a)*, *(b)* e *(c)*. | Campos exibem os valores testados. |
| 3 | Clicar no botão `Login`. | Envio bloqueado pela validação nativa HTML5 (`required` / `type="email"`), permanecendo em `/login`. |

### CT-05 — [Signup/Web] Avançar para o cadastro completo com nome e e-mail inéditos
* **Ref. Caixa-Preta:** `EP-W07` • **Tags:** `smoke`, `web`, `signup`, `positivo` • **Prioridade:** `1`
* **Pré-condição:** Usuário deslogado; e-mail único `qa.<timestamp>@teste.com` ainda não cadastrado.

| Passo | Ação | Resultado Esperado |
| :---: | :--- | :--- |
| 1 | Acessar `https://automationexercise.com/login`. | Bloco `"New User Signup!"` exibido com `Name`, `Email Address` e botão `Signup`. |
| 2 | Preencher `Name` com `Pedro QA` e `Email Address` com `qa.<timestamp>@teste.com`. | Campos preenchidos corretamente. |
| 3 | Clicar no botão `Signup`. | Redireciona para `/signup` exibindo `"ENTER ACCOUNT INFORMATION"`. |

### CT-06 — [Signup/Web] Bloquear cadastro ao informar e-mail já existente
* **Ref. Caixa-Preta:** `EP-W08` • **Tags:** `web`, `signup`, `negativo` • **Prioridade:** `2`
* **Pré-condição:** Usuário deslogado; conta com e-mail `qa.existente@teste.com` já cadastrada no sistema.

| Passo | Ação | Resultado Esperado |
| :---: | :--- | :--- |
| 1 | Acessar `https://automationexercise.com/login`. | Bloco `"New User Signup!"` exibido. |
| 2 | Preencher `Name` com `Pedro QA` e `Email Address` com `qa.existente@teste.com`. | Campos preenchidos corretamente. |
| 3 | Clicar no botão `Signup`. | Permanece em `/login`, não avança para `/signup` e exibe `"Email Address already exist!"`. |

### CT-07 — [Signup/Web] Validar obrigatoriedade, formato e bordas do campo Name no Signup
* **Ref. Caixa-Preta:** `EP-W09` | `BVA-W01` | `BVA-W02` • **Tags:** `web`, `signup`, `negativo`, `bva` • **Prioridade:** `3`
* **Pré-condição:** Usuário deslogado.
* **Massa de teste:** *(a)* `""` / `email-sem-arroba` • *(b)* `"   "` (apenas espaços) / `qa.<timestamp>@teste.com` • *(c)* `"A"` (1 caractere) / `qa.<timestamp>@teste.com`

| Passo | Ação | Resultado Esperado |
| :---: | :--- | :--- |
| 1 | Acessar `https://automationexercise.com/login`. | Bloco `"New User Signup!"` exibido. |
| 2 | Preencher `Name` e `Email Address` conforme cada caso *(a)*, *(b)* e *(c)*. | Campos exibem os valores testados. |
| 3 | Clicar no botão `Signup`. | Em *(a)* validação HTML5 bloqueia envio; em *(b)* espera-se rejeitar espaços em branco (validar comportamento real); em *(c)* registrar se aceita 1 caractere. |

---

## 3. Frente API REST — `https://dummyjson.com`

### CT-08 — [API/Products] Consultar produto existente (ID 1) validando contrato e latência
* **Ref. Caixa-Preta:** `EP-A01` | `BVA-A03` | `DT-A01` • **Tags:** `smoke`, `api`, `products`, `positivo`, `desempenho` • **Prioridade:** `1`
* **Pré-condição:** Conexão com internet ativa; endpoint público disponível.

| Passo | Ação | Resultado Esperado |
| :---: | :--- | :--- |
| 1 | Enviar `GET https://dummyjson.com/products/1` sem header `Authorization`. | Resposta retorna `HTTP 200 OK` em até `1500 ms`. |
| 2 | Validar os campos do corpo JSON retornado. | Contém `id: 1`, `title` (string não vazia), `price` (number > 0) e `category` (string). |

### CT-09 — [API/Products] Buscar produtos com termo existente (`q=phone`)
* **Ref. Caixa-Preta:** `EP-A02` • **Tags:** `api`, `products`, `positivo` • **Prioridade:** `2`
* **Pré-condição:** Conexão com internet ativa.

| Passo | Ação | Resultado Esperado |
| :---: | :--- | :--- |
| 1 | Enviar `GET https://dummyjson.com/products/search?q=phone`. | Resposta retorna `HTTP 200 OK` em até `1500 ms`. |
| 2 | Validar a lista de resultados no JSON. | Campo `total > 0` e array `products` possui ao menos 1 item. |

### CT-10 — [API/Products] Buscar produtos com termo inexistente
* **Ref. Caixa-Preta:** `EP-A03` • **Tags:** `api`, `products`, `positivo` • **Prioridade:** `3`
* **Pré-condição:** Conexão com internet ativa.

| Passo | Ação | Resultado Esperado |
| :---: | :--- | :--- |
| 1 | Enviar `GET https://dummyjson.com/products/search?q=termoinexistente123xyz`. | Resposta retorna `HTTP 200 OK`. |
| 2 | Validar a estrutura vazia do JSON. | `total === 0` e `products` retorna array vazio (`[]`). |

### CT-11 — [API/Products] Retornar 404 para ID inexistente (99999)
* **Ref. Caixa-Preta:** `EP-A04` • **Tags:** `api`, `products`, `negativo` • **Prioridade:** `2`
* **Pré-condição:** Conexão com internet ativa.

| Passo | Ação | Resultado Esperado |
| :---: | :--- | :--- |
| 1 | Enviar `GET https://dummyjson.com/products/99999`. | Resposta retorna `HTTP 404 Not Found`. |
| 2 | Validar o corpo JSON de erro. | Contém `"message": "Product with id '99999' not found"` sem expor *stack trace*. |

### CT-12 — [API/Products] Validar fronteiras inválidas de ID (`0` e `-1`)
* **Ref. Caixa-Preta:** `BVA-A01` | `BVA-A02` • **Tags:** `api`, `products`, `negativo`, `bva` • **Prioridade:** `2`
* **Pré-condição:** Conexão com internet ativa.

| Passo | Ação | Resultado Esperado |
| :---: | :--- | :--- |
| 1 | Enviar `GET https://dummyjson.com/products/0`. | Retorna `HTTP 404 Not Found` com `"message": "Product with id '0' not found"`. |
| 2 | Enviar `GET https://dummyjson.com/products/-1`. | Retorna `HTTP 404 Not Found` com `"message": "Product with id '-1' not found"`. |

### CT-13 — [API/Auth] Bloquear acesso à rota `/auth/me` sem token de autenticação
* **Ref. Caixa-Preta:** `EP-A05` | `DT-A02` • **Tags:** `smoke`, `api`, `auth`, `seguranca`, `negativo` • **Prioridade:** `1`
* **Pré-condição:** Requisição preparada sem o header `Authorization`.

| Passo | Ação | Resultado Esperado |
| :---: | :--- | :--- |
| 1 | Enviar `GET https://dummyjson.com/auth/me` sem `Authorization`. | Resposta retorna `HTTP 401 Unauthorized`. |
| 2 | Validar o corpo JSON retornado. | Contém `"message": "Access Token is required"` e nenhum dado privado de usuário. |

### CT-14 — [API/Auth] Bloquear acesso à rota `/auth/me` com token inválido
* **Ref. Caixa-Preta:** `EP-A06` | `DT-A03` • **Tags:** `api`, `auth`, `seguranca`, `negativo` • **Prioridade:** `1`
* **Pré-condição:** Header `Authorization: Bearer token-invalido` configurado.

| Passo | Ação | Resultado Esperado |
| :---: | :--- | :--- |
| 1 | Enviar `GET https://dummyjson.com/auth/me` com `Authorization: Bearer token-invalido`. | Resposta retorna `HTTP 401 Unauthorized`. |
| 2 | Validar o corpo JSON retornado. | Contém `"message": "Invalid/Expired Token!"` e nenhum dado privado de usuário. |

### CT-15 — [API/Products] Criar novo produto enviando payload JSON válido
* **Ref. Caixa-Preta:** `EP-A07` • **Tags:** `smoke`, `api`, `products`, `positivo` • **Prioridade:** `1`
* **Pré-condição:** Header `Content-Type: application/json` configurado.

| Passo | Ação | Resultado Esperado |
| :---: | :--- | :--- |
| 1 | Enviar `POST https://dummyjson.com/products/add` com body `{"title":"Smart TV 55","price":2500}`. | Resposta retorna `HTTP 201 Created`. |
| 2 | Validar os campos ecoados no JSON de resposta. | Retorna `id` numérico, `"title": "Smart TV 55"` e `"price": 2500`. |

### CT-16 — [API/Products] Validar comportamento ao enviar payload vazio (`{}`) no POST
* **Ref. Caixa-Preta:** `EP-A08` • **Tags:** `api`, `products`, `negativo`, `contrato` • **Prioridade:** `3`
* **Pré-condição:** Header `Content-Type: application/json` configurado.

| Passo | Ação | Resultado Esperado |
| :---: | :--- | :--- |
| 1 | Enviar `POST https://dummyjson.com/products/add` com body `{}`. | Idealmente retornaria `400 Bad Request` exigindo campos obrigatórios. *(Nota: registrar comportamento real da API mock em `BR-001` caso aceite com `201`.)* |

---

## 4. Matriz de Rastreabilidade (100% fechada)

| ID | Cenário | Frente | Ref. Caixa-Preta | Prioridade | Status |
| :---: | :--- | :---: | :--- | :---: | :---: |
| **CT-01** | Login válido | Web | `EP-W01`, `DT-W05` | 1 | ⏳ Pendente |
| **CT-02** | Login com senha incorreta | Web | `EP-W02`, `DT-W04` | 1 | ⏳ Pendente |
| **CT-03** | Login com e-mail não cadastrado | Web | `EP-W03`, `DT-W03` | 2 | ⏳ Pendente |
| **CT-04** | Obrigatoriedade e formato no Login | Web | `EP-W04`, `EP-W05`, `EP-W06`, `DT-W01`, `DT-W02` | 2 | ⏳ Pendente |
| **CT-05** | Signup com nome e e-mail inéditos | Web | `EP-W07` | 1 | ⏳ Pendente |
| **CT-06** | Signup com e-mail já cadastrado | Web | `EP-W08` | 2 | ⏳ Pendente |
| **CT-07** | Validações e bordas do campo `Name` | Web | `EP-W09`, `BVA-W01`, `BVA-W02` | 3 | ⏳ Pendente |
| **CT-08** | `GET /products/1` (contrato + SLA) | API | `EP-A01`, `BVA-A03`, `DT-A01` | 1 | ⏳ Pendente |
| **CT-09** | `GET /products/search?q=phone` | API | `EP-A02` | 2 | ⏳ Pendente |
| **CT-10** | Busca sem resultados | API | `EP-A03` | 3 | ⏳ Pendente |
| **CT-11** | `GET /products/99999` (404) | API | `EP-A04` | 2 | ⏳ Pendente |
| **CT-12** | Fronteiras de ID (`0` e `-1`) | API | `BVA-A01`, `BVA-A02` | 2 | ⏳ Pendente |
| **CT-13** | `GET /auth/me` sem token (401) | API | `EP-A05`, `DT-A02` | 1 | ⏳ Pendente |
| **CT-14** | `GET /auth/me` com token inválido (401) | API | `EP-A06`, `DT-A03` | 1 | ⏳ Pendente |
| **CT-15** | `POST /products/add` válido (201) | API | `EP-A07` | 1 | ⏳ Pendente |
| **CT-16** | `POST /products/add` vazio (`{}`) | API | `EP-A08` | 3 | ⏳ Pendente |

> **Observação sobre `DT-A04`:** o cenário autenticado com token válido (`GET /auth/me` → `200 OK`) está previsto como evolução futura ao integrar o fluxo `POST /auth/login`.
