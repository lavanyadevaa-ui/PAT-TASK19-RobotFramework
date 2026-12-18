*** Settings ***
Documentation       Task 19: Verify successful login and logout at RobotSpareBin Industries.
Resource            ../resources/keywords.robot
Test Teardown       Close All Browsers

*** Test Cases ***
Verify Valid Login And Logout
    [Documentation]    Open website, log in, verify landing page, and log out.
    [Tags]    smoke    login    logout
    Open Browser And Navigate To Application
    Login With Valid Credentials
    Verify Login Is Successful
    Logout Of Application
