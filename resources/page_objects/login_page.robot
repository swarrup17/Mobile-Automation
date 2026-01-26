*** Settings ***
Resource    ../locators/login_locators.robot
Resource    ../common/common_keywords.robot

*** Keywords ***
Enter Username
    [Arguments]    ${username}
    Wait And Input Text    ${LOGIN_USERNAME_FIELD}    ${username}

Enter Password
    [Arguments]    ${password}
    Wait And Input Text    ${LOGIN_PASSWORD_FIELD}    ${password}

Click Login Button
    Wait And Click Element    ${LOGIN_BUTTON}

Login With Credentials
    [Arguments]    ${username}    ${password}
    Enter Username    ${username}
    Enter Password    ${password}
    Click Login Button

Verify Login Error Message
    [Arguments]    ${expected_message}
    AppiumLibrary.Wait Until Element Is Visible    ${LOGIN_ERROR_MESSAGE}
    ${actual_message}=    AppiumLibrary.Get Text    ${LOGIN_ERROR_MESSAGE}
    BuiltIn.Should Contain    ${actual_message}    ${expected_message}
