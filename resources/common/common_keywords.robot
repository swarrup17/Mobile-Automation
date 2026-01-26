*** Settings ***
Library    AppiumLibrary

*** Keywords ***
Open Swag Labs App
    [Arguments]    ${PLATFORM_NAME}=Android    ${DEVICE_NAME}=emulator-5554
    Open Application    http://localhost:4723
    ...    platformName=${PLATFORM_NAME}
    ...    deviceName=${DEVICE_NAME}
    ...    app=${APP_PATH}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    ...    automationName=UiAutomator2
    ...    noReset=false
    ...    fullReset=false

Close Swag Labs App
    AppiumLibrary.Close Application

Wait And Click Element
    [Arguments]    ${locator}    ${timeout}=10s
    AppiumLibrary.Wait Until Element Is Visible    ${locator}    ${timeout}
    AppiumLibrary.Click Element    ${locator}

Wait And Input Text
    [Arguments]    ${locator}    ${text}    ${timeout}=10s
    AppiumLibrary.Wait Until Element Is Visible    ${locator}    ${timeout}
    AppiumLibrary.Input Text    ${locator}    ${text}

Verify Element Text
    [Arguments]    ${locator}    ${expected_text}
    ${actual_text}=    AppiumLibrary.Get Text    ${locator}
    Should Be Equal    ${actual_text}    ${expected_text}