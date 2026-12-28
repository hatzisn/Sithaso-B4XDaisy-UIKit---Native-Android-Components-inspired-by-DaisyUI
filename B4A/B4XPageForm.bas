B4A=true
Group=Default Group\Pages
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@
#IgnoreWarnings:12,9

#Region Variables
Sub Class_Globals
	Private Root As B4XView
	Private xui As XUI
	Private Navbar As B4XDaisyNavbar
	Private NAVBAR_HEIGHT As Int = 56dip
	Private Form As B4XDaisyForm
	Private Rendered As Boolean
	Private chooser As MediaChooser
	Private FileHandler As B4XDaisyFileHandler
	Private rp As RuntimePermissions
	Private mbCaptureBusy As Boolean = False
End Sub
#End Region

#Region Initialization
Public Sub Initialize As Object
	Return Me
End Sub

Private Sub B4XPage_Created(Root1 As B4XView)
	Root = Root1
	BuildNavbar
	xui.SetDataFolder("form-media")
	chooser.Initialize(Me, "chooser")
	Try
		FileHandler.Initialize
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XPageForm.B4XPage_Created: " & LastException.Message)
	End Try
End Sub

Private Sub B4XPage_Appear
	If Rendered = False Then
		BuildExamples
	Else
		Form.ReloadPDFViews
	End If
	CallSubDelayed(B4XPages.MainPage, "Page_Ready")
End Sub

Private Sub B4XPage_Resize(Width As Int, Height As Int)
	If Navbar.IsInitialized And Navbar.View.IsInitialized Then
		Navbar.View.SetLayoutAnimated(0, 0, 0, Width, NAVBAR_HEIGHT)
		Navbar.Base_Resize(Width, NAVBAR_HEIGHT)
	End If
	If Rendered Then
		Form.Base_Resize(Width, Max(1dip, Height - NAVBAR_HEIGHT))
	End If
End Sub

Private Sub BuildNavbar
	Navbar.Initialize(Me, "Navbar")
	Navbar.AddToParent(Root, 0, 0, Root.Width, NAVBAR_HEIGHT)
	Navbar.Title = "B4XDaisyForm"
	Navbar.Variant = "primary"
	Navbar.BackVisible = True
	Navbar.BackLabel = ""
End Sub

Public Sub IME_HeightChanged(iNewHeight As Int, iOldHeight As Int)
	If Rendered Then
		Form.IME_HeightChanged(iNewHeight, iOldHeight)
	End If
End Sub
#End Region

#Region Examples
Private Sub BuildExamples
	Form.Initialize(Me, "FormDemo")
	Form.Title = ""
	Form.AddSection("Interactive fields")
	Form.AddPropertyDialer("dialer1", "Dialer", 10, True, 0, 5, 100)
	Form.AddPropertyTextBox("textbox1", "TextBox", "Mashy", True)
	Form.AddPropertyTextBox("textboxgroup1", "TextBox with Icons", "TextBox", True)
	Form.SetPropertyPrependIcon("textboxgroup1", "magnifying-glass-solid.svg")
	Form.SetPropertyAppendIcon("textboxgroup1", "circle-xmark-solid.svg")
	Form.AddPropertySelect("select1", "Select", "b4j", True, CreateMap("b4a": "Basic 4 Android", "b4i": "Basic 4 iPhone", "b4j": "Basic 4 Java", "b4r": "Basic 4 Arduino"))
	Form.AddPropertyPassword("password0", "Password", "anythingcanhappen", True)
	Form.AddPropertyPassword("password1", "Password with Key Icon", "anythingcanhappen", True)
	Form.SetPropertyPrependIcon("password1", "key-solid.svg")
	Form.AddPropertyDatePicker("datepicker1", "Date Picker", "", True, "yyyy-MM-dd", "d MMM yyyy", "en")
	Form.AddPropertyDateTimePicker("datetimepicker1", "Date Time Picker", "", True, "yyyy-MM-dd", "HH:mm", True, "en")
	Form.AddPropertyTimePicker("timepicker1", "Time Picker", "", True, "HH:mm", "HH:mm", True, "en")
	Form.AddPropertyColorPicker("colorpicker1", "Color Picker", "#f5375f", True)
	Form.AddPropertyNumber("number1", "Number", 5, True, 0, 100, 1)
	Form.AddPropertyTelephone("telephone1", "Telephone", "123456789", True)
	Form.AddPropertyTextArea("textarea1", "Text Area", "", True, "4")
	Form.SetPropertyPlaceholder("textarea1", "Enter several lines")
	Form.AddPropertyFileInput("fileinput1", "File Input", True, "image/*", False)
	Form.SetPropertyFileInputMaxSize("fileinput1", 2)
	Form.AddPropertyFileInputProgress("fileinputprogress1", "File Input Progress", "56px", "upload", "26dp", "primary", "#ffffff", "application/pdf,text/*,audio/*")
	Form.SetPropertyFileInputMaxSize("fileinputprogress1", 2)
	Form.AddPropertyCamCorder("camcorder1", "Camcorder", "56px", "26dp", "primary", "#ffffff")
	Form.AddPropertyCamera("camera1", "Camera", "56px", "26dp", "primary", "#ffffff")
	Form.AddPropertyMicrophone("microphone1", "Microphone", "56px", "26dp", "primary", "#ffffff")
	Form.AddPropertyRange("range1", "Range", 30, "primary", 0, 1, 100)
	Form.AddPropertyMultiRange("multirange1", "Multi Range", "20;80", "primary", 0, 5, 100)
	Form.AddPropertyCheckBox("checkbox1", "Checkbox", False, "primary")
	Form.AddPropertyToggle("toggle1", "Toggle", True, "primary")
	Form.AddPropertyRating("rating1", "Rating", 2, "warning", "star")
	Form.AddPropertyRadioGroup("radiogroup1", "Radio Group", "spar", "primary", "primary", CreateMap("spar": "Spar", "boatride": "Boat Ride", "horseride": "Horse Ride", "quadbike": "Quad Bike", "helicopter": "Helicopter"))
	Form.SetPropertyBackgroundColor("radiogroup1", "base-100")
	Form.AddPropertyCheckBoxGroup("checkboxgroup1", "Checkbox Group", "spar;quadbike", "primary", "primary", CreateMap("spar": "Spar", "boatride": "Boat Ride", "horseride": "Horse Ride", "quadbike": "Quad Bike", "helicopter": "Helicopter"))
	Form.SetPropertyBackgroundColor("checkboxgroup1", "base-100")
	Form.AddPropertyToggleGroup("togglegroup1", "Toggle Group", "spar;quadbike", "primary", "primary", CreateMap("spar": "Spar", "boatride": "Boat Ride", "horseride": "Horse Ride", "quadbike": "Quad Bike", "helicopter": "Helicopter"))
	Form.SetPropertyBackgroundColor("togglegroup1", "base-100")
	Form.AddPropertyGroupSelect("groupselect1", "Group Select", "horseride", "primary", True, "primary", CreateMap("spar": "Spar", "boatride": "Boat Ride", "horseride": "Horse Ride", "quadbike": "Quad Bike", "helicopter": "Helicopter"))
	Form.SetPropertyBackgroundColor("groupselect1", "base-100")
	Form.AddPropertyFilter("filter1", "Filter", "horseride", "primary", "primary", CreateMap("spar": "Spar", "boatride": "Boat Ride", "horseride": "Horse Ride", "quadbike": "Quad Bike", "helicopter": "Helicopter"), "circle")
	Form.SetPropertySingleSelect("filter1", True)
	Form.AddPropertyOTP("otp1", "OTP Verification", "", True, 4, "number", "primary")
	Form.SetPropertyHint("otp1", "Enter the 4-digit verification code")
	Form.AddPropertySegment("segment1", "Plan Tier", "pro", "primary", CreateMap("free": "Free", "pro": "Pro", "team": "Team"))
	Form.AddPropertyShineButton("shine1", "Favorite Item", True, "heart", "error")
	Form.AddPropertySwap("swap1", "Theme Mode", "on", "text", "DARK", "LIGHT")
	Form.AddPropertyBadge("badge1", "Opt-In Tag", True, "primary", "solid", True)
	Form.AddPropertyButton("button1", "Account Action", "Sync Now", "primary", "outline")
	Form.AddDivider("Signature")
	Form.AddPropertySignature("signature1", "Signature", "", True, "")
	Form.SetPropertyBackgroundColor("signature1", "base-100")
	Form.SetPropertySignatureClearButtonText("signature1", "Clear Signature")
	Form.SetPropertySignatureClearButtonColor("signature1", "error")
	Form.AddDivider("")

	Form.AddSection("Calendar")
	Form.AddPropertyCalendar("calendar1", "Appointment date", "2026-12-21", False)
	Form.SetPropertyHint("calendar1", "Tap a day to select. Dates are limited to 2026.")
	Form.SetPropertyMinDate("calendar1", "2026-01-01")
	Form.SetPropertyMaxDate("calendar1", "2026-12-31")

	Form.AddSection("Display fields")
	Form.AddPropertyAvatar("avatar1", "Avatar", "12", "squircle", "6.jpg")
	Form.AddPropertyAvatarPlaceholder("avatarplaceholder", "Avatar Placeholder", "AM", "12", "circle", "primary", "#ffffff", "lg")
	Form.AddPropertyAvatarGroup("avatargroup", "Avatar Group", "12", "rounded", Array("1.jpg", "2.jpg", "3.jpg", "4.jpg", "5.jpg"))
	Form.AddPropertyImage("image1", "Image", "64dip", "64dip", "heart", "7.jpg")
	Form.AddPropertyProgress("progress1", "Progress", 20, "primary", 0, 2, 100)
	Form.AddPropertyEmail("email1", "Email", "anele@sithasoholdings.co.za", "primary")
	Form.AddPropertyLabel("label1", "Label", "This is a label", "", "", "")
	Form.AddPropertyLink("link1", "Link", "https://www.b4x.com", "primary")
	Form.AddPropertyRadialProgress("radialprogress1", "Radial Progress", 80, "primary", "64dip", "8dip")
	Form.AddPropertyPlaceHolder("placeholder1", "Placeholder", "Reserved space for app content")
	Form.AddPropertyBreadcrumbs("breadcrumbs1", "Navigation Path", Array("Home", "Settings", "Form"), 2)
	Form.AddPropertySvgIcon("svgicon1", "Status Icon", "gear.svg", "primary", "36dip")
	Form.AddPropertyAlert("alert1", "Notice", "Changes apply immediately to your workspace.", "info", "soft")
	Form.AddPropertyInfoCard("infocard1", "Active Team Members", "1240", "user-solid.svg", "1", "primary")
	Form.AddPropertyAura("aura1", "Featured Highlight", "Pro Account Active", "rainbow", "md", "")
	Form.AddPropertyCodeView("codeview1", "Config Preview", "{""theme"": ""monokai""," & CRLF & "  ""otp"": true," & CRLF & "  ""autoHeight"": true}", "json", "monokai")
	Form.AddPropertyCountdown("countdown1", "Session Expires In", "2026-12-31 23:59:59", "days:hours:minutes:seconds", "days|hrs|min|sec", "primary")
	Form.SetPropertyAlignment("countdown1", "center")
	Form.AddPropertyPDFViewer("pdf1", "Reference Guide", "chapter_5.pdf", "", True, "520dip")
	Form.AddToParent(Root, 0, NAVBAR_HEIGHT, Root.Width, Max(1dip, Root.Height - NAVBAR_HEIGHT))
	If Navbar.IsInitialized Then Navbar.BringToFront
	Rendered = True
End Sub
#End Region

#Region Events
Private Sub Navbar_Back(oTag As Object)
	B4XPages.MainPage.ClosePageWithLoader(Me)
End Sub

Private Sub Navbar_BackClick(oTag As Object)
	Navbar_Back(oTag)
End Sub

Private Sub FormDemo_Change(Values As Map)
	If B4XDaisyApp.DebugLogs Then Log("Form changed: " & Values)
End Sub

Private Sub ValueAsString(oValue As Object) As String
	If oValue = Null Then Return ""
	Return "" & oValue
End Sub

Private Sub FormDemo_FileSelected(Key As String, FileInfo As Map)
	Log(Key & ": " & FileInfo.Get("FileName"))
End Sub

Private Sub FormDemo_FileError(Key As String, Message As String)
	B4XPages.MainPage.ShowToastError($"${Key}: ${Message}"$, False)
End Sub

Private Sub FormDemo_CaptureRequested(Key As String, CaptureType As String)
	If mbCaptureBusy Then Return
	mbCaptureBusy = True
	Try
		Select Case CaptureType.ToLowerCase
			Case "camera"
				rp.CheckAndRequest(rp.PERMISSION_CAMERA)
				Wait For B4XPage_PermissionResult (Permission As String, Done As Boolean)
				If Done = False Then
					B4XPages.MainPage.ShowToastError("Camera permission denied", False)
					mbCaptureBusy = False
					Return
				End If
				Wait For (chooser.CaptureImage) Complete (resImage As MediaChooserResult)
				If resImage.Success Then
					Form.SetCaptureFile(Key, resImage.MediaDir, resImage.MediaFile, resImage.Mime)
					B4XPages.MainPage.ShowToastSuccess("Photo captured successfully!", False)
				Else
					B4XPages.MainPage.ShowToastError("Photo capture cancelled or failed", False)
				End If
			Case "camcorder"
				rp.CheckAndRequest(rp.PERMISSION_CAMERA)
				Wait For B4XPage_PermissionResult (Permission As String, Done As Boolean)
				If Done = False Then
					B4XPages.MainPage.ShowToastError("Camera permission denied", False)
					mbCaptureBusy = False
					Return
				End If
				Wait For (chooser.CaptureVideo) Complete (resVideo As MediaChooserResult)
				If resVideo.Success Then
					Form.SetCaptureFile(Key, resVideo.MediaDir, resVideo.MediaFile, resVideo.Mime)
					B4XPages.MainPage.ShowToastSuccess("Video recorded!", False)
				Else
					B4XPages.MainPage.ShowToastError("Video recording cancelled or failed", False)
				End If
			Case "microphone"
				rp.CheckAndRequest(rp.PERMISSION_RECORD_AUDIO)
				Wait For B4XPage_PermissionResult (Permission As String, Done As Boolean)
				If Done = False Then
					B4XPages.MainPage.ShowToastError("Microphone permission denied", False)
					mbCaptureBusy = False
					Return
				End If
				Wait For (FileHandler.RecordAudio) Complete (resAudio As LoadResult)
				If resAudio.Success Then
					Dim sAudioName As String = resAudio.RealName
					If sAudioName = "" Then sAudioName = resAudio.FileName
					Form.SetCaptureResult(Key, CreateMap("Dir": resAudio.Dir, "FileName": resAudio.FileName, "RealName": sAudioName, "MimeType": resAudio.MimeType, "FileSize": resAudio.Size))
					B4XPages.MainPage.ShowToastSuccess("Audio recorded!", False)
				Else
					B4XPages.MainPage.ShowToastError("Audio recording cancelled or failed", False)
				End If
			Case Else
				B4XPages.MainPage.ShowToast($"${CaptureType} requested for ${Key}; the host app handles capture."$, False)
		End Select
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XPageForm.FormDemo_CaptureRequested: " & LastException.Message)
	End Try
	mbCaptureBusy = False
End Sub

Private Sub Chooser_Progress (Value As Int)
	' Progress events from MediaChooser
End Sub

Private Sub Chooser_Error (Key As String, Message As String)
	B4XPages.MainPage.ShowToastError(Message, False)
End Sub

Private Sub FormDemo_LinkClicked(Key As String, Value As String)
	B4XPages.MainPage.ShowToast($"${Key}: ${Value}"$, False)
End Sub

Private Sub FormDemo_PrependClick(Key As String)
	Dim mValues As Map = Form.GetPropertyBag
	B4XPages.MainPage.ShowToast($"${Key} prepend clicked: ${mValues.GetDefault(Key, "")}"$, False)
End Sub

Private Sub FormDemo_AppendClick(Key As String)
	If Key = "textboxgroup1" Then
		Form.SetPropertyValue(Key, "")
	End If
	B4XPages.MainPage.ShowToast($"${Key} append clicked"$, False)
End Sub

Private Sub FormDemo_OTPComplete(Key As String, Value As String)
	B4XPages.MainPage.ShowToast($"${Key} complete: ${Value}"$, False)
End Sub

Private Sub FormDemo_ButtonClick(Key As String)
	B4XPages.MainPage.ShowToast($"Button clicked: ${Key}"$, False)
End Sub

Private Sub FormDemo_ToolbarAction(ActionId As String)
	B4XPages.MainPage.ShowToast($"Toolbar action: ${ActionId}"$, False)
End Sub

Private Sub FormDemo_Yes_Click
	B4XPages.MainPage.ShowToast("Bottom action: Yes", False)
End Sub

Private Sub FormDemo_No_Click
	B4XPages.MainPage.ShowToast("Bottom action: No", False)
End Sub

Private Sub FormDemo_Cancel_Click
	B4XPages.MainPage.ShowToast("Bottom action: Cancel", False)
End Sub

Private Sub FormDemo_BreadcrumbClick(Key As String, ItemId As String)
	B4XPages.MainPage.ShowToast($"${Key}: ${ItemId}"$, False)
End Sub

Private Sub FormDemo_SvgIconClick(Key As String)
	B4XPages.MainPage.ShowToast($"Icon clicked: ${Key}"$, False)
End Sub

Private Sub FormDemo_AlertClick(Key As String, Tag As Object)
	B4XPages.MainPage.ShowToast($"Alert clicked: ${Key}"$, False)
End Sub

Private Sub FormDemo_InfoCardClick(Key As String, Tag As Object)
	B4XPages.MainPage.ShowToast($"InfoCard clicked: ${Key}"$, False)
End Sub

Private Sub FormDemo_BadgeClick(Key As String)
	B4XPages.MainPage.ShowToast($"Badge clicked: ${Key}"$, False)
End Sub

Private Sub FormDemo_CodeCopied(Key As String)
	B4XPages.MainPage.ShowToast($"Code copied: ${Key}"$, False)
End Sub
#End Region
