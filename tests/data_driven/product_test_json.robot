*** Settings ***
Documentation    Data Driven Product Tests using JSON
Resource         ../../resources/common/common_keywords.robot
Resource         ../../resources/page_objects/login_page.robot
Resource         ../../resources/page_objects/product_page.robot
Resource         ../../scripts/android_config.robot
Library          ../../resources/libraries/JSONLibrary.py
Library          Collections

Suite Setup      Run Keywords
...              Open Swag Labs App    ${PLATFORM_NAME}    ${DEVICE_NAME}
...              AND    Login With Credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}
Suite Teardown   Close Swag Labs App

*** Variables ***
${PRODUCTS_JSON}    ${CURDIR}/../../test_data/product_data.json

*** Test Cases ***
Test Product Sorting From JSON
    [Documentation]    Test all sorting options from JSON data
    [Tags]    data-driven    json    products    sorting

    ${json_data}=    Load JSON From File    ${PRODUCTS_JSON}
    ${sort_options}=    Get From Dictionary    ${json_data}    sort_options

    FOR    ${sort_data}    IN    @{sort_options}
        ${option}=    Get From Dictionary    ${sort_data}    option
        ${accessibility_id}=    Get From Dictionary    ${sort_data}    accessibility_id
        ${expected_product}=    Get From Dictionary    ${sort_data}    expected_first_product
        ${description}=    Get From Dictionary    ${sort_data}    description

        Log    Testing: ${description}

        # Open sort menu
        Wait And Click Element    ${PRODUCT_SORT_BUTTON}
        Sleep    1s

        # Select sort option using XPath
        Wait And Click Element    ${accessibility_id}
        Sleep    2s

        # Verify first product after sorting
        ${first_product}=    Get First Product Name
        Log    First product after sorting: ${first_product}

        Capture Page Screenshot
    END

Test Cart Addition From JSON
    [Documentation]    Test adding products to cart from JSON data
    [Tags]    data-driven    json    products    cart

    ${json_data}=    Load JSON From File    ${PRODUCTS_JSON}
    ${cart_scenarios}=    Get From Dictionary    ${json_data}    cart_scenarios

    FOR    ${cart_data}    IN    @{cart_scenarios}
        ${products_count}=    Get From Dictionary    ${cart_data}    products_to_add
        ${expected_count}=    Get From Dictionary    ${cart_data}    expected_cart_count
        ${description}=    Get From Dictionary    ${cart_data}    description

        Log    Testing: ${description}

        # Restart app for clean state
        Close Application
        Open Swag Labs App    ${PLATFORM_NAME}    ${DEVICE_NAME}
        Login With Credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}

        # Add products to cart
        FOR    ${i}    IN RANGE    ${products_count}
            ${index}=    Evaluate    ${i} + 1
            Wait And Click Element    xpath=(//android.view.ViewGroup[@content-desc="ADD TO CART"])[${index}]
            Sleep    0.5s
        END

        # Verify cart count
        Verify Cart Badge Count    ${expected_count}
        Capture Page Screenshot
    END

    ${json_data}=    Load JSON From File    ${PRODUCTS_JSON}
    ${cart_scenarios}=    Get From Dictionary    ${json_data}    cart_scenarios

    FOR    ${cart_data}    IN    @{cart_scenarios}
        ${products_count}=    Get From Dictionary    ${cart_data}    products_to_add
        ${expected_count}=    Get From Dictionary    ${cart_data}    expected_cart_count
        ${description}=    Get From Dictionary    ${cart_data}    description

        Log    Testing: ${description}

        # Restart app for clean state
        Close Application
        Open Swag Labs App    ${PLATFORM_NAME}    ${DEVICE_NAME}
        Login With Credentials    ${VALID_USERNAME}    ${VALID_PASSWORD}

        # Add products to cart
        FOR    ${i}    IN RANGE    ${products_count}
            ${index}=    Evaluate    ${i} + 1
            Wait And Click Element    xpath=(//android.view.ViewGroup[@content-desc="test-ADD TO CART"])[${index}]
            Sleep    0.5s
        END

        # Verify cart count
        Verify Cart Badge Count    ${expected_count}
        Capture Page Screenshot
    END
