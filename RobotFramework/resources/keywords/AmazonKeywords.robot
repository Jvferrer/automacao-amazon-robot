*** Settings ***
Library    SeleniumLibrary
Resource   ../Variables.robot
Resource   ../pages/AmazonHomePage.robot

*** Keywords ***
# ================= SETUP =================
Iniciar sessao no navegador
    Open Browser    ${URL_AMAZON}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    ${TIMEOUT}

Finalizar sessao no navegador
    Close Browser

# ================= GIVEN =================
Dado que o usuario acessa a home da Amazon
    Abrir home da Amazon

Dado que o usuario acessa a pagina de Eletronicos
    Acessar pagina de Eletronicos

# ================= WHEN =================
Quando o usuario pesquisa o produto
    [Arguments]    ${produto}
    Pesquisar produto na Amazon    ${produto}

Quando o usuario acessa a pagina de Mais Vendidos
    Acessar pagina de Mais Vendidos

Quando o usuario acessa a pagina de Ofertas do Dia
    Acessar pagina de Ofertas do Dia

# ================= THEN =================
Entao a pagina de Eletronicos deve ser exibida
    Page Should Contain    ${TXT_ELETRONICOS}

Entao os resultados da pesquisa devem ser exibidos
    Wait Until Element Is Visible    ${LISTA_RESULTADOS}    ${TIMEOUT}
    Page Should Contain Element      ${LISTA_RESULTADOS}

Entao deve ser exibida mensagem de nenhum resultado
    Wait Until Page Contains    ${MSG_NENHUM_RESULTADO}    ${TIMEOUT}

Entao a pagina de Mais Vendidos deve ser exibida
    Page Should Contain    ${TXT_MAIS_VENDIDOS}

Entao a pagina de Ofertas do Dia deve ser exibida
    Page Should Contain    ${TXT_OFERTAS_DIA}
