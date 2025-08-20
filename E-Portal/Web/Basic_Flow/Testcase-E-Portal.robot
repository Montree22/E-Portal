*** Settings ***
Resource          ../Resource/Keywords/CommonKeywords.robot
Resource    ../Resource/Keywords/Login.robot
Resource    ../Resource/Keywords/Quotation.robot
Resource    ../Resource/Keywords/application_form.robot

*** Test Cases ***
TestCase
    [Tags]
    # sale quotation
    Open E-Portal
    Sleep    3s
    Click Critical Illness Plan
    Click Calculator1
    Select Prospect Prename    นาย
    Input First Name    ทดสอบ
    Input Last Name    ระบบ
    Input Day    02
    Input Month    01
    Sleep    2s
    Input Year    1997
    Input E-Mail    montree.boo@thailife.com
    Input Phone    0947563521
    Sleep    1s
    Select Occupation    คนงานโรงโม่หิน / คนงานปฏิบัติงาน
    Click PrivacyPolicy
    Sleep    3s
    Click Submit
    Test Get OTP From DB
    Select Package    package1Label
    Confirm Package
    Click To See SalqQuotation
    Confirm data
    Sleep    5s
    # e-kyc
    Sleep    30s
    e-kyc
    # promo code1
    Promocode part one    1234
    Sleep    2s

    #application form
    
    Input Height E-Portal    180
    Input Weight E-Portal    60
    Sleep    50s
    
    Sleep    10s

    



    
 

