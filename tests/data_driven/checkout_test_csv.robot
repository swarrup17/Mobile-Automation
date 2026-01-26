*** Settings ***
Documentation    Data Driven Checkout Tests using CSV
Resource         ../../resources/common/common_keywords.robot
Resource         ../../resources/common/data_driver_keyword.robot
Resource         ../../resources/page_objects/login_page.robot
Resource         ../../resources/page_objects/product_page.robot
Resource         ../../scripts/android_config.robot
Library          ../../resources/libraries/CSVLibrary.py
Library          Collections

Suite Setup      Run Keywords
...              Open Swag Labs App    ${PLATFORM_NAME}    ${DEVICE_NAME}
...              AND    Login With Credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}
Suite Teardown   Close Swag Labs App

*** Variables ***
${CHECKOUT_CSV}    ${CURDIR}/../../test_data/checkout_data.csv
${CHECKOUT_BUTTON}        xpath=//android.view.ViewGroup[@content-desc="test-CHECKOUT"]
${CHECKOUT_FIRST_NAME}    accessibility_id=test-First Name
${CHECKOUT_LAST_NAME}     accessibility_id=test-Last Name
${CHECKOUT_POSTAL_CODE}   accessibility_id=test-Zip/Postal Code
${CHECKOUT_CONTINUE}      accessibility_id=test-CONTINUE
${CHECKOUT_ERROR}         xpath=//android.view.ViewGroup[@content-desc="test-Error message"]/android.widget.TextView

*** Test Cases ***
Checkout Form Validation From CSV
    [Documentation]    Test checkout form with different data from CSV
    [Tags]    data-driven    csv    checkout

    ${test_data}=    Read CSV Test Data    ${CHECKOUT_CSV}

    FOR    ${data}    IN    @{test_data}
        ${first_name}=    Get From Dictionary    ${data}    first_name
        ${last_name}=    Get From Dictionary    ${data}    last_name
        ${postal_code}=    Get From Dictionary    ${data}    postal_code
        ${expected}=    Get From Dictionary    ${data}    expected_result
        ${description}=    Get From Dictionary    ${data}    test_description

        Log    Testing: ${description}

        # Verify we're on products page
        Verify Products Page Is Displayed
        Sleep    1s

        # Navigate to checkout
        Add First Product To Cart
        Sleep    2s
        Open Cart
        Sleep    3s
        
        # Swipe up in cart to reveal CHECKOUT button (swipe from bottom to top)
        AppiumLibrary.Swipe    x=540    y=1500    dx=0    dy=-500
        Sleep    1s
        
        # Wait for checkout button with explicit wait and click
        AppiumLibrary.Wait Until Element Is Visible    ${CHECKOUT_BUTTON}    15s
        AppiumLibrary.Click Element    ${CHECKOUT_BUTTON}
        Sleep    2s

        # Fill checkout form
        Run Keyword If    '${first_name}' != ''    Input Text    ${CHECKOUT_FIRST_NAME}    ${first_name}
        Run Keyword If    '${last_name}' != ''     Input Text    ${CHECKOUT_LAST_NAME}     ${last_name}
        Run Keyword If    '${postal_code}' != ''   Input Text    ${CHECKOUT_POSTAL_CODE}   ${postal_code}

        Click Element    ${CHECKOUT_CONTINUE}
        Sleep    2s

        # Verify result
        Run Keyword If    '${expected}' == 'success'
        ...    Page Should Not Contain Element    ${CHECKOUT_ERROR}
        ...    ELSE
        ...    Element Should Be Visible    ${CHECKOUT_ERROR}

        Capture Page Screenshot

        # Navigate back to products page properly - press back to checkout review, then to cart, then to products
        Press Keycode    4
        Sleep    1s
        Press Keycode    4
        Sleep    1s
        Press Keycode    4
        Sleep    2s

        # Verify products page is visible before next iteration
        Verify Products Page Is Displayed
        Sleep    1s
    END
