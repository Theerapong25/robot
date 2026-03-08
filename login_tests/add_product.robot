*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}        https://www.saucedemo.com
${BROWSER}    Chrome

*** Test Cases ***
Add Product To Cart
    Open Browser    ${URL}    ${BROWSER}
    Input Text    id=user-name    standard_user
    Input Text    id=password     secret_sauce
    Click Button    id=login-button
    Click Button    id=add-to-cart-sauce-labs-backpack
    Click Element    class=shopping_cart_link
    Page Should Contain    Sauce Labs Backpack
    Close Browser