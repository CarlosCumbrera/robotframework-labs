*** Settings ***
Library    RequestsLibrary
Library    Collections
Library    JSONLibrary

*** Variables ***
${BASE_URL}    https://reqres.in/api
&{HEADERS}     x-api-key=free_user_3GENcd8J2Y4zyiYkPEEtDVAMmD8

*** Test Cases ***
Obtener Lista De Usuarios
    Create Session    reqres    ${BASE_URL}    headers=${HEADERS}
    ${response}=    GET On Session    reqres    url=/users?page=2
    Status Should Be    200    ${response}
    ${total}=    Get Value From Json    ${response.json()}    $.total
    Should Be True    ${total[0]} > 0

Crear Nuevo Usuario
    Create Session    reqres    ${BASE_URL}    headers=${HEADERS}
    &{payload}=    Create Dictionary    name=Carlos    job=QA Engineer
    ${response}=    POST On Session    reqres    url=/users    json=${payload}
    Status Should Be    201    ${response}
    Should Be Equal    ${response.json()}[name]    Carlos

Obtener Usuario Inexistente
    Create Session    reqres    ${BASE_URL}    headers=${HEADERS}
    ${response}=    GET On Session    reqres    url=/unknown/999    expected_status=404
    Status Should Be    404    ${response}