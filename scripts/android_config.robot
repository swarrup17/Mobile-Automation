*** Settings ***
Library    AppiumLibrary

*** Variables ***
# Appium Server
${APPIUM_SERVER}       http://localhost:4723

# Android Configuration
${PLATFORM_NAME}       Android
${PLATFORM_VERSION}    13.0
${DEVICE_NAME}         emulator-5554
${AUTOMATION_NAME}     UiAutomator2

# App Configuration
${APP_PACKAGE}         com.swaglabsmobileapp
${APP_ACTIVITY}        com.swaglabsmobileapp.MainActivity
${APP_WAIT_ACTIVITY}   com.swaglabsmobileapp.MainActivity
${APP_PATH}            C:\\Users\\Swarup Dahal\\Desktop\\MobileAutomation\\test_data\\app.apk

# Test Data
${VALID_USERNAME}      standard_user
${VALID_PASSWORD}      secret_sauce
${LOCKED_USERNAME}     locked_out_user
${INVALID_USERNAME}    invalid_user
${INVALID_PASSWORD}    invalid_pass