*** Settings ***
Documentation     calculadora básica

*** Test Cases ***
Calculadora Basica
    ${a}=    Set Variable    8
    ${b}=    Set Variable    80
    ${suma}=              Evaluate    ${a} + ${b}
    ${resta}=             Evaluate    ${a} - ${b}
    ${multiplicacion}=    Evaluate    ${a} * ${b}
    ${division}=          Evaluate    ${a} / ${b}
    Log To Console    Suma: ${suma}
    Log To Console    Resta: ${resta}
    Log To Console    Multiplicación: ${multiplicacion}
    Log To Console    División: ${division}
    Should Be Equal As Numbers    ${multiplicacion}    640