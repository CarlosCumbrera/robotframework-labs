*** Settings ***
Library    RequestsLibrary
Library    SeleniumLibrary

Suite Setup       Preparar Suite
Suite Teardown    Finalizar Suite

*** Variables ***
${BASE_URL}    https://reqres.in/api
${URL}         https://www.saucedemo.com
${BROWSER}     chrome
&{HEADERS}     x-api-key=free_user_3GENcd8J2Y4zyiYkPEEtDVAMmD8

*** Test Cases ***
API - Obtener Usuarios
    [Tags]    regresion
    Create Session    reqres    ${BASE_URL}    headers=${HEADERS}
    ${response}=    GET On Session    reqres    url=/users?page=2
    Status Should Be    200    ${response}

API - Usuario Inexistente
    [Tags]    regresion
    Create Session    reqres2    ${BASE_URL}    headers=${HEADERS}
    ${response}=    GET On Session    reqres2    url=/unknown/999    expected_status=404
    Status Should Be    404    ${response}

UI - Login Correcto
    [Tags]    regresion

    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

    Wait Until Element Is Visible    id:user-name    10s

    Input Text        id:user-name    standard_user
    Input Password    id:password     secret_sauce
    Click Button      id:login-button

    Wait Until Element Is Visible    css:.title    10s
    Element Text Should Be           css:.title    Products

    Close Browser

*** Keywords ***
Preparar Suite
    Log    Iniciando suite de regresión

Finalizar Suite
    Log    Finalizando suite de regresión