import 'package:get/get.dart';

class LocalString extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': {
          'appName': "SchoolOTG",
          'school': 'SCHOOL',
          'versions': 'Version',

          //login page
          'phone_number': "Phone Number",
          'passwordHint': "Password",
          'login': "Log In",
          'signup': "Sign Up",
          'need_help': "Need Help?",
          'forgotPass': 'Forgot Password',
          'forgotPass2': 'Forgot Password?',

          //signup page
          'parent': 'Parent',
          'guest': 'Guest',
          'register': 'Registration',
          'title_reg': 'Sign up for School OTG',
          'name_sign': 'Name *',
          'mail': 'Email *',
          'mobile_sign': 'Mobile Number *',
          'password_sign': 'Password *',
          "log_me_in_as": "Log me in as",

          //error msg
          'error_name': 'Please enter your name',
          'error_mob_no': 'Please enter your mobile number',
          'error_pass': 'Please enter a valid password',
          'error_mail': 'Please enter a valid email',

          //otp page
          'otp': 'Enter OTP',
          'resend': 'Resend OTP?',

          //add page
          'add': 'Add',
          'child_code': 'Enter Child Code',

          //pending status page
          'pending_msg_1':
              'Your child is added successfully. Please wait till child is verified by the School Branch. Please check after some time.',

          //manage child
          'child_profile': 'Child Profile',
          'remove_child': 'Remove Child',

          //drawer
          'attendance': 'Attendance',
          'fees_manage': 'Fees Management',
          'veh_track': 'Vehicle Tracking',
          'eclass': 'E-class',
          'repo': 'Reports',
          'batch_details': 'Batch Details',
          'settings': 'Settings',
          'assign_role': 'Assign Role',
          'help1': 'Help',
          'signout': 'Sign Out',

          //drawer home content
          'cctv': 'CCTV',
          // 'school': 'SCHOOL',

          //drawer fees_manage content
          'pay_now': 'PAY NOW',
          'history': 'HISTORY',
          'onl_pay': '(ONLINE PAYMENTS)',
          'nursery': 'Nursery',
          'std': 'Standard',
          'div': 'Division',

          //attendance
          'in_time': "In Time",
          'out_time': "Out Time",
          "please_add_child": "Please Add Child",

          // batch details
          'Grade': "Grade",
          'Batch': "Batch",

          //settings page
          'parent_profile': 'Parent Profile',
          'change_pass2': 'Change Password?',
          'remove_acc': 'Remove Account',
          'remove_acc_msg': 'Are you sure, you want to remove your account?',

          //assign role page
          'teacher': 'Teacher',
          'reg_trch': 'Register as a Teacher',
          'entr_sch_code': 'Enter School Code*',
          'entr_trch_code': 'Enter Teacher Code*',
          'verify_otp_with_your_registered_mobile_number':
              'Verify OTP with your registered \nmobile number',
          //error msg
          'error_sch_code': 'Please enter your school code',
          'error_trch_code': 'Please enter your teacher code',

          //forgot password
          'reg_mob_no': 'Enter your registered mobile number',
          'gen_reset_key': 'Generate Reset Key',
          'pass_reset_key': 'Enter password reset key',
          'resend_key': 'Resend Key?',
          'next': 'Next',

          //new password
          'entr_new': 'Enter new password',

          //change password
          'change_pass': 'Change Password',
          'curr_pass': 'Current Password',
          'new_pass': 'New Password',
          'retype_pass': 'Re-type New Password',
          'save': 'Save',
          'cancel': 'Cancel',

          //home page
          'add_child': 'Add Child',
          'manage_child': 'Manage Child',
          'home': 'Home',
          'Scan QR Code': 'Scan QR Code',
          'done': 'done',
          'present': 'Present',
          'absent': 'Absent',
          'total_days': 'Total Days',
          'present_days': 'Present Days',
          'absent_days': 'Absent Days',
          'holiday': 'Holiday',
          "total_student_hours": "Total Student Hours",
          'Go to Settings': 'Go to Settings',

          'ok': "OK",

          //assign role
          'assign_role_msg':
              'To assign a new role we will send the OTP to your registered mobile number',

          //attendance
          'reg_attend': "Regular Attendance",
          '1.Marathi': "1.Marathi",
          '2.Hindi': "2.Hindi",
          'Extra Class Attendance': "Extra Class Attendance",

          //send notifications
          'Marathi': "Marathi",
          'Hindi': "Hindi",
          'choose': "Choose Language",

          //attachment
          'cam': "Camera",
          'gallery': "Gallery",
          'audio': "Audio",
          'doc': "Document",
          'video': "Video",

          //profile picture
          'Select Image': "Select Image",
          'Take a picture': "Take a picture",
          'Select from gallery': "Select from gallery",

          //help
          "school_name": "School Name",
          'support': "School OTG Support",
          'req_data': "Request For Historical Data",
          'old_msg': "(Old Massages and Attendence)",
          'version_num': "7.5",

          //sign out
          'Are you sure,you want to logout?':
              "Are you sure,\n you want to logout?",

          //static data
          'Notification': "Notification",
          "not_assigned": "Not Assigned",
          "your_child_request_has_been_rejected":
              "Your Child Request Has Been Rejected.",
          "your_child_is_not_verified_yet": "Your Child Is Not Verified Yet",
          "onlinePaymentService_is_disabled_by_your_school_branch":
              "OnlinePaymentService Is Disabled By Your School Branch.",
          "onlinePaymentService_is_disabled_by_your_division":
              "OnlinePaymentService Is Disabled By Your Division.",
          "onlinePaymentService_is_disable_for_the_selected_child":
              "OnlinePaymentService Is Disable For The Selected Child.",
          "onlinePaymentService_is_enabled_for_the_selected_child":
              "OnlinePaymentService Is enabled For The Selected Child.",
          "choose_language": "Choose Language",
          "cctv_service_is_disabled_by_your_school_branch":
              "Live CCTV feature is disabled for your school!",
          "cctv_service_is_disabled_by_your_division":
              "Live CCTV feature is disabled for your class!",
          "cctv_service_is_disabled_for_the_selected_child":
              "Live CCTV feature is disabled for your child!",

          "Failed to display live CCTV. Missing attendance record":
              "Failed to display live CCTV. Missing attendance record",
          "Failed to display live CCTV. Child is not present":
              "Failed to display live CCTV. Child is not present",
          "Failed to display live CCTV. Lecture not found in timetable":
              "Failed to display live CCTV. Lecture not found in timetable",
          "Live cctv has started": "Live CCTV has started",

          "total": "Total",
          "paid_till_date": "Paid Till Date",
          "pending": "Pending",
          "pay": "Pay",
          "transaction": "Transaction",
          "enter_amount_to_pay": "Enter amount to pay",
          "service_charge": "Service Charge",
          "proceed": "Proceed",
          "transaction_detail": "Transaction Detail",
          "remove_child_msg": 'Are you sure,you want to remove this child?',
          "remove": "Remove",
          "last_synced_on": "Last synced on : ",
          "attendance_not_marked": "Attendance Not Marked",

          // error messages
          "Please enter your mobile number": "Please enter your mobile number",
          "Please enter your password": "Please enter your password",
          "Password must be of atleast 8 characters and should contain atleast one uppercase letter,one lowercase letter, one number and one special character":
              "Password must be of atleast 8 characters and should contain atleast one uppercase letter,one lowercase letter, one number and one special character",
          "Please enter valid mobile number":
              "Please enter valid mobile number",
          "Please enter your name": "Please enter your name",
          "Please enter valid name": "Please enter valid name",
          "Please enter your email id": "Please enter your email id",
          "Please enter a valid email": "Please enter a valid email",
          "Please enter OTP": "Please enter OTP",
          "Please set a new password": "Please set a new password",
          "Please enter current password": "Please enter current password",
          "Please enter new password": "Please enter new password",
          "Please confirm new password again":
              "Please confirm new password again",
          "Passwords not matched": "Passwords not matched",
          "Please enter child code": "Please enter child code",
          "Child code should be of 15 characters and alphanumeric":
              "Child code should be of 15 characters and alphanumeric",
          "Please try scanning again": "Please try scanning again",
          "camera permission is permanatly denied user need to enable it from settings":
              "camera permission is permanatly denied user need to enable it from settings",
          "Please set your name": "Please set your name",
          "Please set valid name": "Please set valid name",
          "Please set your email": "Please set your email",
          "Please set valid email": "Please set valid email",
          "Please select image": "Please select image",
          "Please enter school code": "Please enter school code",
          "Please enter teacher code": "Please enter teacher code",
          "Phone number or password incorrect":
              "Phone number or password incorrect",
          "User account is disabled,\n please contact admin!":
              "User account is disabled,\n please contact admin!",
          "Login Failed ! \n please assign parent role":
              "Login Failed ! \n please assign parent role",
          "Mobile number already exists!": "Mobile number already exists!",
          "Incorrect OTP!": "Incorrect OTP!",
          "Password reset successfully": "Password reset successfully",
          "Invalid current password": "Invalid current password",
          'OTP sent successfully': 'OTP sent successfully',
          "Your account is disabled. Please contact support to enable it":
              "Your account is disabled. Please contact support to enable it",
          "Incorrect School Code provided. Please try again using correct Code":
              "Incorrect School Code provided. Please try again using correct Code",
          "School is disabled. Hence cannot assign role TEACHER. Please contact School":
              "School is disabled. Hence cannot assign role TEACHER. Please contact School",
          "Incorrect Teacher code provided. Please try again using correct code":
              "Incorrect Teacher code provided. Please try again using correct code",
          "Teacher account that you want to assign is disabled. Please contact School":
              "Teacher account that you want to assign is disabled. Please contact School",
          "Failed to assign Teacher role. Please try again after sometime":
              "Failed to assign Teacher role. Please try again after sometime",
          "Mobile number not registered": "Mobile number not registered",
          "Invalid password reset key": "Invalid password reset key",
          "You have not set a new password. click set to proceed":
              "You have not set a new password. click set to proceed",
          "Account created successfully": "Account created successfully",
          "Set": "Set",
          "No messages available": "No messages available",
          "User details updated": "User details updated",
          "Image uploaded successfully": "Image uploaded successfully",
          "Failed to upload image": "Failed to upload image",
          "End user to student already exists":
              "End user to student already exists",
          "Cannot set photo since child unverified":
              "Cannot set photo since child unverified",
          "Please select the child": "Please select the child",
          "Camera permission denied,Please enable it from settings.":
              "Camera permission denied,Please enable it from settings.",
          "Child Profile": "Child Profile",
          "Child removed successfully": "Child removed successfully",
          "You haven’t verified the OTP yet. Do you want to go back?":
              "You haven’t verified the OTP yet. Do you want to go back?",
          "Go Back": "Go Back",
          "Enter OTP": "Enter OTP",
          "Teacher role assigned successfully":
              "Teacher role assigned successfully",
          "You haven't completed teacher registration yet. Do you want to go back?":
              "You haven't completed teacher registration yet. Do you want to go back?",
          "Enter code": "Enter code",
        },
        'mr_IN': {
          'appName': 'स्कूल ओटीजी',
          'versions': 'आवृत्तियां',
          'school': 'शाळा',
          'phone_number': "फोन नंबर",
          'passwordHint': "पासवर्ड",
          'login': "लॉगिन",
          'signup': "साइन अप",
          'need_help': "मदत हवी आहे?",
          "log_me_in_as": "मला असे लॉग इन करा",
          'parent': 'पालक',
          'guest': 'अतिथि',
          'register': 'नोंदणी',
          'title_reg': 'स्कूल ओटीजीसाठी साइन अप करा',
          'name_sign': 'नाव *',
          'mail': 'ईमेल *',
          'mobile_sign': 'मोबाइल नंबर *',
          'password_sign': 'पासवर्ड *',
          'otp': 'OTP प्रविष्ट करा',
          'resend': 'OTP पुन्हा पाठवा?',
          'add': 'जोडा',
          'child_code': 'मुलाचा कोड प्रविष्ट करा',
          'pending_msg_1':
              'तुमचा मुलगा सफळतेच जोडला गेला आहे. कृपया प्रतीक्षा करा ज्यापैकी मुलाची शाळा शाखेने सत्यापित केली जाते. कृपया काही वेळानंतर तपासा.',
          'child_profile': 'मुलाची प्रोफाइल',
          'remove_child': 'मुलाला काढून टाका',
          'attendance': 'उपस्थिती',
          'in_time': "आत येण्याची वेळ",
          "please_add_child": "कृपया मुलाला ऍड करा.",
          'out_time': "बाहेर जाण्याचा वेळ",
          'fees_manage': 'शुल्क व्यवस्थापन',
          'veh_track': 'वाहन ट्रॅकिंग',
          'eclass': 'ई-क्लास',
          'repo': 'अहवाल',
          'batch_details': 'बॅच तपशील',
          'settings': 'सेटिंग्ज',
          'assign_role': 'भूमिका सूचीबद्ध करा',
          'help1': 'मदत',
          'signout': 'साइन आउट',
          'cctv': 'सीसीटीव्ही',
          'pay_now': 'आता पैसे द्या',
          'history': 'इतिहास',
          'onl_pay': '(ऑनलाइन पेमेंट्स)',
          'nursery': 'नर्सरी',
          'std': 'मानक',
          'div': 'विभाग',
          'parent_profile': 'पालक प्रोफाइल',
          'Grade': "वर्ग",
          'Batch': "बॅच",
          'change_pass2': 'पासवर्ड बदला?',
          'remove_acc': 'खाते काढा',
          'teacher': 'शिक्षक',
          'reg_trch': 'शिक्षक म्हणून नोंदणी करा',
          'entr_sch_code': 'स्कूल कोड प्रविष्ट करा*',
          'entr_trch_code': 'शिक्षक कोड प्रविष्ट करा*',
          'error_sch_code': 'कृपया आपल्या स्कूल कोड प्रविष्ट करा',
          'error_trch_code': 'कृपया आपल्या शिक्षक कोड प्रविष्ट करा',
          'reg_mob_no': 'आपल्याचा नोंदणीकृत मोबाइल नंबर प्रविष्ट करा',
          'gen_reset_key': 'रीसेट की जनरेट करा',
          'pass_reset_key': 'पासवर्ड रीसेट की प्रविष्ट करा',
          'resend_key': 'की पुन्हा पाठवा?',
          'next': 'पुढे',
          'entr_new': 'नवीन पासवर्ड प्रविष्ट करा',
          'change_pass': 'पासवर्ड बदला',
          'curr_pass': 'सध्याचा पासवर्ड',
          'new_pass': 'नवीन पासवर्ड',
          'retype_pass': 'नवीन पासवर्ड पुन्हा टाइप करा',
          'save': 'सेव्ह करा',
          'cancel': 'रद्द करा',
          'forgotPass': 'पासवर्ड विसरलात',
          'forgotPass2': 'पासवर्ड विसरलात?',
          'add_child': 'मुलाला ऍड करा',
          'manage_child': 'मुलाचा व्यवस्थापन',
          'home': 'होम',
          'verify_otp_with_your_registered_mobile_number':
              'तुमच्या नोंदणीकृत मोबाइल नंबरसह ओटीपीची पडताळणी करा.',
          'Scan QR Code': 'क्यूआर कोड स्कॅन करा',
          'done': 'पूर्ण',
          'present': 'उपस्थित',
          'absent': 'अनुपस्थित',
          'total_days': 'एकूण दिवस',
          'present_days': 'उपस्थित दिवस',
          'absent_days': 'अनुपस्थित दिवस',
          'holiday': 'सुट्टी',
          "total_student_hours": "एकूण विद्यार्थी तास",
          'Go to Settings': 'सेटिंग्ज वर जा',

          'ok': "ठीक आहे",

          'remove_acc_msg':
              'तुम्हाला खात्री आहे का, तुम्ही तुमचे खाते काढून टाकू इच्छिता?',

          //assign role
          'assign_role_msg':
              'नवीन भूमिका नियुक्त करण्यासाठी, आम्ही तुमच्या नोंदणीकृत मोबाइल नंबरवर OTP पाठवू.',

          //attendance
          '1.Marathi': "१.मराठी",
          '2.Hindi': "२.हिंदी",
          'Extra Class Attendance': "अतिरिक्त वर्ग उपस्थिती",
          'reg_attend': "नियमित उपस्थिती",

          //send notifications
          'Marathi': "मराठी",
          'Hindi': "हिंदी",
          'choose': "भाषा निवडा",

          //attachment
          'cam': "कॅमेरा",
          'gallery': "गॅलरी",
          'audio': "ऑडिओ",
          'doc': "दस्तऐवज",
          'video': "व्हिडिओ",

          //profile picture
          'Select Image': "प्रतिमा निवडा",
          'Take a picture': "फोटो घ्या",
          'Select from gallery': "गॅलरीतून निवडा",

          //help
          "school_name": "शाळेचे नाव",
          'support': "स्कूल OTG समर्थन",
          'req_data': "ऐतिहासिक डेटा मागणे",
          'old_msg': "(जुनी संदेश आणि उपस्थिती)",
          'version_num': "७.५",

          //sign out
          'Are you sure,you want to logout?':
              "खरंच का,\nतुम्ही लॉगआउट करू इच्छिता?",
          // 'you want to logout?': "तुम्ही लॉगआउट करू इच्छिता?",

          'Notification': "सूचना",
          "not_assigned": "नियुक्त केलेले नाही",
          "your_child_request_has_been_rejected":
              "तुमच्या मुलाची विनंती नाकारण्यात आली आहे.",
          "your_child_is_not_verified_yet":
              "तुमच्या मुलाची अद्याप पडताळणी झालेली नाही.",
          "onlinePaymentService_is_disabled_by_your_school_branch":
              "तुमच्या शाळेच्या शाखेने ऑनलाइन पेमेंट सेवा बंद केली आहे.",
          "onlinePaymentService_is_disabled_by_your_division":
              "तुमच्या विभागाने ऑनलाइन पेमेंट सेवा बंद केली आहे.",
          "onlinePaymentService_is_disable_for_the_selected_child":
              "निवडलेल्या मुलासाठी ऑनलाइन पेमेंट सेवा अक्षम आहे.",
          "onlinePaymentService_is_enabled_for_the_selected_child":
              "निवडलेल्या मुलासाठी ऑनलाइन पेमेंट सेवा सक्षम केली आहे.",
          "choose_language": "भाषा निवडा",
          "cctv_service_is_disabled_by_your_school_branch":
              "तुमच्या शाळेच्या शाखेने सीसीटीव्ही सेवा बंद केली आहे.",
          "cctv_service_is_disabled_by_your_division":
              "तुमच्या विभागाने सीसीटीव्ही सेवा बंद केली आहे.",
          "cctv_service_is_disabled_for_the_selected_child":
              "निवडलेल्या मुलासाठी सीसीटीव्ही सेवा बंद आहे.",
          "cctv_service_is_enabled_for_the_selected_child":
              "निवडलेल्या मुलासाठी सीसीटीव्ही सेवा सक्षम केली आहे.",

          "Failed to display live CCTV. Missing attendance record":
              "लाइव्ह सीसीटीव्ही स्ट्रीमिंग अयशस्वी. हजेरीचा डेटा उपलब्ध नाही",
          "Failed to display live CCTV. Child is not present":
              "लाइव्ह सीसीटीव्ही स्ट्रीमिंग अयशस्वी. मुलगा वर्गात उपस्थित नाही.",
          "Failed to display live CCTV. Lecture not found in timetable":
              "लाइव्ह सीसीटीव्ही स्ट्रीमिंग अयशस्वी. वेळापत्रकात हे लेक्चर सूचीबद्ध नाही.",
          "Live cctv has started": "लाइव्ह सीसीटीव्ही प्रसारण सुरू झाले आहे.",

          "total": "एकूण",
          "paid_till_date": "आजपर्यंत दिलेले पैसे",
          "pending": "बाकी",
          "pay": "पैसे द्या",
          "transaction": "व्यवहार",
          "enter_amount_to_pay": "भरायची रक्कम एंटर करा",
          "service_charge": "सेवा शुल्क",
          "proceed": "पुढे जा",
          "transaction_detail": "व्यवहार तपशील",
          "remove_child_msg":
              'तुम्हाला खात्री आहे का, तुम्हाला हे मूल काढून टाकायचे आहे?',
          "remove": "काढून टाका",
          "last_synced_on": "शेवटचे सिंक केले : ",
          "attendance_not_marked": "उपस्थिती उपलब्ध नाही.",
          // error msg
          "Please enter your mobile number": "कृपया तुमचा मोबाइल नंबर टाका",
          "Please enter your password": "कृपया तुमचा पासवर्ड टाका",
          "Password must be of atleast 8 characters and should contain atleast one uppercase letter,one lowercase letter, one number and one special character":
              "पासवर्ड किमान ८ अक्षरांचा असावा आणि त्यात एक मोठे अक्षर, एक छोटे अक्षर, एक संख्या आणि एक खास चिन्ह असावे",
          "Please enter valid mobile number": "कृपया योग्य मोबाइल नंबर टाका",
          "Please enter your name": "कृपया तुमचे नाव टाका",
          "Please enter valid name": "कृपया योग्य नाव टाका",
          "Please enter your email id": "कृपया तुमचा ईमेल टाका",
          "Please enter a valid email": "कृपया योग्य ईमेल टाका",
          "Please enter OTP": "कृपया ओटीपी टाका",
          "Please set a new password": "कृपया नवीन पासवर्ड सेट करा",
          "Please enter current password": "कृपया सध्याचा पासवर्ड टाका",
          "Please enter new password": "कृपया नवीन पासवर्ड टाका",
          "Please confirm new password again": "कृपया नवीन पासवर्ड पुन्हा टाका",
          "Passwords not matched": "पासवर्ड जुळले नाहीत",
          "Please enter child code": "कृपया विद्यार्थी कोड टाका",
          "Child code should be of 15 characters and alphanumeric":
              "विद्यार्थी कोड १५ अक्षरांचा आणि अक्षरे व संख्या (alphanumeric) असलेला असावा",
          "Please try scanning again":
              "कृपया पुन्हा स्कॅन करण्याचा प्रयत्न करा",
          "camera permission is permanatly denied user need to enable it from settings":
              "कॅमेरा परवानगी बंद केली आहे, कृपया सेटिंगमधून चालू करा",
          "Please set your name": "कृपया तुमचे नाव सेट करा",
          "Please set valid name": "कृपया योग्य नाव सेट करा",
          "Please set your email": "कृपया तुमचा ईमेल सेट करा",
          "Please set valid email": "कृपया योग्य ईमेल सेट करा",
          "Please select image": "कृपया फोटो निवडा",
          "Please enter school code": "कृपया शाळेचा कोड टाका",
          "Please enter teacher code": "कृपया शिक्षक कोड टाका",
          "Phone number or password incorrect":
              "फोन नंबर किंवा पासवर्ड चुकीचा आहे",
          "User account is disabled,\n please contact admin!":
              "युजर अकाउंट बंद आहे,\n कृपया अ‍ॅडमिनशी संपर्क साधा!",
          "Login Failed ! \n please assign parent role":
              "लॉगिन अयशस्वी! \n कृपया पालकाची भूमिका द्या",
          "Mobile number already exists!": "मोबाइल नंबर आधीच नोंदणीकृत आहे!",
          "Incorrect OTP!": "चुकीचा ओटीपी!",
          "Password reset successfully": "पासवर्ड यशस्वीरीत्या बदलला",
          "Invalid Current Password": "चुकीचा सध्याचा पासवर्ड",
          "OTP sent successfully": "ओटीपी यशस्वीरीत्या पाठवला",
          "Your account is disabled. Please contact support to enable it":
              "तुमचे अकाउंट बंद आहे. कृपया चालू करण्यासाठी सपोर्टशी संपर्क साधा",
          "Incorrect School Code provided. Please try again using correct Code":
              "चुकीचा शाळेचा कोड टाकला आहे. कृपया योग्य कोड वापरून पुन्हा प्रयत्न करा",
          "School is disabled. Hence cannot assign role TEACHER. Please contact School":
              "शाळा बंद आहे, त्यामुळे शिक्षकाची भूमिका देऊ शकत नाही. कृपया शाळेशी संपर्क साधा",
          "Incorrect Teacher code provided. Please try again using correct code":
              "चुकीचा शिक्षक कोड टाकला आहे. कृपया योग्य कोड वापरा",
          "Teacher account that you want to assign is disabled. Please contact School":
              "तुम्ही नियुक्त करू इच्छित शिक्षकाचे अकाउंट बंद आहे. कृपया शाळेशी संपर्क साधा",
          "Failed to assign Teacher role. Please try again after sometime":
              "शिक्षकाची भूमिका देण्यात अयशस्वी. कृपया काही वेळाने पुन्हा प्रयत्न करा",
          "Mobile number not registered": "मोबाइल नंबर नोंदणीकृत नाही",
          "Invalid password reset key": "चुकीची पासवर्ड रीसेट की",
          "You have not set a new password. click set to proceed":
              "तुम्ही नवीन पासवर्ड सेट केलेला नाही. पुढे जाण्यासाठी सेट क्लिक करा",
          "Account created successfully": "अकाउंट यशस्वीरीत्या तयार झाले",
          "Set": "सेट",
          "No messages available": "कोणतेही संदेश नाहीत",
          "User details updated": "युजर डिटेल्स अपडेट केले",
          "Image uploaded successfully": "फोटो यशस्वीरीत्या अपलोड झाला",
          "Failed to upload image": "फोटो अपलोड करण्यात अयशस्वी",
          "End user to student already exists":
              "युजर आधीच विद्यार्थी म्हणून नोंदणीकृत आहे",
          "Cannot set photo since child unverified":
              "विद्यार्थ्याची पडताळणी झालेली नाही, त्यामुळे फोटो सेट करू शकत नाही",
          "Please select the child": "कृपया विद्यार्थी निवडा",
          "Camera permission denied,Please enable it from settings.":
              "कॅमेरा परवानगी नाकारली आहे, कृपया सेटिंगमधून चालू करा.",
          "Child Profile": "विद्यार्थी प्रोफाइल",
          "Child removed successfully": "विद्यार्थी यशस्वीरीत्या काढला",
          "You haven’t verified the OTP yet. Do you want to go back?":
              "तुम्ही अजून OTP तपासलेला नाही. मागे जायचं का?",
          "Go Back": "मागे जा",
          "Enter OTP": "OTP टाका",
          "Teacher role assigned successfully":
              "टीचरची भूमिका यशस्वीरित्या दिली गेली",
          "You haven't completed teacher registration yet. Do you want to go back?":
              "तुम्ही अजून टीचर रजिस्ट्रेशन पूर्ण केलेलं नाही. मागे जायचं का?",
          "Enter code": "कोड टाका"
        },
        'hi_IN': {
          'appName': 'स्कूल ओटीजी',
          'versions': 'संस्करण',
          'school': 'स्कूल',
          'phone_number': "फ़ोन नंबर",
          'passwordHint': "पासवर्ड",
          'login': "लॉगिन",
          'signup': "साइन अप",
          'need_help': "मदद की ज़रूरत है?",
          "log_me_in_as": "मुझे इस रूप में लॉग इन करें",
          'otp': 'OTP दर्ज करें',
          'resend': 'OTP पुन: भेजें?',
          'add': 'जोड़ें',
          'child_code': 'बच्चे का कोड दर्ज करें',
          'name_sign': 'नाम *',
          'mail': 'ईमेल *',
          'mobile_sign': 'मोबाइल नंबर *',
          'password_sign': 'पासवर्ड *',
          'pending_msg_1':
              'आपका बच्चा सफलतापूर्वक जोड़ा गया है। कृपया इंतजार करें जब तक बच्चा स्कूल शाखा द्वारा सत्यापित नहीं होता है। कृपया कुछ समय बाद जांचें।',
          'child_profile': 'बच्चे का प्रोफाइल',
          'remove_child': 'बच्चे को हटाएं',
          'attendance': 'उपस्थिति',
          'fees_manage': 'फी प्रबंधन',
          'veh_track': 'वाहन ट्रैकिंग',
          'eclass': 'ई-क्लास',
          'repo': 'रिपोर्ट्स',
          'batch_details': 'बैच विवरण',
          'settings': 'सेटिंग्स',
          'assign_role': 'भूमिका सौंपें',
          'help1': 'सहायता',
          'signout': 'साइन आउट',
          'cctv': 'सीसीटीवी',
          'pay_now': 'अब भुगतान करें',
          'history': 'इतिहास',
          'onl_pay': '(ऑनलाइन भुगतान)',
          'nursery': 'नर्सरी',
          'std': 'मानक',
          'div': 'विभाजन',
          'register': 'रजिस्ट्री',
          'parent': "पालक",
          'guest': "अतिथि",
          'parent_profile': 'माता-पिता प्रोफ़ाइल',
          'title_reg': 'स्कूल ओटीजी के लिए साइन अप करें',
          'Grade': "दर्जा",
          'Batch': "बैच",
          'change_pass2': 'पासवर्ड बदलें?',
          'remove_acc': 'खाता हटाएं',
          'teacher': 'शिक्षक',
          'reg_trch': 'शिक्षक के रूप में रजिस्टर करें',
          'entr_sch_code': 'स्कूल कोड दर्ज करें*',
          'entr_trch_code': 'शिक्षक कोड दर्ज करें*',
          'error_sch_code': 'कृपया अपना स्कूल कोड दर्ज करें',
          'error_trch_code': 'कृपया अपना शिक्षक कोड दर्ज करें',
          'reg_mob_no': 'अपना रजिस्टर्ड मोबाइल नंबर दर्ज करें',
          'gen_reset_key': 'रीसेट कुंजी उत्पन्न करें',
          'pass_reset_key': 'पासवर्ड रीसेट कुंजी दर्ज करें',
          'resend_key': 'कुंजी पुन: भेजें?',
          'next': 'अगला',
          'entr_new': 'नया पासवर्ड दर्ज करें',
          'change_pass': 'पासवर्ड बदलें',
          'curr_pass': 'वर्तमान पासवर्ड',
          'new_pass': 'नया पासवर्ड',
          'retype_pass': 'नया पासवर्ड फिर से टाइप करें',
          'save': 'सहेजें',
          'cancel': 'रद्द करें',
          'forgotPass': 'पासवर्ड भूल गए',
          'forgotPass2': 'पासवर्ड भूल गए?',
          'add_child': 'बच्चा जोड़ें',
          'manage_child': 'बच्चे का प्रबंधन',
          'home': 'होम',
          'verify_otp_with_your_registered_mobile_number':
              'अपने रजिस्टर्ड मोबाइल नंबर से ओटीपी सत्यापित करें।',
          'Scan QR Code': 'स्कैन क्यू आर कोड',
          'done': 'हो गया',
          'present': 'उपस्थित',
          'absent': 'अनुपस्थित',
          'total_days': 'कुल दिन',
          'present_days': 'उपस्थित दिन',
          'absent_days': 'अनुपस्थित दिन',
          'holiday': 'छुट्टी',
          "total_student_hours": "कुल छात्र घंटे",
          'Go to Settings': 'सेटिंग्स में जाओ',

          'ok': "ठीक है",
          'remove_acc_msg':
              'क्या आप सुनिश्चित हैं कि आप अपना खाता हटाना चाहते हैं?',

          //assign role
          'assign_role_msg':
              'नई भूमिका सौंपने के लिए, हम आपके रजिस्टर्ड मोबाइल नंबर पर OTP भेजेंगे।',

          //attendance
          '1.Marathi': "१.मराठी",
          '2.Hindi': "२.हिंदी",
          'Extra Class Attendance': "अतिरिक्त कक्षा की उपस्थिति",
          'reg_attend': "नियमित उपस्थिति",
          'in_time': "अंदर आने का समय",
          'out_time': "बाहर जाने का समय",
          "please_add_child": "कृपया बच्चे को जोड़ें",

          //send notifications
          'Marathi': "मराठी",
          'Hindi': "हिंदी",

          //attachment
          'cam': "कैमरा",
          'gallery': "गैलरी",
          'audio': "ऑडियो",
          'doc': "दस्तावेज़",
          'video': "वीडियो",

          //profile picture
          'Select Image': "छवि चुनें",
          'Take a picture': "तस्वीर लें",
          'Select from gallery': "गैलरी से चुनें",

          //help
          "school_name": "स्कूल के नाम",
          'support': "स्कूल OTG समर्थन",
          'req_data': "ऐतिहासिक डेटा के लिए अनुरोध करें",
          'old_msg': "(पुराने संदेश और उपस्थिति)",
          'version_num': "7.5",

          //sign out
          'Are you sure,you want to logout?':
              "क्या आप सुनिश्चित हैं,\nकि आप लोगआउट करना चाहते हैं?",

          'Notification': "सूचना",
          "not_assigned": "सौंपा नहीं गया है",
          "your_child_request_has_been_rejected":
              "आपके बच्चे का अनुरोध अस्वीकार कर दिया गया है|",
          "your_child_is_not_verified_yet":
              "आपका बच्चा अभी तक सत्यापित नहीं हुआ है|",
          "onlinePaymentService_is_disabled_by_your_school_branch":
              "ऑनलाइन भुगतान सेवा आपकी स्कूल शाखा द्वारा अक्षम कर दी गई है।",
          "onlinePaymentService_is_disabled_by_your_division":
              "आपके विभाग द्वारा ऑनलाइन भुगतान सेवा अक्षम कर दी गई है।",
          "onlinePaymentService_is_disable_for_the_selected_child":
              "चयनित बच्चे के लिए ऑनलाइन भुगतान सेवा अक्षम है।",
          "onlinePaymentService_is_enabled_for_the_selected_child":
              "चयनित बच्चे के लिए ऑनलाइन भुगतान सेवा सक्षम है।",
          "choose_language": "भाषा चुनें",
          "cctv_service_is_disabled_by_your_school_branch":
              "सीसीटीवी सेवा आपकी स्कूल शाखा द्वारा अक्षम कर दी गई है।",
          "cctv_service_is_disabled_by_your_division":
              "आपके विभाग द्वारा सीसीटीवी सेवा अक्षम कर दी गई है।",
          "cctv_service_is_disabled_for_the_selected_child":
              "चयनित बच्चे के लिए सीसीटीवी सेवा अक्षम है।",
          "cctv_service_is_enabled_for_the_selected_child":
              "चयनित बच्चे के लिए सीसीटीवी सेवा सक्षम है।",

          "Failed to display live CCTV. Missing attendance record":
              "लाइव सीसीटीवी दिखाने में असफल। उपस्थिति रिकॉर्ड उपलब्ध नहीं है।",
          "Failed to display live CCTV. Child is not present":
              "लाइव सीसीटीवी दिखाने में असफल। छात्र उपस्थित नहीं है।",
          "Failed to display live CCTV. Lecture not found in timetable":
              "लाइव सीसीटीवी दिखाने में असफल। टाइमटेबल में लेक्चर सूचीबद्ध नहीं है।",
          "Live cctv has started": "लाइव सीसीटीवी स्ट्रीमिंग शुरू हो गई है।",

          "total": "कुल",
          "paid_till_date": "आज तक भुगतान किया गया",
          "pending": "बाक़ी",
          "pay": "भुगतान करें",
          "transaction": "लेन-देन",
          "enter_amount_to_pay": "भुगतान करने की राशि दर्ज करें",
          "service_charge": "सेवा शुल्क",
          "proceed": "आगे बढ़ना",
          "transaction_detail": "लेनदेन विवरण",
          "remove_child_msg": 'क्या आप वाकई इस बच्चे को हटाना चाहते हैं?',
          "remove": "निकलो",
          "last_synced_on": "अंतिम बार समन्वयित : ",
          "attendance_not_marked": "उपस्थिति उपलब्ध नहीं है!",
          // error msg
          "Please enter your mobile number": "कृपया अपना मोबाइल नंबर दर्ज करें",
          "Please enter your password": "कृपया अपना पासवर्ड दर्ज करें",
          "Password must be of atleast 8 characters and should contain atleast one uppercase letter,one lowercase letter, one number and one special character":
              "पासवर्ड कम से कम 8 अक्षरों का होना चाहिए और इसमें एक बड़ा अक्षर, एक छोटा अक्षर, एक नंबर और एक खास चिन्ह होना चाहिए",
          "Please enter valid mobile number": "कृपया सही मोबाइल नंबर दर्ज करें",
          "Please enter your name": "कृपया अपना नाम दर्ज करें",
          "Please enter valid name": "कृपया सही नाम दर्ज करें",
          "Please enter your email id": "कृपया अपना ईमेल आईडी दर्ज करें",
          "Please enter a valid email": "कृपया सही ईमेल दर्ज करें",
          "Please enter OTP": "कृपया ओटीपी दर्ज करें",
          "Please set a new password": "कृपया नया पासवर्ड सेट करें",
          "Please enter current password": "कृपया वर्तमान पासवर्ड दर्ज करें",
          "Please enter new password": "कृपया नया पासवर्ड दर्ज करें",
          "Please confirm new password again":
              "कृपया नया पासवर्ड फिर से पुष्टि करें",
          "Passwords not matched": "पासवर्ड मेल नहीं खा रहे हैं",
          "Please enter child code": "कृपया बच्चे का कोड दर्ज करें",
          "Child code should be of 15 characters and alphanumeric":
              "बच्चे का कोड 15 अक्षरों का और अल्फ़ान्यूमेरिक होना चाहिए",
          "Please try scanning again": "कृपया दोबारा स्कैन करने की कोशिश करें",
          "camera permission is permanatly denied user need to enable it from settings":
              "कैमरा अनुमति हमेशा के लिए बंद कर दी गई है, इसे सेटिंग्स से चालू करें",
          "Please set your name": "कृपया अपना नाम सेट करें",
          "Please set valid name": "कृपया सही नाम सेट करें",
          "Please set your email": "कृपया अपना ईमेल सेट करें",
          "Please set valid email": "कृपया सही ईमेल सेट करें",
          "Please select image": "कृपया इमेज चुनें",
          "Please enter school code": "कृपया स्कूल कोड दर्ज करें",
          "Please enter teacher code": "कृपया टीचर कोड दर्ज करें",
          "Phone number or password incorrect": "फोन नंबर या पासवर्ड गलत है",
          "User account is disabled,\n please contact admin!":
              "यूज़र अकाउंट बंद कर दिया गया है,\n कृपया एडमिन से संपर्क करें!",
          "Login Failed ! \n please assign parent role":
              "लॉगिन असफल! \n कृपया पेरेंट की भूमिका सेट करें",
          "Mobile number already exists!": "मोबाइल नंबर पहले से मौजूद है!",
          "Incorrect OTP!": "गलत ओटीपी!",
          "Password reset successfully": "पासवर्ड सफलतापूर्वक रीसेट किया गया",
          "Invalid Current Password": "गलत वर्तमान पासवर्ड",
          "OTP sent successfully": "ओटीपी सफलतापूर्वक भेजा गया",
          "Your account is disabled. Please contact support to enable it":
              "आपका अकाउंट बंद कर दिया गया है। इसे चालू करने के लिए सपोर्ट से संपर्क करें",
          "Incorrect School Code provided. Please try again using correct Code":
              "गलत स्कूल कोड दर्ज किया गया है। कृपया सही कोड के साथ दोबारा प्रयास करें",
          "School is disabled. Hence cannot assign role TEACHER. Please contact School":
              "स्कूल बंद है, इसलिए टीचर की भूमिका असाइन नहीं कर सकते। कृपया स्कूल से संपर्क करें",
          "Incorrect Teacher code provided. Please try again using correct code":
              "गलत टीचर कोड दिया गया है। कृपया सही कोड डालें",
          "Teacher account that you want to assign is disabled. Please contact School":
              "जिस टीचर का अकाउंट असाइन करना चाहते हैं, वह बंद कर दिया गया है। कृपया स्कूल से संपर्क करें",
          "Failed to assign Teacher role. Please try again after sometime":
              "टीचर की भूमिका असाइन करने में असफल। कृपया थोड़ी देर बाद दोबारा प्रयास करें",
          "Mobile number not registered": "मोबाइल नंबर रजिस्टर्ड नहीं है",
          "Invalid password reset key": "गलत पासवर्ड रीसेट कुंजी",
          "You have not set a new password. click set to proceed":
              "आपने नया पासवर्ड सेट नहीं किया है। आगे बढ़ने के लिए सेट पर क्लिक करें",
          "Account created successfully": "अकाउंट सफलतापूर्वक बनाया गया",
          "Set": "सेट",
          "No messages available": "कोई संदेश उपलब्ध नहीं है",
          "User details updated": "यूज़र डिटेल्स अपडेट कर दी गई हैं",
          "Image uploaded successfully": "इमेज सफलतापूर्वक अपलोड की गई",
          "Failed to upload image": "इमेज अपलोड करने में असफल",
          "End user to student already exists":
              "यूज़र पहले से स्टूडेंट के रूप में मौजूद है",
          "Cannot set photo since child unverified":
              "बच्चे का वेरिफिकेशन नहीं हुआ, इसलिए फोटो सेट नहीं कर सकते",
          "Please select the child": "कृपया बच्चे को चुनें",
          "Camera permission denied,Please enable it from settings.":
              "कैमरा अनुमति अस्वीकार कर दी गई है, कृपया इसे सेटिंग्स से चालू करें।",
          "Child Profile": "बच्चे की प्रोफाइल",
          "Child removed successfully": "बच्चे को सफलतापूर्वक हटाया गया",
          "You haven’t verified the OTP yet. Do you want to go back?":
              "आपने अभी तक OTP नहीं डाला है। क्या आप वापस जाना चाहते हैं?",
          "Go Back": "वापस जाएं",
          "Enter OTP": "OTP डालें",
          "Teacher role assigned successfully":
              "टीचर की भूमिका सफलतापूर्वक दी गई",
          "You haven't completed teacher registration yet. Do you want to go back?":
              "आपने अभी तक टीचर रजिस्ट्रेशन पूरा नहीं किया है। क्या आप वापस जाना चाहते हैं?",
          "Enter code": "कोड डालें",
        }
      };
}
