*** Settings ***
Resource    ../../resources/api/iban_api.robot
Resource    ../../resources/config/iban_countries.data.robot
Resource    ../../resources/utils/verificator.robot
Library     OperatingSystem
Library     Collections
Default Tags    API

*** Test Cases ***
Test 10 IBAN Numbers For Each Available Country
    [Tags]    Iban
    Set Test Variable     ${AMOUNT}    2
    ${IBANOBJECTS}=       Create List
    FOR    ${COUNTRY}    IN    @{IBANCOUNTRIES}
        ${response}=      Request ${AMOUNT} IBAN Numbers For ${COUNTRY}
        ${body}=          Convert To Dictionary    ${response.json()}
        ${iban_list}=     Get From Dictionary      ${body}    iban
        ${IBAN_OBJECT}=   Create Dictionary    country=${COUNTRY}    ibans=${iban_list}
        Append To List    ${IBANOBJECTS}       ${IBAN_OBJECT}
    END
    FOR    ${IBAN_OBJECT}    IN    @{IBANOBJECTS}
        ${COUNTRY}=         Get From Dictionary    ${IBAN_OBJECT}    country
        ${IBANS}=           Get From Dictionary    ${IBAN_OBJECT}    ibans
        FOR    ${IBAN}    IN    @{IBANS}
            Log    Verifying IBAN: ${IBAN} from ${COUNTRY}
            IBAN Combined Verification    ${IBAN}
        END
    END

Test Iban Number For Belgium
    [Tags]    Iban   Regression
    ${response}=      Request 1 IBAN Numbers For Belgium
    IBAN Regex Verification   ${response.json()["iban"][0]}