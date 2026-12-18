*** Settings ***
Documentation    Reusable keywords for intranet login, verification, and logout.
Library          SeleniumLibrary
Resource         variables.robot
Resource         locators.robot

*** Keywords ***
Open Browser And Navigate To Application
    [Documentation]    Opens the demo application in a browser.
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    ${USERNAME_FIELD}    ${TIMEOUT}

Login With Valid Credentials
    [Documentation]    Enters the demo credentials and submits the login form.
    Wait Until Element Is Visible    ${USERNAME_FIELD}    ${TIMEOUT}
    Input Text    ${USERNAME_FIELD}    ${VALID_USERNAME}
    Input Password    ${PASSWORD_FIELD}    ${VALID_PASSWORD}
    Click Button    ${LOGIN_BUTTON}

Verify Login Is Successful
    [Documentation]    Confirms that the authenticated sales page is displayed.
    Wait Until Element Is Visible    ${LANDING_FIRSTNAME}    ${TIMEOUT}
    Element Should Be Visible    ${LANDING_FIRSTNAME}
    Wait Until Element Is Visible    ${LOGOUT_BUTTON}    ${TIMEOUT}

Logout Of Application
    [Documentation]    Logs out and verifies the login form is visible again.
    Wait Until Element Is Visible    ${LOGOUT_BUTTON}    ${TIMEOUT}
    Click Button    ${LOGOUT_BUTTON}
    Wait Until Element Is Visible    ${USERNAME_FIELD}    ${TIMEOUT}
    Element Should Be Visible    ${LOGIN_BUTTON}
