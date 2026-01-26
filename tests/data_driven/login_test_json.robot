*** Settings ***
Documentation    Data Driven Login Tests using JSON
Resource         ../../resources/common/common_keywords.robot
Resource         ../../resources/common/data_driver_keyword.robot
Resource         ../../resources/page_objects/login_page.robot
Resource         ../../resources/page_objects/product_page.robot
Resource         ../../scripts/android_config.robot
Library          ../../resources/libraries/JSONLibrary.py
Library          Collections

Suite Setup      Open Swag Labs App    ${PLATFORM_NAME}    ${DEVICE_NAME}
Suite Teardown   Close Swag Labs App

*** Variables ***
${LOGIN_JSON}    ${CURDIR}/../../test_data/login_data.json

*** Test Cases ***
Valid Login Tests From JSON
    [Documentation]    Test all valid login scenarios from JSON
    [Tags]    data-driven    json    login    positive

    ${json_data}=    Load JSON From File    ${LOGIN_JSON}
    ${valid_logins}=    Get From Dictionary    ${json_data}    valid_logins

    FOR    ${login_data}    IN    @{valid_logins}
        ${username}=    Get From Dictionary    ${login_data}    username
        ${password}=    Get From Dictionary    ${login_data}    password
        ${description}=    Get From Dictionary    ${login_data}    description

        Log    Testing: ${description}

        Close Application
        Open Swag Labs App    ${PLATFORM_NAME}    ${DEVICE_NAME}

        Login With Credentials    ${username}    ${password}
        Verify Products Page Is Displayed
        Capture Page Screenshot
    END

Invalid Login Tests From JSON
    [Documentation]    Test all invalid login scenarios from JSON
    [Tags]    data-driven    json    login    negative

    ${json_data}=    Load JSON From File    ${LOGIN_JSON}
    ${invalid_logins}=    Get From Dictionary    ${json_data}    invalid_logins

    FOR    ${login_data}    IN    @{invalid_logins}
        ${username}=    Get From Dictionary    ${login_data}    username
        ${password}=    Get From Dictionary    ${login_data}    password
        ${expected_error}=    Get From Dictionary    ${login_data}    error_message
        ${description}=    Get From Dictionary    ${login_data}    description

        Log    Testing: ${description}

        Close Application
        Open Swag Labs App    ${PLATFORM_NAME}    ${DEVICE_NAME}

        Login With Credentials    ${username}    ${password}
        Verify Login Error Message    ${expected_error}
        Capture Page Screenshot
    END