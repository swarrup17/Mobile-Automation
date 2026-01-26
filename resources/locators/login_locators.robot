*** Variables ***
# Login Page Locators - Using actual content-desc from app
${LOGIN_USERNAME_FIELD}    xpath=//android.widget.EditText[@content-desc="test-Username"]
${LOGIN_PASSWORD_FIELD}    xpath=//android.widget.EditText[@content-desc="test-Password"]
${LOGIN_BUTTON}            xpath=//android.view.ViewGroup[@content-desc="test-LOGIN"]
${LOGIN_ERROR_MESSAGE}     xpath=//android.view.ViewGroup[@content-desc="test-Error message"]//android.widget.TextView