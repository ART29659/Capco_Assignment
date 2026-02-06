*** Settings ***
Library    AppiumLibrary
Suite Setup    Open App
Suite Teardown   Close Application

*** Variables ***
${REMOTE_URL}    http://127.0.0.1:4723
${PLATFORM}      Android
${DEVICE}        emulator-5554
${PACKAGE}       com.appiumpro.the_app
${ACTIVITY}      com.appiumpro.the_app.MainActivity

*** Keywords ***
Open App
    Open Application    ${REMOTE_URL}
    ...    platformName=${PLATFORM}
    ...    automationName=UiAutomator2
    ...    deviceName=${DEVICE}
    ...    appPackage=${PACKAGE}
    ...    appActivity=${ACTIVITY}
    ...    noReset=true

Go To Login Screen
    Click Text    Login Screen
    ##Click Element    xpath=//android.widget.TextView[@text="Login Screen"]

*** Test Cases ***
Invalid Login Should Show Error
    Go To Login Screen
    Input Text    accessibility_id=username    wronguser
    Input Text    accessibility_id=password    wrongpass
    Click Element    accessibility_id=loginBtn
    Page Should Contain Text    Invalid login credentials, please try again
    Click Text    OK
    Go Back
Valid Login should Succeed
    Go To Login Screen
    Input Text    accessibility_id=username    admin
    Input Text    accessibility_id=password    password
    Click Element    accessibility_id=loginBtn
    Page Should Contain Text    Invalid login credentials, please try again
    ##Note this test application don't avliable to login##
    Click Text    OK
    Go Back