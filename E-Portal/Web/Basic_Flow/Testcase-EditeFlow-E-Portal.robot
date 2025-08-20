*** Settings ***
Resource          ../Resource/Keywords/CommonKeywords.robot
Resource    ../Resource/Keywords/Login.robot
# Resource    ../Resource/Keywords/Appform.robot
Resource    ../Resource/Keywords/application_form.robot

*** Test Cases ***
TestCase
    [Tags]
    Open E-Portal
    Sleep    4s
    Click Login
    Input Tel    0992263861
    Click OK
    Test Get OTP From DB Edite

    # ข้อมูลส่วนตัว
    Input Height E-Portal    180
    Input Weight E-Portal    60
    Input Nationality    ไทย
    Input Status    M
    Input personal information TomBol    เมือง / ตาก
    Input personal information Province    ตาก


    # ข้อมูลการทำงาน
    Input Position*1    ทดสอบ
    Input Detail Position*2    ทดสอบ
    Input Source And Agency*3    ทดสอบ
    Input Annual Income*4    900000
    Sleep    2s

    # ที่อยู่ปัจจุบัน
    Input Number Address*1    1
    Input Building Name*2    ทดสอบ
    Input Moo*3    2
    Input trok*4    ทดสอบ
    Input subDistrict*5    ทดสอบ
    Select Address*6    ระแหง
    Select Address*7    เมือง
    Select Address*8    ตาก
    Select Address*9    63000
    Input Tel*10    0934342516
    
    # ที่อยู่ตามทะเบียนบ้าน
    Click Checkbox Address according to house registration
    # Input Address according to house registration*1    1
    # Input Address according to house registration*2    Test
    # Input Address according to house registration*3    2
    # Input Address according to house registration*4    test
    # Input Address according to house registration*5    test
    # Input Address according to house registration*6    ระแหง
    # Input Address according to house registration*7    เมือง
    # Input Address according to house registration*8    ตาก
    # Input Address according to house registration*9    63000
    # Input Address according to house registration*10    0934342516

    # ที่อยู่ที่ทำงาน
    Click Address To Work
    Input Address To Work Of Name    ตึกไทยประกัน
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
    Select Contact Address    P




    

    Sleep    20s
