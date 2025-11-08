*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${Browser}    chrome
${URL}    https://automate-test.stpb-digital.com/register/
   

*** Keywords ***
Open Web Kru P'Beam
    Open Browser    ${URL}    ${Browser}
    Sleep    1s
    Set Selenium Speed    0.5

Detect All Element
    Element Should Be Visible    //*[@id="__next"]/div[1]/div/div/div/div/div/div/div[1]/h6
    Element Should Be Visible    //*[@id="reset"]
    Element Should Be Visible    //*[@id="firstname"]
    Element Should Be Visible    //*[@id="lastname"]
    Element Should Be Visible    //*[@id="password"]
    Element Should Be Visible    //*[@id="mobile-phone"]
    Element Should Be Visible    //*[@class="MuiFormLabel-root MuiFormLabel-colorPrimary css-1skihwa"]
    Element Should Be Visible    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[7]/div/label[1]/span[2]
    Element Should Be Visible    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[7]/div/label[2]/span[2]
    Element Should Be Visible    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[7]/div/label[3]/span[2]
    Element Should Be Visible    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[7]/div/label[4]/span[2]
    Element Should Be Visible    //*[@id="nationality"]
    Element Should Be Visible    //*[@id="select-role"]
    Element Should Be Visible    //*[@id="select-plan"]
    Element Should Be Visible    //*[@id="btn-sign-up"]      


*** Test Cases ***
TC-001
    Open Web Kru P'Beam
    Element Should Be Visible    //*[@id="__next"]/div[1]/div/div/div/div/div/div/div[1]/h6
    Log To Console    message=P'Beam${\n}    
    Element Should Be Visible    //*[@id="reset"]
    Log To Console    message=Reset${\n}
    Element Should Be Visible    //*[@id="firstname"]
    Log To Console    message=Firstname${\n}
    Element Should Be Visible    //*[@id="lastname"]
    Log To Console    message=Lastname${\n}
    Element Should Be Visible    //*[@id="password"]
    Log To Console    message=Password${\n}
    Element Should Be Visible    //*[@id="mobile-phone"]
    Log To Console    message=Mobile Phone${\n}
    Element Should Be Visible    //*[@class="MuiFormLabel-root MuiFormLabel-colorPrimary css-1skihwa"]
    Log To Console    message=Gender${\n}
    Element Should Be Visible    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[7]/div/label[1]/span[2]
    Log To Console    message=SQL${\n}
    Element Should Be Visible    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[7]/div/label[2]/span[2]
    Log To Console    message=Manual${\n}
    Element Should Be Visible    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[7]/div/label[3]/span[2]
    Log To Console    message=Automate1${\n}
    Element Should Be Visible    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[7]/div/label[4]/span[2]
    Log To Console    message=Automate2${\n}
    Element Should Be Visible    //*[@id="nationality"]
    Log To Console    message=Nationality${\n}
    Element Should Be Visible    //*[@id="select-role"]
    Log To Console    message=Role${\n}
    Element Should Be Visible    //*[@id="select-plan"]
    Log To Console    message=Plan${\n}
    Element Should Be Visible    //*[@id="btn-sign-up"]
    Log To Console    message=Sign-Up${\n}
    Close All Browsers

TC-002
    Open Web Kru P'Beam
    Element Should Be Visible    //*[@id="__next"]/div[1]/div/div/div/div/div/div/div[1]/h6
    Close All Browsers

TC-003
    Open Web Kru P'Beam
    Element Should Be Visible    //*[@id="reset"]
    Click Element    //*[@id="reset"]
    Close All Browsers

TC-004
    Open Web Kru P'Beam
    Element Should Be Visible    //*[@id="firstname"] 
    Input Text    //*[@id="firstname"]     text=กนกนวล
    Sleep    2s
    Click Element    //*[@id="btn-sign-up"]    
    Close All Browsers

TC-005
    Open Web Kru P'Beam
    Element Should Be Visible    //*[@id="btn-sign-up"]
    Click Element    //*[@id="btn-sign-up"]
    Wait Until Element Contains    //*[@id="error-firstname"]    text=This field is required
    Close All Browsers

TC-006
    Open Web Kru P'Beam
    Element Should Be Visible    //*[@id="lastname"]
    Input Text    //*[@id="lastname"]    text=อินขาน
    Sleep    2s
    Close All Browsers

TC-007
    Open Web Kru P'Beam
    Element Should Be Visible    //*[@id="lastname"]    
    Click Element    //*[@id="btn-sign-up"]
    Wait Until Element Contains    //*[@id="error-lastname"]    text=This field is required
    Close All Browsers

TC-008
    Open Web Kru P'Beam
    Element Should Be Visible    //*[@id="email"]
    Input Text    //*[@id="email"]    text=Beam1234@gmail.com
    Sleep    2s
    Click Element    //*[@id="btn-sign-up"]
    Sleep    2s
    Close All Browsers

TC-009
    Open Web Kru P'Beam
    Element Should Be Visible    //*[@id="email"]
# Enter Beam1234gmail.com
    Input Text    //*[@id="email"]    text=Beam1234gmail.com
    Sleep    2s
    Click Element    //*[@id="btn-sign-up"]
    Wait Until Element Contains    //*[@id="error-email"]    text=Invalid email addres
    Press Keys    //*[@id="email"]    CTRL+A BACKSPACE
    Sleep    2s
# Enter ไทย
    Input Text    //*[@id="email"]    text=ไทย
    Sleep    2s
    Click Element    //*[@id="btn-sign-up"]
    Wait Until Element Contains    //*[@id="error-email"]    text=Invalid email address
    Press Keys    //*[@id="email"]    CTRL+A BACKSPACE
    Sleep    2s
# Enter 09912345678
    Input Text    //*[@id="email"]    text=09912345678
    Sleep    2s
    Click Element    //*[@id="btn-sign-up"]
    Wait Until Element Contains    //*[@id="error-email"]    text=Invalid email address
    Sleep    2s
    Close All Browsers

TC-010
    Open Web Kru P'Beam
    Element Should Be Visible    //*[@id="email"]
    Click Element    //*[@id="btn-sign-up"]
    Wait Until Element Contains    //*[@id="error-email"]    text=This field is required
    Sleep    2s
    Close All Browsers

TC-011
    Open Web Kru P'Beam
    Element Should Be Visible    //*[@id="password"]
    Input Password    //*[@id="password"]    password=1234567890
    Click Element    //*[@class="MuiSvgIcon-root MuiSvgIcon-fontSizeMedium css-vubbuv"]
    Sleep    2s
    Close All Browsers

TC-012
    Open Web Kru P'Beam
    Element Should Be Visible    //*[@id="password"]
    Click Element    //*[@id="btn-sign-up"]
    Wait Until Element Contains    //*[@id="error-password"]    text=This field is required
    Sleep    2s
    Close All Browsers

TC-013
    Open Web Kru P'Beam
    Element Should Be Visible    //*[@id="mobile-phone"]
    Input Text    //*[@id="mobile-phone"]    text=08222222222
    Sleep    1s
    Close All Browsers

TC-014
    Open Web Kru P'Beam
    Element Should Be Visible    //*[@id="mobile-phone"]
    Click Element    //*[@id="btn-sign-up"]
    Wait Until Element Contains    //*[@id="error-mobile-phone"]    text=This field is required
    Sleep    1s
    Close All Browsers

TC-015
    Open Web Kru P'Beam
    Detect All Element
    Select Radio Button    group_name=validation-basic-radio    value=female
    Sleep    1s
    Click Element    //*[@id="btn-sign-up"]
    Sleep    1s
    Close All Browsers

TC-016
    Open Web Kru P'Beam
    Detect All Element
    Select Checkbox    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[7]/div/label[1]/span[1]/input
    Sleep    1s
    Close All Browsers

TC-017
    Open Web Kru P'Beam
    Detect All Element
    Select Checkbox    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[7]/div/label[2]/span[1]/input
    Sleep    1s
    Close All Browsers

TC-018
    Open Web Kru P'Beam
    Detect All Element
    Select Checkbox    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[7]/div/label[3]/span[1]/input
    Sleep    1s
    Close All Browsers

TC-019
    Open Web Kru P'Beam
    Detect All Element
    Select Checkbox    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[7]/div/label[4]/span[1]/input
    Sleep    1s
    Close All Browsers

TC-021
    Open Web Kru P'Beam
    Detect All Element
    Click Element    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[8]/div
    Wait Until Element Is Visible    //*[@id="menu-"]/div[3]/ul/li[221]  
    Sleep    1s
    Click Element    //*[@id="menu-"]/div[3]/ul/li[221]
    Sleep    1s
    Close All Browsers

TC-022
    Open Web Kru P'Beam
    Detect All Element
    Click Element    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[9]/div
    Wait Until Element Is Visible    //*[@id="menu-"]/div[3]/ul/li[1]
    Sleep    1s
    Click Element    //*[@id="menu-"]/div[3]/ul/li[1]    
    Sleep    1s
    Close All Browsers

TC-023
    Open Web Kru P'Beam
    Detect All Element
    Click Element    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[10]/div
    Wait Until Element Is Visible    //*[@id="menu-"]/div[3]/ul/li[1]
    Sleep    1s
    Click Element    //*[@data-value="basic"]    
    Sleep    1s
    Close All Browsers

TC-024
    Open Web Kru P'Beam
    Detect All Element
    Input Text    //*[@id="firstname"]    text=Aek
    Input Text    //*[@id="lastname"]    text=HRK
    Input Text    //*[@id="email"]    text=hrk@gmail.com
    Input Password    //*[@id="password"]    password=1122334455
    Click Element    //*[@class="MuiSvgIcon-root MuiSvgIcon-fontSizeMedium css-vubbuv"]
    Input Text    //*[@id="mobile-phone"]    text=0888888888
    Select Radio Button    group_name=validation-basic-radio    value=male
    Select Checkbox    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[7]/div/label[2]/span[1]/input
# Select Nationality
    Click Element    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[8]/div
    Wait Until Element Is Visible    //*[@id="menu-"]/div[3]/ul/li[25]
    Sleep    1s
    Click Element    //*[@data-value="Thai"]
# Select Role
    Click Element    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[9]/div
    Wait Until Element Is Visible    //*[@id="menu-"]/div[3]/ul/li[1]
    Sleep    1s
    Click Element    //*[@data-value="admin"]
# Select Plan
    Click Element    //*[@id="__next"]/div[1]/div/div/div/div/div/div/form/div[10]/div
    Wait Until Element Is Visible    //*[@id="menu-"]/div[3]/ul/li[3]
    Sleep    1s
    Click Element    //*[@data-value="enterprise"]
    Sleep    1s
    Click Element    //*[@id="btn-sign-up"]
    Wait Until Element Is Visible    //*[@id="btn-ok"]
    Click Element    //*[@id="btn-ok"]
