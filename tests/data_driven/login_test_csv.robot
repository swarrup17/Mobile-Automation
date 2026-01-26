*** Settings ***
Documentation    Data Driven Login Tests using CSV
Resource         ../../resources/common/common_keywords.robot
Resource         ../../resources/page_objects/login_page.robot
Resource         ../../resources/page_objects/product_page.robot
Resource         ../../scripts/android_config.robot
Library          ../../resources/libraries/CSVLibrary.py
Library          Collections

Suite Setup      Open Swag Labs App    ${PLATFORM_NAME}    ${DEVICE_NAME}
Suite Teardown   Close Swag Labs App

*** Variables ***
${LOGIN_CSV}    ${CURDIR}/../../test_data/login_data.csv

*** Keywords ***
Login Test Template
    [Arguments]    ${username}    ${password}    ${expected_result}    ${test_description}
    Log    Testing: ${test_description}

    # Relaunch app for clean state
    Close Application
    Open Swag Labs App    ${PLATFORM_NAME}    ${DEVICE_NAME}

    # Perform login
    Login With Credentials    ${username}    ${password}

    # Verify result based on expected outcome
    Run Keyword If    '${expected_result}' == 'success'
    ...    Verify Products Page Is Displayed
    ...    ELSE IF    '${expected_result}' == 'error'
    ...    Element Should Be Visible    ${LOGIN_ERROR_MESSAGE}
    ...    ELSE IF    '${expected_result}' == 'locked'
    ...    Verify Login Error Message    Sorry, this user has been locked out

    Capture Page Screenshot

*** Test Cases ***
Login Test CSV Data Driven
    [Tags]    data-driven    csv    login
    ${test_data}=    Read CSV File To List    ${LOGIN_CSV}
    FOR    ${data}    IN    @{test_data}
        ${username}=    Get From Dictionary    ${data}    username
        ${password}=    Get From Dictionary    ${data}    password
        ${expected_result}=    Get From Dictionary    ${data}    expected_result
        ${test_description}=    Get From Dictionary    ${data}    test_description
        Login Test Template    ${username}    ${password}    ${expected_result}    ${test_description}
    END