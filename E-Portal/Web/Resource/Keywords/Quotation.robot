*** Settings ***
# Library    SeleniumLibrary
# Library    PlaywrightLibrary
# Library    OtpEmailDbLibrary.py

Resource          CommonKeywords.robot

*** Keywords ***

Click Critical Illness Plan
    Click    xpath=//button[contains(@class,"btn-next") and contains(@class,"btn-ecom-theme")]

Click Calculator1
     Click    //button[contains(text(),"คำนวณเบี้ยประกัน")]

Select Prospect Prename
    [Arguments]    ${prename}
    Click    xpath=//input[@aria-label="เลือกคำนำหน้า"]
    Fill Text    xpath=//input[@aria-label="เลือกคำนำหน้า"]    ${prename}
    Wait For Elements State    xpath=//div[@id="suggestions"]//*[text()="${prename}"]    visible    timeout=5s
    Click    xpath=//div[@id="suggestions"]//*[text()="${prename}"]

Input First Name
    [Arguments]    ${name}
    # Type Text    //div//input[@formcontrolname="firstname"]    ${name}
    Type text    //div//input[@id="firstname"]    ${name}

Input Last Name
    [Arguments]    ${lname}
    Type Text    //div//input[@formcontrolname="lastname"]    ${lname}

Input Day
    [Arguments]    ${days}
    Browser.Select Options By    //select[@id="day"]    value    ${days}


Input Month
    [Arguments]    ${months}
    Browser.Select Options By    //select[@id="month"]    value    ${months}

Input Year
    [Arguments]    ${years}
    Browser.Select Options By    //select[@id="year"]    value    ${years}

Input E-Mail
    [Arguments]    ${email}
    Type Text    //div//input[@formcontrolname="email"]    ${email}


Input Phone
    [Arguments]    ${phone}
    Type Text    //div//input[@formcontrolname="phone"]    ${phone}

Select Occupation
    [Arguments]    ${occupation}
    Click    xpath=//textarea[@placeholder="อาชีพ / ลักษณะงาน"]
    Fill Text    xpath=//textarea[@placeholder="อาชีพ / ลักษณะงาน"]    ${occupation}
    Wait For Elements State    xpath=//div[@id="calculateInsure"]//*[text()="${occupation}"]    visible    timeout=5s
    Click    xpath=//div[@id="calculateInsure"]//*[text()="${occupation}"]



Click PrivacyPolicy
    Click    xpath=//*[@id="privacyPolicy"]


Click Submit
    Click    //*[@id="calculateInsure"]/app-online-insurance/div/div/div/div[2]/div/div[2]/form/div/div[16]/button
    Sleep    2s

# Test Get OTP From DB
    ${otp}=    Get Latest Otp    montree.boo@thailife.com
    Log    OTP code is: ${otp}

    ${otp1}=    Set Variable    ${otp}[0]
    ${otp2}=    Set Variable    ${otp}[1]
    ${otp3}=    Set Variable    ${otp}[2]
    ${otp4}=    Set Variable    ${otp}[3]
    ${otp5}=    Set Variable    ${otp}[4]
    ${otp6}=    Set Variable    ${otp}[5]

    Type Text    xpath=//input[@formcontrolname='pin1']    ${otp1}
    Type Text    xpath=//input[@formcontrolname='pin2']    ${otp2}
    Type Text    xpath=//input[@formcontrolname='pin3']    ${otp3}
    Type Text    xpath=//input[@formcontrolname='pin4']    ${otp4}
    Type Text    xpath=//input[@formcontrolname='pin5']    ${otp5}
    Type Text    xpath=//input[@formcontrolname='pin6']    ${otp6}
    Click    //button[contains(text()," ยืนยัน OTP ")]






# allpackage have 4type = package1Label,package2Label,package3Label,package4Label
Select Package
    [Arguments]    ${package}
    Click    //label[@id="${package}"]
Confirm Package
    Click    //button[@class="btn btn-ecom-theme col-4"]

Click To See SalqQuotation
    Browser.Scroll To Element    xpath=//button[contains(text(),"ดูใบเสนอขาย/ซื้อประกันออนไลน์ ")]
    Click    //button[contains(text(),"ดูใบเสนอขาย/ซื้อประกันออนไลน์ ")]

Confirm data
    Sleep    1s
    Browser.Scroll To Element    xpath=//button[@class="btn btn-ecom-theme col-3"]
    Sleep    1s
    Click    //button[@class="btn btn-ecom-theme col-3"]

# e-kyc (mock)
e-kyc
    Click    //button[contains(text()," ส่ง SMS ")]
    Sleep    2s
    Click    //button[contains(text()," ตรวจสอบ ")]
    Sleep    2s
    # Click    //button[.//ion-text[contains(text(),"ถัดไป")]]
    Click    //button//ion-text[contains(text(),"ถัดไป")]

# promo code1

Promocode part one
    [Arguments]    ${pc}
    Type text    //input[@formcontrolname="promoCode"]    ${pc}
    Click    //button[contains(text()," บันทึก ")]
















































Convert Age to Birthdate
    [Arguments]    ${age}
    ${age}    Convert To String    ${age}
    ${isDay}    Run Keyword And Return Status    Should Match Regexp    ${age}    วัน
    ${isMonth}    Run Keyword And Return Status    Should Match Regexp    ${age}    เดือน
    Set Global Variable    ${is_age_day}    ${isDay}
    Set Global Variable    ${is_age_month}    ${isMonth}
    ${age}    Get Regexp Matches    ${age}    \\d+
    ${age}    Convert To Integer    ${age[0]}
    ${curdate}    Get Current Date    result_format=datetime
    ${year}    Convert To Integer    ${curdate.year}
    ${month}    Convert To Integer    ${curdate.month}
    ${temp_year}    Evaluate    int(${year}-${age}+543)
    ${age}    Run Keyword If    ${temp_year} < 2483 and ("${month}" == "1" or "${month}" == "2" or "${month}" == "3") and "${is_age_day}" == "False" and "${is_age_month}" == "False"    Evaluate    ${age}+1
    ...    ELSE IF    ${temp_year} < 2483 and ("${month}" == "1" or "${month}" == "2" or "${month}" == "3") and "${is_age_day}" == "False" and "${is_age_month}" == "False"    Evaluate    ${age}+1
    ...    ELSE    Set Variable    ${age}
    # Run Keyword If    ${isDay} or ${isMonth}    Set Global Variable    ${glo_age}    0
    # ...    ELSE    Set Global Variable    ${glo_age}    ${age}
    ${day}    ${month}    ${year}    Run Keyword If    ${isDay}     Convert Age(day) to Birthdate    ${age}
    ...    ELSE IF    ${isMonth}    Convert Age(month) to Birthdate    ${age}
    ...    ELSE IF    ${isDay}==${False} and ${isMonth}==${False}     Convert Age(year) to Birthdate    ${age}
    #[Return]    ${day}    ${month}    ${year}

Convert Age(day) to Birthdate
    [Arguments]    ${day}
    ${curdate}    Get Current Date    result_format=datetime
    #:::::Check Digit:::::
    ${month_digit}=    Evaluate    len('${curdate.month}')
    ${day_digit}=    Evaluate    len('${curdate.day}')
    ${hour_digit}=    Evaluate    len('${curdate.hour}')
    ${minute_digit}=    Evaluate    len('${curdate.minute}')
    ${second_digit}=    Evaluate    len('${curdate.second}')
    #:::::::::::::::::::::
    ${curdate_month}=    Set Variable if    ${month_digit}==1    0${curdate.month}    ${curdate.month}
    ${curdate_day}=    Set Variable if    ${day_digit}==1    0${curdate.day}    ${curdate.day}
    ${curdate_hour}=    Set Variable if    ${hour_digit}==1    0${curdate.hour}    ${curdate.hour}
    ${curdate_minute}=    Set Variable if    ${minute_digit}==1    0${curdate.minute}    ${curdate.minute}
    ${curdate_second}=    Set Variable if    ${second_digit}==1    0${curdate.second}    ${curdate.second}
    #::::::::::::::::::::
    ${curdate_month}=    Convert To String    ${curdate_month}
    ${curdate_day}=    Convert To String    ${curdate_day}
    ${curdate_hour}=    Convert To String    ${curdate_hour}
    ${curdate_minute}=    Convert To String    ${curdate_minute}
    ${curdate_second}=    Convert To String    ${curdate_second}
    #::::::::::::::::::::
    ${is_monthly_payment}=    Run Keyword And Return Status    List Should Contain Value    ${monthly_payment}  ${plancode_abbrev}
    ${curdate_day}=    Set Variable if    ${is_monthly_payment}    01    ${curdate_day}
    ${curdate}=   Set Variable    ${curdate.year}-${curdate_month}-${curdate_day} ${curdate_hour}:${curdate_minute}:${curdate_second}
    ${curdate}    Convert Date    ${curdate}
    Log    ${curdate}
    #:::::::::::::::::::::::::::::::::::::::::::::::::::::::::
    ${Birth}    Subtract Time From Date    ${curdate}    ${day} days    result_format=datetime
    ${Birthyear}    Convert To Integer    ${Birth.year}
    ${Birthyear}    Evaluate    ${Birthyear}+543
    ${Birthyear}    Convert To String    ${Birthyear}
    ${Birthmonth}    Convert To String    ${Birth.month}
    ${Birthday}    Convert To String    ${Birth.day}
    #[Return]    ${Birthday}    ${Birthmonth}    ${Birthyear}    

Convert Age(month) to Birthdate
    [Arguments]    ${age}
    ${curdate}    Get Current Date    result_format=datetime
    ${year}    Convert To Integer    ${curdate.year}
    ${month}    Convert To Integer    ${curdate.month}
    ${is_monthly_payment}=    Run Keyword And Return Status    List Should Contain Value    ${monthly_payment}  [${code}]
    ${curdate_day}=    Set Variable if    ${is_monthly_payment}    1    ${curdate.day}
    ${day}    Convert To Integer    ${curdate_day}
    ${year}    Evaluate    ${year}+543
    ${expected_month}=    Run Keyword If    ${age}>${month}    Evaluate    12-(${age}-${month})    ELSE    Evaluate    ${month}-${age}
    ${month_char}=    Set Variable If    "${expected_month}"=="1"    ม.ค.    "${expected_month}"=="2"    ก.พ.    "${expected_month}"=="3"
    ...    มี.ค.    "${expected_month}"=="4"    เม.ย.    "${expected_month}"=="5"    พ.ค.    "${expected_month}"=="6"
    ...    มิ.ย.    "${expected_month}"=="7"    ก.ค.    "${expected_month}"=="8"    ส.ค.    "${expected_month}"=="9"
    ...    ก.ย.    "${expected_month}"=="10"    ต.ค.    "${eGo Next MainPagexpected_month}"=="11"    พ.ย.    "${expected_month}"=="12" or "${expected_month}"=="0"
    ...    ธ.ค.
    #[Return]    ${day}    ${expected_month}    ${year}

Convert Age(year) to Birthdate
    [Arguments]    ${age}
    ${age}    Convert To String    ${age}
    ${age}    Get Regexp Matches    ${age}    \\d+
    ${age}    Convert To Integer    ${age[0]}
    ${curdate}    Get Current Date    result_format=datetime
    ${year}    Convert To Integer    ${curdate.year}
    ${month}    Convert To Integer    ${curdate.month}
    ${is_monthly_payment}=    Run Keyword And Return Status    List Should Contain Value    ${monthly_payment}  ${plancode_abbrev}
    Set Global Variable    ${is_monthly_payment}    ${is_monthly_payment}
    ${curdate_day}=    Set Variable if    ${is_monthly_payment}    1    ${curdate.day}
    ${day}    Convert To Integer    ${curdate_day}
    ${temp_year}    Evaluate    int(${year}-${age}+543)
    ${age}    Run Keyword If    ${temp_year} < 2483 and ("${month}" == "1" or "${month}" == "2" or "${month}" == "3") and "${is_age_day}" == "False" and "${is_age_month}" == "False"    Evaluate    ${age}+1
    ...    ELSE IF    ${temp_year} < 2483 and ("${month}" == "1" or "${month}" == "2" or "${month}" == "3") and "${is_age_day}" == "False" and "${is_age_month}" == "False"    Evaluate    ${age}+1
    ...    ELSE    Set Variable    ${age}
    ${day}    Run Keyword If    ${day} <= 15 and "${age}"=="30"    Evaluate    ${day}+1
    ...    ELSE IF    ${day} >15 and "${age}"=="30"    Evaluate    ${day}-1
    ...    ELSE    Set Variable    ${day}
    ${year}    Evaluate    ${year}-${age}+543
    #[Return]    ${day}    ${month}    ${year}

Select Year Quotation
    [Arguments]    ${year}
    # Click Element by javascript    document.querySelector('ion-datetime#datetimeQuotation').shadowRoot.querySelector('.calendar-month-year').querySelector('button')
    FOR    ${index}    IN RANGE    1    86
        ${text}    Evaluate JavaScript    ${None}    document.querySelector('ion-datetime#datetimeQuotation').shadowRoot.querySelector('.datetime-year').querySelector('ion-picker').querySelector('.year-column').querySelector('ion-picker-column-option:nth-child(${index})').innerText
        ${text}    Get Regexp Matches    ${text}    \\d+
        ${text}    Set Variable    ${text[0]}
        IF    ${text}==${year}
            Click Element by javascript    document.querySelector('ion-datetime#datetimeQuotation').shadowRoot.querySelector('.datetime-year').querySelector('ion-picker').querySelector('.year-column').querySelector('ion-picker-column-option:nth-child(${index})').shadowRoot.querySelector('button')
            Exit For Loop
        END
    END
    # Click Element by javascript    document.querySelector('ion-datetime#datetimeQuotation').shadowRoot.querySelector('.datetime-year').querySelector('button')
Select Month Quotation
    [Arguments]    ${month}
    ${month}    Convert To Integer    ${month}
    Click Element by javascript    document.querySelector('ion-datetime#datetimeQuotation').shadowRoot.querySelector('.datetime-year').querySelector('ion-picker').querySelector('.month-column').querySelector('ion-picker-column-option:nth-child(${month})').shadowRoot.querySelector('button')
Select Day Quotation
    [Arguments]    ${day}
    Sleep    0.5s
    ${day}    Convert To Integer    ${day}
    Click Element by javascript    document.querySelector('ion-datetime#datetimeQuotation').shadowRoot.querySelector('.calendar-month:nth-child(2)').querySelector('[data-day="${day}"]')
Select Birthdate
    [Documentation]    เลือกวัน,เดือน,ปีเกิด
    [Arguments]    ${day}    ${month}    ${year}
    Click    //app-quotation//input[@formcontrolname="dateOfBirth"]
    Click Element by javascript    document.querySelector('ion-datetime#datetimeQuotation').shadowRoot.querySelector('.calendar-month-year').querySelector('button')
    Select Year Quotation    ${year}
    Select Month Quotation    ${month}
    Click Element by javascript    document.querySelector('ion-datetime#datetimeQuotation').shadowRoot.querySelector('.datetime-year').querySelector('button')
    Select Day Quotation    ${day}
    Sleep    1s
    Click    //ion-datetime[@id="datetimeQuotation"]//ion-button[text()="ตกลง"]

Input Telno
    [Arguments]    ${telno}
    Sleep    2s
    Type Text    //*[@formcontrolname="phoneNumber"]    ${telno}

Send SMS and Verify
    Click    //*[contains(text(),"ส่ง SMS")]
    Sleep    1s
    Click    //*[contains(text(),"ตรวจสอบผล")]

Input Referral Code
    [Arguments]    ${code}
    IF    "${code}"=="ไม่มี"
        Click    //*[@id="quotation.refCode"]//ion-checkbox[text()="ไม่มี"]
    ELSE
        Click    //*[@id="quotation.refCode"]//ion-checkbox[text()="มี"]
        Type Text    //*[@formcontrolname="code"]    ${code}
    END

Go Next Page
    Click    //ion-fab-button[contains(text(),"ถัดไป")]

Select Occupations
    [Arguments]    ${occ}
    Type Text    //app-plancode//label[contains(text(),"อาชีพ")]//following-sibling::app-autocomplete//input    ${occ}
    Click    //div[@class="ddl-autocomplete"]//label[text()="${occ}"]

Select Plan
    [Arguments]    ${plancode}
    Click    //app-plancode//button[@id="quotation.planList.ol.display"]//ion-checkbox
    Type Text    //app-plancode//label[contains(text(),"แบบประกัน")]//following-sibling::app-autocomplete//input    ${plancode}
    Click    //div[@class="ddl-autocomplete"]//label[contains(text(),"${plancode}")]

Input Sum Insured
    [Arguments]    ${insured}
    Click    //app-plan-detail//input[@id="calType1"]
    Type Text    //*[@formcontrolname="premium"]    ${insured}00
    Click    //button[contains(text(),"คำนวณ")]

Verify Quotation
    Click Element by javascript    document.querySelector('app-step-form-quotation-main').querySelector('ion-fab-button:nth-child(2)').shadowRoot.querySelector('button')


Go Next MainPage
    Click    //*[@id="header"]/ion-toolbar[2]/ion-segment/ion-segment-button[1]

Create Appform
     Sleep    2s
     Click Element by javascript    document.querySelector('app-step-form-quotation-main').querySelector('ion-fab-button#application\\\\.display').shadowRoot.querySelector('button')








