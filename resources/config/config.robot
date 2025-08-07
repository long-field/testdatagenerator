*** Settings ***
Library     Browser

*** Variables ***
${TESTDATAGENERATOR_URL}    https://testdatagenerator.bignited.be

*** Keywords ***
Open Testdatagenerator In New Browser Window
    [Arguments]     ${headless}=false    ${devtools}=false   ${slowMo}=0
    Log To Console    🛠️Setting up Browser with: Headless=${headless}, Devtools=${devtools} and SlowMo timeout=${slowMo}
    New Browser     chromium    headless=${headless}      args=["--start-maximised"]  slowMo=${slowMo}    devtools=${devtools}
    New Context    viewport=${None}
    New Page    ${TESTDATAGENERATOR_URL}
    Log To Console    🚀Chrome Browser Launched on: ${TESTDATAGENERATOR_URL}
    Wait For Load State     networkidle     timeout=5s

#*** Test Cases ***
TEST OPEN BROWSER
    Open Testdatagenerator In New Browser Window    ${False}     ${False}    1