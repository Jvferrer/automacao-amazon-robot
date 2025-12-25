*** Settings ***
Documentation    Amazon Testes :: Suite automatizada (BDD + Page Object)
Resource         ../resources/keywords/AmazonKeywords.robot
Test Setup       Iniciar sessao no navegador
Test Teardown    Finalizar sessao no navegador

*** Test Cases ***
CT01 - Acessar pagina de Eletronicos
    [Tags]    smoke    navegacao
    Dado que o usuario acessa a home da Amazon
    Dado que o usuario acessa a pagina de Eletronicos
    Entao a pagina de Eletronicos deve ser exibida

CT02 - Pesquisar produto
    [Tags]    regressao    busca
    Dado que o usuario acessa a home da Amazon
    Quando o usuario pesquisa o produto    ${PRODUTO}
    Entao os resultados da pesquisa devem ser exibidos

CT03 - Acessar Produtos Mais Vendidos
    [Tags]    navegacao
    Dado que o usuario acessa a home da Amazon
    Quando o usuario acessa a pagina de Mais Vendidos
    Entao a pagina de Mais Vendidos deve ser exibida

CT04 - Acessar Ofertas do Dia
    [Tags]    navegacao
    Dado que o usuario acessa a home da Amazon
    Quando o usuario acessa a pagina de Ofertas do Dia
    Entao a pagina de Ofertas do Dia deve ser exibida

CT05 - Pesquisar produto inexistente
    [Tags]    regressao    negativo
    Dado que o usuario acessa a home da Amazon
    Quando o usuario pesquisa o produto    produto_inexistente_123xyz
    Entao deve ser exibida mensagem de nenhum resultado
