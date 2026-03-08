*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}        https://www.saucedemo.com
${BROWSER}    Chrome

*** Test Cases ***
Logout
    Open Browser    ${URL}    ${BROWSER}
    Input Text    id=user-name    standard_user
    Input Text    id=password     secret_sauce
    Click Button    id=login-button

    Click Element    id=react-burger-menu-btn
    Wait Until Element Is Visible    id=logout_sidebar_link
    Click Element    id=logout_sidebar_link

    Page Should Contain Element    id=login-button
    Close Browser