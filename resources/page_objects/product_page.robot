*** Settings ***
Resource    ../locators/products_locators.robot
Resource    ../common/common_keywords.robot

*** Keywords ***
Verify Products Page Is Displayed
    AppiumLibrary.Wait Until Element Is Visible    ${PRODUCTS_TITLE}    20s
    AppiumLibrary.Element Should Be Visible    ${PRODUCTS_TITLE}

Get First Product Name
    ${product_name}=    AppiumLibrary.Get Text    ${FIRST_PRODUCT_TITLE}
    [Return]    ${product_name}

Get First Product Price
    ${product_price}=    AppiumLibrary.Get Text    ${FIRST_PRODUCT_PRICE}
    [Return]    ${product_price}

Add First Product To Cart
    Wait And Click Element    ${FIRST_ADD_TO_CART_BUTTON}

Verify Cart Badge Count
    [Arguments]    ${expected_count}
    ${actual_count}=    AppiumLibrary.Get Text    ${CART_BADGE}
    BuiltIn.Should Be Equal    ${actual_count}    ${expected_count}

Open Cart
    Wait And Click Element    ${CART_ICON}

Open Menu
    Wait And Click Element    ${MENU_BUTTON}
