*** Settings ***
Library     SeleniumLibrary
Resource    login_page.resource
Suite Setup       Open Browser    https://www.saucedemo.com    chrome
Suite Teardown    Close Browser
Test Template     Validar Intento De Login

*** Test Cases ***           USUARIO              CLAVE            RESULTADO_ESPERADO
Usuario estandar             standard_user        secret_sauce     exito
Usuario bloqueado            locked_out_user      secret_sauce     error
Clave incorrecta             standard_user        clave_invalida   error
Usuario vacio                ${EMPTY}             secret_sauce     error

Agregar Producto Al Carrito
    [Template]    NONE
    Go To    https://www.saucedemo.com
    Ingresar Credenciales    standard_user    secret_sauce
    Wait Until Page Contains    Products    timeout=5s
    Agregar Backpack Al Carrito
    Verificar Carrito Con Un Producto
    Sleep    20s

*** Keywords ***
Validar Intento De Login
    [Arguments]    ${usuario}    ${clave}    ${resultado}
    Go To    https://www.saucedemo.com
    Ingresar Credenciales    ${usuario}    ${clave}
    Run Keyword If    '${resultado}' == 'exito'
    ...    Wait Until Page Contains    Products
    ...    ELSE
    ...    Element Should Be Visible    css:h3[data-test='error']

Agregar Backpack Al Carrito
    Click Button    id:add-to-cart-sauce-labs-backpack

Verificar Carrito Con Un Producto
    Element Text Should Be    css:span.shopping_cart_badge    1