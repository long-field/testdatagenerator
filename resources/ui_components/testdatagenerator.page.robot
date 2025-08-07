*** Settings ***
Resource    ../config/config.robot
Library     String

*** Variables ***
${IBAN_DROPDOWN_BUTTON}  id=/iban-header-button
${COUNTRY_DROPDOWN}      id=/iban-0
${AMOUNT_INPUT}          id=/iban-1
${GENERATE_BUTTON}       id=/iban-generate-button
${RESULT_TEXT}           id=iban-text

*** Keywords ***
Expand IBAN
    ${expanded}=    Get Attribute    ${IBAN_DROPDOWN_BUTTON}    aria-expanded
    Run Keyword Unless    '${expanded}' == 'true'    Click    ${IBAN_DROPDOWN_BUTTON}
    Wait For Elements State    ${COUNTRY_DROPDOWN}    visible    timeout=5s

Select Country
    [Arguments]    ${country}
    Select Options By    ${COUNTRY_DROPDOWN}    value    ${country}

Set IBAN Amount
    [Arguments]    ${amount}
    Fill Text    ${AMOUNT_INPUT}    ${amount}

Generate IBAN via UI
    [Arguments]    ${country}=Belgium    ${amount}=1
    Expand IBAN
    Select Country    ${country}
    Set IBAN Amount   ${amount}
    Click             ${GENERATE_BUTTON}
    Wait For Elements State    ${RESULT_TEXT}    visible    timeout=5s
    ${result}=        Get Text    ${RESULT_TEXT}
    ${iban_list}=     Split String    ${result}    \n
    RETURN       ${iban_list}