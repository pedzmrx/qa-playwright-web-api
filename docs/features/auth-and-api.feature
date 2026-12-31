# language: pt
Funcionalidade: Autenticação Web e Contratos de API REST
  Como usuário e consumidor dos serviços
  Quero autenticar com segurança na Web e consultar/criar produtos via API
  Para garantir integridade funcional, segurança de acesso e previsibilidade de contrato

  # ----------------------------------------------------------------------------
  # FRENTE WEB — https://automationexercise.com/login
  # ----------------------------------------------------------------------------

  @web @login @positivo @smoke
  Cenário: Autenticar usuário com credenciais válidas
    Dado que o usuário está deslogado na página de login
    Quando realiza login com credenciais válidas configuradas no ambiente
    Então o sistema redireciona para a página inicial ("/")
    E exibe a identificação "Logged in as" junto à opção "Logout"

  @web @login @negativo
  Esquema do Cenário: Bloquear login ao informar credenciais inválidas
    Dado que o usuário está deslogado na página de login
    Quando tenta realizar login com e-mail "<email>" e senha "<senha>"
    Então o sistema permanece na página de login
    E exibe a mensagem "<mensagem>"

    Exemplos:
      | email                      | senha          | mensagem                              |
      | qa.existente@teste.com     | SenhaErrada123 | Your email or password is incorrect!  |
      | nao.existe.qa999@teste.com | Qualquer123    | Your email or password is incorrect!  |

  @web @login @negativo @validacao
  Esquema do Cenário: Impedir submissão do formulário de login com campos obrigatórios ou formato inválido
    Dado que o usuário está deslogado na página de login
    Quando tenta realizar login com e-mail "<email>" e senha "<senha>"
    Então a validação nativa impede o envio do formulário
    E o usuário permanece na página de login

    Exemplos:
      | email                  | senha       |
      |                        | Qualquer123 |
      | qa.existente@teste.com |             |
      | pedro.teste.com        | Qualquer123 |

  @web @signup @positivo @smoke
  Cenário: Avançar para o cadastro completo com nome e e-mail inéditos
    Dado que o usuário está deslogado na página de login
    Quando inicia o cadastro com nome "Pedro QA" e um e-mail inédito válido
    Então o sistema redireciona para "/signup"
    E exibe o título "ENTER ACCOUNT INFORMATION"

  @web @signup @negativo
  Cenário: Bloquear cadastro ao informar e-mail já existente
    Dado que existe uma conta cadastrada com o e-mail "qa.existente@teste.com"
    E o usuário está deslogado na página de login
    Quando inicia o cadastro com nome "Pedro QA" e e-mail "qa.existente@teste.com"
    Então o sistema permanece na página de login
    E exibe a mensagem "Email Address already exist!"

  # ----------------------------------------------------------------------------
  # FRENTE API REST — https://dummyjson.com
  # ----------------------------------------------------------------------------

  @api @products @positivo @smoke @desempenho
  Cenário: Consultar produto existente validando contrato e tempo de resposta
    Quando envia uma requisição GET para "/products/1"
    Então o status HTTP retornado é 200
    E o tempo de resposta é menor ou igual a 1500 ms
    E o corpo JSON contém id 1, title preenchido, price maior que 0 e category

  @api @products @negativo @bva
  Esquema do Cenário: Retornar 404 para IDs de produto inexistentes ou fora da fronteira
    Quando envia uma requisição GET para "/products/<id>"
    Então o status HTTP retornado é 404
    E o corpo JSON contém a mensagem "<mensagem>"

    Exemplos:
      | id    | mensagem                       |
      | 0     | Product with id '0' not found  |
      | -1    | Product with id '-1' not found |
      | 99999 | Product with id '99999' not found |

  @api @auth @seguranca @negativo @smoke
  Esquema do Cenário: Bloquear acesso à rota protegida sem autenticação válida
    Quando envia uma requisição GET para "/auth/me" com Authorization "<header>"
    Então o status HTTP retornado é 401
    E o corpo JSON contém a mensagem "<mensagem>"

    Exemplos:
      | header                | mensagem                  |
      |                       | Access Token is required  |
      | Bearer token-invalido | Invalid/Expired Token!    |

  @api @products @positivo @smoke
  Cenário: Criar novo produto com payload JSON válido
    Quando envia uma requisição POST para "/products/add" com título "Smart TV 55" e preço 2500
    Então o status HTTP retornado é 201
    E o corpo JSON retorna id numérico junto aos campos "Smart TV 55" e 2500
