# Capco_Assignment
Capco TH: Assignment for QA Automation Tester
---------------------------------------------------------------------------------------------------------------------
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
---------------------------------------------------------------------------------------------------------------------
# api-automation
 I using https://jsonplaceholder.typicode.com as web test api

How to Run – API Automation (Pytest + Requests)
1. Prerequisites
- Python 3.9+
- pip
- Internet connection

2. Install Dependencies
```bash
pip install -r requirements.txt
```

3. Project Structure
api-automation/
├─ tests/
│  └─ test_reqres_api.py
└─ README.md

4. Run API Tests
pytest -v
