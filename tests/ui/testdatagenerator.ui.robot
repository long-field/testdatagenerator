*** Settings ***
Library         Browser
Resource        ../../resources/config/config.robot
Resource        ../../resources/ui_components/testdatagenerator.page.robot
Resource        ../../resources/utils/verificator.robot
Suite Setup     Open Testdatagenerator In New Browser Window
Suite Teardown      Close Browser
Metadata      Suite  Testdata generator ui testen

*** Test Cases ***
UI Generates Valid IBAN for Belgium
    [Tags]  UI Regression Iban
    ${iban_list}=    Generate IBAN via UI
    FOR    ${iban}    IN    @{iban_list}
        Log    Verify IBAN: ${iban}
        IBAN Regex Verification   ${iban}
        Log    IBAN ${iban} format ok
    END

UI Generates Multiple Valid IBANs for France
    [Tags]  UI Regression Iban
    ${iban_list}=    Generate IBAN via UI    France   3
    FOR    ${iban}    IN    @{iban_list}
        Log    Verify IBAN: ${iban}
        IBAN Regex Verification    ${iban}
        Log    IBAN ${iban} format ok
    END