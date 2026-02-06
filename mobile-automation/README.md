# Mobile App Automation – Robot Framework + Appium

## Prerequisites
- Node.js
- Appium
- Android Studio + Android SDK
- Android Emulator
- python
- robot Framework
- AppiumLibrary

## Install Dependencies
```bash
pip install robotframework robotframework-appiumlibrary
npm install -g appium
appium driver install uiautomator2
```

## How to Run
1.Start Appium server
appium
2.Run Robot Framework test
robot tests/smoke_test.robot

## Test Scenarios
1.Invalid Login Should Show Error 
2.Valid Login should Succeed