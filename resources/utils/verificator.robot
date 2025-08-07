*** Settings ***
Library     Validator.py
Library    Collections
Library    String

*** Variables ***
${IBAN_REGEX.regex}    ^[A-Z]{2}[0-9]{2}[A-Z0-9]{1,30}$
@{INVALID_IBANS}    ${EMPTY}
...                 ${SPACE}
...                 GB
...                 GB@12
...                 gb1234567890123456

*** Keywords ***
IBAN Regex Verification
    [Arguments]    ${iban}    ${pattern}=${IBAN_REGEX.regex}
    ${iban_clean}=    Remove String    ${iban}    ${SPACE}    -
    Should Match Regexp    ${iban_clean}    ${pattern}    CatchError

IBAN MOD97 Verification
    [Arguments]    ${iban}
    ${result}=      Validate IBAN with MOD97  ${iban}
    Should Be True    ${result}    CatchError

IBAN Combined Verification
    [Arguments]    ${iban}
    Run Keyword And Continue On Failure    IBAN Regex Verification    ${iban}
    Run Keyword If    "${PREV_TEST_STATUS}" != "FAIL"    IBAN MOD97 Verification    ${iban}


#UNIT TESTS
#*** Tasks ***
TEST TRY INVALID IBAN
    [Tags]      UNIT TEST
    [Documentation]    Verifies that invalid IBANs are correctly rejected by the IBAN MOD97 Verification keyword.
    FOR    ${iban}    IN    @{INVALID_IBANS}
        Run Keyword And Expect Error    CatchError    IBAN MOD97 Verification    ${iban}
    END
    Log    Expected to fail MOD97 verification: @{INVALID_IBANS}

TEST TRY INVALID IBAN WITH REGEX
    [Tags]      UNIT TEST
    [Documentation]    Verifies that invalid IBANs are correctly rejected by the IBAN Regex Verification keyword.
    FOR    ${iban}    IN    @{INVALID_IBANS}
        Run Keyword And Expect Error    CatchError*    IBAN Regex Verification    ${iban}
    END
    Log    Expected to fail regex verification: @{INVALID_IBANS}

TEST TRY INVALID IBAN WITH COMBINED
    [Tags]      UNIT TEST
    [Documentation]    Verifies that invalid IBANs are correctly rejected by the IBAN Combined Verification keyword.
    FOR    ${iban}    IN    @{INVALID_IBANS}
        Run Keyword And Expect Error    *    IBAN Combined Verification    ${iban}
    END
    Log    Expected to fail combined verification: @{INVALID_IBANS}