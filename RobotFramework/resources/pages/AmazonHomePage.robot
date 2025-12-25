*** Settings ***
Library    SeleniumLibrary
Resource   ../Variables.robot

*** Keywords ***
Abrir home da Amazon
    Go To    ${URL_AMAZON}
    Wait Until Element Is Visible    id=nav-logo-sprites    ${TIMEOUT}

Acessar pagina de Eletronicos
    Click Element    xpath=//a[contains(text(),"Eletrônicos")]

Acessar pagina de Mais Vendidos
    Click Element    xpath=//a[contains(text(),"Mais Vendidos")]

Acessar pagina de Ofertas do Dia
    Click Element    xpath=//a[contains(text(),"Ofertas do Dia")]

Pesquisar produto na Amazon
    [Arguments]    ${produto}
    Input Text    id=twotabsearchtextbox    ${produto}
    Press Keys    id=twotabsearchtextbox    ENTER
