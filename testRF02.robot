*** Settings ***
Documentation     Login with LINE (Manual) and View Health History
Library           SeleniumLibrary
Suite Setup       Open Browser    https://chiangmuan.igovapp.com/service/explore    chrome
Suite Teardown    Close Browser


*** Keywords ***

Manual Login With LINE
    Set Selenium Speed    1s
    Log To Console     >>> Please click "Login with LINE" and complete login <<<
    # login สำเร็จ = เห็นเมนูฐานข้อมูลสุขภาพ
    Wait Until Page Contains Element    //span[text()='ฐานข้อมูลสุขภาพ']    30s


Go To Health History
    Click Element    //a[contains(@href,'/health')]
    Click Element    //a[contains(@href,'/health/list')]
    Click Element    //a[contains(@href,'/health/diagnostic')]
    # ผ่านเมื่อเข้า "ตรวจสอบประวัติ" ได้จริง
    Wait Until Location Contains    /health/diagnostic    10s


*** Test Cases ***

Login With LINE Successfully
    [Documentation]    Verify user can login with LINE successfully
    Manual Login With LINE


View Health Check History After Login
    [Documentation]    Verify user can view health check history after login
    Manual Login With LINE
    Go To Health History
