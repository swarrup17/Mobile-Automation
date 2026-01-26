*** Settings ***
Library    Collections
Library    OperatingSystem
Library    ../libraries/JSONLibrary.py
Library    ../libraries/CSVLibrary.py

*** Keywords ***
Read JSON Test Data
    [Arguments]    ${file_path}
    ${json_data}=    Load JSON From File    ${file_path}
    [Return]    ${json_data}

Read CSV Test Data
    [Arguments]    ${file_path}
    ${csv_data}=    Read Csv File To List    ${file_path}
    [Return]    ${csv_data}

Get Test Data Value
    [Arguments]    ${data}    ${key}
    ${value}=    Get From Dictionary    ${data}    ${key}
    [Return]    ${value}
