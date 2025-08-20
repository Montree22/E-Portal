*** Settings ***

Resource          CommonKeywords.robot
Library    OtpMobileDbLibrary.py

*** Keywords ***

Click Login
    Browser.Click    //*[@id="navbarToggler02"]/div/a

Input Tel
    [Arguments]    ${phone}
    Type Text    //div//input[@formcontrolname="phone"]    ${phone}

Click OK
    Click    //button[contains(text(),"ตกลง")]
    Sleep    8s

Test Get OTP From DB Edite
    ${otp}=    Get Latest Otp    0992263861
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

# ข้อมูลส่วนตัว

Input Height E-Portal
    [Arguments]    ${height}
    Type Text    //div//input[@formcontrolname="height"]    ${height}

Input Weight E-Portal
    [Arguments]    ${weight}
    Type Text    //div//input[@formcontrolname="weight"]    ${weight}


Input Nationality
    [Arguments]    ${nationalitys}
    Browser.Select Options By    //select[@id="nationality"]    value    ${nationalitys}


Input Status
  # s=โสด / M=สมรส /D=หย่าร้าง /W=หม้าย
    [Arguments]    ${maritals}
    Browser.Select Options By    //select[@id="marital"]    value    ${maritals}
Input personal information TomBol
    [Arguments]    ${information_TomBol}
    Type text    //*[@id="application.productConfigList.EP1.general.display"]//div[17]//input     ${information_TomBol}
    Click    [contains(text(),"${information_TomBol}")]

Input personal information Province
    [Arguments]    ${information_Province}
    Type text    //*[@id="application.productConfigList.EP1.general.display"]//div[18]//input    ${information_Province}
    Click    [contains(text(),"${information_Province}")]



# ข้อมูลการทำงาน
Input Position*1
    [Arguments]    ${position}
    Type Text    //div//input[@formcontrolname="position"]    ${position}
Input Detail Position*2
    [Arguments]    ${detail_position}
    Type Text    //div//input[@formcontrolname="businessDesc"]    ${detail_position}
Input Source And Agency*3
    [Arguments]    ${source_and_agency}
    Type Text    //div//input[@formcontrolname="description"]    ${source_and_agency}
Input Annual Income*4
    [Arguments]    ${annual_income}
    Type Text    //div//input[@formcontrolname="yearSalary"]    ${annual_income}

    

# ที่อยู่ปัจจุบัน
Input Number Address*1
    [Arguments]    ${number_address}
    Type Text    //div//input[@id="addressPNoFloating"]    ${number_address}
Input Building Name*2
    [Arguments]    ${building_name}
    Type Text    //div//input[@id="addressPBuildingFloating"]    ${building_name}
Input Moo*3
    [Arguments]    ${moo}
    Type Text    //div//input[@id="addressPMooFloating"]    ${moo}
Input trok*4
    [Arguments]    ${trok}
    Type Text    //div//input[@id="addressCTrokFloating"]    ${trok}
Input subDistrict*5
    [Arguments]    ${subdistrict}
    Type Text    //div//input[@id="addressCRoadFloating"]    ${subdistrict}

Select Address*6
    # ตำบล
    [Arguments]    ${addressPTrokFloatings}
    Browser.Scroll To Element    //input[@id="addressPTrokFloating"]
    Type Text   //input[@id="addressPTrokFloating"]    ${addressPTrokFloatings}
Select Address*7
    # อำเภอ
    [Arguments]    ${addressPSubDistrictFloatings}
    Type text    //input[@id="addressPSubDistrictFloating"]    ${addressPSubDistrictFloatings}
Select Address*8
    # จังหวัด
    [Arguments]    ${addressPProvinceFloatings}
    Type text    //input[@id="addressPProvinceFloating"]    ${addressPProvinceFloatings}
Select Address*9
    # เลขไปรษณีย์
    [Arguments]    ${addressPZipcodeFloatings}
    Type text    //input[@id="addressPZipcodeFloating"]    ${addressPZipcodeFloatings}
Input Tel*10
    # เบอร์โทรศัพท์
    [Arguments]    ${telnoPs}
    Type text    //input[@id="telnoP"]    ${telnoPs}


# ที่อยู่ตามทะเบียนบ้าน
Click Checkbox Address according to house registration
    Browser.Scroll To Element    //input[@id="addressCCopyP"]
    Click    //input[@id="addressCCopyP"]
# Input Address according to house registration*1
# Input Address according to house registration*2
# Input Address according to house registration*3
# Input Address according to house registration*4
# Input Address according to house registration*5
# Input Address according to house registration*6
# Input Address according to house registration*7
# Input Address according to house registration*8
# Input Address according to house registration*9
# Input Address according to house registration*10




# ที่อยู่ที่ทำงาน
Click Address To Work
    Browser.Scroll To Element    //input[@id="addressWCopyP"]
    Click    //input[@id="addressWCopyP"]
Input Address To Work Of Name
    [Arguments]    ${WorkOfName}
    Type text    //input//label[contains(text(),"สถานที่ทำงาน")]    ${WorkOfName}
# Input Address To Work*1
# Input Address To Work*2
# Input Address To Work*3
# Input Address To Work*4
# Input Address To Work*5
# Input Address To Work*6
# Input Address To Work*7
# Input Address To Work*8
# Input Address To Work*9
# Input Address To Work*10


# ที่อยู่ติดต่อ
# value ที่อยู่ปัจจุบัน= P/ที่อยู่ตามทะเบียนบ้าน= C/ที่อยู่ที่ทำงาน= W
Select Contact Address
    [Arguments]    ${type}
    IF    '${type}' == 'P'
        Click    //*[@id="addressP"]
    ELSE IF    '${type}' == 'C'
        Click    //*[@id="addressC"]
    ELSE IF    '${type}' == 'W'
        Click    //*[@id="addressW"]
    ELSE
        Fail    Unknown address type: ${type}
    END



