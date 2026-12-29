# Mapa Mental de Cobertura — Web & API

| Documento | Versão | Referência | Escopo |
| :--- | :---: | :---: | :--- |
| **MM-001** | 1.0 | `TP-001` | AutomationExercise (`/login`) & DummyJSON API |

> Os 4 ramos padrão garantem visão rápida de cobertura antes da escrita detalhada de casos de teste e automação: **Caminho Feliz**, **Validações e Bordas**, **Fluxos Alternativos / Erros** e **Segurança, Usabilidade e Desempenho**.

---

## 1. Frente Web — `automationexercise.com/login`

```text
Tela /login (Web)
├── A. Bloco "Login to your account"
│   ├── 1. Caminho Feliz
│   │   └── E-mail e senha válidos → redireciona para "/" exibindo "Logged in as <Nome>" e "Logout"
│   ├── 2. Validações e Bordas
│   │   ├── Campo Email Address vazio → validação nativa bloqueia envio
│   │   ├── Campo Password vazio → validação nativa bloqueia envio
│   │   ├── E-mail sem "@" (ex.: "pedro.teste.com") → validação nativa bloqueia envio
│   │   └── Campos preenchidos apenas com espaços ("   ") → deve bloquear login
│   ├── 3. Fluxos Alternativos e Erros
│   │   ├── E-mail cadastrado + senha incorreta → exibe "Your email or password is incorrect!"
│   │   └── E-mail não cadastrado + senha qualquer → exibe "Your email or password is incorrect!"
│   └── 4. Segurança e Usabilidade
│       ├── Campo Password mascara caracteres digitados (type="password")
│       ├── Navegação por teclado (Tab + Enter) funciona entre campos e botão Login
│       └── Responsividade em viewport mobile (360px) sem cortar campos ou botão
│
└── B. Bloco "New User Signup!"
    ├── 1. Caminho Feliz
    │   └── Nome + e-mail inédito válido → avança para "/signup" (formulário completo)
    ├── 2. Validações e Bordas
    │   ├── Name vazio → validação nativa bloqueia envio
    │   ├── Email Address vazio → validação nativa bloqueia envio
    │   ├── E-mail sem formato válido ("pedro@") → bloqueia envio
    │   ├── Name com 1 caractere / apenas espaços ("   ") → verificar tratamento real
    │   └── E-mail com espaços nas pontas (" qa@teste.com ") → verificar trim/validação
    ├── 3. Fluxos Alternativos e Erros
    │   └── E-mail já cadastrado → permanece em "/login" e exibe "Email Address already exist!"
    └── 4. Segurança e Usabilidade
        ├── Botão Signup não envia dados duplicados em duplo clique
        └── Layout legível e botões clicáveis em desktop e mobile
```

---

## 2. Frente API REST — `dummyjson.com`

```text
DummyJSON API REST
├── A. Produtos (/products)
│   ├── 1. Caminho Feliz
│   │   ├── GET /products/1 → HTTP 200, JSON com id, title, price, category e tipos corretos
│   │   ├── GET /products/search?q=phone → HTTP 200, array products não vazio e total > 0
│   │   └── POST /products/add (JSON válido) → HTTP 201, retorna novo id + title + price enviados
│   ├── 2. Validações e Bordas
│   │   ├── GET /products/0 → fronteira inferior inválida (esperado 404)
│   │   ├── GET /products/-1 → ID negativo (esperado 404)
│   │   ├── GET /products/99999 → ID inexistente (HTTP 404 + mensagem clara)
│   │   └── POST /products/add com payload vazio / sem Content-Type → registrar comportamento real
│   ├── 3. Fluxos Alternativos e Erros
│   │   └── GET /products/search?q=termoinexistente123 → HTTP 200 com products=[] e total=0
│   └── 4. Desempenho e Contrato
│       ├── Tempo de resposta ≤ 1500 ms nas rotas de catálogo
│       └── Não expor stack trace interno em respostas 404
│
└── B. Autenticação (/auth/me)
    ├── 1. Segurança / Controle de Acesso
    │   ├── GET /auth/me sem header Authorization → HTTP 401 ("Access Token is required")
    │   └── GET /auth/me com Bearer token inválido → HTTP 401
    └── 2. Contrato de Erro
        └── Resposta de erro em JSON válido com campo "message" explicativo (sem dados privados)
```
