*** Variables ***
# Products Page Locators - Using actual content-desc from app
${PRODUCTS_TITLE}              xpath=//android.widget.TextView[@text="PRODUCTS"]
${PRODUCT_SORT_BUTTON}         xpath=//android.view.ViewGroup[@content-desc="test-Modal Selector Button"]
${PRODUCT_ITEM}                xpath=//android.view.ViewGroup[@content-desc="test-Item"]
${FIRST_PRODUCT_TITLE}         xpath=(//android.widget.TextView[@content-desc="test-Item title"])[1]
${FIRST_PRODUCT_PRICE}         xpath=(//android.widget.TextView[@content-desc="test-Price"])[1]
${FIRST_ADD_TO_CART_BUTTON}    xpath=(//android.view.ViewGroup[@content-desc="test-ADD TO CART"])[1]
${SECOND_ADD_TO_CART_BUTTON}   xpath=(//android.view.ViewGroup[@content-desc="test-ADD TO CART"])[2]
${THIRD_ADD_TO_CART_BUTTON}    xpath=(//android.view.ViewGroup[@content-desc="test-ADD TO CART"])[3]
${CART_BADGE}                  xpath=//android.widget.TextView[@content-desc="test-Cart badge"]
${CART_ICON}                   xpath=//android.view.ViewGroup[@content-desc="test-Cart"]
${MENU_BUTTON}                 xpath=//android.view.ViewGroup[@content-desc="test-Menu"]
