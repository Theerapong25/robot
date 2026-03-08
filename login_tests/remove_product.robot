*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}        https://www.saucedemo.com
${BROWSER}    Chrome

*** Test Cases ***
Remove Product
    Open Browser    ${URL}    ${BROWSER}
    Input Text    id=user-name    standard_user
    Input Text    id=password     secret_sauce
    Click Button    id=login-button
    Click Button    id=add-to-cart-sauce-labs-backpack
    Click Button    id=remove-sauce-labs-backpack
    Page Should Not Contain    Remove
    Close Browser