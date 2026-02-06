*** Settings ***
Library    AppiumLibrary

*** Test Cases ***
Open App Test
    Open Application    http://127.0.0.1:4723
    ...    appium:platformName=Android
    ...    appium:automationName=uiautomator2
    ...    appium:deviceName=Android Emulator