B4A=true
Group=Default Group\DaisyUIKit
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@
#IgnoreWarnings:12,9
#Region Designer Properties
#DesignerProperty: Key: Title, DisplayName: Title, FieldType: String, DefaultValue: Form, Description: Heading shown above the form rows.
#DesignerProperty: Key: ShowSearch, DisplayName: Show Search, FieldType: Boolean, DefaultValue: False, Description: Show a search field above the form rows.
#DesignerProperty: Key: ShowActions, DisplayName: Show Actions, FieldType: Boolean, DefaultValue: False, Description: Show the action toolbar above the form rows.
#DesignerProperty: Key: RowGap, DisplayName: Row Gap, FieldType: Int, DefaultValue: 12, Description: Vertical gap between form rows in dip.
#DesignerProperty: Key: EmphasizeGroupBorders, DisplayName: Emphasize Group Borders, FieldType: Boolean, DefaultValue: True, Description: When True, emphasize group borders using a lighter version of the input border color.
#DesignerProperty: Key: InputGroupBorders, DisplayName: Input Group Borders, FieldType: Boolean, DefaultValue: True, Description: When True, apply InputBorder to RadioGroup, CheckboxGroup, ToggleGroup, and GroupSelect by default.
#DesignerProperty: Key: FilterSingleSelect, DisplayName: Filter Single Select, FieldType: Boolean, DefaultValue: True, Description: When True, Filter properties default to single-select unless overridden per property.
#DesignerProperty: Key: Visible, DisplayName: Visible, FieldType: Boolean, DefaultValue: True, Description: Show or hide the form component.
#DesignerProperty: Key: BackgroundColor, DisplayName: Background Color, FieldType: Color, DefaultValue: 0x00000000, Description: Explicit background color override (0 uses parent or theme base-100).
#DesignerProperty: Key: Variant, DisplayName: Variant, FieldType: String, DefaultValue: none, List: none|base-100|base-200|base-300|neutral|primary|secondary|accent|info|success|warning|error, Description: Optional theme background color variant.
#DesignerProperty: Key: ActionsVisible, DisplayName: Bottom Actions Visible, FieldType: Boolean, DefaultValue: True, Description: Show the bottom Yes/No/Cancel action bar.
#DesignerProperty: Key: ActionType, DisplayName: Action Type, FieldType: String, DefaultValue: yes-no, List: cancel|no|yes|yes-no|yes-no-cancel, Description: Bottom action buttons to create.
#DesignerProperty: Key: YesVisible, DisplayName: Yes Visible, FieldType: Boolean, DefaultValue: True, Description: Show the Yes button when Action Type creates it.
#DesignerProperty: Key: YesCaption, DisplayName: Yes Caption, FieldType: String, DefaultValue: Yes, Description: Caption for the Yes button.
#DesignerProperty: Key: YesColor, DisplayName: Yes Color, FieldType: String, DefaultValue: success, Description: Yes button color variant or hex color.
#DesignerProperty: Key: YesTextColor, DisplayName: Yes Text Color, FieldType: String, DefaultValue: #ffffff, Description: Yes button text color.
#DesignerProperty: Key: YesLoading, DisplayName: Yes Loading, FieldType: Boolean, DefaultValue: False, Description: Show loading state on the Yes button.
#DesignerProperty: Key: NoVisible, DisplayName: No Visible, FieldType: Boolean, DefaultValue: True, Description: Show the No button when Action Type creates it.
#DesignerProperty: Key: NoCaption, DisplayName: No Caption, FieldType: String, DefaultValue: No, Description: Caption for the No button.
#DesignerProperty: Key: NoColor, DisplayName: No Color, FieldType: String, DefaultValue: error, Description: No button color variant or hex color.
#DesignerProperty: Key: NoTextColor, DisplayName: No Text Color, FieldType: String, DefaultValue: #ffffff, Description: No button text color.
#DesignerProperty: Key: NoLoading, DisplayName: No Loading, FieldType: Boolean, DefaultValue: False, Description: Show loading state on the No button.
#DesignerProperty: Key: CancelVisible, DisplayName: Cancel Visible, FieldType: Boolean, DefaultValue: True, Description: Show the Cancel button when Action Type creates it.
#DesignerProperty: Key: CancelCaption, DisplayName: Cancel Caption, FieldType: String, DefaultValue: Cancel, Description: Caption for the Cancel button.
#DesignerProperty: Key: CancelColor, DisplayName: Cancel Color, FieldType: String, DefaultValue: gray, Description: Cancel button color variant or hex color.
#DesignerProperty: Key: CancelTextColor, DisplayName: Cancel Text Color, FieldType: String, DefaultValue: #ffffff, Description: Cancel button text color.
#DesignerProperty: Key: CancelLoading, DisplayName: Cancel Loading, FieldType: Boolean, DefaultValue: False, Description: Show loading state on the Cancel button.
#DesignerProperty: Key: ButtonsShadow, DisplayName: Buttons Shadow, FieldType: String, DefaultValue: md, List: 2xl|inner|lg|md|none|shadow|sm|xl, Description: Shadow token for bottom action buttons.
#DesignerProperty: Key: ButtonsRounded, DisplayName: Buttons Rounded, FieldType: String, DefaultValue: md, List: none|rounded|2xl|3xl|full|lg|md|sm|xl|0, Description: Rounded token for bottom action buttons.
#DesignerProperty: Key: ButtonsSize, DisplayName: Buttons Size, FieldType: String, DefaultValue: md, List: xs|sm|md|lg|xl, Description: Size token for bottom action buttons.
#End Region
#Region Events
#Event: PropertyChange (Key As String, Value As Object)
#Event: Change (Values As Map)
#Event: SearchChanged (Query As String)
#Event: FileSelected (Key As String, FileInfo As Map)
#Event: FileError (Key As String, Message As String)
#Event: CaptureRequested (Key As String, CaptureType As String)
#Event: LinkClicked (Key As String, Value As String)
#Event: PrependClick (Key As String)
#Event: AppendClick (Key As String)
#Event: OTPComplete (Key As String, Value As String)
#Event: OTPDescriptionClick (Key As String)
#Event: ButtonClick (Key As String)
#Event: ActionClicked (Key As String, Value As Object)
#Event: BreadcrumbClick (Key As String, ItemId As String)
#Event: SvgIconClick (Key As String)
#Event: AlertClick (Key As String, Tag As Object)
#Event: BadgeClick (Key As String)
#Event: BadgeCloseClick (Key As String)
#Event: CodeCopied (Key As String)
#Event: PDFPageChanged (Key As String, PageInfo As Map)
#Event: PDFLoadComplete (Key As String, Pages As Int)
#Event: InfoCardClick (Key As String, Tag As Object)
#Event: ToolbarAction (ActionId As String)
#Event: Yes_Click
#Event: No_Click
#Event: Cancel_Click
#Event: EnterPressed (Key As String)
#End Region

#Region Variables
Sub Class_Globals
	Private xui As XUI
	Public mBase As B4XView
	Private mCallBack As Object
	Private mEventName As String
	Private mTag As Object
	Private mSearch As B4XDaisyInput
	Private mHeaderPanel As B4XView
	Private mHeader As B4XView
	Private mScroll As ScrollView
	Private mRows As B4XView
	Private mItems As List
	Private mValues As Map
	Private mDefaults As Map
	Private mValidationErrors As Map
	Private mControls As Map
	Private mRowHeights As Map
	Private mAuxControls As Map
	Private mMediaResults As Map
	Private mUploadStates As Map
	Private mQuery As String = ""
	Private mTitle As String = "Form"
	Private mShowSearch As Boolean = False
	Private mShowActions As Boolean = False
	Private mToolbarActions As List
	Private mToolbarButtons As Map
	Private mActionsScroll As ScrollView
	Private mActionsPanel As B4XView
	Private mbHasActionsBar As Boolean = False
	Private mVisible As Boolean = True
	Private mBackColor As Int = 0
	Private mbHasBackColor As Boolean = False
	Private mVariant As String = "none"
	Private mRowGap As Int = 12
	Private mHorizontalPadding As Int = 8
	Private mMaxContentWidth As Int = 0
	Private mRowLeft As Int = 8dip
	Private mEmphasizeGroupBorders As Boolean = True
	Private mInputGroupBorders As Boolean = True
	Private mFilterSingleSelect As Boolean = True
	Private mReady As Boolean = False
	Private mUpdating As Boolean = False
	Private mSearchHeight As Int = 54dip
	Private mRowWidth As Int
	Private mItemsHeight As Int
	Private mFocusedKey As String = ""
	Private mFocusedView As B4XView
	Private mRestoredHeight As Int = 0
	Private mImeOpen As Boolean = False
	Private mUpdateDepth As Int = 0
	Private mPendingRefresh As Boolean = False
	Private mLastBuiltWidth As Int = 0
	Private mBottomPanel As B4XView
	Private mBottomButtons As Map
	Private mActionsVisible As Boolean = True
	Private mActionType As String = "yes-no"
	Private mYesVisible As Boolean = True
	Private mNoVisible As Boolean = True
	Private mCancelVisible As Boolean = True
	Private mYesCaption As String = "Yes"
	Private mNoCaption As String = "No"
	Private mCancelCaption As String = "Cancel"
	Private mYesColor As String = "success"
	Private mNoColor As String = "error"
	Private mCancelColor As String = "gray"
	Private mYesTextColor As String = "#ffffff"
	Private mNoTextColor As String = "#ffffff"
	Private mCancelTextColor As String = "#ffffff"
	Private mYesLoading As Boolean = False
	Private mNoLoading As Boolean = False
	Private mCancelLoading As Boolean = False
	Private mButtonsShadow As String = "md"
	Private mButtonsRounded As String = "md"
	Private mButtonsSize As String = "md"
	Public Const ACTIONTYPE_CANCEL As String = "cancel"
	Public Const ACTIONTYPE_NO As String = "no"
	Public Const ACTIONTYPE_YES As String = "yes"
	Public Const ACTIONTYPE_YES_NO As String = "yes-no"
	Public Const ACTIONTYPE_YES_NO_CANCEL As String = "yes-no-cancel"
End Sub
#End Region

#Region Initialization
'Initializes the form component with callback target and event prefix.
'<code>
'Form.Initialize(Me, "Form1")
'</code>
Public Sub Initialize(oCallback As Object, sEventName As String)
	mCallBack = oCallback
	mEventName = sEventName
	mItems.Initialize
	mValues.Initialize
	mDefaults.Initialize
	mValidationErrors.Initialize
	mControls.Initialize
	mRowHeights.Initialize
	mAuxControls.Initialize
	mMediaResults.Initialize
	mUploadStates.Initialize
	mToolbarActions.Initialize
	mToolbarButtons.Initialize
	mBottomButtons.Initialize
End Sub

'Creates the form view when loaded from an Abstract Designer layout.
'<code>
'' Called automatically by B4X LoadLayout
'</code>
Public Sub DesignerCreateView(oBase As Object, lblLbl As Label, mProps As Map)
	mBase = oBase
	If mTag = Null Then mTag = mBase.Tag
	mBase.Tag = Me
	mBase.Color = xui.Color_Transparent
	mTitle = B4XDaisyVariants.GetPropString(mProps, "Title", mTitle)
	mShowSearch = B4XDaisyVariants.GetPropBool(mProps, "ShowSearch", mShowSearch)
	mShowActions = B4XDaisyVariants.GetPropBool(mProps, "ShowActions", mShowActions)
	mRowGap = B4XDaisyVariants.GetPropInt(mProps, "RowGap", mRowGap)
	mEmphasizeGroupBorders = B4XDaisyVariants.GetPropBool(mProps, "EmphasizeGroupBorders", mEmphasizeGroupBorders)
	mInputGroupBorders = B4XDaisyVariants.GetPropBool(mProps, "InputGroupBorders", mInputGroupBorders)
	mFilterSingleSelect = B4XDaisyVariants.GetPropBool(mProps, "FilterSingleSelect", mFilterSingleSelect)
	mVisible = B4XDaisyVariants.GetPropBool(mProps, "Visible", mVisible)
	Dim iPropBg As Int = B4XDaisyVariants.GetPropColor(mProps, "BackgroundColor", 0)
	If iPropBg <> 0 Then
		mBackColor = iPropBg
		mbHasBackColor = True
	End If
	mVariant = B4XDaisyVariants.GetPropString(mProps, "Variant", mVariant)
	mActionsVisible = B4XDaisyVariants.GetPropBool(mProps, "ActionsVisible", mActionsVisible)
	mActionType = B4XDaisyVariants.GetPropString(mProps, "ActionType", mActionType).ToLowerCase.Trim
	mYesVisible = B4XDaisyVariants.GetPropBool(mProps, "YesVisible", mYesVisible)
	mYesCaption = B4XDaisyVariants.GetPropString(mProps, "YesCaption", mYesCaption)
	mYesColor = B4XDaisyVariants.GetPropString(mProps, "YesColor", mYesColor)
	mYesTextColor = B4XDaisyVariants.GetPropString(mProps, "YesTextColor", mYesTextColor)
	mYesLoading = B4XDaisyVariants.GetPropBool(mProps, "YesLoading", mYesLoading)
	mNoVisible = B4XDaisyVariants.GetPropBool(mProps, "NoVisible", mNoVisible)
	mNoCaption = B4XDaisyVariants.GetPropString(mProps, "NoCaption", mNoCaption)
	mNoColor = B4XDaisyVariants.GetPropString(mProps, "NoColor", mNoColor)
	mNoTextColor = B4XDaisyVariants.GetPropString(mProps, "NoTextColor", mNoTextColor)
	mNoLoading = B4XDaisyVariants.GetPropBool(mProps, "NoLoading", mNoLoading)
	mCancelVisible = B4XDaisyVariants.GetPropBool(mProps, "CancelVisible", mCancelVisible)
	mCancelCaption = B4XDaisyVariants.GetPropString(mProps, "CancelCaption", mCancelCaption)
	mCancelColor = B4XDaisyVariants.GetPropString(mProps, "CancelColor", mCancelColor)
	mCancelTextColor = B4XDaisyVariants.GetPropString(mProps, "CancelTextColor", mCancelTextColor)
	mCancelLoading = B4XDaisyVariants.GetPropBool(mProps, "CancelLoading", mCancelLoading)
	mButtonsShadow = B4XDaisyVariants.GetPropString(mProps, "ButtonsShadow", mButtonsShadow)
	mButtonsRounded = B4XDaisyVariants.GetPropString(mProps, "ButtonsRounded", mButtonsRounded)
	mButtonsSize = B4XDaisyVariants.GetPropString(mProps, "ButtonsSize", mButtonsSize)
	mBase.Visible = mVisible
	InitializeBase
	Refresh
	ApplyAutoFocus
End Sub

'Adds the form programmatically to a parent view at the specified bounds and returns its base view.
'<code>
'Form.AddToParent(Root, 0, 0, Root.Width, Root.Height)
'</code>
Public Sub AddToParent(vParent As B4XView, iLeft As Int, iTop As Int, iWidth As Int, iHeight As Int) As B4XView
	Dim empty As B4XView
	If vParent.IsInitialized = False Then Return empty
	If mBase.IsInitialized = False Then
		Dim p As Panel
		p.Initialize("")
		mBase = p
		mBase.Color = xui.Color_Transparent
		InitializeBase
	End If
	vParent.AddView(mBase, iLeft, iTop, Max(1dip, iWidth), Max(1dip, iHeight))
	Base_Resize(iWidth, iHeight)
	ApplyAutoFocus
	Return mBase
End Sub

Private Sub InitializeBase
	If mReady Then Return
	mUpdating = True
	If mTag = Null Then mTag = mBase.Tag
	mBase.Tag = Me
	mBase.RemoveAllViews
	mBase.Visible = mVisible
	Dim iTitleH As Int = GetHeaderTitleHeight
	mSearchHeight = CalcHeaderHeight
	mbHasActionsBar = False
	Dim sv As ScrollView
	sv.Initialize(Max(1dip, mBase.Height - mSearchHeight))
	mScroll = sv
	mRows = mScroll.Panel
	mBase.AddView(mScroll, 0, mSearchHeight, mBase.Width, Max(1dip, mBase.Height - mSearchHeight))
	Dim pnlHdr As Panel
	pnlHdr.Initialize("")
	mHeaderPanel = pnlHdr
	mHeaderPanel.Visible = (mSearchHeight > 0)
	mBase.AddView(mHeaderPanel, 0, 0, Max(1dip, mBase.Width), mSearchHeight)
	Dim header As Label
	header.Initialize("")
	If mTitle = Null Then mTitle = ""
	header.Text = mTitle
	header.TextSize = 20
	mHeader = header
	mHeader.Font = xui.CreateDefaultBoldFont(20)
	mHeader.Visible = (iTitleH > 0)
	mHeaderPanel.AddView(mHeader, 8dip, 2dip, Max(1dip, mBase.Width - 16dip), 28dip)
	ApplySurfaceBackground
	If mShowSearch Then
		mSearch.Initialize(Me, "FormSearch")
		mSearch.AddToParent(mHeaderPanel, 8dip, iTitleH, Max(1dip, mBase.Width - 16dip), 46dip)
		mSearch.InputType = "search"
		mSearch.Placeholder = "Search form"
	End If
	If mShowActions Then
		Dim asv As ScrollView
		asv.Initialize(Max(1dip, mBase.Width))
		mActionsScroll = asv
		mActionsPanel = mActionsScroll.Panel
		mActionsPanel.Height = 46dip
		mHeaderPanel.AddView(mActionsScroll, 0, mSearchHeight - 46dip, Max(1dip, mBase.Width), 46dip)
		mbHasActionsBar = True
	End If
	mReady = True
	mUpdating = False
	If mbHasActionsBar Then RebuildToolbarActions
End Sub
#End Region

#Region Form API
'Adds a section heading row to group following form fields.
'<code>
'Form.AddSection("Account Details")
'</code>
Public Sub AddSection(sTitle As String)
	Dim item As Map = CreateMap("Kind": "section", "Title": sTitle, "Properties": CreateMap())
	mItems.Add(item)
	RefreshIfReady
End Sub

'Adds a horizontal divider row with optional centered text.
'<code>
'Form.AddDivider("Optional")
'</code>
Public Sub AddDivider(sText As String)
	Dim item As Map = CreateMap("Kind": "divider", "Title": sText, "Properties": CreateMap())
	mItems.Add(item)
	RefreshIfReady
End Sub

'Adds a generic text-based input field with hint text and explicit input type.
'<code>
'Form.AddText("email", "Email", "", "Enter your email", "email")
'</code>
Public Sub AddText(sKey As String, sTitle As String, sValue As String, sHint As String, sInputType As String)
	AddFormField(sKey, sTitle, sValue, sHint, sInputType, Null, 0, 0, 1)
End Sub

'Adds a boolean toggle switch field with hint text.
'<code>
'Form.AddToggle("alerts", "Enable Alerts", True, "Receive push notifications")
'</code>
Public Sub AddToggle(sKey As String, sTitle As String, bValue As Boolean, sHint As String)
	AddFormField(sKey, sTitle, bValue, sHint, "toggle", Null, 0, 0, 1)
End Sub

'Adds a dropdown select field backed by a key-to-label Map with hint text.
'<code>
'Form.AddSelect("role", "Role", "user", CreateMap("user": "User", "admin": "Admin"), "Select role")
'</code>
Public Sub AddSelect(sKey As String, sTitle As String, sValue As String, mOptions As Map, sHint As String)
	If mOptions.IsInitialized = False Then mOptions.Initialize
	AddFormField(sKey, sTitle, sValue, sHint, "select", mOptions, 0, 0, 1)
End Sub

'Adds a numeric range slider field with min, max, step, and hint text.
'<code>
'Form.AddRange("volume", "Volume", 50, 0, 100, 5, "Adjust output level")
'</code>
Public Sub AddRange(sKey As String, sTitle As String, iValue As Int, iMin As Int, iMax As Int, iStep As Int, sHint As String)
	AddFormField(sKey, sTitle, iValue, sHint, "range", Null, iMin, iMax, iStep)
End Sub

Private Sub AddFormField(sKey As String, sTitle As String, oValue As Object, sHint As String, sKind As String, mOptions As Map, iMin As Int, iMax As Int, iStep As Int)
	If sKey.Trim.Length = 0 Then Return
	Dim item As Map = CreateMap("Kind": sKind.ToLowerCase, "Key": sKey, "Title": sTitle, "Hint": sHint, "Default": oValue, "Options": mOptions, "Min": iMin, "Max": iMax, "Step": iStep, "Properties": CreateMap())	
	AddDefinition(item)
End Sub

Private Sub AddProperty(mProperty As Map)
	Dim sKey As String = ValueAsString(mProperty.GetDefault("Key", mProperty.GetDefault("propname", "")))
	Dim sKind As String = ValueAsString(mProperty.GetDefault("Type", mProperty.GetDefault("proptype", "TextBox")))
	Dim sTitle As String = ValueAsString(mProperty.GetDefault("Title", mProperty.GetDefault("proptitle", sKey)))
	Dim oValue As Object = mProperty.GetDefault("Value", mProperty.GetDefault("propvalue", ""))
	Dim sHint As String = ValueAsString(mProperty.GetDefault("Hint", mProperty.GetDefault("prophinttext", "")))
	Dim oOptions As Object = mProperty.GetDefault("Options", mProperty.GetDefault("propoptions", CreateMap()))
	Dim mOptions As Map = NormalizeOptions(oOptions)
	Dim iMaxDefault As Int = 100
	If sKind.ToLowerCase = "rating" Then iMaxDefault = 5
	Dim iMin As Int = ValueAsInt(mProperty.GetDefault("Min", mProperty.GetDefault("propstart", 0)))
	Dim iMax As Int = ValueAsInt(mProperty.GetDefault("Max", mProperty.GetDefault("propmax", iMaxDefault)))
	Dim iStep As Int = ValueAsInt(mProperty.GetDefault("Step", mProperty.GetDefault("propstep", 1)))
	Dim props As Map = CopyMap(mProperty)
	If props.ContainsKey("proprequired") = False Then props.Put("proprequired", False)
	If props.ContainsKey("propenabled") = False Then props.Put("propenabled", True)
	If props.ContainsKey("propvisible") = False Then props.Put("propvisible", True)
	If props.ContainsKey("propreadonly") = False Then
		If props.ContainsKey("ReadOnly") Then
			props.Put("propreadonly", props.Get("ReadOnly"))
		Else If sKind.ToLowerCase = "dialer" Then
			props.Put("propreadonly", True)
		Else
			props.Put("propreadonly", False)
		End If
	End If
	If props.ContainsKey("propaccept") = False And mProperty.ContainsKey("Accept") Then props.Put("propaccept", mProperty.Get("Accept"))
	If props.ContainsKey("propmaxsize") = False And mProperty.ContainsKey("MaxSize") Then props.Put("propmaxsize", mProperty.Get("MaxSize"))
	Dim item As Map = CreateMap("Kind": sKind.ToLowerCase, "Key": sKey, "Title": sTitle, "Hint": sHint, "Default": oValue, "Options": mOptions, "Min": iMin, "Max": iMax, "Step": Max(1, iStep), "Properties": props)
	Dim sLowerKind As String = ValueAsString(item.Get("Kind"))
	If sLowerKind = "divider" Or sLowerKind = "section" Then
		If sKey.Trim.Length > 0 Then
			Dim iExisting As Int = FindItemIndex(sKey)
			If iExisting >= 0 Then
				mItems.Set(iExisting, item)
			Else
				mItems.Add(item)
			End If
		Else
			mItems.Add(item)
		End If
		RefreshIfReady
		Return
	End If
	AddDefinition(item)
End Sub

'Internal/legacy helper to add a field definition Map using an explicit type string.
'<code>
'Form.AddTypedProperty("TextBox", CreateMap("propname": "city", "proptitle": "City", "propvalue": ""))
'</code>
Public Sub AddTypedProperty(sType As String, mProperty As Map)
	Dim definition As Map = CopyMap(mProperty)
	definition.Put("Type", sType)
	AddProperty(definition)
End Sub

'Adds multiple field definition Maps from a List.
'<code>
'Form.AddProperties(lstDefs)
'</code>
Public Sub AddProperties(lstProperties As List)
	For Each item As Map In lstProperties
		AddProperty(item)
	Next
End Sub

'Adds a numeric stepper/dialer field with min, step, and max bounds.
'<code>
'Form.AddPropertyDialer("qty", "Quantity", 1, True, 0, 1, 100)
'</code>
Public Sub AddPropertyDialer(sKey As String, sTitle As String, oDefaultValue As Object, bRequired As Boolean, iMinValue As Int, iStepValue As Int, iMaxValue As Int)
	AddProperty(CreateMap("propname": sKey, "proptype": "Dialer", "proptitle": sTitle, "propvalue": oDefaultValue, "proprequired": bRequired, "propstart": iMinValue, "propstep": iStepValue, "propmax": iMaxValue))
End Sub

'Adds a single-line text box field.
'<code>
'Form.AddPropertyTextBox("full_name", "Full Name", "", True)
'</code>
Public Sub AddPropertyTextBox(sKey As String, sTitle As String, sDefaultValue As String, bRequired As Boolean)
	AddProperty(CreateMap("propname": sKey, "proptype": "TextBox", "proptitle": sTitle, "propvalue": sDefaultValue, "proprequired": bRequired))
End Sub

'Adds a dropdown select field populated from a key-to-label Map.
'<code>
'Form.AddPropertySelect("lang", "Language", "b4a", True, CreateMap("b4a": "B4A", "b4j": "B4J"))
'</code>
Public Sub AddPropertySelect(sKey As String, sTitle As String, sDefaultValue As String, bRequired As Boolean, mOptions As Map)
	AddProperty(CreateMap("propname": sKey, "proptype": "Select", "proptitle": sTitle, "propvalue": sDefaultValue, "proprequired": bRequired, "propoptions": mOptions))
End Sub

'Adds a masked password input field with visibility toggle.
'<code>
'Form.AddPropertyPassword("password", "Password", "", True)
'</code>
Public Sub AddPropertyPassword(sKey As String, sTitle As String, sDefaultValue As String, bRequired As Boolean)
	AddProperty(CreateMap("propname": sKey, "proptype": "Password", "proptitle": sTitle, "propvalue": sDefaultValue, "proprequired": bRequired))
End Sub

'Adds a date picker input field with value format, display format, and locale.
'<code>
'Form.AddPropertyDatePicker("dob", "Date of Birth", "", True, "yyyy-MM-dd", "d MMM yyyy", "en")
'</code>
Public Sub AddPropertyDatePicker(sKey As String, sTitle As String, sDefaultValue As String, bRequired As Boolean, sDateFormat As String, sDisplayDateFormat As String, sLocale As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "DatePicker", "proptitle": sTitle, "propvalue": sDefaultValue, "proprequired": bRequired, "propdateformat": sDateFormat, "propdisplayformat": sDisplayDateFormat, "proplocale": sLocale))
End Sub

'Adds a date and time picker input field.
'<code>
'Form.AddPropertyDateTimePicker("appt", "Appointment", "", True, "yyyy-MM-dd", "HH:mm", True, "en")
'</code>
Public Sub AddPropertyDateTimePicker(sKey As String, sTitle As String, sDefaultValue As String, bRequired As Boolean, sDateFormat As String, sDisplayDateFormat As String, bTime24Hours As Boolean, sLocale As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "DateTimePicker", "proptitle": sTitle, "propvalue": sDefaultValue, "proprequired": bRequired, "propdateformat": sDateFormat, "propdisplayformat": sDisplayDateFormat, "proptime24": bTime24Hours, "proplocale": sLocale))
End Sub

'Adds a time picker input field.
'<code>
'Form.AddPropertyTimePicker("alarm", "Alarm Time", "08:00", True, "HH:mm", "HH:mm", True, "en")
'</code>
Public Sub AddPropertyTimePicker(sKey As String, sTitle As String, sDefaultValue As String, bRequired As Boolean, sTimeFormat As String, sDisplayFormat As String, bTime24Hours As Boolean, sLocale As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "TimePicker", "proptitle": sTitle, "propvalue": sDefaultValue, "proprequired": bRequired, "propdateformat": sTimeFormat, "propdisplayformat": sDisplayFormat, "proptime24": bTime24Hours, "proplocale": sLocale))
End Sub

'Adds a color wheel picker input field storing a hex color string.
'<code>
'Form.AddPropertyColorPicker("brand_color", "Brand Color", "#3b82f6", False)
'</code>
Public Sub AddPropertyColorPicker(sKey As String, sTitle As String, sDefaultValue As String, bRequired As Boolean)
	If sDefaultValue = Null Or sDefaultValue.Trim.Length = 0 Then sDefaultValue = "#000000"
	AddProperty(CreateMap("propname": sKey, "proptype": "ColorPicker", "proptitle": sTitle, "propvalue": sDefaultValue, "proprequired": bRequired))
End Sub

'Adds an inline calendar date selector row.
'<code>
'Form.AddPropertyCalendar("event_date", "Event Date", "2026-12-28", False)
'</code>
Public Sub AddPropertyCalendar(sKey As String, sTitle As String, sDefaultValue As String, bRequired As Boolean)
	AddProperty(CreateMap("propname": sKey, "proptype": "Calendar", "proptitle": sTitle, "propvalue": sDefaultValue, "proprequired": bRequired, "propdateformat": "yyyy-MM-dd"))
End Sub

'Adds a numeric input field with min, max, and step settings.
'<code>
'Form.AddPropertyNumber("age", "Age", 25, True, 0, 120, 1)
'</code>
Public Sub AddPropertyNumber(sKey As String, sTitle As String, oDefaultValue As Object, bRequired As Boolean, iMinValue As Int, iMaxValue As Int, iStepValue As Int)
	If iStepValue <= 0 Then iStepValue = 1
	AddProperty(CreateMap("propname": sKey, "proptype": "Number", "proptitle": sTitle, "propvalue": oDefaultValue, "proprequired": bRequired, "propstart": iMinValue, "propmax": iMaxValue, "propstep": iStepValue))
End Sub

'Adds a telephone number input field.
'<code>
'Form.AddPropertyTelephone("phone", "Phone", "", False)
'</code>
Public Sub AddPropertyTelephone(sKey As String, sTitle As String, sDefaultValue As String, bRequired As Boolean)
	AddProperty(CreateMap("propname": sKey, "proptype": "Telephone", "proptitle": sTitle, "propvalue": sDefaultValue, "proprequired": bRequired))
End Sub

'Adds a multi-line text area field with the requested row count.
'<code>
'Form.AddPropertyTextArea("notes", "Notes", "", False, "4")
'</code>
Public Sub AddPropertyTextArea(sKey As String, sTitle As String, sDefaultValue As String, bRequired As Boolean, sRows As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "TextArea", "proptitle": sTitle, "propvalue": sDefaultValue, "proprequired": bRequired, "proprows": sRows))
End Sub

'Adds a file chooser input field with MIME accept filter and multi-select option.
'<code>
'Form.AddPropertyFileInput("avatar_file", "Upload Image", False, "image/*", False)
'</code>
Public Sub AddPropertyFileInput(sKey As String, sTitle As String, bRequired As Boolean, sAccept As String, bMultiple As Boolean)
	AddProperty(CreateMap("propname": sKey, "proptype": "FileInput", "proptitle": sTitle, "propvalue": "", "proprequired": bRequired, "propaccept": sAccept, "propmultiple": bMultiple))
End Sub

'Adds a circular file upload trigger button with progress indicator.
'<code>
'Form.AddPropertyFileInputProgress("doc", "Upload File", "56px", "upload", "26dp", "primary", "#ffffff", "application/pdf")
'</code>
Public Sub AddPropertyFileInputProgress(sKey As String, sTitle As String, sSize As String, sIcon As String, sIconSize As String, sColor As String, sTextColor As String, sAccept As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "FileInputProgress", "proptitle": sTitle, "propvalue": "", "propsize": sSize, "propicon": sIcon, "propiconsize": sIconSize, "propcolor": sColor, "proptextcolor": sTextColor, "propaccept": sAccept))
	SetPropertyAlignment(sKey, "center")
End Sub

'Adds a video capture button row that raises CaptureRequested with type 'camcorder'.
'<code>
'Form.AddPropertyCamCorder("video", "Record Video", "56px", "26dp", "primary", "#ffffff")
'</code>
Public Sub AddPropertyCamCorder(sKey As String, sTitle As String, sSize As String, sIconSize As String, sColor As String, sTextColor As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "CamCorder", "proptitle": sTitle, "propvalue": "", "propsize": sSize, "propiconsize": sIconSize, "propcolor": sColor, "proptextcolor": sTextColor))
	SetPropertyAlignment(sKey, "center")
End Sub

'Adds a photo capture button row that raises CaptureRequested with type 'camera'.
'<code>
'Form.AddPropertyCamera("photo", "Take Photo", "56px", "26dp", "primary", "#ffffff")
'</code>
Public Sub AddPropertyCamera(sKey As String, sTitle As String, sSize As String, sIconSize As String, sColor As String, sTextColor As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Camera", "proptitle": sTitle, "propvalue": "", "propsize": sSize, "propiconsize": sIconSize, "propcolor": sColor, "proptextcolor": sTextColor))
	SetPropertyAlignment(sKey, "center")
End Sub

'Adds an audio recording button row that raises CaptureRequested with type 'microphone'.
'<code>
'Form.AddPropertyMicrophone("voice", "Record Audio", "56px", "26dp", "primary", "#ffffff")
'</code>
Public Sub AddPropertyMicrophone(sKey As String, sTitle As String, sSize As String, sIconSize As String, sColor As String, sTextColor As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Microphone", "proptitle": sTitle, "propvalue": "", "propsize": sSize, "propiconsize": sIconSize, "propcolor": sColor, "proptextcolor": sTextColor))
	SetPropertyAlignment(sKey, "center")
End Sub

'Adds a single-thumb slider field.
'<code>
'Form.AddPropertyRange("level", "Level", 30, "primary", 0, 1, 100)
'</code>
Public Sub AddPropertyRange(sKey As String, sTitle As String, oDefaultValue As Object, sColor As String, oStartValue As Object, oStepValue As Object, oMaxValue As Object)
	AddProperty(CreateMap("propname": sKey, "proptype": "Range", "proptitle": sTitle, "propvalue": oDefaultValue, "propcolor": sColor, "propstart": oStartValue, "propstep": oStepValue, "propmax": oMaxValue))
End Sub

'Adds a dual-thumb range slider storing values as 'low;high'.
'<code>
'Form.AddPropertyMultiRange("price", "Price Range", "20;80", "primary", 0, 5, 100)
'</code>
Public Sub AddPropertyMultiRange(sKey As String, sTitle As String, sDefaultValue As String, sColor As String, iMinValue As Int, iStepValue As Int, iMaxValue As Int)
	AddProperty(CreateMap("propname": sKey, "proptype": "MultiRange", "proptitle": sTitle, "propvalue": sDefaultValue, "propcolor": sColor, "propstart": iMinValue, "propstep": iStepValue, "propmax": iMaxValue))
End Sub

'Adds a single boolean checkbox row.
'<code>
'Form.AddPropertyCheckBox("remember", "Remember me", True, "primary")
'</code>
Public Sub AddPropertyCheckBox(sKey As String, sTitle As String, bDefaultValue As Boolean, sColor As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "CheckBox", "proptitle": sTitle, "propvalue": bDefaultValue, "propcolor": sColor))
End Sub

'Adds a single boolean toggle switch row.
'<code>
'Form.AddPropertyToggle("dark_mode", "Dark Mode", False, "primary")
'</code>
Public Sub AddPropertyToggle(sKey As String, sTitle As String, bDefaultValue As Boolean, sColor As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Toggle", "proptitle": sTitle, "propvalue": bDefaultValue, "propcolor": sColor))
End Sub

'Adds a 5-step rating input row (e.g. star, heart).
'<code>
'Form.AddPropertyRating("score", "Rating", 3, "warning", "star")
'</code>
Public Sub AddPropertyRating(sKey As String, sTitle As String, oDefaultValue As Object, sColor As String, sMask As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Rating", "proptitle": sTitle, "propvalue": oDefaultValue, "propcolor": sColor, "propshape": sMask, "propmax": 5))
End Sub

'Adds a single-select radio button group.
'<code>
'Form.AddPropertyRadioGroup("plan", "Plan", "pro", "primary", "primary", CreateMap("free": "Free", "pro": "Pro"))
'</code>
Public Sub AddPropertyRadioGroup(sKey As String, sTitle As String, sDefaultValue As String, sColor As String, sActiveColor As String, mOptions As Map)
	AddProperty(CreateMap("propname": sKey, "proptype": "RadioGroup", "proptitle": sTitle, "propvalue": sDefaultValue, "propcolor": sColor, "propactivecolor": sActiveColor, "propoptions": mOptions))
End Sub

'Adds a multi-select checkbox group storing selected keys separated by ';'.
'<code>
'Form.AddPropertyCheckBoxGroup("tags", "Tags", "a;b", "primary", "primary", CreateMap("a": "Alpha", "b": "Beta"))
'</code>
Public Sub AddPropertyCheckBoxGroup(sKey As String, sTitle As String, sDefaultValue As String, sColor As String, sActiveColor As String, mOptions As Map)
	AddProperty(CreateMap("propname": sKey, "proptype": "CheckBoxGroup", "proptitle": sTitle, "propvalue": sDefaultValue, "propcolor": sColor, "propactivecolor": sActiveColor, "propoptions": mOptions))
End Sub

'Adds a multi-select toggle group storing selected keys separated by ';'.
'<code>
'Form.AddPropertyToggleGroup("channels", "Channels", "email", "primary", "primary", CreateMap("email": "Email", "sms": "SMS"))
'</code>
Public Sub AddPropertyToggleGroup(sKey As String, sTitle As String, sDefaultValue As String, sColor As String, sActiveColor As String, mOptions As Map)
	AddProperty(CreateMap("propname": sKey, "proptype": "ToggleGroup", "proptitle": sTitle, "propvalue": sDefaultValue, "propcolor": sColor, "propactivecolor": sActiveColor, "propoptions": mOptions))
End Sub

'Adds a badge group selector supporting single- or multi-select mode.
'<code>
'Form.AddPropertyGroupSelect("size", "Size", "md", "primary", True, "primary", CreateMap("sm": "Small", "md": "Medium"))
'</code>
Public Sub AddPropertyGroupSelect(sKey As String, sTitle As String, sDefaultValue As String, sColor As String, bSingleSelect As Boolean, sActiveColor As String, mOptions As Map)
	AddProperty(CreateMap("propname": sKey, "proptype": "GroupSelect", "proptitle": sTitle, "propvalue": sDefaultValue, "propcolor": sColor, "propsingleselect": bSingleSelect, "propactivecolor": sActiveColor, "propoptions": mOptions))
End Sub

'Adds a filter chip bar row.
'<code>
'Form.AddPropertyFilter("filter", "Category", "all", "primary", "primary", CreateMap("all": "All", "new": "New"), "circle")
'</code>
Public Sub AddPropertyFilter(sKey As String, sTitle As String, sDefaultValue As String, sColor As String, sActiveColor As String, mOptions As Map, sShape As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Filter", "proptitle": sTitle, "propvalue": sDefaultValue, "propcolor": sColor, "propactivecolor": sActiveColor, "propoptions": mOptions, "propshape": sShape))
End Sub

'Adds an image avatar display row.
'<code>
'Form.AddPropertyAvatar("avatar", "Profile", "12", "squircle", "6.jpg")
'</code>
Public Sub AddPropertyAvatar(sKey As String, sTitle As String, sSize As String, sShape As String, sUrl As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Avatar", "proptitle": sTitle, "propvalue": sUrl, "propsize": sSize, "propshape": sShape, "propurl": sUrl))
End Sub

'Adds a text-initials avatar placeholder row.
'<code>
'Form.AddPropertyAvatarPlaceholder("logo", "", "LMA", "64dip", "squircle", "neutral", "neutral-content", "text-xl")
'</code>
Public Sub AddPropertyAvatarPlaceholder(sKey As String, sTitle As String, sDefaultValue As String, sSize As String, sShape As String, sColor As String, sTextColor As String, sTextSize As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "AvatarPlaceholder", "proptitle": sTitle, "propvalue": sDefaultValue, "propsize": sSize, "propshape": sShape, "propcolor": sColor, "proptextcolor": sTextColor, "proptextsize": sTextSize))
End Sub

'Adds a stacked avatar group row from a list of asset image names.
'<code>
'Form.AddPropertyAvatarGroup("team", "Team", "12", "rounded", Array("1.jpg", "2.jpg"))
'</code>
Public Sub AddPropertyAvatarGroup(sKey As String, sTitle As String, sSize As String, sShape As String, lstImages As List)
	AddProperty(CreateMap("propname": sKey, "proptype": "AvatarGroup", "proptitle": sTitle, "propvalue": "", "propsize": sSize, "propshape": sShape, "propoptions": lstImages))
End Sub

'Adds an image display row with explicit width, height, mask shape, and asset/URL.
'<code>
'Form.AddPropertyImage("thumb", "Preview", "64dip", "64dip", "rounded", "7.jpg")
'</code>
Public Sub AddPropertyImage(sKey As String, sTitle As String, sWidth As String, sHeight As String, sShape As String, sUrl As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Image", "proptitle": sTitle, "propvalue": sUrl, "propwidth": sWidth, "propheight": sHeight, "propshape": sShape, "propurl": sUrl))
End Sub

'Adds a linear progress bar display row.
'<code>
'Form.AddPropertyProgress("upload_prog", "Progress", 40, "primary", 0, 1, 100)
'</code>
Public Sub AddPropertyProgress(sKey As String, sTitle As String, oDefaultValue As Object, sColor As String, oStartValue As Object, oStepValue As Object, oMaxValue As Object)
	AddProperty(CreateMap("propname": sKey, "proptype": "Progress", "proptitle": sTitle, "propvalue": oDefaultValue, "propcolor": sColor, "propstart": oStartValue, "propstep": oStepValue, "propmax": oMaxValue))
End Sub

'Adds a clickable mailto email display link row (not a text input; use AddPropertyTextBox + SetPropertyInputType for editable email input).
'<code>
'Form.AddPropertyEmail("contact", "Email", "user@example.com", "primary")
'</code>
Public Sub AddPropertyEmail(sKey As String, sTitle As String, sDefaultValue As String, sColor As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Email", "proptitle": sTitle, "propvalue": sDefaultValue, "propcolor": sColor))
End Sub

'Adds a static text label row with optional variant color, text size token/sp, and explicit text color.
'<code>
'Form.AddPropertyLabel("title", "", "Welcome", "", "text-xl", "#000000")
'</code>
Public Sub AddPropertyLabel(sKey As String, sTitle As String, sDefaultValue As String, sColor As String, sTextSize As String, sTextColor As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Label", "proptitle": sTitle, "propvalue": sDefaultValue, "propcolor": sColor, "proptextsize": sTextSize, "proptextcolor": sTextColor))
End Sub

'Adds a clickable hyperlink display row.
'<code>
'Form.AddPropertyLink("website", "Website", "https://www.b4x.com", "primary")
'</code>
Public Sub AddPropertyLink(sKey As String, sTitle As String, sDefaultValue As String, sColor As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Link", "proptitle": sTitle, "propvalue": sDefaultValue, "propcolor": sColor))
End Sub

'Adds a circular radial progress indicator row.
'<code>
'Form.AddPropertyRadialProgress("done", "Completion", 80, "primary", "64dip", "8dip")
'</code>
Public Sub AddPropertyRadialProgress(sKey As String, sTitle As String, oDefaultValue As Object, sColor As String, sSize As String, sThickness As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "RadialProgress", "proptitle": sTitle, "propvalue": oDefaultValue, "propcolor": sColor, "propsize": sSize, "propthickness": sThickness))
End Sub

'Adds a reserved static text placeholder row.
'<code>
'Form.AddPropertyPlaceHolder("slot", "Notice", "Reserved content area")
'</code>
Public Sub AddPropertyPlaceHolder(sKey As String, sTitle As String, sDefaultValue As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "PlaceHolder", "proptitle": sTitle, "propvalue": sDefaultValue))
End Sub

'Adds a touch signature pad row storing output as a data URL.
'<code>
'Form.AddPropertySignature("sig", "Signature", "", True, "")
'</code>
Public Sub AddPropertySignature(sKey As String, sTitle As String, sDefaultDataURL As String, bRequired As Boolean, sColor As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Signature", "proptitle": sTitle, "propvalue": sDefaultDataURL, "proprequired": bRequired, "propcolor": sColor))
End Sub

'Adds a keyed divider row with color variant and text placement.
'<code>
'Form.AddPropertyDivider("div1", "Section", "primary", "center")
'</code>
Public Sub AddPropertyDivider(sKey As String, sTitle As String, sColor As String, sPlacement As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Divider", "proptitle": sTitle, "propvalue": "", "propcolor": sColor, "propplacement": sPlacement))
End Sub

'Adds a one-time passcode (OTP) multi-box input row.
'<code>
'Form.AddPropertyOTP("otp", "Verification Code", "", True, 4, "number", "primary")
'</code>
Public Sub AddPropertyOTP(sKey As String, sTitle As String, sDefaultValue As String, bRequired As Boolean, iLength As Int, sInputType As String, sColor As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "OTP", "proptitle": sTitle, "propvalue": sDefaultValue, "proprequired": bRequired, "proplength": Max(2, Min(10, iLength)), "propinputtype": sInputType, "propcolor": sColor))
End Sub

'Sets the digit/character count (2-10) for an OTP field.
'<code>
'Form.SetPropertyOTPLength("otp", 6)
'</code>
Public Sub SetPropertyOTPLength(sKey As String, iLength As Int)
	SetDefinitionPropertyAndRefresh(sKey, "proplength", Max(2, Min(10, iLength)))
End Sub

'Sets the keyboard input type for an OTP field.
'<code>
'Form.SetPropertyOTPInputType("otp", "number")
'</code>
Public Sub SetPropertyOTPInputType(sKey As String, sInputType As String)
	SetDefinitionPropertyAndRefresh(sKey, "propinputtype", sInputType)
End Sub

'Sets separator characters/positions for an OTP field.
'<code>
'Form.SetPropertyOTPSeparators("otp", "-")
'</code>
Public Sub SetPropertyOTPSeparators(sKey As String, sSeparators As String)
	SetDefinitionPropertyAndRefresh(sKey, "propseparators", sSeparators)
End Sub

'Sets the allowed character regex pattern for an OTP field.
'<code>
'Form.SetPropertyOTPPattern("otp", "^[0-9]+$")
'</code>
Public Sub SetPropertyOTPPattern(sKey As String, sPattern As String)
	SetDefinitionPropertyAndRefresh(sKey, "proppattern", sPattern)
End Sub

'Sets the visual fill style for an OTP field.
'<code>
'Form.SetPropertyOTPFill("otp", "outline")
'</code>
Public Sub SetPropertyOTPFill(sKey As String, sFill As String)
	SetDefinitionPropertyAndRefresh(sKey, "propfill", sFill)
End Sub

'Sets the focus highlight variant for an OTP field.
'<code>
'Form.SetPropertyOTPFocusVariant("otp", "primary")
'</code>
Public Sub SetPropertyOTPFocusVariant(sKey As String, sFocusVariant As String)
	SetDefinitionPropertyAndRefresh(sKey, "propfocusvariant", sFocusVariant)
End Sub

'Sets spacing in dip between OTP input boxes.
'<code>
'Form.SetPropertyOTPGap("otp", 8)
'</code>
Public Sub SetPropertyOTPGap(sKey As String, iGap As Int)
	SetDefinitionPropertyAndRefresh(sKey, "propgap", iGap)
End Sub

'Sets helper description text under an OTP field.
'<code>
'Form.SetPropertyOTPDescription("otp", "Enter the code sent via SMS")
'</code>
Public Sub SetPropertyOTPDescription(sKey As String, sDescription As String)
	SetDefinitionPropertyAndRefresh(sKey, "propdescription", sDescription)
End Sub

'Adds a segmented control selector row.
'<code>
'Form.AddPropertySegment("tier", "Tier", "pro", "primary", CreateMap("free": "Free", "pro": "Pro"))
'</code>
Public Sub AddPropertySegment(sKey As String, sTitle As String, sDefaultValue As String, sColor As String, mOptions As Map)
	AddProperty(CreateMap("propname": sKey, "proptype": "Segment", "proptitle": sTitle, "propvalue": sDefaultValue, "propactivecolor": sColor, "propoptions": mOptions))
End Sub

'Sets the active color variant and items Map for a Segment field.
'<code>
'Form.SetPropertySegmentItems("tier", "primary", CreateMap("a": "A", "b": "B"))
'</code>
Public Sub SetPropertySegmentItems(sKey As String, sColor As String, mapItems As Map)
	SetDefinitionProperty(sKey, "propactivecolor", sColor)
	SetPropertyOptions(sKey, mapItems)
End Sub

'Adds a horizontal breadcrumbs display/navigation row.
'<code>
'Form.AddPropertyBreadcrumbs("path", "Path", Array("Home", "Settings"), 1)
'</code>
Public Sub AddPropertyBreadcrumbs(sKey As String, sTitle As String, oItems As Object, iCurrentIndex As Int)
	AddProperty(CreateMap("propname": sKey, "proptype": "Breadcrumbs", "proptitle": sTitle, "propvalue": iCurrentIndex, "propoptions": oItems))
End Sub

'Adds an inline action button row.
'<code>
'Form.AddPropertyButton("signin", "", "Sign In", "primary", "solid")
'</code>
Public Sub AddPropertyButton(sKey As String, sTitle As String, sButtonText As String, sColor As String, sStyle As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Button", "proptitle": sTitle, "propvalue": sButtonText, "proptext": sButtonText, "propcolor": sColor, "propstyle": sStyle))
End Sub

'Adds a solid inline action button whose caption matches its title.
'<code>
'Form.AddPropertyActionButton("sync", "Sync Now", "primary")
'</code>
Public Sub AddPropertyActionButton(sKey As String, sTitle As String, sColor As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Button", "proptitle": sTitle, "propvalue": sTitle, "proptext": sTitle, "propcolor": sColor, "propstyle": "solid"))
End Sub

'Adds an embedded PDF viewer row.
'<code>
'Form.AddPropertyPDFViewer("pdf1", "Guide", "chapter_5.pdf", "", True, "520dip")
'</code>
Public Sub AddPropertyPDFViewer(sKey As String, sTitle As String, sSource As String, sDir As String, bShowToolbar As Boolean, sHeight As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "PDFViewer", "proptitle": sTitle, "propvalue": sSource, "propdir": sDir, "propshowtoolbar": bShowToolbar, "propheight": sHeight))
End Sub

'Adds an animated shine toggle button row (e.g. heart, star).
'<code>
'Form.AddPropertyShineButton("fav", "Favorite", True, "heart", "error")
'</code>
Public Sub AddPropertyShineButton(sKey As String, sTitle As String, bDefaultValue As Boolean, sShape As String, sColor As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "ShineButton", "proptitle": sTitle, "propvalue": bDefaultValue, "propshape": sShape, "propcolor": sColor))
End Sub

'Adds an SVG icon display/click row.
'<code>
'Form.AddPropertySvgIcon("icon1", "Status", "gear.svg", "primary", "36dip")
'</code>
Public Sub AddPropertySvgIcon(sKey As String, sTitle As String, sSvgAsset As String, sColor As String, sSize As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "SvgIcon", "proptitle": sTitle, "propvalue": sSvgAsset, "propicon": sSvgAsset, "propcolor": sColor, "propsize": sSize))
End Sub

'Adds a DaisyUI swap toggle row displaying alternate on/off text.
'<code>
'Form.AddPropertySwap("theme", "Theme", "on", "text", "DARK", "LIGHT")
'</code>
Public Sub AddPropertySwap(sKey As String, sTitle As String, oDefaultValue As Object, sSwapType As String, sOnText As String, sOffText As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Swap", "proptitle": sTitle, "propvalue": oDefaultValue, "propswaptype": sSwapType, "propontext": sOnText, "propofftext": sOffText))
End Sub

'Adds a DaisyUI alert banner row with variant and alert style (e.g. soft, outline).
'<code>
'Form.AddPropertyAlert("status", "", "Ready", "info", "soft")
'</code>
Public Sub AddPropertyAlert(sKey As String, sTitle As String, sText As String, sVariant As String, sAlertStyle As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Alert", "proptitle": sTitle, "propvalue": sText, "propcolor": sVariant, "propstyle": sAlertStyle))
End Sub

'Adds a highlighted aura banner row.
'<code>
'Form.AddPropertyAura("badge_aura", "Highlight", "Pro Active", "rainbow", "md", "")
'</code>
Public Sub AddPropertyAura(sKey As String, sTitle As String, sText As String, sStyle As String, sSize As String, sColor As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Aura", "proptitle": sTitle, "propvalue": sText, "propstyle": sStyle, "propsize": sSize, "propcolor": sColor))
End Sub

'Adds a badge display or toggleable badge row.
'<code>
'Form.AddPropertyBadge("optin", "Opt-In", True, "primary", "solid", True)
'</code>
Public Sub AddPropertyBadge(sKey As String, sTitle As String, oDefaultValue As Object, sColor As String, sStyle As String, bToggle As Boolean)
	AddProperty(CreateMap("propname": sKey, "proptype": "Badge", "proptitle": sTitle, "propvalue": oDefaultValue, "propcolor": sColor, "propstyle": sStyle, "proptoggle": bToggle))
End Sub

'Adds a syntax-highlighted code block viewer row with copy button.
'<code>
'Form.AddPropertyCodeView("cfg", "Config", "{""ok"": true}", "json", "monokai")
'</code>
Public Sub AddPropertyCodeView(sKey As String, sTitle As String, sCode As String, sLanguage As String, sTheme As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "CodeView", "proptitle": sTitle, "propvalue": sCode, "proplanguage": sLanguage, "proptheme": sTheme))
End Sub

'Adds a live countdown timer row.
'<code>
'Form.AddPropertyCountdown("timer", "Expires In", "2026-12-31 23:59:59", "days:hours:minutes:seconds", "days|hrs|min|sec", "primary")
'</code>
Public Sub AddPropertyCountdown(sKey As String, sTitle As String, sTargetDate As String, sFormat As String, sLabels As String, sColor As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "Countdown", "proptitle": sTitle, "propvalue": sTargetDate, "propformat": sFormat, "proplabels": sLabels, "propcolor": sColor))
	SetPropertyAlignment(sKey, "center")
End Sub

'Adds a KPI/stat info card row.
'<code>
'Form.AddPropertyInfoCard("users", "Active Users", "1240", "user-solid.svg", "1", "primary")
'</code>
Public Sub AddPropertyInfoCard(sKey As String, sTitle As String, oValue As Object, sIcon As String, sInforType As String, sVariant As String)
	AddProperty(CreateMap("propname": sKey, "proptype": "InfoCard", "proptitle": sTitle, "propvalue": oValue, "propicon": sIcon, "propinfortype": sInforType, "propcolor": sVariant))
End Sub

'Sets the layout style type for an InfoCard row.
'<code>
'Form.SetPropertyInfoCardType("users", "1")
'</code>
Public Sub SetPropertyInfoCardType(sKey As String, sInforType As String)
	SetDefinitionPropertyAndRefresh(sKey, "propinfortype", sInforType)
End Sub

'Sets the visual effect token for an InfoCard row.
'<code>
'Form.SetPropertyInfoCardEffect("users", "none")
'</code>
Public Sub SetPropertyInfoCardEffect(sKey As String, sEffect As String)
	SetDefinitionPropertyAndRefresh(sKey, "propeffect", sEffect)
End Sub

'Sets the SVG icon asset name for an InfoCard row.
'<code>
'Form.SetPropertyInfoCardIcon("users", "user-solid.svg")
'</code>
Public Sub SetPropertyInfoCardIcon(sKey As String, sIcon As String)
	SetDefinitionPropertyAndRefresh(sKey, "propicon", sIcon)
End Sub

'Sets the theme color variant for an InfoCard row.
'<code>
'Form.SetPropertyInfoCardVariant("users", "primary")
'</code>
Public Sub SetPropertyInfoCardVariant(sKey As String, sVariant As String)
	SetDefinitionPropertyAndRefresh(sKey, "propcolor", sVariant)
End Sub

'Sets the icon background color for an InfoCard row.
'<code>
'Form.SetPropertyInfoCardIconColor("users", "primary")
'</code>
Public Sub SetPropertyInfoCardIconColor(sKey As String, oColor As Object)
	SetDefinitionPropertyAndRefresh(sKey, "propiconcolor", oColor)
End Sub

'Sets the icon foreground color for an InfoCard row.
'<code>
'Form.SetPropertyInfoCardIconTextColor("users", "#ffffff")
'</code>
Public Sub SetPropertyInfoCardIconTextColor(sKey As String, oColor As Object)
	SetDefinitionPropertyAndRefresh(sKey, "propicontextcolor", oColor)
End Sub

'Sets the text color for an InfoCard row.
'<code>
'Form.SetPropertyInfoCardTextColor("users", "#1f2937")
'</code>
Public Sub SetPropertyInfoCardTextColor(sKey As String, oColor As Object)
	SetDefinitionPropertyAndRefresh(sKey, "proptextcolor", oColor)
End Sub

'Sets the shadow token for an InfoCard row.
'<code>
'Form.SetPropertyInfoCardShadow("users", "sm")
'</code>
Public Sub SetPropertyInfoCardShadow(sKey As String, sShadow As String)
	SetDefinitionPropertyAndRefresh(sKey, "propshadow", sShadow)
End Sub

'Sets the starting numeric value for an animated InfoCard counter.
'<code>
'Form.SetPropertyInfoCardStartFrom("users", 0)
'</code>
Public Sub SetPropertyInfoCardStartFrom(sKey As String, fStartFrom As Float)
	SetDefinitionPropertyAndRefresh(sKey, "propstart", fStartFrom)
End Sub

'Enables or disables number count-up animation on an InfoCard row.
'<code>
'Form.SetPropertyInfoCardAnimated("users", True)
'</code>
Public Sub SetPropertyInfoCardAnimated(sKey As String, bAnimated As Boolean)
	SetDefinitionPropertyAndRefresh(sKey, "propanimated", bAnimated)
End Sub

'Sets the count-up animation duration in milliseconds for an InfoCard row.
'<code>
'Form.SetPropertyInfoCardDuration("users", 800)
'</code>
Public Sub SetPropertyInfoCardDuration(sKey As String, iDuration As Int)
	SetDefinitionPropertyAndRefresh(sKey, "propduration", iDuration)
End Sub

'Sets the thousands separator string for an InfoCard row.
'<code>
'Form.SetPropertyInfoCardSeparator("users", ",")
'</code>
Public Sub SetPropertyInfoCardSeparator(sKey As String, sSeparator As String)
	SetDefinitionPropertyAndRefresh(sKey, "propseparator", sSeparator)
End Sub

'Sets the decimal separator string for an InfoCard row.
'<code>
'Form.SetPropertyInfoCardDecimal("users", ".")
'</code>
Public Sub SetPropertyInfoCardDecimal(sKey As String, sDecimal As String)
	SetDefinitionPropertyAndRefresh(sKey, "propdecimal", sDecimal)
End Sub

'Sets the decimal precision count for an InfoCard row.
'<code>
'Form.SetPropertyInfoCardDecimalPlaces("users", 2)
'</code>
Public Sub SetPropertyInfoCardDecimalPlaces(sKey As String, iDecimalPlaces As Int)
	SetDefinitionPropertyAndRefresh(sKey, "propdecimalplaces", iDecimalPlaces)
End Sub

'Enables or disables numeric grouping on an InfoCard row.
'<code>
'Form.SetPropertyInfoCardUseGrouping("users", True)
'</code>
Public Sub SetPropertyInfoCardUseGrouping(sKey As String, bUseGrouping As Boolean)
	SetDefinitionPropertyAndRefresh(sKey, "propusegrouping", bUseGrouping)
End Sub

'Configures whether a group/filter field allows only single selection.
'<code>
'Form.SetPropertySingleSelect("filter1", True)
'</code>
Public Sub SetPropertySingleSelect(sKey As String, bSingleSelect As Boolean)
	SetDefinitionPropertyAndRefresh(sKey, "propsingleselect", bSingleSelect)
End Sub

'Shows or hides the Clear button on a Signature pad row.
'<code>
'Form.SetPropertySignatureClearButtonVisible("sig", True)
'</code>
Public Sub SetPropertySignatureClearButtonVisible(sKey As String, bVisible As Boolean)
	SetDefinitionPropertyAndRefresh(sKey, "propclearvisible", bVisible)
End Sub

'Sets the Clear button caption on a Signature pad row.
'<code>
'Form.SetPropertySignatureClearButtonText("sig", "Clear")
'</code>
Public Sub SetPropertySignatureClearButtonText(sKey As String, sText As String)
	SetDefinitionPropertyAndRefresh(sKey, "propclearbuttontext", sText)
End Sub

'Sets the Clear button background color on a Signature pad row.
'<code>
'Form.SetPropertySignatureClearButtonColor("sig", "error")
'</code>
Public Sub SetPropertySignatureClearButtonColor(sKey As String, oColor As Object)
	SetDefinitionPropertyAndRefresh(sKey, "propclearbuttoncolor", oColor)
End Sub

'Sets the Clear button text color on a Signature pad row.
'<code>
'Form.SetPropertySignatureClearButtonTextColor("sig", "#ffffff")
'</code>
Public Sub SetPropertySignatureClearButtonTextColor(sKey As String, oColor As Object)
	SetDefinitionPropertyAndRefresh(sKey, "propclearbuttontextcolor", oColor)
End Sub

'Shows or hides the Save button on a Signature pad row.
'<code>
'Form.SetPropertySignatureSaveButtonVisible("sig", True)
'</code>
Public Sub SetPropertySignatureSaveButtonVisible(sKey As String, bVisible As Boolean)
	SetDefinitionPropertyAndRefresh(sKey, "propsavevisible", bVisible)
End Sub

'Sets the Save button caption on a Signature pad row.
'<code>
'Form.SetPropertySignatureSaveButtonText("sig", "Save")
'</code>
Public Sub SetPropertySignatureSaveButtonText(sKey As String, sText As String)
	SetDefinitionPropertyAndRefresh(sKey, "propsavebuttontext", sText)
End Sub

'Sets the Save button background color on a Signature pad row.
'<code>
'Form.SetPropertySignatureSaveButtonColor("sig", "primary")
'</code>
Public Sub SetPropertySignatureSaveButtonColor(sKey As String, oColor As Object)
	SetDefinitionPropertyAndRefresh(sKey, "propsavebuttoncolor", oColor)
End Sub

'Sets the Save button text color on a Signature pad row.
'<code>
'Form.SetPropertySignatureSaveButtonTextColor("sig", "#ffffff")
'</code>
Public Sub SetPropertySignatureSaveButtonTextColor(sKey As String, oColor As Object)
	SetDefinitionPropertyAndRefresh(sKey, "propsavebuttontextcolor", oColor)
End Sub

'Configures whether a group/filter field allows multiple selections.
'<code>
'Form.SetPropertyMultiSelect("filter1", True)
'</code>
Public Sub SetPropertyMultiSelect(sKey As String, bMultiSelect As Boolean)
	SetPropertySingleSelect(sKey, Not(bMultiSelect))
End Sub

'Reloads every embedded B4XDaisyPDFView inside the form (useful in B4XPage_Appear).
'<code>
'Form.ReloadPDFViews
'</code>
Public Sub ReloadPDFViews
	If mReady = False Or mControls.IsInitialized = False Then Return
	For Each oCtrl As Object In mControls.Values
		If oCtrl Is B4XDaisyPDFView Then
			Dim pdfCtrl As B4XDaisyPDFView = oCtrl
			pdfCtrl.Reload
		End If
	Next
End Sub

'Defers form refreshes until matching EndUpdate is called, preserving current control values.
'<code>
'Form.BeginUpdate
'Form.SetPropertyVisible("field1", False)
'Form.EndUpdate
'</code>
Public Sub BeginUpdate
	If mUpdateDepth = 0 And mReady Then ReadValuesFromControls
	mUpdateDepth = mUpdateDepth + 1
End Sub

'Ends a BeginUpdate batch and triggers a single refresh if changes were queued.
'<code>
'Form.EndUpdate
'</code>
Public Sub EndUpdate
	If mUpdateDepth > 0 Then mUpdateDepth = mUpdateDepth - 1
	If mUpdateDepth = 0 And mPendingRefresh Then
		mPendingRefresh = False
		If mReady Then Refresh
	End If
End Sub

'Reads and returns the current value for the given field key.
'<code>
'Dim sEmail As String = Form.GetPropertyValue("email")
'</code>
Public Sub GetPropertyValue(sKey As String) As Object
	If mDefaults.ContainsKey(sKey) = False Then Return ""
	If mReady And mControls.ContainsKey(sKey) Then
		mValues.Put(sKey, ReadControlValue(sKey))
	End If
	Return mValues.GetDefault(sKey, "")
End Sub

'Returns a deep-copied List of all field definition Maps in the form.
'<code>
'Dim lstProps As List = Form.GetProperties
'</code>
Public Sub GetProperties As List
	Dim lstResult As List
	lstResult.Initialize
	For Each mItem As Map In mItems
		Dim mDef As Map = CopyMap(mItem)
		If mItem.ContainsKey("Properties") And (mItem.Get("Properties") Is Map) Then
			mDef.Put("Properties", CopyMap(mItem.Get("Properties")))
		End If
		If mItem.ContainsKey("Options") And (mItem.Get("Options") Is Map) Then
			mDef.Put("Options", CopyMap(mItem.Get("Options")))
		End If
		lstResult.Add(mDef)
	Next
	Return lstResult
End Sub

'Replaces the form fields from a List of property definition Maps.
'<code>
'Form.SetProperties(lstProps)
'</code>
Public Sub SetProperties(lstProperties As List)
	SetPropertiesFromList(lstProperties)
End Sub

'Updates a field's value, clears its validation error, and updates the live control without a full rebuild when supported.
'<code>
'Form.SetPropertyValue("email", "user@example.com")
'</code>
Public Sub SetPropertyValue(sKey As String, oValue As Object)
	If mDefaults.ContainsKey(sKey) = False Then Return
	mValues.Put(sKey, oValue)
	Dim bHadError As Boolean = mValidationErrors.ContainsKey(sKey)
	mValidationErrors.Remove(sKey)
	If bHadError Then ClearPropertyError(sKey)
	If mReady And mControls.ContainsKey(sKey) Then
		If ApplyValueToControl(sKey, oValue) = False Then RefreshIfReady
	End If
End Sub

'Shows or hides a field. Hiding a field also clears its required flag.
'<code>
'Form.SetPropertyVisible("company", False)
'</code>
Public Sub SetPropertyVisible(sKey As String, bVisible As Boolean)
	SetDefinitionProperty(sKey, "propvisible", bVisible)
	If bVisible = False Then SetDefinitionProperty(sKey, "proprequired", False)
	RefreshIfReady
End Sub

'Shows or hides multiple fields listed in lstKeys.
'<code>
'Form.SetPropertyVisibleMultiple(False, Array("field1", "field2"))
'</code>
Public Sub SetPropertyVisibleMultiple(bVisible As Boolean, lstKeys As List)
	For Each sKey As String In lstKeys
		SetDefinitionProperty(sKey, "propvisible", bVisible)
		If bVisible = False Then SetDefinitionProperty(sKey, "proprequired", False)
	Next
	RefreshIfReady
End Sub

'Hides all fields listed in lstKeys.
'<code>
'Form.HideProperty(Array("field1", "field2"))
'</code>
Public Sub HideProperty(lstKeys As List)
	SetPropertyVisibleMultiple(False, lstKeys)
End Sub

'Shows all fields listed in lstKeys.
'<code>
'Form.ShowProperty(Array("field1", "field2"))
'</code>
Public Sub ShowProperty(lstKeys As List)
	SetPropertyVisibleMultiple(True, lstKeys)
End Sub

'Enables or disables a field control.
'<code>
'Form.SetPropertyEnabled("signin", False)
'</code>
Public Sub SetPropertyEnabled(sKey As String, bEnabled As Boolean)
	SetDefinitionProperty(sKey, "propenabled", bEnabled)
	If mReady And mControls.ContainsKey(sKey) Then
		Dim mItem As Map = GetItem(sKey)
		Dim sKind As String = ValueAsString(mItem.Get("Kind"))
		If ValueAsBoolean(GetItemProperties(mItem).GetDefault("propreadonly", False)) And sKind <> "rating" And IsInputFieldType(sKind) = False Then
			bEnabled = False
		End If
		ApplyEnabledToControl(mItem, bEnabled)
	Else If mReady And mDefaults.ContainsKey(sKey) Then
		RefreshIfReady
	End If
End Sub

'Sets whether a field is read-only.
'<code>
'Form.SetPropertyReadOnly("email", True)
'</code>
Public Sub SetPropertyReadOnly(sKey As String, bReadOnly As Boolean)
	SetDefinitionProperty(sKey, "propreadonly", bReadOnly)
	If mReady And mControls.ContainsKey(sKey) Then
		If ApplyReadOnlyToControl(sKey, bReadOnly) Then Return
	End If
	RefreshIfReady
End Sub

'Sets whether a field is required.
'<code>
'Form.SetPropertyRequired("email", True)
'</code>
Public Sub SetPropertyRequired(sKey As String, bRequired As Boolean)
	SetDefinitionProperty(sKey, "proprequired", bRequired)
	If mReady And mControls.ContainsKey(sKey) Then
		If ApplyRequiredToControl(sKey, bRequired) Then Return
	End If
	RefreshIfReady
End Sub

'Sets the required flag on multiple fields listed in lstKeys.
'<code>
'Form.RequireProperty(True, Array("email", "password"))
'</code>
Public Sub RequireProperty(bRequired As Boolean, lstKeys As List)
	For Each sKey As String In lstKeys
		SetDefinitionProperty(sKey, "proprequired", bRequired)
		If mReady And mControls.ContainsKey(sKey) Then ApplyRequiredToControl(sKey, bRequired)
	Next
End Sub

'Sets placeholder text for an input or text area field.
'<code>
'Form.SetPropertyPlaceholder("email", "learner@example.com")
'</code>
Public Sub SetPropertyPlaceholder(sKey As String, sValue As String)
	SetDefinitionProperty(sKey, "propplaceholder", sValue)
	If mReady And mControls.ContainsKey(sKey) Then
		If ApplyPlaceholderToControl(sKey, sValue) Then Return
	End If
	RefreshIfReady
End Sub

'Sets helper hint text displayed below a field.
'<code>
'Form.SetPropertyHint("otp1", "Enter the 4-digit code")
'</code>
Public Sub SetPropertyHint(sKey As String, sValue As String)
	If mDefaults.ContainsKey(sKey) = False Then Return
	Dim item As Map = GetItem(sKey)
	item.Put("Hint", sValue)
	If mReady And mControls.ContainsKey(sKey) Then
		If ApplyDefinitionPropertyToControl(sKey, "Hint", sValue) Then Return
	End If
	RefreshIfReady
End Sub

'Sets the caption/label text for a field.
'<code>
'Form.SetPropertyTitle("email", "Email Address")
'</code>
Public Sub SetPropertyTitle(sKey As String, sValue As String)
	If mDefaults.ContainsKey(sKey) = False Then Return
	Dim mItem As Map = GetItem(sKey)
	mItem.Put("Title", sValue)
	If mReady And mControls.ContainsKey(sKey) Then
		If ApplyDefinitionPropertyToControl(sKey, "Title", sValue) Then Return
	End If
	RefreshIfReady
End Sub

'Alias for SetPropertyTitle.
'<code>
'Form.SetPropertyCaption("email", "Email Address")
'</code>
Public Sub SetPropertyCaption(sKey As String, sValue As String)
	SetPropertyTitle(sKey, sValue)
End Sub

'Sets horizontal alignment ('left', 'center', or 'right') for a field row.
'<code>
'Form.SetPropertyAlignment("avatar", "center")
'</code>
Public Sub SetPropertyAlignment(sKey As String, sAlign As String)
	SetDefinitionPropertyAndRefresh(sKey, "propalign", sAlign)
End Sub

'Sets the mask/shape token (e.g. 'circle', 'squircle', 'rounded') for a field.
'<code>
'Form.SetPropertyShape("avatar", "squircle")
'</code>
Public Sub SetPropertyShape(sKey As String, sShape As String)
	SetDefinitionPropertyAndRefresh(sKey, "propshape", sShape)
End Sub

'Enables or disables emphasized border styling on a group field.
'<code>
'Form.SetPropertyEmphasizeBorder("radio1", True)
'</code>
Public Sub SetPropertyEmphasizeBorder(sKey As String, bEmphasize As Boolean)
	SetDefinitionPropertyAndRefresh(sKey, "propemphasizeborder", bEmphasize)
End Sub

'Enables or disables input-style border on a group field.
'<code>
'Form.SetPropertyInputBorder("radio1", True)
'</code>
Public Sub SetPropertyInputBorder(sKey As String, bInputBorder As Boolean)
	SetDefinitionPropertyAndRefresh(sKey, "propinputborder", bInputBorder)
End Sub

'Sets the background color variant or hex/int color for a field.
'<code>
'Form.SetPropertyBackgroundColor("radio1", "base-100")
'</code>
Public Sub SetPropertyBackgroundColor(sKey As String, oColor As Object)
	SetDefinitionPropertyAndRefresh(sKey, "propbgcolor", oColor)
End Sub

'Sets the DaisyUI size token (e.g. 'sm', 'md', 'lg') for a field.
'<code>
'Form.SetPropertySize("btn1", "lg")
'</code>
Public Sub SetPropertySize(sKey As String, sSize As String)
	SetDefinitionPropertyAndRefresh(sKey, "propsize", sSize)
End Sub

'Sets an explicit height (e.g. '48dip') for a field row.
'<code>
'Form.SetPropertyHeight("signin", "48dip")
'</code>
Public Sub SetPropertyHeight(sKey As String, sHeight As String)
	SetDefinitionPropertyAndRefresh(sKey, "propheight", sHeight)
End Sub

'Sets the icon size specification for a capture or icon field.
'<code>
'Form.SetPropertyIconSize("camera1", "28dip")
'</code>
Public Sub SetPropertyIconSize(sKey As String, sIconSize As String)
	SetDefinitionPropertyAndRefresh(sKey, "propiconsize", sIconSize)
End Sub

'Toggles the loading spinner state on an inline button row in place.
'<code>
'Form.SetPropertyLoading("signin", True)
'</code>
Public Sub SetPropertyLoading(sKey As String, bLoading As Boolean)
	SetDefinitionProperty(sKey, "proploading", bLoading)
	If mReady And mControls.ContainsKey(sKey) Then
		If ApplyDefinitionPropertyToControl(sKey, "proploading", bLoading) Then Return
	End If
	RefreshIfReady
End Sub

'Updates a field's DaisyUI color variant (e.g. 'info', 'error', 'success'); updates alert rows in place.
'<code>
'Form.SetPropertyVariant("status", "error")
'</code>
Public Sub SetPropertyVariant(sKey As String, sVariant As String)
	SetDefinitionProperty(sKey, "propcolor", sVariant)
	If mReady And mControls.ContainsKey(sKey) Then
		If ApplyDefinitionPropertyToControl(sKey, "propcolor", sVariant) Then Return
	End If
	RefreshIfReady
End Sub

'Updates a field's SVG icon asset name; updates alert rows in place.
'<code>
'Form.SetPropertyIcon("status", "xmark-solid.svg")
'</code>
Public Sub SetPropertyIcon(sKey As String, sIcon As String)
	SetDefinitionProperty(sKey, "propicon", sIcon)
	If mReady And mControls.ContainsKey(sKey) Then
		If ApplyDefinitionPropertyToControl(sKey, "propicon", sIcon) Then Return
	End If
	RefreshIfReady
End Sub

'Overrides the native input type on a textbox row (e.g. 'email').
'<code>
'Form.SetPropertyInputType("email", "email")
'</code>
Public Sub SetPropertyInputType(sKey As String, sInputType As String)
	SetDefinitionPropertyAndRefresh(sKey, "propinputtype", sInputType)
End Sub

'Sets the custom error message shown when a required input is empty.
'<code>
'Form.SetPropertyRequiredErrorText("email", "Please enter your email address.")
'</code>
Public Sub SetPropertyRequiredErrorText(sKey As String, sText As String)
	SetDefinitionPropertyAndRefresh(sKey, "proprequirederror", sText)
End Sub

'Sets the regex validation pattern on an input field.
'<code>
'Form.SetPropertyValidationPattern("email", "^.+@.+\..+$")
'</code>
Public Sub SetPropertyValidationPattern(sKey As String, sPattern As String)
	SetDefinitionPropertyAndRefresh(sKey, "propvalidationpattern", sPattern)
End Sub

'Sets the custom error message shown when regex validation fails.
'<code>
'Form.SetPropertyPatternErrorText("email", "Please enter a valid email address.")
'</code>
Public Sub SetPropertyPatternErrorText(sKey As String, sText As String)
	SetDefinitionPropertyAndRefresh(sKey, "proppatternerror", sText)
End Sub

'Sets the keyboard IME action (e.g. 'actionNext', 'actionDone') on an input field.
'<code>
'Form.SetPropertyImeOptions("password", "actionDone")
'</code>
Public Sub SetPropertyImeOptions(sKey As String, sImeOptions As String)
	SetDefinitionPropertyAndRefresh(sKey, "propimeoptions", sImeOptions)
End Sub

'Sets the text size token (e.g. 'text-xl') or numeric sp value for a field.
'<code>
'Form.SetPropertyTextSize("title", "text-xl")
'</code>
Public Sub SetPropertyTextSize(sKey As String, sSize As String)
	SetDefinitionPropertyAndRefresh(sKey, "proptextsize", sSize)
End Sub

'Sets the foreground text color (hex or variant) for a field.
'<code>
'Form.SetPropertyTextColor("title", "#000000")
'</code>
Public Sub SetPropertyTextColor(sKey As String, oColor As Object)
	SetDefinitionPropertyAndRefresh(sKey, "proptextcolor", oColor)
End Sub

'Enables or disables bold font weight on a label row.
'<code>
'Form.SetPropertyBold("title", True)
'</code>
Public Sub SetPropertyBold(sKey As String, bBold As Boolean)
	SetDefinitionPropertyAndRefresh(sKey, "propbold", bBold)
End Sub

'Overrides the vertical gap in dip after a specific field row.
'<code>
'Form.SetPropertyRowGap("password", 6)
'</code>
Public Sub SetPropertyRowGap(sKey As String, iGap As Int)
	SetDefinitionPropertyAndRefresh(sKey, "proprowgap", Max(0, iGap))
End Sub

'Sets whether an inline button row enables btn-block stretching.
'<code>
'Form.SetPropertyBlock("signin", False)
'</code>
Public Sub SetPropertyBlock(sKey As String, bBlock As Boolean)
	SetDefinitionPropertyAndRefresh(sKey, "propblock", bBlock)
End Sub

'Sets the margin token override for an inline button row.
'<code>
'Form.SetPropertyMargin("signin", "")
'</code>
Public Sub SetPropertyMargin(sKey As String, sMargin As String)
	SetDefinitionPropertyAndRefresh(sKey, "propmargin", sMargin)
End Sub

'Sets a leading SVG icon asset inside an input field.
'<code>
'Form.SetPropertyPrependIcon("email", "envelope-solid.svg")
'</code>
Public Sub SetPropertyPrependIcon(sKey As String, sIcon As String)
	SetDefinitionPropertyAndRefresh(sKey, "propprepend", sIcon)
End Sub

'Sets a trailing SVG icon asset inside an input field.
'<code>
'Form.SetPropertyAppendIcon("search", "xmark-solid.svg")
'</code>
Public Sub SetPropertyAppendIcon(sKey As String, sIcon As String)
	SetDefinitionPropertyAndRefresh(sKey, "propappend", sIcon)
End Sub

'Sets leading text prefix inside an input field.
'<code>
'Form.SetPropertyPrefix("amount", "R")
'</code>
Public Sub SetPropertyPrefix(sKey As String, sPrefix As String)
	SetDefinitionPropertyAndRefresh(sKey, "propprefix", sPrefix)
End Sub

'Sets trailing text suffix inside an input field.
'<code>
'Form.SetPropertySuffix("weight", "kg")
'</code>
Public Sub SetPropertySuffix(sKey As String, sSuffix As String)
	SetDefinitionPropertyAndRefresh(sKey, "propsuffix", sSuffix)
End Sub

'Sets selectable options (Map or List) for a select, group, filter, or segment field.
'<code>
'Form.SetPropertyOptions("role", CreateMap("a": "Admin", "u": "User"))
'</code>
Public Sub SetPropertyOptions(sKey As String, oOptions As Object)
	If mDefaults.ContainsKey(sKey) = False Then Return
	Dim mItem As Map = GetItem(sKey)
	Dim mOptions As Map = NormalizeOptions(oOptions)
	mItem.Put("Options", mOptions)
	Dim mProps As Map = mItem.Get("Properties")
	mProps.Put("propoptions", oOptions)
	If mReady And mControls.ContainsKey(sKey) And ValueAsString(mItem.Get("Kind")) = "select" Then
		Dim selectCtrl As B4XDaisySelect = mControls.Get(sKey)
		selectCtrl.Items = mOptions
		Return
	End If
	RefreshIfReady
End Sub

'Sets selectable options on a select field from a Map.
'<code>
'Form.SetPropertySelectMap("role", CreateMap("a": "Admin", "u": "User"))
'</code>
Public Sub SetPropertySelectMap(sKey As String, mOptions As Map)
	SetPropertyOptions(sKey, mOptions)
End Sub

'Removes all selectable options from a select field.
'<code>
'Form.SetPropertySelectClear("role")
'</code>
Public Sub SetPropertySelectClear(sKey As String)
	Dim mEmpty As Map
	mEmpty.Initialize
	SetPropertyOptions(sKey, mEmpty)
End Sub

'Appends a single key/label option to a select field.
'<code>
'Form.SetPropertySelectAddItem("role", "mgr", "Manager")
'</code>
Public Sub SetPropertySelectAddItem(sKey As String, sItemKey As String, sItemText As String)
	If mDefaults.ContainsKey(sKey) = False Then Return
	Dim mItem As Map = GetItem(sKey)
	Dim mOptions As Map = CopyMap(mItem.Get("Options"))
	mOptions.Put(sItemKey, sItemText)
	SetPropertyOptions(sKey, mOptions)
End Sub

'Populates a select field from a List of strings (using each item as key and label).
'<code>
'Form.SetPropertySelectItemsList("city", Array("Cape Town", "Johannesburg"))
'</code>
Public Sub SetPropertySelectItemsList(sKey As String, lstOptions As List)
	SetPropertyOptions(sKey, lstOptions)
End Sub

'Populates a select field from a sorted List of strings.
'<code>
'Form.SetPropertySelectItemsListSort("city", Array("Pretoria", "Durban"))
'</code>
Public Sub SetPropertySelectItemsListSort(sKey As String, lstOptions As List)
	If lstOptions.IsInitialized = False Then
		SetPropertySelectClear(sKey)
		Return
	End If
	Dim lstSorted As List
	lstSorted.Initialize
	For Each oOpt As Object In lstOptions
		lstSorted.Add(ValueAsString(oOpt))
	Next
	lstSorted.Sort(True)
	SetPropertyOptions(sKey, lstSorted)
End Sub

'Sets color, active color, and options Map on a RadioGroup field.
'<code>
'Form.SetPropertyRadioGroupItems("plan", "primary", "primary", mPlans)
'</code>
Public Sub SetPropertyRadioGroupItems(sKey As String, sColor As String, sActiveColor As String, mapItems As Map)
	SetDefinitionProperty(sKey, "propcolor", sColor)
	SetDefinitionProperty(sKey, "propactivecolor", sActiveColor)
	SetPropertyOptions(sKey, mapItems)
End Sub

'Sets color, active color, and options Map on a ToggleGroup field.
'<code>
'Form.SetPropertyToggleGroupItems("channels", "primary", "primary", mChannels)
'</code>
Public Sub SetPropertyToggleGroupItems(sKey As String, sColor As String, sActiveColor As String, mapItems As Map)
	SetDefinitionProperty(sKey, "propcolor", sColor)
	SetDefinitionProperty(sKey, "propactivecolor", sActiveColor)
	SetPropertyOptions(sKey, mapItems)
End Sub

'Sets color, active color, and options Map on a CheckBoxGroup field.
'<code>
'Form.SetPropertyCheckBoxGroupItems("tags", "primary", "primary", mTags)
'</code>
Public Sub SetPropertyCheckBoxGroupItems(sKey As String, sColor As String, sActiveColor As String, mapItems As Map)
	SetDefinitionProperty(sKey, "propcolor", sColor)
	SetDefinitionProperty(sKey, "propactivecolor", sActiveColor)
	SetPropertyOptions(sKey, mapItems)
End Sub

'Sets color, active color, and options Map on a Filter field.
'<code>
'Form.SetPropertyFilterItems("filter", "primary", "primary", mItems)
'</code>
Public Sub SetPropertyFilterItems(sKey As String, sColor As String, sActiveColor As String, mapItems As Map)
	SetDefinitionProperty(sKey, "propcolor", sColor)
	SetDefinitionProperty(sKey, "propactivecolor", sActiveColor)
	SetPropertyOptions(sKey, mapItems)
End Sub

'Sets color, active color, single-select mode, and options Map on a GroupSelect field.
'<code>
'Form.SetPropertyGroupSelectItems("size", "primary", "primary", True, mSizes)
'</code>
Public Sub SetPropertyGroupSelectItems(sKey As String, sColor As String, sActiveColor As String, bSingleSelect As Boolean, mapItems As Map)
	SetDefinitionProperty(sKey, "propcolor", sColor)
	SetDefinitionProperty(sKey, "propactivecolor", sActiveColor)
	SetDefinitionProperty(sKey, "propsingleselect", bSingleSelect)
	SetPropertyOptions(sKey, mapItems)
End Sub

'Sets the boolean checked state on a checkbox, toggle, shine button, or badge field.
'<code>
'Form.SetPropertyChecked("remember", True)
'</code>
Public Sub SetPropertyChecked(sKey As String, bChecked As Boolean)
	SetPropertyValue(sKey, bChecked)
End Sub

'Sets the numeric rating value on a Rating field.
'<code>
'Form.SetPropertyRating("score", 4)
'</code>
Public Sub SetPropertyRating(sKey As String, oValue As Object)
	SetPropertyValue(sKey, oValue)
End Sub

'Sets the selected option key on a RadioGroup field.
'<code>
'Form.SetPropertyRadioGroup("plan", "pro")
'</code>
Public Sub SetPropertyRadioGroup(sKey As String, oValue As Object)
	SetPropertyValue(sKey, oValue)
End Sub

'Sets the numeric progress value on a RadialProgress row.
'<code>
'Form.SetPropertyRadialProgress("done", 85)
'</code>
Public Sub SetPropertyRadialProgress(sKey As String, oValue As Object)
	SetPropertyValue(sKey, oValue)
End Sub

'Increments a dialer/number field by its step value.
'<code>
'Form.SetPropertyDialerIncrement("qty")
'</code>
Public Sub SetPropertyDialerIncrement(sKey As String)
	AdjustStepProperty(sKey, 1)
End Sub

'Decrements a dialer/number field by its step value.
'<code>
'Form.SetPropertyDialerDecrement("qty")
'</code>
Public Sub SetPropertyDialerDecrement(sKey As String)
	AdjustStepProperty(sKey, -1)
End Sub

Private Sub AdjustStepProperty(sKey As String, iDirection As Int)
	If mDefaults.ContainsKey(sKey) = False Then Return
	ReadValuesFromControls
	Dim mItem As Map = GetItem(sKey)
	Dim iMin As Int = ValueAsInt(mItem.Get("Min"))
	Dim iMax As Int = ValueAsInt(mItem.Get("Max"))
	Dim iStep As Int = Max(1, ValueAsInt(mItem.Get("Step")))
	Dim iCurrent As Int = ValueAsInt(mValues.Get(sKey))
	Dim iNext As Int = iCurrent + (iDirection * iStep)
	If iMax > iMin Then
		iNext = Max(iMin, Min(iMax, iNext))
	End If
	SetPropertyValue(sKey, iNext)
End Sub

'Hides all fields currently defined in the form.
'<code>
'Form.HideAllProperties
'</code>
Public Sub HideAllProperties
	For Each sKey As String In mDefaults.Keys
		SetDefinitionProperty(sKey, "propvisible", False)
		SetDefinitionProperty(sKey, "proprequired", False)
	Next
	RefreshIfReady
End Sub

'Filters visible form rows using the given search text.
'<code>
'Form.SetSearchQuery("email")
'</code>
Public Sub SetSearchQuery(sQuery As String)
	mQuery = sQuery.Trim
	If mSearch.IsInitialized Then
		mUpdating = True
		mSearch.Text = mQuery
		mUpdating = False
	End If
	If mReady Then Refresh
End Sub

'Returns the active search filter string.
'<code>
'Dim sQ As String = Form.GetSearchQuery
'</code>
Public Sub GetSearchQuery As String
	Return mQuery
End Sub

'Sets the search bar query value.
'<code>
'Form.SearchValue = "phone"
'</code>
Public Sub setSearchValue(sValue As String)
	SetSearchQuery(sValue)
End Sub

'Gets the current search bar query value.
'<code>
'Dim sQ As String = Form.SearchValue
'</code>
Public Sub getSearchValue As String
	Return mQuery
End Sub

'Sets placeholder text for the built-in search input bar.
'<code>
'Form.SetSearchPlaceholder("Find a field...")
'</code>
Public Sub SetSearchPlaceholder(sPlaceholder As String)
	If mSearch.IsInitialized Then mSearch.Placeholder = sPlaceholder
End Sub

'Sets the minimum allowed value on a numeric, range, or dialer field.
'<code>
'Form.SetPropertyMinValue("qty", 1)
'</code>
Public Sub SetPropertyMinValue(sKey As String, oValue As Object)
	Dim iVal As Int = ValueAsInt(oValue)
	SetDefinitionField(sKey, "Min", iVal)
	SetDefinitionProperty(sKey, "propstart", iVal)
	If mReady And mControls.ContainsKey(sKey) Then
		If ApplyRangeBoundsToControl(sKey) Then Return
	End If
	RefreshIfReady
End Sub

'Sets the maximum allowed value on a numeric, range, or dialer field.
'<code>
'Form.SetPropertyMaxValue("qty", 50)
'</code>
Public Sub SetPropertyMaxValue(sKey As String, oValue As Object)
	Dim iVal As Int = ValueAsInt(oValue)
	SetDefinitionField(sKey, "Max", iVal)
	SetDefinitionProperty(sKey, "propmax", iVal)
	If mReady And mControls.ContainsKey(sKey) Then
		If ApplyRangeBoundsToControl(sKey) Then Return
	End If
	RefreshIfReady
End Sub

'Sets the increment step on a numeric, range, or dialer field.
'<code>
'Form.SetPropertyStepValue("qty", 5)
'</code>
Public Sub SetPropertyStepValue(sKey As String, oValue As Object)
	Dim iStep As Int = Max(1, ValueAsInt(oValue))
	SetDefinitionField(sKey, "Step", iStep)
	SetDefinitionProperty(sKey, "propstep", iStep)
	If mReady And mControls.ContainsKey(sKey) Then
		If ApplyRangeBoundsToControl(sKey) Then Return
	End If
	RefreshIfReady
End Sub

'Sets the minimum selectable date (yyyy-MM-dd) on a date picker or calendar field.
'<code>
'Form.SetPropertyMinDate("calendar1", "2026-01-01")
'</code>
Public Sub SetPropertyMinDate(sKey As String, sDate As String)
	SetDefinitionProperty(sKey, "propmin", sDate)
	If mReady And mControls.ContainsKey(sKey) Then
		Dim mItem As Map = GetItem(sKey)
		Dim sKind As String = ValueAsString(mItem.Get("Kind"))
		If sKind = "calendar" Then
			ApplyCalendarLimits(sKey)
			Return
		End If
		If sKind = "datepicker" Or sKind = "datetimepicker" Then
			Dim inpMin As B4XDaisyInput = mControls.Get(sKey)
			inpMin.MinDate = sDate
			Return
		End If
	End If
	RefreshIfReady
End Sub

'Sets the maximum selectable date (yyyy-MM-dd) on a date picker or calendar field.
'<code>
'Form.SetPropertyMaxDate("calendar1", "2026-12-31")
'</code>
Public Sub SetPropertyMaxDate(sKey As String, sDate As String)
	SetDefinitionProperty(sKey, "propmax", sDate)
	If mReady And mControls.ContainsKey(sKey) Then
		Dim mItem As Map = GetItem(sKey)
		Dim sKind As String = ValueAsString(mItem.Get("Kind"))
		If sKind = "calendar" Then
			ApplyCalendarLimits(sKey)
			Return
		End If
		If sKind = "datepicker" Or sKind = "datetimepicker" Then
			Dim inpMax As B4XDaisyInput = mControls.Get(sKey)
			inpMax.MaxDate = sDate
			Return
		End If
	End If
	RefreshIfReady
End Sub

'Sets the maximum character length on an input field.
'<code>
'Form.SetPropertyMaxLength("code", 10)
'</code>
Public Sub SetPropertyMaxLength(sKey As String, iValue As Int)
	SetDefinitionPropertyAndRefresh(sKey, "propmaxlen", Max(0, iValue))
End Sub

'Sets the visible line count on a multi-line text area field.
'<code>
'Form.SetPropertyRows("notes", 5)
'</code>
Public Sub SetPropertyRows(sKey As String, iValue As Int)
	SetDefinitionPropertyAndRefresh(sKey, "proprows", Max(1, iValue))
End Sub

'Marks a field to receive focus automatically when the form is mounted.
'<code>
'Form.SetPropertyAutoFocus("email", True)
'</code>
Public Sub SetPropertyAutoFocus(sKey As String, bFocus As Boolean)
	SetDefinitionProperty(sKey, "propautofocus", bFocus)
	If bFocus And mReady Then SetPropertyFocus(sKey)
End Sub

Private Sub ApplyAutoFocus
	For Each sKey As String In mDefaults.Keys
		Dim item As Map = GetItem(sKey)
		Dim props As Map = item.Get("Properties")
		If ValueAsBoolean(props.GetDefault("propautofocus", False)) And ValueAsBoolean(props.GetDefault("propvisible", True)) And ValueAsBoolean(props.GetDefault("propenabled", True)) And mControls.ContainsKey(sKey) Then
			SetPropertyFocus(sKey)
			Return
		End If
	Next
End Sub

'Scrolls a visible, enabled field into view and requests focus on it.
'<code>
'Form.SetPropertyFocus("email")
'</code>
Public Sub SetPropertyFocus(sKey As String)
	If mReady = False Then Return
	Dim item As Map = GetItem(sKey)
	Dim props As Map = item.Get("Properties")
	If ValueAsBoolean(props.GetDefault("propvisible", True)) = False Or ValueAsBoolean(props.GetDefault("propenabled", True)) = False Then Return
	SetPropertyEnsureVisible(sKey)
	Dim control As Object = mControls.GetDefault(sKey, Null)
	If control = Null Then Return
	Select Case item.Get("Kind")
		Case "text", "textbox", "password", "number", "telephone", "datepicker", "datetimepicker", "timepicker", "colorpicker", "textarea", "dialer"
			Dim input As B4XDaisyInput = control
			input.RequestFocus
		Case "toggle"
			Dim toggle As B4XDaisyToggle = control
			toggle.RequestFocus
		Case "checkbox"
			Dim checkbox As B4XDaisyCheckbox = control
			checkbox.RequestFocus
		Case "range"
			Dim rangeControl As B4XDaisyRange = control
			rangeControl.RequestFocus
		Case "multirange", "dualrange"
			Dim dualRangeControl As B4XDaisyDualRange = control
			dualRangeControl.RequestFocus
		Case "rating"
			Dim ratingControl As B4XDaisyRating = control
			ratingControl.RequestFocus
		Case "fileinput"
			Dim fileControl As B4XDaisyFileInput = control
			fileControl.RequestFocus
		Case "otp", "inputotp"
			Dim otpFocusCtrl As B4XDaisyOTP = control
			otpFocusCtrl.RequestFocus
		Case "button", "actionbutton"
			Dim btnFocusCtrl As B4XDaisyButton = control
			btnFocusCtrl.RequestFocus
		Case Else
			FocusRowView(item)
	End Select
End Sub

'Scrolls the form so the specified field is visible at the top of the viewport.
'<code>
'Form.SetPropertyEnsureVisible("signature1")
'</code>
Public Sub SetPropertyEnsureVisible(sKey As String)
	If mReady = False Then Return
	Dim item As Map = GetItem(sKey)
	Dim props As Map = item.Get("Properties")
	If ValueAsBoolean(props.GetDefault("propvisible", True)) = False Then Return
	If item.ContainsKey("Top") Then mScroll.ScrollPosition = Max(0, ValueAsInt(item.Get("Top")))
End Sub

Private Sub FocusRowView(mItem As Map)
	If mItem.ContainsKey("Top") = False Then Return
	Dim iTop As Int = ValueAsInt(mItem.Get("Top"))
	For i = 0 To mRows.NumberOfViews - 1
		Dim row As B4XView = mRows.GetView(i)
		If Abs(row.Top - iTop) <= 2dip Then
			row.RequestFocus
			Return
		End If
	Next
End Sub

'Validates required/OTP rules for the specified List of keys and displays any errors.
'<code>
'Dim bOk As Boolean = Form.PropertiesAreValid(Array("email", "password"))
'</code>
Public Sub PropertiesAreValid(lstProperties As List) As Boolean
	ReadValuesFromControls
	mValidationErrors.Clear
	If lstProperties.IsInitialized = False Then Return True
	For Each sKey As String In lstProperties
		If mDefaults.ContainsKey(sKey) = False Then Continue
		Dim mItem As Map = GetItem(sKey)
		Dim mProps As Map = mItem.Get("Properties")
		If ValueAsBoolean(mProps.GetDefault("propvisible", True)) = False Then Continue
		Dim sReqErr As String = CheckRequiredOrOtpError(sKey, mItem, mProps)
		If sReqErr <> "" Then SetValidationError(sKey, sReqErr)
	Next
	ApplyValidationErrorsToControls
	Return mValidationErrors.Size = 0
End Sub

'Checks whether two fields have matching trimmed values and shows an error on both if they differ.
'<code>
'Dim bMatch As Boolean = Form.PropertyIsMatch("password", "confirm_password")
'</code>
Public Sub PropertyIsMatch(sKey1 As String, sKey2 As String) As Boolean
	ReadValuesFromControls
	Dim sVal1 As String = ValueAsString(mValues.GetDefault(sKey1, "")).Trim
	Dim sVal2 As String = ValueAsString(mValues.GetDefault(sKey2, "")).Trim
	If sVal1 = sVal2 Then
		mValidationErrors.Remove(sKey1)
		mValidationErrors.Remove(sKey2)
		ClearPropertyError(sKey1)
		ClearPropertyError(sKey2)
		Return True
	End If
	Dim sError As String = "Values do not match."
	SetValidationError(sKey1, sError)
	SetValidationError(sKey2, sError)
	ShowPropertyError(sKey1, sError)
	ShowPropertyError(sKey2, sError)
	Return False
End Sub

'Returns 1 if the specified field is blank, otherwise 0.
'<code>
'Dim iMissing As Int = Form.PropertyOneIfBlankElseZero("email")
'</code>
Public Sub PropertyOneIfBlankElseZero(sKey As String) As Int
	ReadValuesFromControls
	If IsPropertyBlank(sKey) Then Return 1
	Return 0
End Sub

'Validates all visible required fields, OTP lengths, and file input constraints.
'<code>
'If Form.IsPropertyBagValid = False Then Form.FocusFirstInvalidProperty
'</code>
Public Sub IsPropertyBagValid As Boolean
	ReadValuesFromControls
	mValidationErrors.Clear
	For Each sKey As String In mDefaults.Keys
		Dim mItem As Map = GetItem(sKey)
		Dim mProps As Map = mItem.Get("Properties")
		If ValueAsBoolean(mProps.GetDefault("propvisible", True)) = False Then Continue
		If mControls.ContainsKey(sKey) Then
			Dim oValCtrl As Object = mControls.Get(sKey)
			If oValCtrl Is B4XDaisyFileInput Then
				Dim fValCtrl As B4XDaisyFileInput = oValCtrl
				If fValCtrl.ExceedsSize Or fValCtrl.ErrorText.Length > 0 Then
					Dim sFileErr As String = fValCtrl.ErrorText
					If sFileErr = "" Then sFileErr = "Selected file is invalid."
					SetValidationError(sKey, sFileErr)
					Continue
				End If
			End If
		End If
		If ValueAsBoolean(mProps.GetDefault("proprequired", False)) Then
			Dim sBagErr As String = CheckRequiredOrOtpError(sKey, mItem, mProps)
			If sBagErr <> "" Then SetValidationError(sKey, sBagErr)
		End If
	Next
	If mValidationErrors.Size > 0 Then
		ApplyValidationErrorsToControls
		Return False
	End If
	Return True
End Sub

Private Sub CheckRequiredOrOtpError(sKey As String, mItem As Map, mProps As Map) As String
	If IsPropertyBlank(sKey) Then
		Return ValueAsString(mProps.GetDefault("properrortext", "A value is required."))
	End If
	Dim sKind As String = ValueAsString(mItem.Get("Kind"))
	If sKind = "otp" Or sKind = "inputotp" Then
		Dim iExpectedLen As Int = Max(2, Min(10, ValueAsInt(mProps.GetDefault("proplength", mProps.GetDefault("Length", 4)))))
		Dim sVal As String = ValueAsString(mValues.GetDefault(sKey, "")).Trim
		If sVal.Length < iExpectedLen Then
			Dim sCustomErr As String = ValueAsString(mProps.GetDefault("properrortext", "")).Trim
			If sCustomErr.Length > 0 Then Return sCustomErr
			Return "Enter all " & iExpectedLen & " characters."
		End If
	End If
	Return ""
End Sub

Private Sub ApplyValidationErrorsToControls
	Dim bNeedsRefresh As Boolean = False
	For Each sKey As String In mValidationErrors.Keys
		Dim mItem As Map = GetItem(sKey)
		Dim sErrKind As String = ValueAsString(mItem.Get("Kind"))
		If sErrKind = "filter" Or sErrKind = "segment" Or sErrKind = "swap" Or sErrKind = "shinebutton" Or sErrKind = "badge" Or sErrKind = "calendar" Then
			bNeedsRefresh = True
		Else
			ShowPropertyError(sKey, ValueAsString(mValidationErrors.Get(sKey)))
		End If
	Next
	If bNeedsRefresh And mReady Then Refresh
End Sub

'Returns True if the specified field's current value is empty or unchecked.
'<code>
'If Form.IsPropertyBlank("email") Then Return
'</code>
Public Sub IsPropertyBlank(sKey As String) As Boolean
	If mValues.ContainsKey(sKey) = False Then Return True
	Dim item As Map = GetItem(sKey)
	Dim sKind As String = item.Get("Kind")
	Dim oValue As Object = mValues.Get(sKey)
	If sKind = "toggle" Or sKind = "checkbox" Or sKind = "shinebutton" Then Return ValueAsBoolean(oValue) = False
	If sKind = "swap" Then
		Dim sSwapVal As String = ValueAsString(oValue).ToLowerCase.Trim
		Return (ValueAsBoolean(oValue) = False And sSwapVal <> "on" And sSwapVal <> "indeterminate")
	End If
	If sKind = "badge" Then
		Dim mBadgeProps As Map = item.Get("Properties")
		If mBadgeProps.IsInitialized And ValueAsBoolean(mBadgeProps.GetDefault("proptoggle", False)) Then
			Return ValueAsBoolean(oValue) = False
		End If
	End If
	If oValue Is List Then Return ValueAsList(oValue).Size = 0
	Return ValueAsString(oValue).Trim.Length = 0
End Sub

'Validates a single field (delegating to B4XDaisyInput.Validate for input controls) and syncs row height and error state.
'<code>
'Dim bEmailOk As Boolean = Form.ValidateProperty("email")
'</code>
Public Sub ValidateProperty(sKey As String) As Boolean
	ReadValuesFromControls
	If mDefaults.ContainsKey(sKey) = False Then Return True
	Dim mItem As Map = GetItem(sKey)
	Dim mProps As Map = mItem.Get("Properties")
	If ValueAsBoolean(mProps.GetDefault("propvisible", True)) = False Then
		mValidationErrors.Remove(sKey)
		Return True
	End If
	If mControls.ContainsKey(sKey) Then
		Dim oValCtrl As Object = mControls.Get(sKey)
		If oValCtrl Is B4XDaisyInput Then
			Dim inpVal As B4XDaisyInput = oValCtrl
			Dim iValOldH As Int = inpVal.mBase.Height
			Dim bInputOk As Boolean = inpVal.Validate
			AdjustRowHeightDelta(inpVal.mBase, iValOldH, inpVal.mBase.Height)
			If bInputOk Then
				mValidationErrors.Remove(sKey)
			Else
				Dim sErrText As String = ValueAsString(inpVal.ErrorText).Trim
				If sErrText.Length = 0 Then sErrText = ValueAsString(mProps.GetDefault("properrortext", "Invalid value."))
				SetValidationError(sKey, sErrText)
			End If
			Return bInputOk
		End If
	End If
	Dim sReqErr As String = CheckRequiredOrOtpError(sKey, mItem, mProps)
	If sReqErr <> "" Then
		SetValidationError(sKey, sReqErr)
		ShowPropertyError(sKey, sReqErr)
		Return False
	End If
	mValidationErrors.Remove(sKey)
	ClearPropertyError(sKey)
	Return True
End Sub

'Returns a copy of the Map containing current field validation error messages.
'<code>
'Dim mErrs As Map = Form.GetValidationErrors
'</code>
Public Sub GetValidationErrors As Map
	Return CopyMap(mValidationErrors)
End Sub

'Clears all active validation error messages from the form and its controls.
'<code>
'Form.ClearValidationErrors
'</code>
Public Sub ClearValidationErrors
	If mValidationErrors.Size = 0 Then Return
	Dim lstKeys As List
	lstKeys.Initialize
	For Each sKey As String In mValidationErrors.Keys
		lstKeys.Add(sKey)
	Next
	mValidationErrors.Clear
	If mReady = False Then Return
	Dim bNeedsRefresh As Boolean = False
	For Each sKey As String In lstKeys
		Dim mItem As Map = GetItem(sKey)
		Dim sKind As String = ValueAsString(mItem.Get("Kind"))
		If sKind = "filter" Or sKind = "segment" Or sKind = "swap" Or sKind = "shinebutton" Or sKind = "badge" Or sKind = "calendar" Then
			bNeedsRefresh = True
		Else
			ClearPropertyError(sKey)
		End If
	Next
	If bNeedsRefresh Then RefreshIfReady
End Sub

'Scrolls to and focuses the first field currently recorded in validation errors.
'<code>
'Form.FocusFirstInvalidProperty
'</code>
Public Sub FocusFirstInvalidProperty
	If mValidationErrors.Size = 0 Then Return
	For Each sKey As String In mDefaults.Keys
		If mValidationErrors.ContainsKey(sKey) Then
			SetPropertyFocus(sKey)
			Return
		End If
	Next
End Sub

Private Sub SetValidationError(sKey As String, sMessage As String)
	mValidationErrors.Put(sKey, sMessage)
End Sub

Private Sub ShowPropertyError(sKey As String, sMessage As String)
	Dim item As Map = GetItem(sKey)
	If mControls.ContainsKey(sKey) = False Then Return
	Select Case item.Get("Kind")
		Case "text", "textbox", "password", "number", "telephone", "datepicker", "datetimepicker", "timepicker", "colorpicker", "textarea", "dialer"
			Dim input As B4XDaisyInput = mControls.Get(sKey)
			Dim iInpErrOldH As Int = input.mBase.Height
			input.ShowError(sMessage)
			AdjustRowHeightDelta(input.mBase, iInpErrOldH, input.mBase.Height)
		Case "toggle"
			Dim toggle As B4XDaisyToggle = mControls.Get(sKey)
			toggle.ShowError(sMessage)
		Case "checkbox"
			Dim checkbox As B4XDaisyCheckbox = mControls.Get(sKey)
			checkbox.ShowError(sMessage)
		Case "select"
			Dim selectControl As B4XDaisySelect = mControls.Get(sKey)
			selectControl.ShowError(sMessage)
		Case "fileinput"
			Dim fileControl As B4XDaisyFileInput = mControls.Get(sKey)
			fileControl.ShowError(sMessage)
		Case "fileinputprogress"
			If mAuxControls.ContainsKey(sKey) Then
				Dim oAuxErr As Object = mAuxControls.Get(sKey)
				If oAuxErr Is Map Then
					Dim mAuxErr As Map = oAuxErr
					If mAuxErr.ContainsKey("Error") Then
						Dim vErrLbl As B4XView = mAuxErr.Get("Error")
						vErrLbl.Text = sMessage
						vErrLbl.Visible = True
					End If
				End If
			End If
		Case "radiogroup"
			Dim radio As B4XDaisyRadioGroup = mControls.Get(sKey)
			radio.ShowError(sMessage)
		Case "checkboxgroup"
			Dim checkboxGroup As B4XDaisyCheckboxGroup = mControls.Get(sKey)
			checkboxGroup.ShowError(sMessage)
		Case "togglegroup"
			Dim toggleGroup As B4XDaisyToggleGroup = mControls.Get(sKey)
			toggleGroup.ShowError(sMessage)
		Case "groupselect"
			Dim badgeGroup As B4XDaisyBadgeGroupSelect = mControls.Get(sKey)
			badgeGroup.ShowError(sMessage)
		Case "range"
			Dim rangeControl As B4XDaisyRange = mControls.Get(sKey)
			rangeControl.ShowError(sMessage)
		Case "multirange", "dualrange"
			Dim dualRangeControl As B4XDaisyDualRange = mControls.Get(sKey)
			dualRangeControl.ShowError(sMessage)
		Case "rating"
			Dim ratingControl As B4XDaisyRating = mControls.Get(sKey)
			ratingControl.ShowError(sMessage)
		Case "filter", "segment", "swap", "shinebutton", "badge"
			If mAuxControls.ContainsKey(sKey) Then
				Dim lblErr As B4XView = mAuxControls.Get(sKey)
				lblErr.Text = sMessage
				lblErr.Visible = True
			End If
		Case "signature"
			Dim sigErrCtrl As B4XDaisySignature = mControls.Get(sKey)
			Dim iSigOldH As Int = sigErrCtrl.mBase.Height
			sigErrCtrl.ShowError(sMessage)
			AdjustRowHeightDelta(sigErrCtrl.mBase, iSigOldH, sigErrCtrl.mBase.Height)
		Case "otp", "inputotp"
			Dim otpErrCtrl As B4XDaisyOTP = mControls.Get(sKey)
			Dim iOtpOldH As Int = otpErrCtrl.mBase.Height
			otpErrCtrl.ShowError(sMessage)
			AdjustRowHeightDelta(otpErrCtrl.mBase, iOtpOldH, otpErrCtrl.mBase.Height)
		Case "calendar"
			If mAuxControls.ContainsKey(sKey) Then
				Dim oCalErr As Object = mAuxControls.Get(sKey)
				If oCalErr Is B4XView Then
					Dim vCalErr As B4XView = oCalErr
					vCalErr.Text = sMessage
					vCalErr.Visible = True
				End If
			End If
	End Select
End Sub

Private Sub ClearPropertyError(sKey As String)
	If mControls.ContainsKey(sKey) = False Then Return
	Dim item As Map = GetItem(sKey)
	Select Case item.Get("Kind")
		Case "text", "textbox", "password", "number", "telephone", "datepicker", "datetimepicker", "timepicker", "colorpicker", "textarea", "dialer"
			Dim input As B4XDaisyInput = mControls.Get(sKey)
			Dim iInpClrOldH As Int = input.mBase.Height
			input.ClearError
			AdjustRowHeightDelta(input.mBase, iInpClrOldH, input.mBase.Height)
		Case "toggle"
			Dim toggle As B4XDaisyToggle = mControls.Get(sKey)
			toggle.ClearError
		Case "checkbox"
			Dim checkbox As B4XDaisyCheckbox = mControls.Get(sKey)
			checkbox.ClearError
		Case "select"
			Dim selectControl As B4XDaisySelect = mControls.Get(sKey)
			selectControl.ClearError
		Case "fileinput"
			Dim fileControl As B4XDaisyFileInput = mControls.Get(sKey)
			fileControl.ClearError
		Case "fileinputprogress"
			If mAuxControls.ContainsKey(sKey) Then
				Dim oAuxClr As Object = mAuxControls.Get(sKey)
				If oAuxClr Is Map Then
					Dim mAuxClr As Map = oAuxClr
					If mAuxClr.ContainsKey("Error") Then
						Dim vClrLbl As B4XView = mAuxClr.Get("Error")
						vClrLbl.Text = ""
						vClrLbl.Visible = False
					End If
				End If
			End If
		Case "radiogroup"
			Dim radio As B4XDaisyRadioGroup = mControls.Get(sKey)
			radio.ClearError
		Case "checkboxgroup"
			Dim checkboxGroup As B4XDaisyCheckboxGroup = mControls.Get(sKey)
			checkboxGroup.ClearError
		Case "togglegroup"
			Dim toggleGroup As B4XDaisyToggleGroup = mControls.Get(sKey)
			toggleGroup.ClearError
		Case "groupselect"
			Dim badgeGroup As B4XDaisyBadgeGroupSelect = mControls.Get(sKey)
			badgeGroup.ClearError
		Case "range"
			Dim rangeControl As B4XDaisyRange = mControls.Get(sKey)
			rangeControl.ClearError
		Case "multirange", "dualrange"
			Dim dualRangeControl As B4XDaisyDualRange = mControls.Get(sKey)
			dualRangeControl.ClearError
		Case "rating"
			Dim ratingControl As B4XDaisyRating = mControls.Get(sKey)
			ratingControl.ClearError
		Case "filter", "segment", "swap", "shinebutton", "badge"
			If mAuxControls.ContainsKey(sKey) Then
				Dim lblErr As B4XView = mAuxControls.Get(sKey)
				lblErr.Text = ""
				lblErr.Visible = False
			End If
		Case "signature"
			Dim sigClrCtrl As B4XDaisySignature = mControls.Get(sKey)
			Dim iSigClrOldH As Int = sigClrCtrl.mBase.Height
			sigClrCtrl.ClearError
			AdjustRowHeightDelta(sigClrCtrl.mBase, iSigClrOldH, sigClrCtrl.mBase.Height)
		Case "otp", "inputotp"
			Dim otpClrCtrl As B4XDaisyOTP = mControls.Get(sKey)
			Dim iOtpClrOldH As Int = otpClrCtrl.mBase.Height
			otpClrCtrl.ClearError
			AdjustRowHeightDelta(otpClrCtrl.mBase, iOtpClrOldH, otpClrCtrl.mBase.Height)
		Case "calendar"
			If mAuxControls.ContainsKey(sKey) Then
				Dim oCalClr As Object = mAuxControls.Get(sKey)
				If oCalClr Is B4XView Then
					Dim vCalClr As B4XView = oCalClr
					vCalClr.Text = ""
					vCalClr.Visible = False
				End If
			End If
	End Select
End Sub

Private Sub SetDefinitionProperty(sKey As String, sProperty As String, oValue As Object)
	If mDefaults.ContainsKey(sKey) = False And FindItemIndex(sKey) < 0 Then Return
	Dim item As Map = GetItem(sKey)
	Dim props As Map = item.Get("Properties")
	props.Put(sProperty, oValue)
End Sub

Private Sub SetDefinitionField(sKey As String, sField As String, oValue As Object)
	If mDefaults.ContainsKey(sKey) = False And FindItemIndex(sKey) < 0 Then Return
	Dim item As Map = GetItem(sKey)
	item.Put(sField, oValue)
End Sub

'Resets all form values back to their configured defaults.
'<code>
'Form.SetPropertyBagDefaults
'</code>
Public Sub SetPropertyBagDefaults
	Reset
End Sub

'Alias for SetPropertyBag to update multiple field values from a Map.
'<code>
'Form.SetPropertyValues(CreateMap("name": "Alex"))
'</code>
Public Sub SetPropertyValues(mNewValues As Map)
	SetPropertyBag(mNewValues)
End Sub

'Sets the MIME accept filter for a file input field.
'<code>
'Form.SetPropertyFileInputAccept("doc", "application/pdf")
'</code>
Public Sub SetPropertyFileInputAccept(sKey As String, sAccept As String)
	SetDefinitionPropertyAndRefresh(sKey, "propaccept", sAccept)
End Sub

'Sets the maximum allowed file size (in MB or size string) for a file input field.
'<code>
'Form.SetPropertyFileInputMaxSize("file1", 5)
'</code>
Public Sub SetPropertyFileInputMaxSize(sKey As String, oMaxSize As Object)
	SetDefinitionPropertyAndRefresh(sKey, "propmaxsize", oMaxSize)
End Sub

'Alias for SetPropertyFileInputMaxSize.
'<code>
'Form.SetPropertyMaxSize("file1", 5)
'</code>
Public Sub SetPropertyMaxSize(sKey As String, oMaxSize As Object)
	SetPropertyFileInputMaxSize(sKey, oMaxSize)
End Sub

'Allows or disallows selecting multiple files on a file input field.
'<code>
'Form.SetPropertyFileInputMultiple("photos", True)
'</code>
Public Sub SetPropertyFileInputMultiple(sKey As String, bMultiple As Boolean)
	SetDefinitionPropertyAndRefresh(sKey, "propmultiple", bMultiple)
End Sub

'Updates progress value (0-100) and loading status on a FileInputProgress button row.
'<code>
'Form.SetPropertyFileInputProgressLoading("doc", 60, True)
'</code>
Public Sub SetPropertyFileInputProgressLoading(sKey As String, iValue As Int, bStatus As Boolean)
	Dim iPct As Int = Max(0, Min(100, iValue))
	mUploadStates.Put(sKey, CreateMap("Value": iPct, "Active": bStatus))
	If mAuxControls.ContainsKey(sKey) = False Then Return
	Dim oAux As Object = mAuxControls.Get(sKey)
	If (oAux Is Map) = False Then Return
	Dim mAux As Map = oAux
	Dim btnControl As B4XDaisyButton = mAux.Get("Button")
	Dim radialControl As B4XDaisyRadialProgress = mAux.Get("Progress")
	If bStatus = False Then
		If radialControl.IsInitialized Then radialControl.Visible = False
		If btnControl.IsInitialized Then btnControl.Visible = True
	Else
		If btnControl.IsInitialized Then btnControl.Visible = False
		If radialControl.IsInitialized Then
			radialControl.Visible = True
			radialControl.Value = iPct
		End If
	End If
End Sub

'Updates upload progress percentage on a FileInputProgress row.
'<code>
'Form.SetUploadProgress("doc", 75)
'</code>
Public Sub SetUploadProgress(sKey As String, fValue As Float)
	Dim iPct As Int = Max(0, Min(100, Round(fValue)))
	SetPropertyFileInputProgressLoading(sKey, iPct, (iPct > 0))
End Sub

'Stores captured media file metadata for a camera/camcorder/microphone/file row.
'<code>
'Form.SetCaptureFile("photo", res.MediaDir, res.MediaFile, res.Mime)
'</code>
Public Sub SetCaptureFile(sKey As String, sDir As String, sFileName As String, sMimeType As String)
	Dim mInfo As Map
	mInfo.Initialize
	mInfo.Put("Dir", sDir)
	mInfo.Put("FileName", sFileName)
	mInfo.Put("RealName", sFileName)
	mInfo.Put("MimeType", sMimeType)
	If sDir <> "" And sFileName <> "" And sDir <> "ContentDir" Then
		Try
			If File.Exists(sDir, sFileName) Then mInfo.Put("FileSize", File.Size(sDir, sFileName))
		Catch
			If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.SetCaptureFile: " & LastException.Message)
		End Try
	End If
	SetCaptureResult(sKey, mInfo)
End Sub

'Stores a custom media info Map for a capture row.
'<code>
'Form.SetCaptureResult("voice", CreateMap("Dir": sDir, "FileName": sName))
'</code>
Public Sub SetCaptureResult(sKey As String, mMediaInfo As Map)
	If mDefaults.ContainsKey(sKey) = False Then Return
	Dim mInfo As Map = CopyMap(mMediaInfo)
	Dim sFileName As String = ValueAsString(mInfo.GetDefault("FileName", "")).Trim
	Dim sRealName As String = ValueAsString(mInfo.GetDefault("RealName", "")).Trim
	If sRealName = "" Then sRealName = sFileName
	mInfo.Put("RealName", sRealName)
	Dim sDataURL As String = ValueAsString(mInfo.GetDefault("DataURL", "")).Trim
	Dim sMime As String = ValueAsString(mInfo.GetDefault("MimeType", "")).ToLowerCase.Trim
	Dim sB64 As String = ValueAsString(mInfo.GetDefault("FileBase64", "")).Trim
	If sDataURL <> "" And sB64 = "" Then
		Dim mParsed As Map = ParseDataURLParts(sDataURL)
		If sMime = "" Then sMime = ValueAsString(mParsed.GetDefault("MimeType", ""))
		sB64 = ValueAsString(mParsed.GetDefault("FileBase64", ""))
		If sMime <> "" Then mInfo.Put("MimeType", sMime)
		If sB64 <> "" Then mInfo.Put("FileBase64", sB64)
	Else If sB64 <> "" And sDataURL = "" Then
		sDataURL = BuildDataURL(sMime, sB64)
	End If
	If sDataURL <> "" Then
		mInfo.Put("DataURL", sDataURL)
	End If
	mMediaResults.Put(sKey, mInfo)
	mValues.Put(sKey, sRealName)
	mValidationErrors.Remove(sKey)
	If mReady Then Refresh
	If SubExists(mCallBack, mEventName & "_PropertyChange") Then CallSub3(mCallBack, mEventName & "_PropertyChange", sKey, sRealName)
	If SubExists(mCallBack, mEventName & "_Change") Then CallSub2(mCallBack, mEventName & "_Change", GetPropertyBag)
End Sub

'Returns the stored capture metadata Map for a capture row.
'<code>
'Dim mMedia As Map = Form.GetCaptureResult("photo")
'</code>
Public Sub GetCaptureResult(sKey As String) As Map
	If mMediaResults.ContainsKey(sKey) = False Then
		Dim mEmpty As Map
		mEmpty.Initialize
		Return mEmpty
	End If
	Return CopyMap(mMediaResults.Get(sKey))
End Sub

'Returns the data URL representation for a file, capture, signature, or image field.
'<code>
'Dim sDataUrl As String = Form.GetPropertyDataURL("sig")
'</code>
Public Sub GetPropertyDataURL(sKey As String) As String
	If mDefaults.ContainsKey(sKey) = False Then Return ""
	If mMediaResults.ContainsKey(sKey) Then
		Dim mMedia As Map = mMediaResults.Get(sKey)
		Dim sExisting As String = ValueAsString(mMedia.GetDefault("DataURL", "")).Trim
		If sExisting <> "" Then Return sExisting
		Dim sMime As String = ValueAsString(mMedia.GetDefault("MimeType", "")).ToLowerCase.Trim
		Dim sB64 As String = ValueAsString(mMedia.GetDefault("FileBase64", "")).Trim
		If sB64 <> "" Then
			sExisting = BuildDataURL(sMime, sB64)
			mMedia.Put("DataURL", sExisting)
			Return sExisting
		End If
		Dim sDir As String = ValueAsString(mMedia.GetDefault("Dir", "")).Trim
		Dim sFile As String = ValueAsString(mMedia.GetDefault("FileName", "")).Trim
		If sDir <> "" And sFile <> "" Then
			Try
				If sDir = "ContentDir" Or File.Exists(sDir, sFile) Then
					Dim inStream As InputStream = File.OpenInput(sDir, sFile)
					Dim outStream As OutputStream
					outStream.InitializeToBytesArray(0)
					File.Copy2(inStream, outStream)
					Dim abBytes() As Byte = outStream.ToBytesArray
					outStream.Close
					inStream.Close
					Dim su As StringUtils
					Dim sEncoded As String = su.EncodeBase64(abBytes)
					Dim sBuilt As String = BuildDataURL(sMime, sEncoded)
					mMedia.Put("FileBase64", sEncoded)
					mMedia.Put("FileSize", abBytes.Length)
					mMedia.Put("DataURL", sBuilt)
					Return sBuilt
				End If
			Catch
				If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.GetPropertyDataURL: " & LastException.Message)
			End Try
		End If
	End If
	If mControls.ContainsKey(sKey) Then
		Dim oCtrl As Object = mControls.Get(sKey)
		If oCtrl Is B4XDaisyAvatar Then
			Dim avCtrl As B4XDaisyAvatar = oCtrl
			Dim sAvUrl As String = avCtrl.DataURL
			If sAvUrl <> "" Then Return sAvUrl
		Else If oCtrl Is B4XDaisyFileInput Then
			Dim fiCtrl As B4XDaisyFileInput = oCtrl
			Dim sFiUrl As String = fiCtrl.DataURL
			If sFiUrl <> "" Then Return sFiUrl
		Else If oCtrl Is B4XDaisySignature Then
			Dim sigUrlCtrl As B4XDaisySignature = oCtrl
			Dim sSigUrl As String = sigUrlCtrl.DataURL
			If sSigUrl <> "" Then Return sSigUrl
		End If
	End If
	Dim sVal As String = ValueAsString(mValues.GetDefault(sKey, "")).Trim
	If sVal.ToLowerCase.StartsWith("data:") Then Return sVal
	Dim mItem As Map = GetItem(sKey)
	Dim sKind As String = ValueAsString(mItem.Get("Kind")).ToLowerCase
	If sKind = "avatar" Or sKind = "image" Then
		Dim mProps As Map = mItem.Get("Properties")
		Dim sSrc As String = sVal
		If mProps.IsInitialized Then sSrc = ValueAsString(mProps.GetDefault("propurl", sVal)).Trim
		If sSrc.ToLowerCase.StartsWith("data:") Then Return sSrc
		If sSrc <> "" And sSrc.StartsWith("http://") = False And sSrc.StartsWith("https://") = False Then
			Try
				Dim sResolved As String = B4XDaisyVariants.ResolveAssetImage(sSrc, "")
				If sResolved <> "" Then
					Return B4XDaisyVariants.BitmapToDataURL(xui.LoadBitmap(File.DirAssets, sResolved), "image/png")
				End If
			Catch
				If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.GetPropertyDataURL: " & LastException.Message)
			End Try
		End If
	End If
	Return ""
End Sub

'Sets a field's content from a data URL string.
'<code>
'Form.SetPropertyDataURL("sig", sDataUrl)
'</code>
Public Sub SetPropertyDataURL(sKey As String, sDataURL As String)
	If mDefaults.ContainsKey(sKey) = False Then Return
	Dim sTrim As String = ""
	If sDataURL <> Null Then sTrim = sDataURL.Trim
	Dim mItem As Map = GetItem(sKey)
	Dim sKind As String = ValueAsString(mItem.Get("Kind")).ToLowerCase
	If sKind = "avatar" Or sKind = "image" Then
		SetDefinitionProperty(sKey, "propurl", sTrim)
		SetPropertyValue(sKey, sTrim)
		Return
	End If
	If sKind = "signature" Then
		mValues.Put(sKey, sTrim)
		mValidationErrors.Remove(sKey)
		ClearPropertyError(sKey)
		If mControls.ContainsKey(sKey) Then
			Dim oSigCtrl As Object = mControls.Get(sKey)
			If oSigCtrl Is B4XDaisySignature Then
				Dim sigSetCtrl As B4XDaisySignature = oSigCtrl
				sigSetCtrl.DataURL = sTrim
				Return
			End If
		End If
		If mReady Then Refresh
		Return
	End If
	If sTrim = "" Then
		mMediaResults.Remove(sKey)
		mValues.Put(sKey, "")
		mValidationErrors.Remove(sKey)
		If mReady Then Refresh
		If SubExists(mCallBack, mEventName & "_PropertyChange") Then CallSub3(mCallBack, mEventName & "_PropertyChange", sKey, "")
		If SubExists(mCallBack, mEventName & "_Change") Then CallSub2(mCallBack, mEventName & "_Change", GetPropertyBag)
		Return
	End If
	Dim mParsed As Map = ParseDataURLParts(sTrim)
	Dim sMime As String = ValueAsString(mParsed.GetDefault("MimeType", "application/octet-stream"))
	Dim sB64 As String = ValueAsString(mParsed.GetDefault("FileBase64", ""))
	Dim lSize As Long = 0
	If sB64 <> "" Then
		Try
			Dim su As StringUtils
			Dim abDecoded() As Byte = su.DecodeBase64(sB64)
			lSize = abDecoded.Length
		Catch
			If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.SetPropertyDataURL: " & LastException.Message)
		End Try
	End If
	Dim sDisplayName As String = ValueAsString(mValues.GetDefault(sKey, "")).Trim
	If sDisplayName = "" Then sDisplayName = DefaultFileNameForMime(sMime)
	Dim mInfo As Map = CreateMap("FileName": sDisplayName, "RealName": sDisplayName, "MimeType": sMime, "FileBase64": sB64, "FileSize": lSize, "DataURL": BuildDataURL(sMime, sB64))
	SetCaptureResult(sKey, mInfo)
End Sub

Private Sub BuildDataURL(sMime As String, sBase64 As String) As String
	If sBase64 = Null Then Return ""
	Dim sB64 As String = sBase64.Trim
	If sB64 = "" Then Return ""
	If sB64.ToLowerCase.StartsWith("data:") Then Return sB64
	Dim sMimeClean As String = ""
	If sMime <> Null Then sMimeClean = sMime.ToLowerCase.Trim
	If sMimeClean = "" Then sMimeClean = "application/octet-stream"
	Return "data:" & sMimeClean & ";base64," & sB64
End Sub

Private Sub ParseDataURLParts(sDataURL As String) As Map
	Dim mRes As Map
	mRes.Initialize
	If sDataURL = Null Then Return mRes
	Dim sVal As String = sDataURL.Trim
	If sVal = "" Then Return mRes
	Dim sMimePart As String = ""
	Dim sB64Part As String = sVal
	If sVal.ToLowerCase.StartsWith("data:") Then
		Dim iB64Idx As Int = sVal.ToLowerCase.IndexOf(";base64,")
		If iB64Idx >= 5 Then
			sMimePart = sVal.SubString2(5, iB64Idx).ToLowerCase.Trim
			sB64Part = sVal.SubString(iB64Idx + 8).Trim
		Else
			Dim iCommaIdx As Int = sVal.IndexOf(",")
			If iCommaIdx >= 5 Then
				sMimePart = sVal.SubString2(5, iCommaIdx).ToLowerCase.Trim
				sB64Part = sVal.SubString(iCommaIdx + 1).Trim
			End If
		End If
	End If
	If sMimePart = "" Then sMimePart = "application/octet-stream"
	mRes.Put("MimeType", sMimePart)
	mRes.Put("FileBase64", sB64Part)
	Return mRes
End Sub

Private Sub DefaultFileNameForMime(sMime As String) As String
	Dim sLower As String = sMime.ToLowerCase.Trim
	Select Case sLower
		Case "application/pdf"
			Return "document.pdf"
		Case "text/plain"
			Return "document.txt"
		Case "text/csv"
			Return "data.csv"
		Case "application/json"
			Return "data.json"
		Case "image/png"
			Return "image.png"
		Case "image/jpeg"
			Return "image.jpg"
		Case "image/gif"
			Return "image.gif"
		Case "image/webp"
			Return "image.webp"
		Case "audio/mpeg", "audio/mp3"
			Return "audio.mp3"
		Case "audio/wav"
			Return "audio.wav"
		Case "video/mp4"
			Return "video.mp4"
		Case Else
			Return "file.bin"
	End Select
End Sub

'Replaces form definitions from a List of field definition Maps.
'<code>
'Form.SetPropertiesFromList(lstProps)
'</code>
Public Sub SetPropertiesFromList(lstProperties As List)
	Clear
	AddProperties(lstProperties)
End Sub

'Alias for SetPropertiesFromList.
'<code>
'Form.PropertyBagFromList(lstProps)
'</code>
Public Sub PropertyBagFromList(lstProperties As List)
	SetPropertiesFromList(lstProperties)
End Sub

'Loads form field definitions and values from a JSON string; returns True on success.
'<code>
'Dim bOk As Boolean = Form.PropertyBagFromJSON(sJson)
'</code>
Public Sub PropertyBagFromJSON(sContents As String) As Boolean
	Try
		Dim parser As JSONParser
		parser.Initialize(sContents)
		Dim definitions As List = parser.NextArray
		PropertyBagFromList(definitions)
		Return True
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.PropertyBagFromJSON: " & LastException.Message)
		Return False
	End Try
End Sub

'Updates values for existing fields from a JSON object string; returns True on success.
'<code>
'Dim bOk As Boolean = Form.SetPropertyBagFromJSON(sJson)
'</code>
Public Sub SetPropertyBagFromJSON(sContents As String) As Boolean
	Try
		Dim parser As JSONParser
		parser.Initialize(sContents)
		Dim values As Map = parser.NextObject
		SetPropertyBag(values)
		Return True
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.SetPropertyBagFromJSON: " & LastException.Message)
		Return False
	End Try
End Sub

'Loads form field definitions from a JSON file in DirAssets; returns True on success.
'<code>
'Dim bOk As Boolean = Form.PropertyBagFromAsset("form.json")
'</code>
Public Sub PropertyBagFromAsset(sAssetName As String) As Boolean
	Try
		Return PropertyBagFromJSON(File.ReadString(File.DirAssets, sAssetName))
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.PropertyBagFromAsset: " & LastException.Message)
		Return False
	End Try
End Sub

'Alias for PropertyBagFromAsset.
'<code>
'Dim bOk As Boolean = Form.LoadFromJSON("form.json")
'</code>
Public Sub LoadFromJSON(sAssetName As String) As Boolean
	Return PropertyBagFromAsset(sAssetName)
End Sub

'Alias for PropertyBagFromJSON.
'<code>
'Dim bOk As Boolean = Form.LoadFromJSONString(sJson)
'</code>
Public Sub LoadFromJSONString(sContents As String) As Boolean
	Return PropertyBagFromJSON(sContents)
End Sub

'Serializes all current field values as a JSON string.
'<code>
'Dim sJson As String = Form.GetPropertyBagAsJSON
'</code>
Public Sub GetPropertyBagAsJSON As String
	Dim generator As JSONGenerator
	generator.Initialize(GetPropertyBag)
	Return generator.ToString
End Sub

'Returns a List of all field type names supported by the form.
'<code>
'Dim lstTypes As List = Form.GetSupportedFieldTypes
'</code>
Public Sub GetSupportedFieldTypes As List
	Return Array("Dialer", "TextBox", "DatePicker", "DateTimePicker", "TimePicker", "ColorPicker", _
		"Password", "Number", "Telephone", "Email", "Label", "Link", "TextArea", "Select", "FileInput", "FileInputProgress", _
		"CamCorder", "Camera", "Microphone", "Avatar", "AvatarPlaceholder", "AvatarGroup", "Image", "Progress", "Range", "MultiRange", _
		"CheckBox", "Toggle", "RadialProgress", "Rating", "RadioGroup", "PlaceHolder", _
		"GroupSelect", "CheckBoxGroup", "ToggleGroup", "Filter", "Signature", "OTP", _
		"Segment", "Breadcrumbs", "Button", "PDFViewer", "ShineButton", "SvgIcon", "Swap", _
		"Alert", "Aura", "Badge", "Calendar", "CodeView", "Countdown", "InfoCard", "Divider")
End Sub

Private Sub AddDefinition(mItem As Map)
	Dim sKey As String = ValueAsString(mItem.Get("Key"))
	If sKey.Trim.Length = 0 Then Return
	Dim existing As Int = FindItemIndex(sKey)
	If existing >= 0 Then
		mItems.Set(existing, mItem)
	Else
		mItems.Add(mItem)
	End If
	Dim oValue As Object = mItem.Get("Default")
	mDefaults.Put(sKey, oValue)
	If mValues.ContainsKey(sKey) = False Then mValues.Put(sKey, oValue)
	RefreshIfReady
End Sub

Private Sub NormalizeOptions(oOptions As Object) As Map
	Dim result As Map
	result.Initialize
	If oOptions = Null Then Return result
	If oOptions Is Map Then
		Dim source As Map = oOptions
		For Each sMapKey As String In source.Keys
			result.Put(sMapKey, source.Get(sMapKey))
		Next
		Return result
	End If
	If oOptions Is List Then
		Dim options As List = oOptions
		For Each optionItem As Object In options
			If optionItem Is Map Then
				Dim optionMap As Map = optionItem
				Dim sOptionKey As String = ValueAsString(optionMap.GetDefault("Key", optionMap.GetDefault("id", optionMap.GetDefault("value", ""))))
				Dim sOptionText As String = ValueAsString(optionMap.GetDefault("Text", optionMap.GetDefault("text", optionMap.GetDefault("label", sOptionKey))))
				If sOptionKey <> "" Then result.Put(sOptionKey, sOptionText)
			Else
				Dim sListText As String = ValueAsString(optionItem)
				If sListText <> "" Then result.Put(sListText, sListText)
			End If
		Next
		Return result
	End If
	If oOptions <> Null And GetType(oOptions).StartsWith("[") Then
		Return NormalizeOptions(ValueAsList(oOptions))
	End If
	Dim sOptions As String = ValueAsString(oOptions).Trim
	If sOptions.Length = 0 Then Return result
	If sOptions.StartsWith("{") Then
		Try
			Dim parser As JSONParser
			parser.Initialize(sOptions)
			Dim parsed As Map = parser.NextObject
			For Each sJsonKey As String In parsed.Keys
				result.Put(sJsonKey, parsed.Get(sJsonKey))
			Next
		Catch
			If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.NormalizeOptions: " & LastException.Message)
		End Try
		Return result
	End If
	sOptions = sOptions.Replace("|", ";").Replace("<br/>", ";").Replace("<br>", ";").Replace(CRLF, ";")
	For Each pair As String In Regex.Split(";", sOptions)
		Dim separator As Int = pair.IndexOf(":")
		If separator < 0 Then separator = pair.IndexOf("=")
		If separator < 0 Then
			Dim sEntryText As String = pair.Trim
			If sEntryText <> "" Then result.Put(sEntryText, sEntryText)
		Else
			Dim sPairKey As String = pair.SubString2(0, separator).Trim
			Dim sPairText As String = pair.SubString(separator + 1).Trim
			If sPairKey <> "" Then result.Put(sPairKey, sPairText)
		End If
	Next
	Return result
End Sub

Private Sub CopyMap(mSource As Map) As Map
	Dim result As Map
	result.Initialize
	If mSource.IsInitialized = False Then Return result
	For Each sKey As String In mSource.Keys
		result.Put(sKey, mSource.Get(sKey))
	Next
	Return result
End Sub

'Updates values for multiple existing keys from a Map.
'<code>
'Form.SetPropertyBag(CreateMap("email": "a@b.com", "remember": True))
'</code>
Public Sub SetPropertyBag(mNewValues As Map)
	If mNewValues.IsInitialized = False Then Return
	Dim bNeedsRefresh As Boolean = False
	For Each sKey As String In mNewValues.Keys
		If mDefaults.ContainsKey(sKey) Then
			Dim oVal As Object = mNewValues.Get(sKey)
			mValues.Put(sKey, oVal)
			Dim bHadError As Boolean = mValidationErrors.ContainsKey(sKey)
			mValidationErrors.Remove(sKey)
			If bHadError Then ClearPropertyError(sKey)
			If mReady And mControls.ContainsKey(sKey) Then
				If ApplyValueToControl(sKey, oVal) = False Then bNeedsRefresh = True
			End If
		End If
	Next
	If bNeedsRefresh Then RefreshIfReady
End Sub

'Resets all fields to defaults and applies values from the provided Map.
'<code>
'Form.ReplacePropertyBag(mRecord)
'</code>
Public Sub ReplacePropertyBag(mNewValues As Map)
	BeginUpdate
	Reset
	SetPropertyBag(mNewValues)
	EndUpdate
End Sub

'Reads all live controls and returns a Map of key-to-value pairs.
'<code>
'Dim mValues As Map = Form.GetPropertyBag
'</code>
Public Sub GetPropertyBag As Map
	ReadValuesFromControls
	Dim result As Map
	result.Initialize
	For Each sKey As String In mValues.Keys
		result.Put(sKey, mValues.Get(sKey))
	Next
	Return result
End Sub

'Resets all field values to their defaults and clears validation errors.
'<code>
'Form.Reset
'</code>
Public Sub Reset
	Dim bHadMedia As Boolean = (mMediaResults.Size > 0 Or mUploadStates.Size > 0)
	mValues.Initialize
	For Each sKey As String In mDefaults.Keys
		mValues.Put(sKey, mDefaults.Get(sKey))
	Next
	mMediaResults.Clear
	mUploadStates.Clear
	ClearValidationErrors
	If mReady = False Then Return
	Dim bNeedsRefresh As Boolean = bHadMedia
	If bNeedsRefresh = False Then
		For Each sKey As String In mValues.Keys
			If mControls.ContainsKey(sKey) Then
				If ApplyValueToControl(sKey, mValues.Get(sKey)) = False Then bNeedsRefresh = True
			End If
		Next
	End If
	If bNeedsRefresh Then RefreshIfReady
End Sub

'Removes all field definitions, values, controls, and validation errors from the form.
'<code>
'Form.Clear
'</code>
Public Sub Clear
	CleanupDynamicControls
	mItems.Clear
	mValues.Clear
	mDefaults.Clear
	mValidationErrors.Clear
	mControls.Clear
	mRowHeights.Clear
	mAuxControls.Clear
	mMediaResults.Clear
	mUploadStates.Clear
	mFocusedKey = ""
	Dim vEmpty As B4XView
	mFocusedView = vEmpty
	If mReady Then Refresh
End Sub

Private Sub CleanupDynamicControls
	For Each oCtrl As Object In mControls.Values
		If oCtrl Is B4XDaisyCountdown Then
			Dim cdStopCtrl As B4XDaisyCountdown = oCtrl
			cdStopCtrl.Stop
		Else If oCtrl Is B4XDaisyAura Then
			Dim auraRelCtrl As B4XDaisyAura = oCtrl
			auraRelCtrl.Release
		End If
	Next
End Sub

'Rebuilds and re-lays out all visible form rows and bottom action buttons.
'<code>
'Form.Refresh
'</code>
Public Sub Refresh
	If mBase.IsInitialized = False Then Return
	If mReady = False Then InitializeBase
	If mRows.IsInitialized = False Then Return
	Dim iPrevScroll As Int = 0
	If mScroll.IsInitialized Then iPrevScroll = mScroll.ScrollPosition
	mUpdating = True
	CleanupDynamicControls
	ApplySurfaceBackground
	mRows.RemoveAllViews
	mControls.Clear
	mRowHeights.Clear
	mAuxControls.Clear
	mLastBuiltWidth = Max(1dip, mBase.Width)
	Dim iPadPx As Int = Max(0, mHorizontalPadding) * 1dip
	Dim iAvailW As Int = Max(1dip, mScroll.Width - (iPadPx * 2))
	If mMaxContentWidth > 0 Then
		mRowWidth = Min(iAvailW, mMaxContentWidth * 1dip)
	Else
		mRowWidth = iAvailW
	End If
	mRowLeft = iPadPx + Max(0, (iAvailW - mRowWidth) / 2)
	mItemsHeight = iPadPx
	For i = 0 To mItems.Size - 1
		Dim item As Map = mItems.Get(i)
		Dim sKind As String = item.Get("Kind")
		Dim bLayoutOnly As Boolean = (sKind = "section" Or sKind = "divider")
		Dim itemProps As Map
		If item.ContainsKey("Properties") And (item.Get("Properties") Is Map) Then
			itemProps = item.Get("Properties")
			If ValueAsBoolean(itemProps.GetDefault("propvisible", True)) = False Then Continue
		Else
			itemProps.Initialize
		End If
		If sKind = "section" And mQuery.Trim.Length > 0 And SectionHasMatch(i) = False Then Continue
		If sKind <> "section" And IsSearchMatch(item) = False Then Continue
		Dim iViewStart As Int = mRows.NumberOfViews
		item.Put("Top", mItemsHeight)
		Select Case sKind
			Case "section"
				AddSectionRow(item)
			Case "divider"
				AddDividerRow(item)
			Case "calendar"
				AddCalendarRow(item)
			Case "text", "textbox", "password", "number", "telephone", "datepicker", "datetimepicker", "timepicker", "colorpicker", "textarea", "dialer"
				AddInputRow(item)
			Case "select"
				AddSelectRow(item)
			Case "toggle"
				AddToggleRow(item)
			Case "checkbox"
				AddCheckboxRow(item)
			Case "radiogroup", "checkboxgroup", "togglegroup", "groupselect", "filter"
				AddGroupRow(item)
			Case "range"
				AddRangeRow(item)
			Case "multirange", "dualrange"
				AddMultiRangeRow(item)
			Case "rating"
				AddRatingRow(item)
			Case "signature"
				AddSignatureRow(item)
			Case "otp", "inputotp"
				AddOTPRow(item)
			Case "segment"
				AddSegmentRow(item)
			Case "breadcrumbs"
				AddBreadcrumbsRow(item)
			Case "button", "actionbutton"
				AddButtonRow(item)
			Case "pdfviewer", "pdfview", "pdf"
				AddPDFViewRow(item)
			Case "shinebutton"
				AddShineButtonRow(item)
			Case "svgicon", "icon"
				AddSvgIconRow(item)
			Case "swap"
				AddSwapRow(item)
			Case "alert"
				AddAlertRow(item)
			Case "aura"
				AddAuraRow(item)
			Case "badge"
				AddBadgeRow(item)
			Case "codeview", "code"
				AddCodeViewRow(item)
			Case "countdown"
				AddCountdownRow(item)
			Case "infocard"
				AddInfoCardRow(item)
			Case "progress", "radialprogress"
				AddProgressRow(item)
			Case "fileinput"
				AddFileRow(item)
			Case "fileinputprogress", "camera", "camcorder", "microphone"
				AddCaptureRow(item)
			Case "avatar", "avatarplaceholder", "avatargroup", "image"
				AddImageRow(item)
			Case "label", "email", "link", "placeholder"
				If sKind = "email" Or sKind = "link" Then
					AddLinkRow(item)
				Else
					AddValueRow(item)
				End If
			Case Else
				AddValueRow(item)
		End Select
		If bLayoutOnly = False Then
			Dim bEnabled As Boolean = ValueAsBoolean(itemProps.GetDefault("propenabled", True))
			If ValueAsBoolean(itemProps.GetDefault("propreadonly", False)) And sKind <> "rating" And IsInputFieldType(sKind) = False Then bEnabled = False
			SetAddedViewsEnabled(iViewStart, bEnabled)
			ApplyEnabledToControl(item, bEnabled)
		End If
	Next
	AppendBottomActions
	Dim iBotPadPx As Int = Max(0, mHorizontalPadding) * 1dip
	mRows.Height = Max(mItemsHeight + iBotPadPx, mScroll.Height)
	EnforceScrollClipping
	If mScroll.IsInitialized Then
		Dim iMaxScroll As Int = Max(0, mRows.Height - mScroll.Height)
		mScroll.ScrollPosition = Max(0, Min(iPrevScroll, iMaxScroll))
	End If
	For Each sErrKey As String In mValidationErrors.Keys
		ShowPropertyError(sErrKey, ValueAsString(mValidationErrors.Get(sErrKey)))
	Next
	mUpdating = False
End Sub

Private Sub EnforceScrollClipping
	#If B4A
	Try
		If mRows.IsInitialized Then
			Dim joRows As JavaObject = mRows
			joRows.RunMethod("setClipChildren", Array(True))
			joRows.RunMethod("setClipToPadding", Array(True))
		End If
		If mScroll.IsInitialized Then
			Dim joScroll As JavaObject = mScroll
			joScroll.RunMethod("setClipChildren", Array(True))
			joScroll.RunMethod("setClipToPadding", Array(True))
			Dim ovp As JavaObject
			ovp.InitializeStatic("android.view.ViewOutlineProvider")
			joScroll.RunMethod("setOutlineProvider", Array(ovp.GetField("BOUNDS")))
			joScroll.RunMethod("setClipToOutline", Array(True))
		End If
		If mBase.IsInitialized Then
			Dim joBase As JavaObject = mBase
			joBase.RunMethod("setClipChildren", Array(True))
		End If
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.EnforceScrollClipping: " & LastException.Message)
	End Try
	#End If
End Sub

Private Sub IsInputFieldType(sKind As String) As Boolean
	Select Case sKind
		Case "text", "textbox", "password", "number", "telephone", "datepicker", "datetimepicker", "timepicker", "colorpicker", "textarea", "dialer", "otp", "inputotp"
			Return True
	End Select
	Return False
End Sub

Private Sub SetAddedViewsEnabled(iStart As Int, bEnabled As Boolean)
	For i = iStart To mRows.NumberOfViews - 1
		mRows.GetView(i).Enabled = bEnabled
	Next
End Sub

Private Sub ApplyEnabledToControl(mItem As Map, bEnabled As Boolean)
	Dim sKey As String = mItem.Get("Key")
	If mControls.ContainsKey(sKey) = False Then Return
	Select Case mItem.Get("Kind")
		Case "text", "textbox", "password", "number", "telephone", "datepicker", "datetimepicker", "timepicker", "colorpicker", "textarea", "dialer"
			Dim input As B4XDaisyInput = mControls.Get(sKey)
			input.Enabled = bEnabled
		Case "toggle"
			Dim toggle As B4XDaisyToggle = mControls.Get(sKey)
			toggle.Enabled = bEnabled
		Case "checkbox"
			Dim checkbox As B4XDaisyCheckbox = mControls.Get(sKey)
			checkbox.Enabled = bEnabled
		Case "select"
			Dim selectControl As B4XDaisySelect = mControls.Get(sKey)
			selectControl.Enabled = bEnabled
		Case "range"
			Dim rangeControl As B4XDaisyRange = mControls.Get(sKey)
			rangeControl.Enabled = bEnabled
		Case "multirange", "dualrange"
			Dim dualRangeControl As B4XDaisyDualRange = mControls.Get(sKey)
			dualRangeControl.Enabled = bEnabled
		Case "filter"
			Dim filterControl As B4XDaisyFilter = mControls.Get(sKey)
			filterControl.Enabled = bEnabled
		Case "rating"
			Dim ratingControl As B4XDaisyRating = mControls.Get(sKey)
			ratingControl.Enabled = bEnabled
		Case "fileinput"
			Dim fileControl As B4XDaisyFileInput = mControls.Get(sKey)
			fileControl.Enabled = bEnabled
		Case "fileinputprogress", "camera", "camcorder", "microphone"
			Dim btnControl As B4XDaisyButton = mControls.Get(sKey)
			btnControl.Enabled = bEnabled
		Case "email", "link"
			Dim linkControl As B4XDaisyText = mControls.Get(sKey)
			linkControl.Enabled = bEnabled
		Case "signature"
			Dim sigControl As B4XDaisySignature = mControls.Get(sKey)
			sigControl.PadEnabled = bEnabled
		Case "otp", "inputotp"
			Dim otpControl As B4XDaisyOTP = mControls.Get(sKey)
			otpControl.Enabled = bEnabled
		Case "segment"
			Dim segEnableCtrl As B4XDaisySegment = mControls.Get(sKey)
			segEnableCtrl.Disabled = Not(bEnabled)
		Case "breadcrumbs"
			Dim bcEnableCtrl As B4XDaisyBreadcrumbs = mControls.Get(sKey)
			bcEnableCtrl.Enabled = bEnabled
		Case "button", "actionbutton"
			Dim btnEnableCtrl As B4XDaisyButton = mControls.Get(sKey)
			btnEnableCtrl.Enabled = bEnabled
		Case "shinebutton"
			Dim shineEnableCtrl As B4XDaisyShineButton = mControls.Get(sKey)
			If shineEnableCtrl.mBase.IsInitialized Then shineEnableCtrl.mBase.Enabled = bEnabled
		Case "svgicon", "icon"
			Dim svgEnableCtrl As B4XDaisySvgIcon = mControls.Get(sKey)
			svgEnableCtrl.Clickable = bEnabled
		Case "badge"
			Dim badgeEnableCtrl As B4XDaisyBadge = mControls.Get(sKey)
			badgeEnableCtrl.Clickable = bEnabled
		Case "infocard"
			Dim infoEnableCtrl As B4XDaisyInfoCard = mControls.Get(sKey)
			infoEnableCtrl.Enabled = bEnabled
		Case "radiogroup"
			Dim radioGroupEnableCtrl As B4XDaisyRadioGroup = mControls.Get(sKey)
			radioGroupEnableCtrl.Enabled = bEnabled
		Case "checkboxgroup"
			Dim checkboxGroupEnableCtrl As B4XDaisyCheckboxGroup = mControls.Get(sKey)
			checkboxGroupEnableCtrl.Enabled = bEnabled
		Case "togglegroup"
			Dim toggleGroupEnableCtrl As B4XDaisyToggleGroup = mControls.Get(sKey)
			toggleGroupEnableCtrl.Enabled = bEnabled
		Case "groupselect"
			Dim badgeGroupEnableCtrl As B4XDaisyBadgeGroupSelect = mControls.Get(sKey)
			badgeGroupEnableCtrl.Enabled = bEnabled
		Case "calendar"
			Dim calEnableCtrl As B4XDaisyCalendar = mControls.Get(sKey)
			If calEnableCtrl.mBase.IsInitialized Then
				calEnableCtrl.mBase.Enabled = bEnabled
				If bEnabled Then calEnableCtrl.mBase.Alpha = 1.0 Else calEnableCtrl.mBase.Alpha = 0.5
			End If
	End Select
End Sub

Private Sub RefreshIfReady
	If mUpdateDepth > 0 Then
		mPendingRefresh = True
		Return
	End If
	If mReady Then Refresh
End Sub

Private Sub GetItemProperties(mItem As Map) As Map
	If mItem.IsInitialized And mItem.ContainsKey("Properties") And (mItem.Get("Properties") Is Map) Then
		Return mItem.Get("Properties")
	End If
	Dim mEmpty As Map
	mEmpty.Initialize
	Return mEmpty
End Sub

Private Sub ApplyValueToControl(sKey As String, oValue As Object) As Boolean
	If mControls.ContainsKey(sKey) = False Then Return False
	Dim mItem As Map = GetItem(sKey)
	Dim sKind As String = ValueAsString(mItem.Get("Kind"))
	Dim oCtrl As Object = mControls.Get(sKey)
	Dim bPrevUpdating As Boolean = mUpdating
	mUpdating = True
	Dim bApplied As Boolean = True
	Try
		Select Case sKind
			Case "text", "textbox", "password", "number", "telephone", "datetimepicker", "colorpicker", "textarea", "dialer"
				Dim inpCtrl As B4XDaisyInput = oCtrl
				inpCtrl.Text = ValueAsString(oValue)
			Case "datepicker"
				Dim mDPProps As Map = GetItemProperties(mItem)
				Dim sDPValFmt As String = ValueAsString(mDPProps.GetDefault("propdateformat", "yyyy-MM-dd"))
				Dim sDPDispFmt As String = ValueAsString(mDPProps.GetDefault("propdisplayformat", "")).Trim
				If sDPDispFmt.Length = 0 Then sDPDispFmt = sDPValFmt
				Dim dpInput As B4XDaisyInput = oCtrl
				dpInput.Text = ConvertFormDateText(ValueAsString(oValue), sDPValFmt, sDPDispFmt)
			Case "timepicker"
				Dim mTPProps As Map = GetItemProperties(mItem)
				Dim sTPValFmt As String = ValueAsString(mTPProps.GetDefault("propdateformat", "HH:mm"))
				If sTPValFmt.Trim.Length = 0 Then sTPValFmt = "HH:mm"
				Dim sTPDispFmt As String = ValueAsString(mTPProps.GetDefault("propdisplayformat", "HH:mm"))
				If sTPDispFmt.Trim.Length = 0 Then sTPDispFmt = sTPValFmt
				Dim tpInput As B4XDaisyInput = oCtrl
				tpInput.Text = ConvertFormTimeText(ValueAsString(oValue), sTPValFmt, sTPDispFmt)
			Case "calendar"
				Dim calValSetCtrl As B4XDaisyCalendar = oCtrl
				Dim mCalSetProps As Map = GetItemProperties(mItem)
				Dim sCalSetFmt As String = ValueAsString(mCalSetProps.GetDefault("propdateformat", "yyyy-MM-dd"))
				calValSetCtrl.SetDate(ParseFormDateTick(ValueAsString(oValue), sCalSetFmt))
			Case "toggle"
				Dim togCtrl As B4XDaisyToggle = oCtrl
				togCtrl.Checked = ValueAsBoolean(oValue)
			Case "checkbox"
				Dim chkCtrl As B4XDaisyCheckbox = oCtrl
				chkCtrl.Checked = ValueAsBoolean(oValue)
			Case "select"
				Dim selCtrl As B4XDaisySelect = oCtrl
				selCtrl.Value = ValueAsString(oValue)
			Case "range"
				Dim rngCtrl As B4XDaisyRange = oCtrl
				rngCtrl.Value = ValueAsInt(oValue)
			Case "multirange", "dualrange"
				Dim dualCtrl As B4XDaisyDualRange = oCtrl
				Dim aiPair() As Int = ParseMultiRangePair(oValue, ValueAsInt(mItem.Get("Min")), ValueAsInt(mItem.Get("Max")))
				dualCtrl.setValues(aiPair(0), aiPair(1))
			Case "radiogroup"
				Dim radCtrl As B4XDaisyRadioGroup = oCtrl
				radCtrl.Checked = ValueAsString(oValue)
			Case "checkboxgroup"
				Dim chkGrpCtrl As B4XDaisyCheckboxGroup = oCtrl
				chkGrpCtrl.Checked = ValueAsString(oValue)
			Case "togglegroup"
				Dim togGrpCtrl As B4XDaisyToggleGroup = oCtrl
				togGrpCtrl.Checked = ValueAsString(oValue)
			Case "groupselect"
				Dim bgGrpCtrl As B4XDaisyBadgeGroupSelect = oCtrl
				bgGrpCtrl.Selected = ValueAsString(oValue)
			Case "filter"
				Dim fltCtrl As B4XDaisyFilter = oCtrl
				Dim iFltOldH As Int = fltCtrl.mBase.Height
				fltCtrl.Checked = ValueAsString(oValue)
				AdjustRowHeightDelta(fltCtrl.mBase, iFltOldH, Max(48dip, fltCtrl.mBase.Height))
			Case "rating"
				Dim ratCtrl As B4XDaisyRating = oCtrl
				ratCtrl.Value = ValueAsFloat(oValue)
			Case "signature"
				Dim sigCtrl As B4XDaisySignature = oCtrl
				sigCtrl.DataURL = ValueAsString(oValue)
			Case "otp", "inputotp"
				Dim otpCtrl As B4XDaisyOTP = oCtrl
				otpCtrl.Value = ValueAsString(oValue)
			Case "segment"
				Dim segCtrl As B4XDaisySegment = oCtrl
				segCtrl.SetValue(ValueAsString(oValue))
			Case "shinebutton"
				Dim shineCtrl As B4XDaisyShineButton = oCtrl
				shineCtrl.Checked = ValueAsBoolean(oValue)
			Case "swap"
				Dim swapCtrl As B4XDaisySwap = oCtrl
				If oValue Is Boolean Then
					swapCtrl.Checked = oValue
				Else
					Dim sSwap As String = ValueAsString(oValue).ToLowerCase.Trim
					If sSwap = "true" Or sSwap = "1" Or sSwap = "on" Then
						swapCtrl.State = "on"
					Else If sSwap = "indeterminate" Then
						swapCtrl.State = "indeterminate"
					Else
						swapCtrl.State = "off"
					End If
				End If
			Case "badge"
				Dim badgeCtrl As B4XDaisyBadge = oCtrl
				If badgeCtrl.Toggle Then
					badgeCtrl.Checked = ValueAsBoolean(oValue)
				Else
					badgeCtrl.Text = ValueAsString(oValue)
				End If
			Case "progress"
				Dim progCtrl As B4XDaisyProgress = oCtrl
				progCtrl.Value = ValueAsFloat(oValue)
			Case "radialprogress"
				Dim radProgCtrl As B4XDaisyRadialProgress = oCtrl
				radProgCtrl.Value = ValueAsInt(oValue)
			Case "fileinput"
				Dim fileCtrl As B4XDaisyFileInput = oCtrl
				fileCtrl.FileName = ValueAsString(oValue)
			Case "alert"
				Dim alertCtrl As B4XDaisyAlert = oCtrl
				Dim iAlertOldH As Int = alertCtrl.mBase.Height
				alertCtrl.Text = ValueAsString(oValue)
				AdjustRowHeightDelta(alertCtrl.mBase, iAlertOldH, Max(48dip, alertCtrl.GetComputedHeight))
			Case "codeview", "code"
				Dim codeCtrl As B4XDaisyCodeView = oCtrl
				Dim iCodeOldH As Int = codeCtrl.mBase.Height
				codeCtrl.Code = ValueAsString(oValue)
				AdjustRowHeightDelta(codeCtrl.mBase, iCodeOldH, Max(1dip, codeCtrl.GetComputedHeight))
			Case "countdown"
				Dim cdCtrl As B4XDaisyCountdown = oCtrl
				cdCtrl.TargetDate = ValueAsString(oValue)
			Case "infocard"
				Dim infoCtrl As B4XDaisyInfoCard = oCtrl
				infoCtrl.Value = ValueAsString(oValue)
			Case "breadcrumbs"
				Dim bcCtrl As B4XDaisyBreadcrumbs = oCtrl
				bcCtrl.CurrentIndex = ValueAsInt(oValue)
			Case "email", "link"
				Dim linkCtrl As B4XDaisyText = oCtrl
				Dim sDisplay As String = ValueAsString(oValue)
				Dim sUrl As String = sDisplay
				If sKind = "email" And sUrl.Length > 0 And sUrl.ToLowerCase.StartsWith("mailto:") = False Then sUrl = "mailto:" & sUrl
				linkCtrl.Text = sDisplay
				linkCtrl.Url = sUrl
			Case "label", "placeholder"
				If oCtrl Is B4XView Then
					Dim lblVal As B4XView = oCtrl
					lblVal.Text = ValueAsString(mItem.Get("Title")) & CRLF & ValueAsString(oValue)
				Else
					bApplied = False
				End If
			Case Else
				bApplied = False
		End Select
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.ApplyValueToControl: " & LastException.Message)
		bApplied = False
	End Try
	mUpdating = bPrevUpdating
	Return bApplied
End Sub

Private Sub ApplyReadOnlyToControl(sKey As String, bReadOnly As Boolean) As Boolean
	Dim mItem As Map = GetItem(sKey)
	Dim sKind As String = ValueAsString(mItem.Get("Kind"))
	Dim oCtrl As Object = mControls.Get(sKey)
	Select Case sKind
		Case "text", "textbox", "password", "number", "telephone", "datepicker", "datetimepicker", "timepicker", "colorpicker", "textarea", "dialer"
			Dim inpCtrl As B4XDaisyInput = oCtrl
			inpCtrl.ReadOnly = bReadOnly
			Return True
		Case "rating"
			Dim ratCtrl As B4XDaisyRating = oCtrl
			ratCtrl.ReadOnly = bReadOnly
			Return True
		Case "otp", "inputotp"
			Dim otpCtrl As B4XDaisyOTP = oCtrl
			otpCtrl.ReadOnly = bReadOnly
			Return True
		Case "calendar"
			Dim calRoCtrl As B4XDaisyCalendar = oCtrl
			If calRoCtrl.mBase.IsInitialized Then
				Dim mCalRoProps As Map = GetItemProperties(mItem)
				Dim bCalRoEnabled As Boolean = ValueAsBoolean(mCalRoProps.GetDefault("propenabled", True))
				calRoCtrl.mBase.Enabled = bCalRoEnabled And Not(bReadOnly)
				If calRoCtrl.mBase.Enabled Then calRoCtrl.mBase.Alpha = 1.0 Else calRoCtrl.mBase.Alpha = 0.5
			End If
			Return True
	End Select
	Return False
End Sub

Private Sub ApplyRequiredToControl(sKey As String, bRequired As Boolean) As Boolean
	Dim mItem As Map = GetItem(sKey)
	Dim sKind As String = ValueAsString(mItem.Get("Kind"))
	Dim oCtrl As Object = mControls.Get(sKey)
	Select Case sKind
		Case "text", "textbox", "password", "number", "telephone", "datepicker", "datetimepicker", "timepicker", "colorpicker", "textarea", "dialer"
			Dim inpCtrl As B4XDaisyInput = oCtrl
			inpCtrl.Required = bRequired
			Return True
		Case "toggle"
			Dim togCtrl As B4XDaisyToggle = oCtrl
			togCtrl.Required = bRequired
			Return True
		Case "checkbox"
			Dim chkCtrl As B4XDaisyCheckbox = oCtrl
			chkCtrl.Required = bRequired
			Return True
		Case "select"
			Dim selCtrl As B4XDaisySelect = oCtrl
			selCtrl.Required = bRequired
			Return True
		Case "range"
			Dim rngCtrl As B4XDaisyRange = oCtrl
			rngCtrl.Required = bRequired
			Return True
		Case "multirange", "dualrange"
			Dim dualCtrl As B4XDaisyDualRange = oCtrl
			dualCtrl.Required = bRequired
			Return True
		Case "radiogroup"
			Dim radCtrl As B4XDaisyRadioGroup = oCtrl
			radCtrl.Required = bRequired
			Return True
		Case "checkboxgroup"
			Dim chkGrpCtrl As B4XDaisyCheckboxGroup = oCtrl
			chkGrpCtrl.Required = bRequired
			Return True
		Case "togglegroup"
			Dim togGrpCtrl As B4XDaisyToggleGroup = oCtrl
			togGrpCtrl.Required = bRequired
			Return True
		Case "groupselect"
			Dim bgGrpCtrl As B4XDaisyBadgeGroupSelect = oCtrl
			bgGrpCtrl.Required = bRequired
			Return True
		Case "rating"
			Dim ratCtrl As B4XDaisyRating = oCtrl
			ratCtrl.Required = bRequired
			Return True
		Case "fileinput"
			Dim fileCtrl As B4XDaisyFileInput = oCtrl
			fileCtrl.Required = bRequired
			Return True
		Case "signature"
			Dim sigCtrl As B4XDaisySignature = oCtrl
			sigCtrl.Required = bRequired
			Return True
		Case "otp", "inputotp"
			Dim otpCtrl As B4XDaisyOTP = oCtrl
			otpCtrl.Required = bRequired
			Return True
		Case "calendar"
			Return True
	End Select
	Return False
End Sub

Private Sub ApplyPlaceholderToControl(sKey As String, sPlaceholder As String) As Boolean
	Dim mItem As Map = GetItem(sKey)
	Dim sKind As String = ValueAsString(mItem.Get("Kind"))
	Dim oCtrl As Object = mControls.Get(sKey)
	Select Case sKind
		Case "text", "textbox", "password", "number", "telephone", "datepicker", "datetimepicker", "timepicker", "colorpicker", "textarea", "dialer"
			Dim inpCtrl As B4XDaisyInput = oCtrl
			inpCtrl.Placeholder = sPlaceholder
			Return True
		Case "select"
			Dim selCtrl As B4XDaisySelect = oCtrl
			selCtrl.Placeholder = sPlaceholder
			Return True
	End Select
	Return False
End Sub

Private Sub ApplyRangeBoundsToControl(sKey As String) As Boolean
	Dim mItem As Map = GetItem(sKey)
	Dim sKind As String = ValueAsString(mItem.Get("Kind"))
	Dim oCtrl As Object = mControls.Get(sKey)
	Dim iMin As Int = ValueAsInt(mItem.Get("Min"))
	Dim iMax As Int = ValueAsInt(mItem.Get("Max"))
	Dim iStep As Int = Max(1, ValueAsInt(mItem.Get("Step")))
	Select Case sKind
		Case "dialer", "number"
			Dim inpCtrl As B4XDaisyInput = oCtrl
			inpCtrl.MinValue = iMin
			inpCtrl.MaxValue = iMax
			inpCtrl.StepValue = iStep
			Return True
		Case "range"
			Dim rngCtrl As B4XDaisyRange = oCtrl
			rngCtrl.MinValue = iMin
			rngCtrl.MaxValue = iMax
			rngCtrl.StepValue = iStep
			Return True
		Case "multirange", "dualrange"
			Dim dualCtrl As B4XDaisyDualRange = oCtrl
			dualCtrl.MinValue = iMin
			dualCtrl.MaxValue = iMax
			dualCtrl.StepValue = iStep
			Return True
		Case "progress"
			Dim progCtrl As B4XDaisyProgress = oCtrl
			progCtrl.MaxValue = Max(1, iMax)
			Return True
		Case "radialprogress"
			Dim radProgCtrl As B4XDaisyRadialProgress = oCtrl
			radProgCtrl.MaxValue = Max(1, iMax)
			Return True
		Case "rating"
			Dim ratCtrl As B4XDaisyRating = oCtrl
			ratCtrl.MaxValue = Max(1, iMax)
			Return True
	End Select
	Return False
End Sub

Private Sub SetDefinitionPropertyAndRefresh(sKey As String, sProperty As String, oValue As Object)
	SetDefinitionProperty(sKey, sProperty, oValue)
	If mReady And mControls.ContainsKey(sKey) Then
		If ApplyDefinitionPropertyToControl(sKey, sProperty, oValue) Then Return
	End If
	RefreshIfReady
End Sub

Private Sub ApplyDefinitionPropertyToControl(sKey As String, sProperty As String, oValue As Object) As Boolean
	If mControls.ContainsKey(sKey) = False Then Return False
	Dim mItem As Map = GetItem(sKey)
	Dim sKind As String = ValueAsString(mItem.Get("Kind"))
	Dim oCtrl As Object = mControls.Get(sKey)
	Try
		Select Case sKind
			Case "infocard"
				Return ApplyInfoCardDefinitionProp(mItem, oCtrl, sProperty, oValue)
			Case "calendar"
				Return ApplyCalendarDefinitionProp(mItem, oCtrl, sProperty, oValue)
			Case "text", "textbox", "password", "number", "telephone", "datepicker", "datetimepicker", "timepicker", "colorpicker", "textarea", "dialer"
				Return ApplyInputDefinitionProp(sKind, mItem, oCtrl, sProperty, oValue)
			Case "otp", "inputotp"
				Return ApplyOTPDefinitionProp(oCtrl, sProperty, oValue)
			Case "signature"
				Return ApplySignatureDefinitionProp(mItem, oCtrl, sProperty, oValue)
			Case "select"
				Dim selCtrl As B4XDaisySelect = oCtrl
				Select Case sProperty
					Case "Title"
						selCtrl.LabelAbove = ValueAsString(oValue)
						Return True
					Case "Hint"
						selCtrl.HintText = ValueAsString(oValue)
						Return True
					Case "propsize"
						selCtrl.Size = ValueAsString(oValue)
						Return True
					Case "propbgcolor"
						Dim iSelBg As Int = ResolvePropColorInt(ValueAsString(oValue), False)
						If iSelBg <> 0 Then
							selCtrl.BackgroundColor = iSelBg
							Return True
						End If
				End Select
			Case "range"
				Dim rngCtrl As B4XDaisyRange = oCtrl
				Select Case sProperty
					Case "Title"
						rngCtrl.LabelAbove = ValueAsString(oValue)
						Return True
					Case "Hint"
						rngCtrl.HintText = ValueAsString(oValue)
						Return True
					Case "propsize"
						rngCtrl.Size = ValueAsString(oValue)
						Return True
				End Select
			Case "multirange", "dualrange"
				Dim dualCtrl As B4XDaisyDualRange = oCtrl
				Select Case sProperty
					Case "Title"
						dualCtrl.LabelAbove = ValueAsString(oValue)
						Return True
					Case "Hint"
						dualCtrl.HintText = ValueAsString(oValue)
						Return True
					Case "propsize"
						dualCtrl.Size = ValueAsString(oValue)
						Return True
				End Select
			Case "rating"
				Dim ratCtrl As B4XDaisyRating = oCtrl
				Select Case sProperty
					Case "Title"
						ratCtrl.LabelAbove = ValueAsString(oValue)
						Return True
					Case "Hint"
						ratCtrl.HintText = ValueAsString(oValue)
						Return True
					Case "propsize"
						ratCtrl.Size = ValueAsString(oValue)
						Return True
					Case "propshape"
						ratCtrl.IconStyle = ValueAsString(oValue)
						Return True
				End Select
			Case "toggle"
				Dim togCtrl As B4XDaisyToggle = oCtrl
				Select Case sProperty
					Case "Title"
						togCtrl.Text = ValueAsString(oValue)
						Return True
					Case "propsize"
						togCtrl.Size = ValueAsString(oValue)
						Return True
				End Select
			Case "checkbox"
				Dim chkCtrl As B4XDaisyCheckbox = oCtrl
				Select Case sProperty
					Case "Title"
						chkCtrl.Text = ValueAsString(oValue)
						Return True
					Case "propsize"
						chkCtrl.Size = ValueAsString(oValue)
						Return True
				End Select
			Case "radiogroup", "checkboxgroup", "togglegroup", "groupselect", "filter"
				Return ApplyGroupDefinitionProp(sKind, mItem, oCtrl, sProperty, oValue)
			Case "fileinput"
				Dim fileCtrl As B4XDaisyFileInput = oCtrl
				Select Case sProperty
					Case "Title"
						fileCtrl.LabelAbove = ValueAsString(oValue)
						Return True
					Case "Hint"
						fileCtrl.HintText = ValueAsString(oValue)
						Return True
					Case "propaccept"
						fileCtrl.Accept = ValueAsString(oValue)
						Return True
					Case "propmaxsize"
						fileCtrl.SetMaxSizeSpec(oValue)
						Return True
					Case "propsize"
						fileCtrl.Size = ValueAsString(oValue)
						Return True
					Case "propbgcolor"
						Dim iFiBg As Int = ResolvePropColorInt(ValueAsString(oValue), False)
						If iFiBg <> 0 Then
							fileCtrl.BackgroundColor = iFiBg
							Return True
						End If
				End Select
			Case "alert"
				Dim alertCtrl As B4XDaisyAlert = oCtrl
				Dim iAlertOldH As Int = alertCtrl.mBase.Height
				Select Case sProperty
					Case "Title"
						alertCtrl.Title = ValueAsString(oValue)
						AdjustRowHeightDelta(alertCtrl.mBase, iAlertOldH, Max(48dip, alertCtrl.GetComputedHeight))
						Return True
					Case "Hint"
						alertCtrl.Description = ValueAsString(oValue)
						AdjustRowHeightDelta(alertCtrl.mBase, iAlertOldH, Max(48dip, alertCtrl.GetComputedHeight))
						Return True
					Case "propcolor"
						alertCtrl.Variant = ValueAsString(oValue).Trim
						AdjustRowHeightDelta(alertCtrl.mBase, iAlertOldH, Max(48dip, alertCtrl.GetComputedHeight))
						Return True
					Case "propicon"
						alertCtrl.IconAsset = ValueAsString(oValue).Trim
						AdjustRowHeightDelta(alertCtrl.mBase, iAlertOldH, Max(48dip, alertCtrl.GetComputedHeight))
						Return True
					Case "propstyle"
						alertCtrl.AlertStyle = ValueAsString(oValue).Trim
						AdjustRowHeightDelta(alertCtrl.mBase, iAlertOldH, Max(48dip, alertCtrl.GetComputedHeight))
						Return True
				End Select
			Case "button", "actionbutton"
				Dim btnCtrl As B4XDaisyButton = oCtrl
				Select Case sProperty
					Case "propsize"
						Dim iBtnOldH As Int = btnCtrl.mBase.Height
						btnCtrl.Size = ValueAsString(oValue)
						AdjustRowHeightDelta(btnCtrl.mBase, iBtnOldH, Max(36dip, btnCtrl.GetComputedHeight))
						Return True
					Case "propbgcolor"
						Dim iBtnBg As Int = ResolveColorObject(oValue, False)
						If iBtnBg <> 0 Then
							btnCtrl.BackgroundColor = iBtnBg
							Return True
						End If
					Case "proploading"
						btnCtrl.Loading = ValueAsBoolean(oValue)
						Return True
				End Select
			Case "badge"
				Dim badgeCtrl As B4XDaisyBadge = oCtrl
				Select Case sProperty
					Case "propsize"
						Dim iBdgOldH As Int = badgeCtrl.mBase.Height
						badgeCtrl.Size = ValueAsString(oValue)
						AdjustRowHeightDelta(badgeCtrl.mBase, iBdgOldH, Max(28dip, badgeCtrl.GetComputedHeight))
						Return True
					Case "propbgcolor"
						Dim iBdgBg As Int = ResolveColorObject(oValue, False)
						If iBdgBg <> 0 Then
							badgeCtrl.BackgroundColor = iBdgBg
							Return True
						End If
				End Select
		End Select
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.ApplyDefinitionPropertyToControl: " & LastException.Message)
		Return False
	End Try
	Return False
End Sub

Private Sub ApplyInfoCardDefinitionProp(mItem As Map, oCtrl As Object, sProperty As String, oValue As Object) As Boolean
	Dim infoCtrl As B4XDaisyInfoCard = oCtrl
	Select Case sProperty
		Case "propinfortype"
			infoCtrl.InforType = ValueAsString(oValue).Trim
			Return True
		Case "propeffect"
			infoCtrl.Effect = ValueAsString(oValue).Trim
			Return True
		Case "propicon"
			infoCtrl.Icon = ValueAsString(oValue).Trim
			Return True
		Case "propcolor"
			infoCtrl.Variant = ValueAsString(oValue).Trim
			Return True
		Case "propiconcolor"
			infoCtrl.IconColor = ResolveColorObject(oValue, False)
			Return True
		Case "propicontextcolor"
			infoCtrl.IconTextColor = ResolveColorObject(oValue, True)
			Return True
		Case "propbgcolor"
			infoCtrl.BackgroundColor = ResolveColorObject(oValue, False)
			Return True
		Case "proptextcolor"
			infoCtrl.TextColor = ResolveColorObject(oValue, True)
			Return True
		Case "propshadow"
			infoCtrl.Shadow = ValueAsString(oValue).Trim
			Return True
		Case "propstart"
			infoCtrl.StartFrom = ValueAsFloat(oValue)
			If infoCtrl.Animated Then
				infoCtrl.StartAnimation
			Else
				infoCtrl.Refresh
			End If
			Return True
		Case "propanimated"
			infoCtrl.Animated = ValueAsBoolean(oValue)
			infoCtrl.Refresh
			Return True
		Case "propduration"
			infoCtrl.Duration = ValueAsInt(oValue)
			infoCtrl.Refresh
			Return True
		Case "propprefix"
			infoCtrl.Prefix = ValueAsString(oValue)
			Return True
		Case "propsuffix"
			infoCtrl.Suffix = ValueAsString(oValue)
			Return True
		Case "propseparator"
			infoCtrl.Separator = ValueAsString(oValue)
			Return True
		Case "propdecimal"
			infoCtrl.Decimal = ValueAsString(oValue)
			Return True
		Case "propdecimalplaces"
			infoCtrl.DecimalPlaces = ValueAsInt(oValue)
			Return True
		Case "propusegrouping"
			infoCtrl.UseGrouping = ValueAsBoolean(oValue)
			Return True
		Case "Title"
			infoCtrl.Title = ValueAsString(oValue)
			Return True
		Case "propheight"
			Dim iOldH As Int = infoCtrl.mBase.Height
			Dim iNewH As Int = Max(80dip, ResolveCaptureSizeDip(GetItemProperties(mItem), "propheight", 80dip))
			infoCtrl.Height = iNewH
			infoCtrl.Refresh
			AdjustRowHeightDelta(infoCtrl.mBase, iOldH, Max(iNewH, infoCtrl.GetComputedHeight))
			Return True
	End Select
	Return False
End Sub

Private Sub ApplyInputDefinitionProp(sKind As String, mItem As Map, oCtrl As Object, sProperty As String, oValue As Object) As Boolean
	Dim inpCtrl As B4XDaisyInput = oCtrl
	Dim iOldH As Int = inpCtrl.mBase.Height
	Select Case sProperty
		Case "Title"
			inpCtrl.LabelAbove = ValueAsString(oValue)
			AdjustRowHeightDelta(inpCtrl.mBase, iOldH, inpCtrl.mBase.Height)
			Return True
		Case "Hint"
			inpCtrl.HintText = ValueAsString(oValue)
			AdjustRowHeightDelta(inpCtrl.mBase, iOldH, inpCtrl.mBase.Height)
			Return True
		Case "propmaxlen"
			inpCtrl.MaxLength = Max(0, ValueAsInt(oValue))
			Return True
		Case "propprepend"
			inpCtrl.IconLeft = ValueAsString(oValue)
			Return True
		Case "propappend"
			inpCtrl.IconRight = ValueAsString(oValue)
			Return True
		Case "propprefix"
			inpCtrl.LabelLeft = ValueAsString(oValue)
			Return True
		Case "propsuffix"
			inpCtrl.LabelRight = ValueAsString(oValue)
			Return True
		Case "propbgcolor"
			ApplyVariantAndColorsToInput(inpCtrl, GetItemProperties(mItem))
			Return True
		Case "propalign"
			If sKind = "dialer" Then Return False
			Dim sAlign As String = ValueAsString(oValue).ToLowerCase.Trim
			Select Case sAlign
				Case "r", "right"
					inpCtrl.Gravity = "RIGHT"
					Return True
				Case "c", "center"
					inpCtrl.Gravity = "CENTER"
					Return True
				Case "l", "left"
					inpCtrl.Gravity = "LEFT"
					Return True
			End Select
		Case "proprows"
			If sKind <> "textarea" Then Return False
			Dim iRows As Int = ValueAsInt(oValue)
			If iRows <= 0 Then iRows = 4
			inpCtrl.MaxLines = Max(2, iRows)
			inpCtrl.MinLines = Min(iRows, inpCtrl.MaxLines)
			AdjustRowHeightDelta(inpCtrl.mBase, iOldH, inpCtrl.mBase.Height)
			Return True
	End Select
	Return False
End Sub

Private Sub ApplyCalendarDefinitionProp(mItem As Map, oCtrl As Object, sProperty As String, oValue As Object) As Boolean
	Dim calCtrl As B4XDaisyCalendar = oCtrl
	Select Case sProperty
		Case "propmin", "propmax"
			ApplyCalendarLimitsToCalendar(mItem, calCtrl)
			Return True
	End Select
	Return False
End Sub

Private Sub ApplyOTPDefinitionProp(oCtrl As Object, sProperty As String, oValue As Object) As Boolean
	Dim otpCtrl As B4XDaisyOTP = oCtrl
	Dim iOldH As Int = Max(48dip, otpCtrl.GetActualHeight)
	Select Case sProperty
		Case "Title"
			otpCtrl.LabelAbove = ValueAsString(oValue)
			AdjustRowHeightDelta(otpCtrl.mBase, iOldH, Max(48dip, otpCtrl.GetActualHeight))
			Return True
		Case "Hint"
			otpCtrl.HintText = ValueAsString(oValue)
			AdjustRowHeightDelta(otpCtrl.mBase, iOldH, Max(48dip, otpCtrl.GetActualHeight))
			Return True
		Case "proplength"
			otpCtrl.Length = Max(2, Min(10, ValueAsInt(oValue)))
			AdjustRowHeightDelta(otpCtrl.mBase, iOldH, Max(48dip, otpCtrl.GetActualHeight))
			Return True
		Case "propinputtype"
			Dim sInputType As String = ValueAsString(oValue).Trim.ToLowerCase
			If sInputType = "text" Or sInputType = "number" Then
				otpCtrl.InputType = sInputType
				Return True
			End If
		Case "propseparators"
			otpCtrl.Separators = ValueAsString(oValue).Trim
			Return True
		Case "proppattern"
			otpCtrl.Pattern = ValueAsString(oValue).Trim
			Return True
		Case "propfill"
			otpCtrl.Fill = ValueAsString(oValue).ToLowerCase.Trim
			Return True
		Case "propfocusvariant"
			otpCtrl.FocusVariant = ValueAsString(oValue).Trim
			Return True
		Case "propgap"
			otpCtrl.Gap = ValueAsInt(oValue)
			AdjustRowHeightDelta(otpCtrl.mBase, iOldH, Max(48dip, otpCtrl.GetActualHeight))
			Return True
		Case "propdescription"
			otpCtrl.Description = ValueAsString(oValue)
			AdjustRowHeightDelta(otpCtrl.mBase, iOldH, Max(48dip, otpCtrl.GetActualHeight))
			Return True
		Case "propshape"
			otpCtrl.Shape = ValueAsString(oValue).ToLowerCase.Trim
			Return True
		Case "propsize"
			otpCtrl.Size = ValueAsString(oValue).ToLowerCase.Trim
			AdjustRowHeightDelta(otpCtrl.mBase, iOldH, Max(48dip, otpCtrl.GetActualHeight))
			Return True
	End Select
	Return False
End Sub

Private Sub ApplySignatureDefinitionProp(mItem As Map, oCtrl As Object, sProperty As String, oValue As Object) As Boolean
	Dim sigCtrl As B4XDaisySignature = oCtrl
	Dim iOldH As Int = sigCtrl.mBase.Height
	Select Case sProperty
		Case "Title"
			sigCtrl.Legend = ValueAsString(oValue)
			AdjustRowHeightDelta(sigCtrl.mBase, iOldH, sigCtrl.mBase.Height)
			Return True
		Case "Hint"
			sigCtrl.HintText = ValueAsString(oValue)
			AdjustRowHeightDelta(sigCtrl.mBase, iOldH, sigCtrl.mBase.Height)
			Return True
		Case "propinputborder"
			sigCtrl.InputBorder = ValueAsBoolean(oValue)
			Return True
		Case "propbgcolor"
			Dim iSigBg As Int = ResolveGroupBackgroundColor(GetItemProperties(mItem))
			If iSigBg <> 0 Then
				sigCtrl.BackgroundColor = iSigBg
				Return True
			End If
		Case "propclearvisible"
			sigCtrl.ClearButtonVisible = ValueAsBoolean(oValue)
			AdjustRowHeightDelta(sigCtrl.mBase, iOldH, sigCtrl.mBase.Height)
			Return True
		Case "propsavevisible"
			sigCtrl.SaveButtonVisible = ValueAsBoolean(oValue)
			AdjustRowHeightDelta(sigCtrl.mBase, iOldH, sigCtrl.mBase.Height)
			Return True
		Case "propclearbuttontext", "propclearbuttoncolor", "propclearbuttontextcolor"
			ApplySignatureButtonProps(sigCtrl, GetItemProperties(mItem), "propclearbutton", True)
			Return True
		Case "propsavebuttontext", "propsavebuttoncolor", "propsavebuttontextcolor"
			ApplySignatureButtonProps(sigCtrl, GetItemProperties(mItem), "propsavebutton", False)
			Return True
	End Select
	Return False
End Sub

Private Sub ApplyGroupDefinitionProp(sKind As String, mItem As Map, oCtrl As Object, sProperty As String, oValue As Object) As Boolean
	Select Case sKind
		Case "radiogroup"
			Dim radCtrl As B4XDaisyRadioGroup = oCtrl
			Dim iRadOldH As Int = radCtrl.mBase.Height
			Select Case sProperty
				Case "Title"
					radCtrl.Legend = ValueAsString(oValue)
				Case "Hint"
					radCtrl.HintText = ValueAsString(oValue)
				Case "propemphasizeborder"
					radCtrl.EmphasizeBorder = ValueAsBoolean(oValue)
				Case "propinputborder"
					radCtrl.InputBorder = ValueAsBoolean(oValue)
				Case "propbgcolor"
					Dim iRadBg As Int = ResolveGroupBackgroundColor(GetItemProperties(mItem))
					If iRadBg = 0 Then Return False
					radCtrl.BackgroundColor = iRadBg
				Case Else
					Return False
			End Select
			AdjustRowHeightDelta(radCtrl.mBase, iRadOldH, radCtrl.mBase.Height)
			Return True
		Case "checkboxgroup"
			Dim chkGrpCtrl As B4XDaisyCheckboxGroup = oCtrl
			Dim iChkOldH As Int = chkGrpCtrl.mBase.Height
			Select Case sProperty
				Case "Title"
					chkGrpCtrl.Legend = ValueAsString(oValue)
				Case "Hint"
					chkGrpCtrl.HintText = ValueAsString(oValue)
				Case "propemphasizeborder"
					chkGrpCtrl.EmphasizeBorder = ValueAsBoolean(oValue)
				Case "propinputborder"
					chkGrpCtrl.InputBorder = ValueAsBoolean(oValue)
				Case "propbgcolor"
					Dim iChkBg As Int = ResolveGroupBackgroundColor(GetItemProperties(mItem))
					If iChkBg = 0 Then Return False
					chkGrpCtrl.BackgroundColor = iChkBg
				Case Else
					Return False
			End Select
			AdjustRowHeightDelta(chkGrpCtrl.mBase, iChkOldH, chkGrpCtrl.mBase.Height)
			Return True
		Case "togglegroup"
			Dim togGrpCtrl As B4XDaisyToggleGroup = oCtrl
			Dim iTogOldH As Int = togGrpCtrl.mBase.Height
			Select Case sProperty
				Case "Title"
					togGrpCtrl.Legend = ValueAsString(oValue)
				Case "Hint"
					togGrpCtrl.HintText = ValueAsString(oValue)
				Case "propemphasizeborder"
					togGrpCtrl.EmphasizeBorder = ValueAsBoolean(oValue)
				Case "propinputborder"
					togGrpCtrl.InputBorder = ValueAsBoolean(oValue)
				Case "propbgcolor"
					Dim iTogBg As Int = ResolveGroupBackgroundColor(GetItemProperties(mItem))
					If iTogBg = 0 Then Return False
					togGrpCtrl.BackgroundColor = iTogBg
				Case Else
					Return False
			End Select
			AdjustRowHeightDelta(togGrpCtrl.mBase, iTogOldH, togGrpCtrl.mBase.Height)
			Return True
		Case "groupselect"
			Dim bgGrpCtrl As B4XDaisyBadgeGroupSelect = oCtrl
			Dim iBgOldH As Int = bgGrpCtrl.mBase.Height
			Select Case sProperty
				Case "Title"
					bgGrpCtrl.Legend = ValueAsString(oValue)
				Case "Hint"
					bgGrpCtrl.HintText = ValueAsString(oValue)
				Case "propemphasizeborder"
					bgGrpCtrl.EmphasizeBorder = ValueAsBoolean(oValue)
				Case "propinputborder"
					bgGrpCtrl.InputBorder = ValueAsBoolean(oValue)
				Case "propsingleselect"
					bgGrpCtrl.BadgeSelectionMode = IIf(ValueAsBoolean(oValue), "single", "multiple")
				Case "propsize"
					ApplyGroupSelectSizeProps(bgGrpCtrl, ValueAsString(oValue).Trim)
				Case "propbgcolor"
					Dim iBgGrpCol As Int = ResolveGroupBackgroundColor(GetItemProperties(mItem))
					If iBgGrpCol = 0 Then Return False
					bgGrpCtrl.setBackgroundColor(iBgGrpCol)
				Case Else
					Return False
			End Select
			AdjustRowHeightDelta(bgGrpCtrl.mBase, iBgOldH, bgGrpCtrl.mBase.Height)
			Return True
		Case "filter"
			Dim fltCtrl As B4XDaisyFilter = oCtrl
			Dim iFltOldH As Int = fltCtrl.mBase.Height
			Select Case sProperty
				Case "Title"
					fltCtrl.LabelAbove = ValueAsString(oValue)
				Case "propsingleselect"
					fltCtrl.MultiSelect = (ValueAsBoolean(oValue) = False)
				Case "propsize"
					fltCtrl.Size = ValueAsString(oValue).Trim
				Case "propshape"
					fltCtrl.Rounded = ValueAsString(oValue).Trim
				Case Else
					Return False
			End Select
			AdjustRowHeightDelta(fltCtrl.mBase, iFltOldH, fltCtrl.mBase.Height)
			Return True
	End Select
	Return False
End Sub
#End Region

#Region Rendering
Private Sub AddSectionRow(mItem As Map)
	Dim mProps As Map
	If mItem.ContainsKey("Properties") And (mItem.Get("Properties") Is Map) Then
		mProps = mItem.Get("Properties")
	Else
		mProps.Initialize
	End If
	Dim sText As String = ValueAsString(mItem.Get("Title"))
	Dim sPlacement As String = ValueAsString(mProps.GetDefault("propplacement", "start")).Trim
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
	Dim iTextCol As Int = ResolvePropColorInt(ValueAsString(mProps.GetDefault("proptextcolor", "")), True)
	If iTextCol = 0 Then iTextCol = B4XDaisyVariants.GetTokenColor("--color-base-content", 0xFF333333)
	AddDividerControl(sText, sColor, iTextCol, ResolveGroupBackgroundColor(mProps), sPlacement, "text-lg", 1dip, 34dip, 6dip)
End Sub

Private Sub ApplyGroupSelectSizeProps(oGroup As B4XDaisyBadgeGroupSelect, sSize As String)
	Dim sNorm As String = sSize.ToLowerCase.Trim
	Select Case sNorm
		Case "xs"
			oGroup.BadgeSize = "xs"
			oGroup.BadgeHeight = "6"
		Case "sm"
			oGroup.BadgeSize = "sm"
			oGroup.BadgeHeight = "8"
		Case "md"
			oGroup.BadgeSize = "md"
			oGroup.BadgeHeight = "10"
		Case "lg"
			oGroup.BadgeSize = "lg"
			oGroup.BadgeHeight = "12"
		Case "xl"
			oGroup.BadgeSize = "xl"
			oGroup.BadgeHeight = "14"
		Case Else
			oGroup.BadgeHeight = sSize
	End Select
End Sub

Private Sub AddDividerRow(mItem As Map)
	Dim mProps As Map
	If mItem.ContainsKey("Properties") And (mItem.Get("Properties") Is Map) Then
		mProps = mItem.Get("Properties")
	Else
		mProps.Initialize
	End If
	Dim sText As String = ValueAsString(mItem.Get("Title"))
	Dim sPlacement As String = ValueAsString(mProps.GetDefault("propplacement", "default")).Trim
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
	Dim iTextCol As Int = ResolvePropColorInt(ValueAsString(mProps.GetDefault("proptextcolor", "")), True)
	Dim sTextSize As String = ValueAsString(mProps.GetDefault("proptextsize", "text-sm")).Trim
	Dim iRowH As Int = IIf(sText.Trim.Length > 0, 26dip, 14dip)
	AddDividerControl(sText, sColor, iTextCol, ResolveGroupBackgroundColor(mProps), sPlacement, sTextSize, 1dip, iRowH, ResolveRowGapPx)
End Sub

Private Sub AddDividerControl(sText As String, sVariant As String, iTextColor As Int, iLineColor As Int, sPlacement As String, sTextSize As String, iThickness As Int, iHeight As Int, iBottomGap As Int)
	Dim divControl As B4XDaisyDivider
	divControl.Initialize(Me, "FormDivider")
	divControl.Direction = "vertical"
	divControl.Margin = "0"
	divControl.setGap("2")
	divControl.setLineThickness(iThickness)
	If sVariant <> "" Then divControl.Variant = sVariant
	If iLineColor <> 0 Then divControl.BackgroundColor = iLineColor
	If iTextColor <> 0 Then divControl.TextColor = iTextColor
	If sPlacement <> "" Then divControl.Placement = sPlacement
	If sTextSize <> "" Then divControl.TextSize = sTextSize
	divControl.Text = sText
	divControl.AddToParent(mRows, 8dip, mItemsHeight, mRowWidth, iHeight)
	mItemsHeight = mItemsHeight + Max(iHeight, divControl.GetComputedHeight) + iBottomGap
End Sub

Private Sub AddInputRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim sKind As String = mItem.Get("Kind")
	Dim mProps As Map = mItem.Get("Properties")
	Dim inputHeight As Int = 74dip
	If sKind = "textarea" Then inputHeight = 108dip
	If mProps.ContainsKey("propheight") Then
		inputHeight = Max(36dip, ResolveCaptureSizeDip(mProps, "propheight", inputHeight))
	End If
	Dim control As B4XDaisyInput
	control.Initialize(Me, "FormInput")
	If sKind = "textarea" Then control.SingleLine = False
	control.AddToParent(mRows, mRowLeft, mItemsHeight, mRowWidth, inputHeight)
	control.LabelAbove = mItem.Get("Title")
	control.HintText = mItem.Get("Hint")
	control.Placeholder = ValueAsString(mProps.GetDefault("propplaceholder", mItem.Get("Title")))
	Dim sInputTypeOverride As String = ValueAsString(mProps.GetDefault("propinputtype", "")).Trim
	If sInputTypeOverride.Length > 0 Then
		control.InputType = sInputTypeOverride
	Else
		control.InputType = ResolveInputType(sKind)
	End If
	control.Required = ValueAsBoolean(mProps.GetDefault("proprequired", False))
	Dim sReqErrText As String = ValueAsString(mProps.GetDefault("proprequirederror", mProps.GetDefault("properrortext", ""))).Trim
	If sReqErrText.Length > 0 Then control.RequiredErrorText = sReqErrText
	Dim sValPattern As String = ValueAsString(mProps.GetDefault("propvalidationpattern", "")).Trim
	If sValPattern.Length > 0 Then control.ValidationPattern = sValPattern
	Dim sPatErrText As String = ValueAsString(mProps.GetDefault("proppatternerror", "")).Trim
	If sPatErrText.Length > 0 Then control.PatternErrorText = sPatErrText
	control.ReadOnly = ValueAsBoolean(mProps.GetDefault("propreadonly", False))
	control.Enabled = ValueAsBoolean(mProps.GetDefault("propenabled", True))
	control.MaxLength = Max(0, ValueAsInt(mProps.GetDefault("propmaxlen", 0)))
	If sKind = "textarea" Then
		Dim iRows As Int = ValueAsInt(mProps.GetDefault("proprows", 4))
		If iRows <= 0 Then iRows = 4
		control.SingleLine = False
		control.MaxLines = Max(2, iRows)
		control.MinLines = Min(iRows, control.MaxLines)
	End If
	Dim sPrepend As String = ValueAsString(mProps.GetDefault("propprepend", ""))
	Dim sAppend As String = ValueAsString(mProps.GetDefault("propappend", ""))
	If sPrepend <> "" Then control.IconLeft = sPrepend
	If sAppend <> "" Then control.IconRight = sAppend
	Dim sPrefix As String = ValueAsString(mProps.GetDefault("propprefix", ""))
	If sPrefix <> "" Then control.LabelLeft = sPrefix
	Dim sSuffix As String = ValueAsString(mProps.GetDefault("propsuffix", ""))
	If sSuffix <> "" Then control.LabelRight = sSuffix
	ApplyVariantAndColorsToInput(control, mProps)
	Dim sAlign As String = ValueAsString(mProps.GetDefault("propalign", "")).ToLowerCase.Trim
	If sKind <> "dialer" Then
		Select Case sAlign
			Case "r", "right"
				control.Gravity = "RIGHT"
			Case "c", "center"
				control.Gravity = "CENTER"
			Case "l", "left"
				control.Gravity = "LEFT"
		End Select
	End If
	If sKind = "dialer" Or sKind = "number" Then
		control.MinValue = ValueAsString(mItem.Get("Min"))
		control.MaxValue = ValueAsString(mItem.Get("Max"))
		control.StepValue = ValueAsString(mItem.Get("Step"))
	End If
	Dim sDateValueFmt As String = ValueAsString(mProps.GetDefault("propdateformat", "yyyy-MM-dd"))
	If sDateValueFmt.Trim.Length = 0 Then sDateValueFmt = "yyyy-MM-dd"
	Dim sDateDisplayFmt As String = ValueAsString(mProps.GetDefault("propdisplayformat", "")).Trim
	Dim sTimeValueFmt As String = ValueAsString(mProps.GetDefault("propdateformat", "HH:mm"))
	If sTimeValueFmt.Trim.Length = 0 Then sTimeValueFmt = "HH:mm"
	Dim sTimeDisplayFmt As String = ValueAsString(mProps.GetDefault("propdisplayformat", "HH:mm"))
	If sKind = "datepicker" Then
		If sDateDisplayFmt.Length = 0 Then sDateDisplayFmt = sDateValueFmt
		control.DateFormat = sDateDisplayFmt
	Else
		control.DateFormat = sDateValueFmt
	End If
	If sKind = "timepicker" Then
		If sTimeDisplayFmt.Trim.Length = 0 Then sTimeDisplayFmt = sTimeValueFmt
		control.TimeFormat = sTimeDisplayFmt
	Else
		control.TimeFormat = ValueAsString(mProps.GetDefault("propdisplayformat", "HH:mm"))
	End If
	If sKind = "datepicker" Or sKind = "datetimepicker" Or sKind = "timepicker" Or sKind = "colorpicker" Then
		If mProps.ContainsKey("proppickerbg") Then
			control.PickerBackgroundColor = ValueAsInt(mProps.Get("proppickerbg"))
		End If
	End If
	control.Is24Hours = ValueAsBoolean(mProps.GetDefault("proptime24", True))
	If sKind = "datepicker" Or sKind = "datetimepicker" Then
		control.MinDate = ValueAsString(mProps.GetDefault("propmin", ""))
		control.MaxDate = ValueAsString(mProps.GetDefault("propmax", ""))
		control.DatePickerShowHeader = ValueAsBoolean(mProps.GetDefault("propdpheader", True))
		control.DatePickerShowTitle = ValueAsBoolean(mProps.GetDefault("propdptitle", True))
		control.DatePickerShowHeadline = ValueAsBoolean(mProps.GetDefault("propdpheadline", True))
		control.DatePickerShowNavigation = ValueAsBoolean(mProps.GetDefault("propdpnavigation", True))
		control.DatePickerShowWeekdays = ValueAsBoolean(mProps.GetDefault("propdpweekdays", True))
		control.DatePickerShowActions = ValueAsBoolean(mProps.GetDefault("propdpactions", True))
		control.DatePickerShowOutsideMonth = ValueAsBoolean(mProps.GetDefault("propdpoutside", False))
		control.DatePickerShowToday = ValueAsBoolean(mProps.GetDefault("propdptoday", True))
	End If
	If sKind = "timepicker" Or sKind = "datetimepicker" Then
		control.TimePickerShowActions = ValueAsBoolean(mProps.GetDefault("proptpactions", True))
	End If
	If sKind = "colorpicker" Then
		control.ColorPickerTitleText = ValueAsString(mProps.GetDefault("propcptitle", "Select color"))
		control.ColorPickerShowHeader = ValueAsBoolean(mProps.GetDefault("propcpheader", True))
		control.ColorPickerShowActions = ValueAsBoolean(mProps.GetDefault("propcpactions", True))
		control.ColorPickerWheelThickness = ValueAsInt(mProps.GetDefault("propcpwheel", 20))
		control.ColorPickerHandleSize = ValueAsInt(mProps.GetDefault("propcphandle", 20))
		control.ColorPickerShowColorIndicator = ValueAsBoolean(mProps.GetDefault("propcpindicator", True))
	End If
	If sKind <> "textarea" And sKind <> "datepicker" And sKind <> "datetimepicker" And sKind <> "timepicker" And sKind <> "colorpicker" Then
		Dim sImeOpt As String = ValueAsString(mProps.GetDefault("propimeoptions", "")).ToLowerCase.Trim
		If sImeOpt = "" Then
			If HasNextKeyboardField(sKey) Then
				sImeOpt = "actionnext"
			Else
				sImeOpt = "actiondone"
			End If
		End If
		control.ImeOptions = sImeOpt
	End If
	control.Tag = sKey
	Dim sControlValue As String = ValueAsString(mValues.Get(sKey))
	If sKind = "colorpicker" And sControlValue.Trim.Length = 0 Then sControlValue = "#000000"
	If sKind = "datepicker" Then
		control.Text = ConvertFormDateText(sControlValue, sDateValueFmt, sDateDisplayFmt)
	Else If sKind = "timepicker" Then
		control.Text = ConvertFormTimeText(sControlValue, sTimeValueFmt, sTimeDisplayFmt)
	Else
		control.Text = sControlValue
	End If
	mControls.Put(sKey, control)
	mRowHeights.Put(control.mBase, control.mBase.Height)
	mItemsHeight = mItemsHeight + Max(inputHeight, control.mBase.Height) + ResolveReservedFieldGapPx(mItem, mProps)
End Sub

Private Sub IsKeyboardEditableKind(sKind As String) As Boolean
	Select Case sKind
		Case "text", "textbox", "password", "number", "telephone", "textarea", "dialer", "otp", "inputotp"
			Return True
	End Select
	Return False
End Sub

Private Sub HasNextKeyboardField(sCurrentKey As String) As Boolean
	Dim iCur As Int = FindItemIndex(sCurrentKey)
	If iCur < 0 Then Return False
	For i = iCur + 1 To mItems.Size - 1
		Dim mNextItem As Map = mItems.Get(i)
		Dim sNextKind As String = ValueAsString(mNextItem.Get("Kind"))
		If IsKeyboardEditableKind(sNextKind) Then
			Dim mNextProps As Map = mNextItem.Get("Properties")
			If ValueAsBoolean(mNextProps.GetDefault("propvisible", True)) And ValueAsBoolean(mNextProps.GetDefault("propenabled", True)) And ValueAsBoolean(mNextProps.GetDefault("propreadonly", False)) = False Then
				Return True
			End If
		End If
	Next
	Return False
End Sub

Private Sub AddCalendarRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim iCapH As Int = AddRowCaption(mItem.Get("Title"), mItemsHeight, 24dip)
	Dim cal As B4XDaisyCalendar
	cal.Initialize(Me, "FormCalendar")
	Dim bShowHeader As Boolean = ValueAsBoolean(mProps.GetDefault("propshowheader", True))
	Dim bShowWeekdays As Boolean = ValueAsBoolean(mProps.GetDefault("propshowweekdays", True))
	Dim bShowOutside As Boolean = ValueAsBoolean(mProps.GetDefault("propshowoutside", False))
	Dim bShowToday As Boolean = ValueAsBoolean(mProps.GetDefault("propshowtoday", True))
	Dim bMonday As Boolean = ValueAsBoolean(mProps.GetDefault("propweekstartmonday", True))
	cal.SetHeaderVisible(bShowHeader)
	cal.SetWeekdaysVisible(bShowWeekdays)
	cal.SetOutsideMonthVisible(bShowOutside)
	cal.SetTodayVisible(bShowToday)
	cal.SetWeekStartsOnMonday(bMonday)
	Dim iCalH As Int = cal.GetPreferredHeight
	cal.AddToParent(mRows, 8dip, mItemsHeight + iCapH, mRowWidth, iCalH)
	cal.Tag = sKey
	Dim sFmt As String = ValueAsString(mProps.GetDefault("propdateformat", "yyyy-MM-dd"))
	Dim lMin As Long = ParseFormDateTick(ValueAsString(mProps.GetDefault("propmin", "")), sFmt)
	Dim lMax As Long = ParseFormDateTick(ValueAsString(mProps.GetDefault("propmax", "")), sFmt)
	If lMin > 0 Or lMax > 0 Then cal.SetLimits(lMin, lMax)
	Dim lSel As Long = ParseFormDateTick(ValueAsString(mValues.Get(sKey)), sFmt)
	If lSel > 0 Then cal.SetDate(lSel)
	Dim bEnabled As Boolean = ValueAsBoolean(mProps.GetDefault("propenabled", True))
	Dim bReadOnly As Boolean = ValueAsBoolean(mProps.GetDefault("propreadonly", False))
	If cal.mBase.IsInitialized Then
		cal.mBase.Enabled = bEnabled And Not(bReadOnly)
		If cal.mBase.Enabled Then cal.mBase.Alpha = 1.0 Else cal.mBase.Alpha = 0.5
	End If
	mControls.Put(sKey, cal)
	mItemsHeight = mItemsHeight + iCapH + iCalH
	AddRowHintAndError(sKey, mItem)
	mItemsHeight = mItemsHeight + ResolveRowGapPx
End Sub

Private Sub AddToggleRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim control As B4XDaisyToggle
	control.Initialize(Me, "FormToggle")
	control.AddToParent(mRows, 8dip, mItemsHeight, mRowWidth, 44dip)
	control.Text = mItem.Get("Title")
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
	If sColor <> "" Then control.Variant = sColor
	control.Required = ValueAsBoolean(mProps.GetDefault("proprequired", False))
	control.Checked = ValueAsBoolean(mValues.Get(sKey))
	control.Tag = sKey
	mControls.Put(sKey, control)
	mItemsHeight = mItemsHeight + 44dip
	Dim sHint As String = mItem.Get("Hint")
	If sHint <> "" Then AddHintRow(sHint)
	mItemsHeight = mItemsHeight + ResolveRowGapPx
End Sub

Private Sub AddCheckboxRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim iChkH As Int = 42dip
	If mProps.ContainsKey("propheight") Then
		iChkH = Max(24dip, ResolveCaptureSizeDip(mProps, "propheight", 42dip))
	End If
	Dim control As B4XDaisyCheckbox
	control.Initialize(Me, "FormCheckbox")
	control.AddToParent(mRows, mRowLeft, mItemsHeight, mRowWidth, iChkH)
	control.Text = mItem.Get("Title")
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
	If sColor <> "" Then control.Variant = sColor
	control.Required = ValueAsBoolean(mProps.GetDefault("proprequired", False))
	control.Checked = ValueAsBoolean(mValues.Get(sKey))
	control.Tag = sKey
	mControls.Put(sKey, control)
	mItemsHeight = mItemsHeight + Max(iChkH, control.GetComputedHeight)
	Dim sHint As String = mItem.Get("Hint")
	If sHint <> "" Then AddHintRow(sHint)
	mItemsHeight = mItemsHeight + ResolveItemGapPx(mProps)
End Sub

Private Sub AddSelectRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim control As B4XDaisySelect
	control.Initialize(Me, "FormSelect")
	control.AddToParent(mRows, 8dip, mItemsHeight, mRowWidth, 72dip)
	control.LabelAbove = mItem.Get("Title")
	control.HintText = mItem.Get("Hint")
	control.Placeholder = ValueAsString(mProps.GetDefault("propplaceholder", "Pick an option"))
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
	If sColor <> "" Then control.Variant = sColor
	Dim sActiveColor As String = ValueAsString(mProps.GetDefault("propactivecolor", "")).Trim
	If sActiveColor <> "" Then control.ActiveColor = sActiveColor
	Dim iTextCol As Int = ResolvePropColorInt(ValueAsString(mProps.GetDefault("proptextcolor", "")), True)
	If iTextCol <> 0 Then control.TextColor = iTextCol
	Dim iBgCol As Int = ResolvePropColorInt(ValueAsString(mProps.GetDefault("propbgcolor", "")), False)
	If iBgCol <> 0 Then control.BackgroundColor = iBgCol
	control.Items = mItem.Get("Options")
	control.Value = ValueAsString(mValues.Get(sKey))
	control.Required = ValueAsBoolean(mProps.GetDefault("proprequired", False))
	control.Tag = sKey
	mControls.Put(sKey, control)
	mItemsHeight = mItemsHeight + Max(72dip, control.mBase.Height) + ResolveReservedFieldGapPx(mItem, mProps)
End Sub

Private Sub AddRangeRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim control As B4XDaisyRange
	control.Initialize(Me, "FormRange")
	control.AddToParent(mRows, 8dip, mItemsHeight, mRowWidth, 62dip)
	control.LabelVisible = True
	control.LabelAbove = mItem.Get("Title")
	control.HintText = mItem.Get("Hint")
	control.MinValue = mItem.Get("Min")
	control.MaxValue = mItem.Get("Max")
	control.StepValue = mItem.Get("Step")
	control.ShowValue = True
	control.DisallowParentIntercept = True
	Dim mProps As Map = mItem.Get("Properties")
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
	If sColor <> "" Then control.Variant = sColor
	control.Required = ValueAsBoolean(mProps.GetDefault("proprequired", False))
	control.Value = ValueAsInt(mValues.Get(sKey))
	control.Tag = sKey
	mControls.Put(sKey, control)
	mItemsHeight = mItemsHeight + Max(62dip, control.mBase.Height) + ResolveRowGapPx
End Sub

Private Sub AddMultiRangeRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim control As B4XDaisyDualRange
	control.Initialize(Me, "FormDualRange")
	control.AddToParent(mRows, 8dip, mItemsHeight, mRowWidth, 62dip)
	control.LabelVisible = True
	control.LabelAbove = mItem.Get("Title")
	control.HintText = mItem.Get("Hint")
	control.MinValue = mItem.Get("Min")
	control.MaxValue = mItem.Get("Max")
	control.StepValue = mItem.Get("Step")
	control.ShowValue = True
	Dim mProps As Map = mItem.Get("Properties")
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
	If sColor <> "" Then control.Variant = sColor
	control.Required = ValueAsBoolean(mProps.GetDefault("proprequired", False))
	Dim aiPair() As Int = ParseMultiRangePair(mValues.Get(sKey), ValueAsInt(mItem.Get("Min")), ValueAsInt(mItem.Get("Max")))
	control.setValues(aiPair(0), aiPair(1))
	control.Enabled = ValueAsBoolean(mProps.GetDefault("propenabled", True))
	control.Tag = sKey
	mControls.Put(sKey, control)
	mItemsHeight = mItemsHeight + Max(62dip, control.mBase.Height) + ResolveRowGapPx
End Sub

Private Sub ParseMultiRangePair(oValue As Object, iMin As Int, iMax As Int) As Int()
	Dim iLow As Int = iMin
	Dim iHigh As Int = iMax
	If oValue Is List Then
		Dim lstVals As List = oValue
		If lstVals.Size >= 1 Then iLow = ValueAsInt(lstVals.Get(0))
		If lstVals.Size >= 2 Then iHigh = ValueAsInt(lstVals.Get(1))
	Else
		Dim sVal As String = ValueAsString(oValue).Trim
		If sVal.Length > 0 Then
			Dim sNorm As String = sVal.Replace(",", ";").Replace("|", ";")
			If sNorm.Contains(";") Then
				Dim sParts() As String = Regex.Split(";", sNorm)
				If sParts.Length >= 1 And sParts(0).Trim.Length > 0 Then iLow = ValueAsInt(sParts(0))
				If sParts.Length >= 2 And sParts(1).Trim.Length > 0 Then iHigh = ValueAsInt(sParts(1))
			Else
				Dim iDashPos As Int = sVal.IndexOf2("-", 1)
				If iDashPos > 0 Then
					iLow = ValueAsInt(sVal.SubString2(0, iDashPos))
					iHigh = ValueAsInt(sVal.SubString(iDashPos + 1))
				Else If IsNumber(sVal) Then
					iLow = ValueAsInt(sVal)
				End If
			End If
		End If
	End If
	If iHigh < iLow Then
		Dim iTmp As Int = iLow
		iLow = iHigh
		iHigh = iTmp
	End If
	Return Array As Int(iLow, iHigh)
End Sub

Private Sub AddGroupRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim sKind As String = mItem.Get("Kind")
	Dim mOptions As Map = mItem.Get("Options")
	Dim mProps As Map = mItem.Get("Properties")
	Dim iOptionCount As Int = Max(1, mOptions.Size)
	Dim iHeight As Int = Max(78dip, Min(240dip, (iOptionCount * 36dip) + 50dip))
	Dim iActualHeight As Int = iHeight
	Dim bEmphasizeGroupBorder As Boolean = ValueAsBoolean(mProps.GetDefault("propemphasizeborder", mEmphasizeGroupBorders))
	Dim bGroupInputBorder As Boolean = ValueAsBoolean(mProps.GetDefault("propinputborder", mInputGroupBorders))
	Dim iGroupBg As Int = ResolveGroupBackgroundColor(mProps)
	Select Case sKind
		Case "radiogroup"
			Dim radioControl As B4XDaisyRadioGroup
			radioControl.Initialize(Me, "FormRadio")
			radioControl.Legend = mItem.Get("Title")
			radioControl.LabelAbove = True
			radioControl.HintText = mItem.Get("Hint")
			radioControl.EmphasizeBorder = bEmphasizeGroupBorder
			radioControl.InputBorder = bGroupInputBorder
			If iGroupBg <> 0 Then radioControl.BackgroundColor = iGroupBg
			Dim sRadioColor As String = ResolveGroupItemColor(mProps)
			If sRadioColor <> "" Then radioControl.RadioColor = sRadioColor
			radioControl.Required = ValueAsBoolean(mProps.GetDefault("proprequired", False))
			radioControl.AutoHeight = True
			radioControl.Items = mOptions
			radioControl.Checked = ValueAsString(mValues.Get(sKey))
			radioControl.AddToParent(mRows, 8dip, mItemsHeight, mRowWidth, iHeight)
			iActualHeight = Max(56dip, radioControl.mBase.Height)
			mControls.Put(sKey, radioControl)
		Case "checkboxgroup"
			Dim checkGroupControl As B4XDaisyCheckboxGroup
			checkGroupControl.Initialize(Me, "FormCheckboxGroup")
			checkGroupControl.Legend = mItem.Get("Title")
			checkGroupControl.LabelAbove = True
			checkGroupControl.HintText = mItem.Get("Hint")
			checkGroupControl.EmphasizeBorder = bEmphasizeGroupBorder
			checkGroupControl.InputBorder = bGroupInputBorder
			If iGroupBg <> 0 Then checkGroupControl.BackgroundColor = iGroupBg
			Dim sCheckboxColor As String = ResolveGroupItemColor(mProps)
			If sCheckboxColor <> "" Then checkGroupControl.CheckboxColor = sCheckboxColor
			checkGroupControl.Required = ValueAsBoolean(mProps.GetDefault("proprequired", False))
			checkGroupControl.AutoHeight = True
			checkGroupControl.Items = mOptions
			checkGroupControl.Checked = ValueAsString(mValues.Get(sKey))
			checkGroupControl.AddToParent(mRows, 8dip, mItemsHeight, mRowWidth, iHeight)
			iActualHeight = Max(56dip, checkGroupControl.mBase.Height)
			mControls.Put(sKey, checkGroupControl)
		Case "togglegroup"
			Dim toggleGroupControl As B4XDaisyToggleGroup
			toggleGroupControl.Initialize(Me, "FormToggleGroup")
			toggleGroupControl.Legend = mItem.Get("Title")
			toggleGroupControl.LabelAbove = True
			toggleGroupControl.HintText = mItem.Get("Hint")
			toggleGroupControl.EmphasizeBorder = bEmphasizeGroupBorder
			toggleGroupControl.InputBorder = bGroupInputBorder
			If iGroupBg <> 0 Then toggleGroupControl.BackgroundColor = iGroupBg
			Dim sToggleColor As String = ResolveGroupItemColor(mProps)
			If sToggleColor <> "" Then toggleGroupControl.ToggleColor = sToggleColor
			toggleGroupControl.Required = ValueAsBoolean(mProps.GetDefault("proprequired", False))
			toggleGroupControl.AutoHeight = True
			toggleGroupControl.Items = mOptions
			toggleGroupControl.Checked = ValueAsString(mValues.Get(sKey))
			toggleGroupControl.AddToParent(mRows, 8dip, mItemsHeight, mRowWidth, iHeight)
			iActualHeight = Max(56dip, toggleGroupControl.mBase.Height)
			mControls.Put(sKey, toggleGroupControl)
		Case "groupselect"
			Dim badgeGroupControl As B4XDaisyBadgeGroupSelect
			badgeGroupControl.Initialize(Me, "FormBadgeGroup")
			badgeGroupControl.Legend = mItem.Get("Title")
			badgeGroupControl.LabelAbove = True
			badgeGroupControl.HintText = mItem.Get("Hint")
			badgeGroupControl.EmphasizeBorder = bEmphasizeGroupBorder
			badgeGroupControl.InputBorder = bGroupInputBorder
			If iGroupBg <> 0 Then badgeGroupControl.setBackgroundColor(iGroupBg)
			Dim sBadgeBaseColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
			Dim sBadgeActiveColor As String = ValueAsString(mProps.GetDefault("propactivecolor", "")).Trim
			If sBadgeActiveColor = "" Then sBadgeActiveColor = sBadgeBaseColor
			If sBadgeBaseColor <> "" Then
				badgeGroupControl.BadgeColor = sBadgeBaseColor
				If sBadgeActiveColor.ToLowerCase = sBadgeBaseColor.ToLowerCase Then badgeGroupControl.BadgeStyle = "outline"
			End If
			If sBadgeActiveColor <> "" Then
				Dim iCheckedBg As Int = ResolvePropColorInt(sBadgeActiveColor, False)
				Dim iCheckedTxt As Int = ResolvePropColorInt(sBadgeActiveColor, True)
				If iCheckedBg <> 0 Then badgeGroupControl.setBadgeCheckedColor(iCheckedBg)
				If iCheckedTxt <> 0 Then badgeGroupControl.setBadgeCheckedTextColor(iCheckedTxt)
			End If
			Dim sGroupSize As String = ValueAsString(mProps.GetDefault("propsize", "")).Trim
			If sGroupSize <> "" Then ApplyGroupSelectSizeProps(badgeGroupControl, sGroupSize)
			badgeGroupControl.BadgeSelectionMode = IIf(ValueAsBoolean(mProps.GetDefault("propsingleselect", False)), "single", "multiple")
			badgeGroupControl.Required = ValueAsBoolean(mProps.GetDefault("proprequired", False))
			badgeGroupControl.AutoHeight = True
			badgeGroupControl.Items = mOptions
			badgeGroupControl.Selected = ValueAsString(mValues.Get(sKey))
			badgeGroupControl.AddToParent(mRows, 8dip, mItemsHeight, mRowWidth, iHeight)
			iActualHeight = Max(56dip, badgeGroupControl.mBase.Height)
			mControls.Put(sKey, badgeGroupControl)
		Case "filter"
			Dim filterControl As B4XDaisyFilter
			filterControl.Initialize(Me, "FormFilter")
			filterControl.LabelAbove = mItem.Get("Title")
			Dim sFilterColor As String = ResolveGroupItemColor(mProps)
			If sFilterColor <> "" Then filterControl.Variant = sFilterColor
			Dim sFilterSize As String = ValueAsString(mProps.GetDefault("propsize", "")).Trim
			If sFilterSize <> "" Then filterControl.Size = sFilterSize
			Dim sFilterShape As String = ValueAsString(mProps.GetDefault("propshape", "")).Trim
			If sFilterShape <> "" Then filterControl.Rounded = sFilterShape
			Dim sFilterShadow As String = ValueAsString(mProps.GetDefault("propshadow", "none")).Trim
			If sFilterShadow = "" Then sFilterShadow = "none"
			filterControl.Shadow = sFilterShadow
			filterControl.OptionsMap = mOptions
			Dim bFilterSingle As Boolean = ValueAsBoolean(mProps.GetDefault("propsingleselect", mFilterSingleSelect))
			filterControl.MultiSelect = (bFilterSingle = False)
			filterControl.AutoHeight = True
			filterControl.AddToParent(mRows, 8dip, mItemsHeight, mRowWidth, iHeight)
			filterControl.Checked = ValueAsString(mValues.Get(sKey))
			iActualHeight = Max(48dip, filterControl.mBase.Height)
			filterControl.Tag = CreateMap("Key": sKey, "Height": iActualHeight)
			mControls.Put(sKey, filterControl)
	End Select
	mItemsHeight = mItemsHeight + iActualHeight
	If sKind = "filter" Then
		AddRowHintAndError(sKey, mItem)
	End If
	mItemsHeight = mItemsHeight + ResolveRowGapPx
End Sub

Private Sub AddRowHintAndError(sKey As String, mItem As Map)
	Dim sHint As String = ValueAsString(mItem.Get("Hint"))
	If sHint <> "" Then AddHintRow(sHint)
	If mValidationErrors.ContainsKey(sKey) Then
		Dim lblErr As Label
		lblErr.Initialize("")
		lblErr.Text = ValueAsString(mValidationErrors.Get(sKey))
		lblErr.TextSize = 12
		lblErr.TextColor = xui.Color_Red
		Dim vErr As B4XView = lblErr
		mRows.AddView(vErr, 8dip, mItemsHeight, mRowWidth, 24dip)
		mAuxControls.Put(sKey, vErr)
		mItemsHeight = mItemsHeight + 24dip
	End If
End Sub

Private Sub AddRatingRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim control As B4XDaisyRating
	control.Initialize(Me, "FormRating")
	control.AddToParent(mRows, 8dip, mItemsHeight, mRowWidth, 52dip)
	control.LabelVisible = True
	control.LabelAbove = mItem.Get("Title")
	control.HintText = mItem.Get("Hint")
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
	If sColor <> "" Then control.Variant = sColor
	Dim sShape As String = ValueAsString(mProps.GetDefault("propshape", "")).Trim
	If sShape <> "" Then control.IconStyle = sShape
	control.Value = ValueAsFloat(mValues.Get(sKey))
	control.MaxValue = Max(1, ValueAsInt(mItem.GetDefault("Max", mProps.GetDefault("propmax", 5))))
	control.Required = ValueAsBoolean(mProps.GetDefault("proprequired", False))
	control.ReadOnly = ValueAsBoolean(mProps.GetDefault("propreadonly", False))
	control.Enabled = ValueAsBoolean(mProps.GetDefault("propenabled", True))
	control.Tag = sKey
	mControls.Put(sKey, control)
	mItemsHeight = mItemsHeight + Max(52dip, control.mBase.Height) + ResolveRowGapPx
End Sub

Private Sub AddSignatureRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim sigControl As B4XDaisySignature
	sigControl.Initialize(Me, "FormSignature")
	Dim iMinH As Int = Max(80, ValueAsInt(mProps.GetDefault("propminheight", 140)))
	Dim bSaveVisible As Boolean = ValueAsBoolean(mProps.GetDefault("propsavevisible", False))
	Dim bClearVisible As Boolean = ValueAsBoolean(mProps.GetDefault("propclearvisible", True))
	sigControl.Legend = mItem.Get("Title")
	sigControl.LabelAbove = True
	sigControl.HintText = ValueAsString(mItem.Get("Hint"))
	sigControl.ErrorText = ValueAsString(mProps.GetDefault("properrortext", "A value is required."))
	sigControl.Required = ValueAsBoolean(mProps.GetDefault("proprequired", False))
	sigControl.InputBorder = ValueAsBoolean(mProps.GetDefault("propinputborder", mInputGroupBorders))
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
	If sColor <> "" Then sigControl.Variant = sColor
	Dim iGroupBg As Int = ResolveGroupBackgroundColor(mProps)
	If iGroupBg <> 0 Then sigControl.BackgroundColor = iGroupBg
	Dim iPadBg As Int = ResolvePropColorInt(ValueAsString(mProps.GetDefault("proppadbgcolor", "")), False)
	If iPadBg <> 0 Then sigControl.PadBackgroundColor = iPadBg
	Dim iPenCol As Int = ResolvePropColorInt(ValueAsString(mProps.GetDefault("proppencolor", "")), True)
	If iPenCol <> 0 Then sigControl.PenColor = iPenCol
	Dim sFmt As String = ValueAsString(mProps.GetDefault("propbitmapformat", "")).Trim
	If sFmt <> "" Then sigControl.BitMapFormat = sFmt
	sigControl.MinHeight = iMinH
	sigControl.ClearButtonVisible = bClearVisible
	sigControl.SaveButtonVisible = bSaveVisible
	ApplySignatureButtonProps(sigControl, mProps, "propclearbutton", True)
	ApplySignatureButtonProps(sigControl, mProps, "propsavebutton", False)
	sigControl.AutoHeight = True
	sigControl.DisallowParentIntercept = True
	sigControl.AddToParent(mRows, 8dip, mItemsHeight, mRowWidth, (iMinH * 1dip) + 90dip)
	Dim sSaved As String = ValueAsString(mValues.Get(sKey)).Trim
	If sSaved <> "" Then sigControl.DataURL = sSaved
	sigControl.Tag = sKey
	mControls.Put(sKey, sigControl)
	Dim iActualH As Int = Max((iMinH * 1dip) + 40dip, sigControl.mBase.Height)
	mItemsHeight = mItemsHeight + iActualH + ResolveRowGapPx
End Sub

Private Sub AddOTPRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim otpControl As B4XDaisyOTP
	otpControl.Initialize(Me, "FormOTP")
	Dim iLen As Int = Max(2, Min(10, ValueAsInt(mProps.GetDefault("proplength", mProps.GetDefault("Length", 4)))))
	otpControl.Length = iLen
	Dim sInputType As String = ValueAsString(mProps.GetDefault("propinputtype", mProps.GetDefault("InputType", "number"))).Trim.ToLowerCase
	If sInputType = "text" Or sInputType = "number" Then otpControl.InputType = sInputType
	Dim sSeparators As String = ValueAsString(mProps.GetDefault("propseparators", mProps.GetDefault("Separators", ""))).Trim
	If sSeparators <> "" Then otpControl.Separators = sSeparators
	Dim sPattern As String = ValueAsString(mProps.GetDefault("proppattern", mProps.GetDefault("Pattern", ""))).Trim
	If sPattern <> "" Then otpControl.Pattern = sPattern
	Dim sShape As String = ValueAsString(mProps.GetDefault("propshape", mProps.GetDefault("Shape", ""))).Trim.ToLowerCase
	If sShape <> "" Then otpControl.Shape = sShape
	Dim sFill As String = ValueAsString(mProps.GetDefault("propfill", mProps.GetDefault("Fill", ""))).Trim.ToLowerCase
	If sFill <> "" Then otpControl.Fill = sFill
	Dim sSize As String = ValueAsString(mProps.GetDefault("propsize", mProps.GetDefault("Size", ""))).Trim.ToLowerCase
	If sSize <> "" Then otpControl.Size = sSize
	If mProps.ContainsKey("propgap") Or mProps.ContainsKey("Gap") Then
		otpControl.Gap = ValueAsInt(mProps.GetDefault("propgap", mProps.GetDefault("Gap", -1)))
	End If
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
	If sColor <> "" Then otpControl.Variant = sColor
	Dim sFocusVar As String = ValueAsString(mProps.GetDefault("propfocusvariant", mProps.GetDefault("FocusVariant", ""))).Trim
	If sFocusVar <> "" Then otpControl.FocusVariant = sFocusVar
	otpControl.LabelAbove = ValueAsString(mItem.Get("Title"))
	otpControl.HintText = ValueAsString(mItem.Get("Hint"))
	otpControl.Description = ValueAsString(mProps.GetDefault("propdescription", mProps.GetDefault("Description", "")))
	otpControl.Required = ValueAsBoolean(mProps.GetDefault("proprequired", False))
	otpControl.ReadOnly = ValueAsBoolean(mProps.GetDefault("propreadonly", False))
	otpControl.Enabled = ValueAsBoolean(mProps.GetDefault("propenabled", True))
	otpControl.Value = ValueAsString(mValues.Get(sKey))
	otpControl.Tag = sKey
	otpControl.AddToParent(mRows, 8dip, mItemsHeight, mRowWidth, 0)
	mControls.Put(sKey, otpControl)
	mItemsHeight = mItemsHeight + Max(48dip, otpControl.GetActualHeight) + ResolveRowGapPx
End Sub

Private Sub AddSegmentRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim mOptions As Map = mItem.Get("Options")
	Dim iCapH As Int = AddRowCaption(mItem.Get("Title"), mItemsHeight, 24dip)
	Dim segCtrl As B4XDaisySegment
	segCtrl.Initialize(Me, "FormSegment")
	Dim sActiveCol As String = ResolveGroupItemColor(mProps)
	If sActiveCol <> "" Then segCtrl.ActiveColor = sActiveCol
	Dim sBgVar As String = ValueAsString(mProps.GetDefault("propbgcolor", "")).Trim
	If sBgVar <> "" Then segCtrl.BackgroundColor = sBgVar
	Dim sBtnSize As String = ValueAsString(mProps.GetDefault("propsize", "md")).Trim
	If sBtnSize <> "" Then segCtrl.ButtonSize = sBtnSize
	Dim sBtnLayout As String = ValueAsString(mProps.GetDefault("propbuttonlayout", "")).Trim
	If sBtnLayout <> "" Then segCtrl.ButtonLayout = sBtnLayout
	Dim sShape As String = ValueAsString(mProps.GetDefault("propshape", "")).Trim
	If sShape <> "" Then segCtrl.Rounded = sShape
	segCtrl.Scrollable = ValueAsBoolean(mProps.GetDefault("propscrollable", False))
	segCtrl.Disabled = Not(ValueAsBoolean(mProps.GetDefault("propenabled", True)))
	segCtrl.AddToParent(mRows, 8dip, mItemsHeight + iCapH, mRowWidth, 0)
	If mOptions.IsInitialized Then
		For Each sOptKey As String In mOptions.Keys
			Dim oOptVal As Object = mOptions.Get(sOptKey)
			If oOptVal Is Map Then
				Dim mOpt As Map = oOptVal
				segCtrl.AddButton(sOptKey, ValueAsString(mOpt.GetDefault("Text", mOpt.GetDefault("text", sOptKey))), ValueAsString(mOpt.GetDefault("Icon", mOpt.GetDefault("icon", ""))))
			Else
				segCtrl.AddButton(sOptKey, ValueAsString(oOptVal), "")
			End If
		Next
	End If
	segCtrl.SetValue(ValueAsString(mValues.Get(sKey)))
	mControls.Put(sKey, segCtrl)
	mItemsHeight = mItemsHeight + iCapH + Max(36dip, segCtrl.mBase.Height)
	AddRowHintAndError(sKey, mItem)
	mItemsHeight = mItemsHeight + ResolveRowGapPx
End Sub

Private Sub AddBreadcrumbsRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim iCapH As Int = AddRowCaption(mItem.Get("Title"), mItemsHeight, 24dip)
	Dim bcCtrl As B4XDaisyBreadcrumbs
	bcCtrl.Initialize(Me, "FormBreadcrumbs")
	Dim sTextSize As String = ValueAsString(mProps.GetDefault("proptextsize", "text-sm")).Trim
	If sTextSize <> "" Then bcCtrl.TextSize = sTextSize
	bcCtrl.CurrentIndex = ValueAsInt(mValues.Get(sKey))
	bcCtrl.Enabled = ValueAsBoolean(mProps.GetDefault("propenabled", True))
	bcCtrl.AddToParent(mRows, 8dip, mItemsHeight + iCapH, mRowWidth, 36dip)
	Dim oRawOpts As Object = mProps.GetDefault("propoptions", mItem.Get("Options"))
	If oRawOpts Is List Or (oRawOpts <> Null And GetType(oRawOpts).StartsWith("[")) Then
		Dim lstRaw As List = ValueAsList(oRawOpts)
		For Each oEntry As Object In lstRaw
			If oEntry Is Map Then
				Dim mEntry As Map = oEntry
				bcCtrl.AddItem(ValueAsString(mEntry.GetDefault("Id", mEntry.GetDefault("Key", ""))), ValueAsString(mEntry.GetDefault("Text", mEntry.GetDefault("text", ""))), ValueAsString(mEntry.GetDefault("IconPath", mEntry.GetDefault("Icon", ""))), ValueAsBoolean(mEntry.GetDefault("Clickable", True)))
			Else
				Dim sCrumb As String = ValueAsString(oEntry)
				bcCtrl.AddItem(sCrumb, sCrumb, "", True)
			End If
		Next
	Else
		Dim mOpts As Map = mItem.Get("Options")
		If mOpts.IsInitialized Then
			For Each sCrumbKey As String In mOpts.Keys
				bcCtrl.AddItem(sCrumbKey, ValueAsString(mOpts.Get(sCrumbKey)), "", True)
			Next
		End If
	End If
	bcCtrl.Tag = sKey
	mControls.Put(sKey, bcCtrl)
	mItemsHeight = mItemsHeight + iCapH + Max(36dip, bcCtrl.GetComputedHeight)
	AddRowHintAndError(sKey, mItem)
	mItemsHeight = mItemsHeight + ResolveRowGapPx
End Sub

Private Sub AddButtonRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim sTitle As String = ValueAsString(mItem.Get("Title"))
	Dim sBtnText As String = ValueAsString(mProps.GetDefault("proptext", mValues.Get(sKey))).Trim
	If sBtnText = "" Then sBtnText = sTitle
	Dim iStartTop As Int = mItemsHeight
	If sTitle.Trim.Length > 0 And sTitle <> sBtnText Then
		Dim iCapH As Int = AddRowCaption(sTitle, mItemsHeight, 24dip)
		iStartTop = mItemsHeight + iCapH
	End If
	Dim btnCtrl As B4XDaisyButton
	btnCtrl.Initialize(Me, "FormButton")
	btnCtrl.Text = sBtnText
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "primary")).Trim
	If sColor <> "" Then btnCtrl.Variant = sColor
	Dim sStyle As String = ValueAsString(mProps.GetDefault("propstyle", "solid")).Trim
	If sStyle <> "" Then btnCtrl.Style = sStyle
	Dim sSize As String = ValueAsString(mProps.GetDefault("propsize", "md")).Trim
	If sSize <> "" Then btnCtrl.Size = sSize
	Dim sIcon As String = ValueAsString(mProps.GetDefault("propicon", "")).Trim
	If sIcon <> "" Then btnCtrl.IconName = sIcon
	btnCtrl.Block = ValueAsBoolean(mProps.GetDefault("propblock", True))
	If mProps.ContainsKey("propmargin") Then
		btnCtrl.Margin = ValueAsString(mProps.Get("propmargin"))
	Else If btnCtrl.Block Then
		btnCtrl.Margin = "mr-2"
	End If
	btnCtrl.Enabled = ValueAsBoolean(mProps.GetDefault("propenabled", True))
	btnCtrl.Loading = ValueAsBoolean(mProps.GetDefault("proploading", False))
	btnCtrl.Tag = sKey
	Dim iBtnH As Int = Max(36dip, btnCtrl.GetComputedHeight)
	If mProps.ContainsKey("propheight") Then
		iBtnH = Max(28dip, ResolveCaptureSizeDip(mProps, "propheight", iBtnH))
	End If
	btnCtrl.AddToParent(mRows, mRowLeft, iStartTop, mRowWidth, iBtnH)
	mControls.Put(sKey, btnCtrl)
	mItemsHeight = iStartTop + Max(iBtnH, btnCtrl.mBase.Height)
	AddRowHintAndError(sKey, mItem)
	mItemsHeight = mItemsHeight + ResolveItemGapPx(mProps)
End Sub

Private Sub AddPDFViewRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim iCapH As Int = AddRowCaption(mItem.Get("Title"), mItemsHeight, 24dip)
	Dim pdfCtrl As B4XDaisyPDFView
	pdfCtrl.Initialize(Me, "FormPDFView")
	Dim iPdfH As Int = Max(120dip, ResolveCaptureSizeDip(mProps, "propheight", 520dip))
	pdfCtrl.AddToParent(mRows, 8dip, mItemsHeight + iCapH, mRowWidth, iPdfH)
	pdfCtrl.ShowToolbar = ValueAsBoolean(mProps.GetDefault("propshowtoolbar", True))
	pdfCtrl.AutoSpacing = ValueAsBoolean(mProps.GetDefault("propautospacing", True))
	pdfCtrl.EnableSwipe = ValueAsBoolean(mProps.GetDefault("propenableswipe", True))
	pdfCtrl.PageSnap = ValueAsBoolean(mProps.GetDefault("proppagesnap", True))
	pdfCtrl.SwipeHorizontal = ValueAsBoolean(mProps.GetDefault("propswipehorizontal", False))
	Dim sPdfShadow As String = ValueAsString(mProps.GetDefault("propshadow", "sm")).Trim
	If sPdfShadow = "" Then sPdfShadow = "sm"
	pdfCtrl.Shadow = sPdfShadow
	Dim sPdfRounded As String = ValueAsString(mProps.GetDefault("proprounded", "rounded-box")).Trim
	If sPdfRounded = "" Then sPdfRounded = "rounded-box"
	pdfCtrl.Rounded = sPdfRounded
	Dim sSource As String = ValueAsString(mValues.Get(sKey)).Trim
	Dim sDir As String = ValueAsString(mProps.GetDefault("propdir", "")).Trim
	If sSource <> "" Then
		If sDir <> "" Then
			pdfCtrl.LoadFile(sDir, sSource)
		Else
			pdfCtrl.LoadAsset(sSource)
		End If
	End If
	mControls.Put(sKey, pdfCtrl)
	mItemsHeight = mItemsHeight + iCapH + iPdfH
	AddRowHintAndError(sKey, mItem)
	mItemsHeight = mItemsHeight + ResolveRowGapPx
End Sub

Private Sub AddShineButtonRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim iCapH As Int = AddRowCaption(mItem.Get("Title"), mItemsHeight, 24dip)
	Dim shineCtrl As B4XDaisyShineButton
	shineCtrl.Initialize(Me, "FormShineButton")
	Dim sShape As String = ValueAsString(mProps.GetDefault("propshape", "heart")).Trim
	If sShape <> "" Then shineCtrl.Shape = sShape
	Dim sIcon As String = ValueAsString(mProps.GetDefault("propicon", "")).Trim
	Dim sSize As String = ValueAsString(mProps.GetDefault("propsize", "md")).Trim
	If sSize <> "" Then shineCtrl.Size = sSize
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "primary")).Trim
	If sColor <> "" Then shineCtrl.Variant = sColor
	shineCtrl.Checked = ValueAsBoolean(mValues.Get(sKey))
	Dim iSz As Int = Max(36dip, shineCtrl.getPreferredHeight)
	Dim iLeft As Int = ResolveHorizontalOffset(mProps, iSz, "left")
	shineCtrl.AddToParent(mRows, iLeft, mItemsHeight + iCapH, iSz, iSz)
	If sIcon <> "" Then shineCtrl.SetSvgAsset(sIcon)
	mControls.Put(sKey, shineCtrl)
	mItemsHeight = mItemsHeight + iCapH + Max(iSz, shineCtrl.mBase.Height)
	AddRowHintAndError(sKey, mItem)
	mItemsHeight = mItemsHeight + ResolveRowGapPx
End Sub

Private Sub AddSvgIconRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim iCapH As Int = AddRowCaption(mItem.Get("Title"), mItemsHeight, 24dip)
	Dim svgCtrl As B4XDaisySvgIcon
	svgCtrl.Initialize(Me, "FormSvgIcon")
	Dim sAsset As String = ValueAsString(mProps.GetDefault("propicon", mValues.Get(sKey))).Trim
	If sAsset <> "" Then svgCtrl.SvgAsset = sAsset
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
	If sColor <> "" Then svgCtrl.Variant = sColor
	svgCtrl.PreserveColors = ValueAsBoolean(mProps.GetDefault("proppreservecolors", False))
	svgCtrl.Clickable = ValueAsBoolean(mProps.GetDefault("propenabled", True))
	Dim iIconSz As Int = Max(16dip, ResolveCaptureSizeDip(mProps, "propsize", 32dip))
	Dim iLeft As Int = ResolveHorizontalOffset(mProps, iIconSz, "left")
	svgCtrl.Tag = sKey
	svgCtrl.AddToParent(mRows, iLeft, mItemsHeight + iCapH, iIconSz, iIconSz)
	mControls.Put(sKey, svgCtrl)
	mItemsHeight = mItemsHeight + iCapH + Max(iIconSz, svgCtrl.GetActualHeight)
	AddRowHintAndError(sKey, mItem)
	mItemsHeight = mItemsHeight + ResolveRowGapPx
End Sub

Private Sub AddSwapRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim iCapH As Int = AddRowCaption(mItem.Get("Title"), mItemsHeight, 24dip)
	Dim swapCtrl As B4XDaisySwap
	swapCtrl.Initialize(Me, "FormSwap")
	Dim sSwapType As String = ValueAsString(mProps.GetDefault("propswaptype", "text")).Trim
	If sSwapType <> "" Then swapCtrl.SwapType = sSwapType
	Dim sSwapStyle As String = ValueAsString(mProps.GetDefault("propstyle", "none")).Trim
	If sSwapStyle <> "" Then swapCtrl.SwapStyle = sSwapStyle
	swapCtrl.OnText = ValueAsString(mProps.GetDefault("propontext", "ON"))
	swapCtrl.OffText = ValueAsString(mProps.GetDefault("propofftext", "OFF"))
	Dim sIndText As String = ValueAsString(mProps.GetDefault("propindeterminatetext", ""))
	If sIndText <> "" Then swapCtrl.IndeterminateText = sIndText
	Dim sTextSize As String = ValueAsString(mProps.GetDefault("proptextsize", "text-sm")).Trim
	If sTextSize <> "" Then swapCtrl.TextSize = sTextSize
	Dim sOnVar As String = ValueAsString(mProps.GetDefault("propactivecolor", mProps.GetDefault("propcolor", ""))).Trim
	If sOnVar <> "" Then swapCtrl.setOnTextColorVariant(sOnVar)
	Dim iSwapSz As Int = Max(36dip, ResolveCaptureSizeDip(mProps, "propsize", 48dip))
	Dim iLeft As Int = ResolveHorizontalOffset(mProps, iSwapSz, "left")
	swapCtrl.AddToParent(mRows, iLeft, mItemsHeight + iCapH, iSwapSz, iSwapSz)
	Dim oCurVal As Object = mValues.Get(sKey)
	If oCurVal Is Boolean Then
		swapCtrl.Checked = oCurVal
	Else
		Dim sVal As String = ValueAsString(oCurVal).ToLowerCase.Trim
		If sVal = "true" Or sVal = "1" Or sVal = "on" Then
			swapCtrl.State = "on"
		Else If sVal = "indeterminate" Then
			swapCtrl.State = "indeterminate"
		Else
			swapCtrl.State = "off"
		End If
	End If
	swapCtrl.Tag = sKey
	mControls.Put(sKey, swapCtrl)
	mItemsHeight = mItemsHeight + iCapH + Max(iSwapSz, swapCtrl.GetComputedHeight)
	AddRowHintAndError(sKey, mItem)
	mItemsHeight = mItemsHeight + ResolveRowGapPx
End Sub

Private Sub AddAlertRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim alertCtrl As B4XDaisyAlert
	alertCtrl.Initialize(Me, "FormAlert")
	alertCtrl.Title = ValueAsString(mItem.Get("Title"))
	alertCtrl.Text = ValueAsString(mValues.Get(sKey))
	alertCtrl.Description = ValueAsString(mItem.Get("Hint"))
	Dim sVariant As String = ValueAsString(mProps.GetDefault("propcolor", "info")).Trim
	If sVariant <> "" Then alertCtrl.Variant = sVariant
	Dim sStyle As String = ValueAsString(mProps.GetDefault("propstyle", "soft")).Trim
	If sStyle <> "" Then alertCtrl.AlertStyle = sStyle
	Dim sIcon As String = ValueAsString(mProps.GetDefault("propicon", "")).Trim
	If sIcon <> "" Then alertCtrl.IconAsset = sIcon
	alertCtrl.AutoResize = True
	alertCtrl.AutoHeight = True
	alertCtrl.Tag = sKey
	alertCtrl.AddToParent(mRows, mRowLeft, mItemsHeight, mRowWidth, 48dip)
	mControls.Put(sKey, alertCtrl)
	mItemsHeight = mItemsHeight + Max(48dip, alertCtrl.GetComputedHeight) + ResolveItemGapPx(mProps)
End Sub

Private Sub AddAuraRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim iCapH As Int = AddRowCaption(mItem.Get("Title"), mItemsHeight, 24dip)
	Dim auraCtrl As B4XDaisyAura
	auraCtrl.Initialize(Me, "FormAura")
	Dim sStyle As String = ValueAsString(mProps.GetDefault("propstyle", "default")).Trim
	If sStyle <> "" Then auraCtrl.Style = sStyle
	Dim sSize As String = ValueAsString(mProps.GetDefault("propsize", "md")).Trim
	If sSize <> "" Then auraCtrl.Size = sSize
	Dim iCol As Int = ResolvePropColorInt(ValueAsString(mProps.GetDefault("propcolor", "")), False)
	If iCol <> 0 Then auraCtrl.Color = iCol
	auraCtrl.Rounded = ValueAsString(mProps.GetDefault("propshape", "rounded-lg"))
	auraCtrl.AutoStart = ValueAsBoolean(mProps.GetDefault("propautostart", True))
	Dim iInnerH As Int = Max(40dip, ResolveCaptureSizeDip(mProps, "propheight", 48dip))
	Dim iInnerW As Int = Max(80dip, mRowWidth - 20dip)
	auraCtrl.Tag = sKey
	auraCtrl.AddToParent(mRows, 8dip, mItemsHeight + iCapH, iInnerW, iInnerH)
	Dim lblAura As B4XDaisyText
	lblAura.Initialize(Me, "")
	lblAura.Text = ValueAsString(mValues.Get(sKey))
	lblAura.HAlign = "CENTER"
	lblAura.VAlign = "CENTER"
	lblAura.AutoResize = False
	lblAura.BackgroundColor = B4XDaisyVariants.GetTokenColor("--color-base-100", xui.Color_White)
	lblAura.AddToParent(auraCtrl.getContentContainer, 0, 0, auraCtrl.getContentContainer.Width, auraCtrl.getContentContainer.Height)
	mControls.Put(sKey, auraCtrl)
	mItemsHeight = mItemsHeight + iCapH + Max(iInnerH, auraCtrl.GetComputedHeight)
	AddRowHintAndError(sKey, mItem)
	mItemsHeight = mItemsHeight + ResolveRowGapPx
End Sub

Private Sub AddBadgeRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim bToggle As Boolean = ValueAsBoolean(mProps.GetDefault("proptoggle", False))
	Dim iCapH As Int = AddRowCaption(mItem.Get("Title"), mItemsHeight, 24dip)
	Dim badgeCtrl As B4XDaisyBadge
	badgeCtrl.Initialize(Me, "FormBadge")
	badgeCtrl.Toggle = bToggle
	badgeCtrl.Id = sKey
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "primary")).Trim
	If sColor <> "" Then badgeCtrl.Variant = sColor
	Dim sStyle As String = ValueAsString(mProps.GetDefault("propstyle", "solid")).Trim
	If sStyle <> "" Then badgeCtrl.BadgeStyle = sStyle
	Dim sSize As String = ValueAsString(mProps.GetDefault("propsize", "md")).Trim
	If sSize <> "" Then badgeCtrl.Size = sSize
	Dim sIcon As String = ValueAsString(mProps.GetDefault("propicon", "")).Trim
	If sIcon <> "" Then badgeCtrl.IconAsset = sIcon
	badgeCtrl.Closable = ValueAsBoolean(mProps.GetDefault("propclosable", False))
	badgeCtrl.Clickable = ValueAsBoolean(mProps.GetDefault("propenabled", True))
	If bToggle Then
		badgeCtrl.Text = ValueAsString(mProps.GetDefault("proptext", mItem.Get("Title")))
		badgeCtrl.Checked = ValueAsBoolean(mValues.Get(sKey))
	Else
		badgeCtrl.Text = ValueAsString(mValues.Get(sKey))
	End If
	badgeCtrl.Tag = sKey
	badgeCtrl.AddToParent(mRows, 8dip, mItemsHeight + iCapH, 0, 0)
	mControls.Put(sKey, badgeCtrl)
	mItemsHeight = mItemsHeight + iCapH + Max(28dip, badgeCtrl.GetComputedHeight)
	AddRowHintAndError(sKey, mItem)
	mItemsHeight = mItemsHeight + ResolveRowGapPx
End Sub

Private Sub AddCodeViewRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim iCapH As Int = AddRowCaption(mItem.Get("Title"), mItemsHeight, 24dip)
	Dim codeCtrl As B4XDaisyCodeView
	codeCtrl.Initialize(Me, "FormCodeView")
	codeCtrl.Language = ValueAsString(mProps.GetDefault("proplanguage", "json"))
	codeCtrl.Theme = ValueAsString(mProps.GetDefault("proptheme", "daisyui"))
	codeCtrl.ShowHeader = ValueAsBoolean(mProps.GetDefault("propshowheader", True))
	codeCtrl.ShowLineNumbers = ValueAsBoolean(mProps.GetDefault("propshowlinenumbers", True))
	codeCtrl.ShowCopyButton = ValueAsBoolean(mProps.GetDefault("propshowcopybutton", True))
	codeCtrl.AutoHeight = ValueAsBoolean(mProps.GetDefault("propautoheight", True))
	Dim iCodeH As Int = Max(120dip, ResolveCaptureSizeDip(mProps, "propheight", 180dip))
	codeCtrl.AddToParent(mRows, 8dip, mItemsHeight + iCapH, mRowWidth, iCodeH)
	codeCtrl.Tag = sKey
	codeCtrl.Code = ValueAsString(mValues.Get(sKey))
	mControls.Put(sKey, codeCtrl)
	mItemsHeight = mItemsHeight + iCapH + Max(1dip, codeCtrl.GetComputedHeight)
	AddRowHintAndError(sKey, mItem)
	mItemsHeight = mItemsHeight + ResolveRowGapPx
End Sub

Private Sub AddCountdownRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim iCapH As Int = AddRowCaption(mItem.Get("Title"), mItemsHeight, 24dip)
	Dim cdCtrl As B4XDaisyCountdown
	cdCtrl.Initialize(Me, "FormCountdown")
	cdCtrl.CountDownType = "auto"
	cdCtrl.Format = ValueAsString(mProps.GetDefault("propformat", "days:hours:minutes:seconds"))
	cdCtrl.Labels = ValueAsString(mProps.GetDefault("proplabels", "days|hrs|min|sec"))
	cdCtrl.LabelPosition = ValueAsString(mProps.GetDefault("proplabelposition", "bottom"))
	cdCtrl.TextSize = ValueAsString(mProps.GetDefault("proptextsize", "text-lg"))
	cdCtrl.Variant = ValueAsString(mProps.GetDefault("propcolor", "primary"))
	cdCtrl.Outline = ValueAsBoolean(mProps.GetDefault("propoutline", False))
	cdCtrl.AutoStart = ValueAsBoolean(mProps.GetDefault("propautostart", True))
	cdCtrl.TargetDate = ValueAsString(mValues.Get(sKey))
	cdCtrl.Tag = sKey
	Dim iCdH As Int = Max(56dip, ResolveCaptureSizeDip(mProps, "propheight", 74dip))
	cdCtrl.AddToParent(mRows, 8dip, mItemsHeight + iCapH, mRowWidth, iCdH)
	Dim iCdW As Int = Min(mRowWidth, Max(1dip, cdCtrl.GetComputedWidth))
	Dim iCdLeft As Int = ResolveHorizontalOffset(mProps, iCdW, "center")
	Dim iActualCdH As Int = Max(iCdH, cdCtrl.GetComputedHeight)
	cdCtrl.mBase.SetLayoutAnimated(0, iCdLeft, mItemsHeight + iCapH, iCdW, iActualCdH)
	If cdCtrl.AutoStart Then cdCtrl.Start
	mControls.Put(sKey, cdCtrl)
	mItemsHeight = mItemsHeight + iCapH + iActualCdH
	AddRowHintAndError(sKey, mItem)
	mItemsHeight = mItemsHeight + ResolveRowGapPx
End Sub

Private Sub ResolveColorObject(oRaw As Object, bTextPalette As Boolean) As Int
	If oRaw = Null Then Return 0
	If IsNumber(oRaw) And (Not(oRaw Is String)) Then
		Dim iColorVal As Int = oRaw
		Return iColorVal
	End If
	Return ResolvePropColorInt(ValueAsString(oRaw), bTextPalette)
End Sub

Private Sub AddInfoCardRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim infoCtrl As B4XDaisyInfoCard
	infoCtrl.Initialize(Me, "FormInfoCard")
	Dim sType As String = ValueAsString(mProps.GetDefault("propinfortype", mProps.GetDefault("InforType", "1"))).Trim
	If sType <> "" Then infoCtrl.InforType = sType
	Dim sEffect As String = ValueAsString(mProps.GetDefault("propeffect", mProps.GetDefault("Effect", ""))).Trim
	If sEffect <> "" Then infoCtrl.Effect = sEffect
	Dim sIcon As String = ValueAsString(mProps.GetDefault("propicon", mProps.GetDefault("Icon", ""))).Trim
	infoCtrl.Icon = sIcon
	Dim sVariant As String = ValueAsString(mProps.GetDefault("propcolor", mProps.GetDefault("propvariant", mProps.GetDefault("Variant", "primary")))).Trim
	If sVariant <> "" Then infoCtrl.Variant = sVariant
	Dim iIconCol As Int = ResolveColorObject(mProps.GetDefault("propiconcolor", mProps.GetDefault("IconColor", Null)), False)
	If iIconCol <> 0 Then infoCtrl.IconColor = iIconCol
	Dim iIconTxtCol As Int = ResolveColorObject(mProps.GetDefault("propicontextcolor", mProps.GetDefault("IconTextColor", Null)), True)
	If iIconTxtCol <> 0 Then infoCtrl.IconTextColor = iIconTxtCol
	Dim iBgCol As Int = ResolveColorObject(mProps.GetDefault("propbgcolor", mProps.GetDefault("BackgroundColor", Null)), False)
	If iBgCol <> 0 Then infoCtrl.BackgroundColor = iBgCol
	Dim iTxtCol As Int = ResolveColorObject(mProps.GetDefault("proptextcolor", mProps.GetDefault("TextColor", Null)), True)
	If iTxtCol <> 0 Then infoCtrl.TextColor = iTxtCol
	Dim sShadow As String = ValueAsString(mProps.GetDefault("propshadow", mProps.GetDefault("Shadow", ""))).Trim
	If sShadow <> "" Then infoCtrl.Shadow = sShadow
	If mProps.ContainsKey("propstart") Or mProps.ContainsKey("StartFrom") Then
		infoCtrl.StartFrom = ValueAsFloat(mProps.GetDefault("propstart", mProps.GetDefault("StartFrom", 0)))
	End If
	If mProps.ContainsKey("propanimated") Or mProps.ContainsKey("Animated") Then
		infoCtrl.Animated = ValueAsBoolean(mProps.GetDefault("propanimated", mProps.GetDefault("Animated", True)))
	End If
	If mProps.ContainsKey("propduration") Or mProps.ContainsKey("Duration") Then
		infoCtrl.Duration = ValueAsInt(mProps.GetDefault("propduration", mProps.GetDefault("Duration", 2)))
	End If
	infoCtrl.Title = ValueAsString(mItem.Get("Title"))
	infoCtrl.Value = ValueAsString(mValues.Get(sKey))
	infoCtrl.Tag = sKey
	Dim iCardH As Int = Max(80dip, ResolveCaptureSizeDip(mProps, "propheight", 80dip))
	infoCtrl.AddToParent(mRows, 8dip, mItemsHeight, mRowWidth, iCardH)
	If mProps.ContainsKey("propprefix") Or mProps.ContainsKey("Prefix") Then
		infoCtrl.Prefix = ValueAsString(mProps.GetDefault("propprefix", mProps.GetDefault("Prefix", "")))
	End If
	If mProps.ContainsKey("propsuffix") Or mProps.ContainsKey("Suffix") Then
		infoCtrl.Suffix = ValueAsString(mProps.GetDefault("propsuffix", mProps.GetDefault("Suffix", "")))
	End If
	If mProps.ContainsKey("propseparator") Or mProps.ContainsKey("Separator") Then
		infoCtrl.Separator = ValueAsString(mProps.GetDefault("propseparator", mProps.GetDefault("Separator", ",")))
	End If
	If mProps.ContainsKey("propdecimal") Or mProps.ContainsKey("Decimal") Then
		infoCtrl.Decimal = ValueAsString(mProps.GetDefault("propdecimal", mProps.GetDefault("Decimal", ".")))
	End If
	If mProps.ContainsKey("propdecimalplaces") Or mProps.ContainsKey("DecimalPlaces") Then
		infoCtrl.DecimalPlaces = ValueAsInt(mProps.GetDefault("propdecimalplaces", mProps.GetDefault("DecimalPlaces", 0)))
	End If
	If mProps.ContainsKey("propusegrouping") Or mProps.ContainsKey("UseGrouping") Then
		infoCtrl.UseGrouping = ValueAsBoolean(mProps.GetDefault("propusegrouping", mProps.GetDefault("UseGrouping", True)))
	End If
	mControls.Put(sKey, infoCtrl)
	mItemsHeight = mItemsHeight + Max(iCardH, infoCtrl.GetComputedHeight)
	AddRowHintAndError(sKey, mItem)
	mItemsHeight = mItemsHeight + ResolveRowGapPx
End Sub

Private Sub ApplySignatureButtonProps(sigTarget As B4XDaisySignature, mProps As Map, sPrefix As String, bIsClear As Boolean)
	Dim sBtnText As String = ValueAsString(mProps.GetDefault(sPrefix & "text", "")).Trim
	Dim oBgRaw As Object = mProps.GetDefault(sPrefix & "color", Null)
	Dim oTxtRaw As Object = mProps.GetDefault(sPrefix & "textcolor", Null)
	Dim iBgCol As Int = 0
	Dim sVariant As String = ""
	If oBgRaw <> Null Then
		If IsNumber(oBgRaw) And (Not(oBgRaw Is String)) Then
			iBgCol = oBgRaw
		Else
			Dim sBgRaw As String = ValueAsString(oBgRaw).Trim
			If sBgRaw.Length > 0 Then
				If sBgRaw.StartsWith("#") Then
					iBgCol = ResolvePropColorInt(sBgRaw, False)
				Else
					sVariant = sBgRaw
				End If
			End If
		End If
	End If
	Dim iTxtCol As Int = 0
	If oTxtRaw <> Null Then
		If IsNumber(oTxtRaw) And (Not(oTxtRaw Is String)) Then
			iTxtCol = oTxtRaw
		Else
			iTxtCol = ResolvePropColorInt(ValueAsString(oTxtRaw), True)
		End If
	End If
	If bIsClear Then
		If sBtnText.Length > 0 Then sigTarget.ClearButtonText = sBtnText
		If sVariant.Length > 0 Then sigTarget.ClearButtonVariant = sVariant
		If iBgCol <> 0 Then sigTarget.ClearButtonBackgroundColor = iBgCol
		If iTxtCol <> 0 Then sigTarget.ClearButtonTextColor = iTxtCol
	Else
		If sBtnText.Length > 0 Then sigTarget.SaveButtonText = sBtnText
		If sVariant.Length > 0 Then sigTarget.SaveButtonVariant = sVariant
		If iBgCol <> 0 Then sigTarget.SaveButtonBackgroundColor = iBgCol
		If iTxtCol <> 0 Then sigTarget.SaveButtonTextColor = iTxtCol
	End If
End Sub

Private Sub AdjustRowHeightDelta(vRowBase As B4XView, iOldHeight As Int, iNewHeight As Int)
	If vRowBase.IsInitialized = False Then Return
	Dim iRefH As Int = iOldHeight
	If mRowHeights.IsInitialized And mRowHeights.ContainsKey(vRowBase) Then
		iRefH = mRowHeights.Get(vRowBase)
	End If
	Dim iDelta As Int = iNewHeight - iRefH
	If mRowHeights.IsInitialized Then mRowHeights.Put(vRowBase, iNewHeight)
	If iDelta = 0 Then Return
	Dim iThreshold As Int = vRowBase.Top + 1dip
	For i = 0 To mRows.NumberOfViews - 1
		Dim vChild As B4XView = mRows.GetView(i)
		If vChild.IsInitialized And vChild <> vRowBase And vChild.Top > iThreshold Then
			vChild.Top = vChild.Top + iDelta
		End If
	Next
	For i = 0 To mItems.Size - 1
		Dim mRowItem As Map = mItems.Get(i)
		If ValueAsInt(mRowItem.GetDefault("Top", -1)) > iThreshold Then
			mRowItem.Put("Top", ValueAsInt(mRowItem.Get("Top")) + iDelta)
		End If
	Next
	mItemsHeight = Max(1dip, mItemsHeight + iDelta)
	Dim iBotPadPx As Int = Max(0, mHorizontalPadding) * 1dip
	mRows.Height = Max(mItemsHeight + iBotPadPx, mScroll.Height)
End Sub

Private Sub SyncRowHeight(vRowBase As B4XView)
	If vRowBase.IsInitialized = False Or mRowHeights.IsInitialized = False Then Return
	If mRowHeights.ContainsKey(vRowBase) = False Then Return
	Dim iRecordedH As Int = mRowHeights.Get(vRowBase)
	If vRowBase.Height <> iRecordedH Then
		AdjustRowHeightDelta(vRowBase, iRecordedH, vRowBase.Height)
	End If
End Sub

Private Sub AddProgressRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim sKind As String = mItem.Get("Kind")
	Dim mProps As Map = mItem.Get("Properties")
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
	If sKind = "radialprogress" Then
		Dim iCapH As Int = AddRowCaption(mItem.Get("Title"), mItemsHeight, 26dip)
		Dim radialControl As B4XDaisyRadialProgress
		radialControl.Initialize(Me, "FormRadial")
		Dim iRadialSize As Int = Max(24dip, ResolveCaptureSizeDip(mProps, "propsize", 64dip))
		Dim iRadialLeft As Int = ResolveHorizontalOffset(mProps, iRadialSize, "center")
		radialControl.AddToParent(mRows, iRadialLeft, mItemsHeight + iCapH, iRadialSize, iRadialSize)
		If sColor <> "" Then radialControl.Variant = sColor
		Dim sThickness As String = ValueAsString(mProps.GetDefault("propthickness", "")).Trim
		If sThickness <> "" Then radialControl.Thickness = sThickness
		radialControl.MaxValue = Max(1, ValueAsInt(mItem.Get("Max")))
		radialControl.Value = ValueAsInt(mValues.Get(sKey))
		mControls.Put(sKey, radialControl)
		mItemsHeight = mItemsHeight + iCapH + iRadialSize + 2dip
	Else
		Dim progressControl As B4XDaisyProgress
		progressControl.Initialize(Me, "FormProgress")
		progressControl.AddToParent(mRows, 8dip, mItemsHeight, mRowWidth, 48dip)
		If sColor <> "" Then progressControl.Variant = sColor
		progressControl.MaxValue = Max(1, ValueAsFloat(mItem.Get("Max")))
		progressControl.Value = ValueAsFloat(mValues.Get(sKey))
		progressControl.LabelVisible = True
		progressControl.ShowValue = True
		progressControl.LabelAbove = mItem.Get("Title")
		mControls.Put(sKey, progressControl)
		mItemsHeight = mItemsHeight + Max(48dip, progressControl.mBase.Height)
	End If
	Dim sHint As String = ValueAsString(mItem.Get("Hint"))
	If sHint <> "" Then AddHintRow(sHint)
	mItemsHeight = mItemsHeight + ResolveRowGapPx
End Sub

Private Sub AddFileRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim mProps As Map = mItem.Get("Properties")
	Dim control As B4XDaisyFileInput
	control.Initialize(Me, "FormFile")
	control.AddToParent(mRows, 8dip, mItemsHeight, mRowWidth, 70dip)
	control.LabelAbove = mItem.Get("Title")
	control.HintText = mItem.Get("Hint")
	control.Accept = ValueAsString(mProps.GetDefault("propaccept", ""))
	If mProps.ContainsKey("propmaxsize") Then control.SetMaxSizeSpec(mProps.Get("propmaxsize"))
	control.Required = ValueAsBoolean(mProps.GetDefault("proprequired", False))
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
	If sColor <> "" Then control.Variant = sColor
	Dim iBtnTextCol As Int = ResolvePropColorInt(ValueAsString(mProps.GetDefault("proptextcolor", "")), True)
	If iBtnTextCol <> 0 Then control.ButtonTextColor = iBtnTextCol
	If mValues.Get(sKey) <> Null Then control.FileName = ValueAsString(mValues.Get(sKey))
	If mMediaResults.ContainsKey(sKey) Then
		Dim mSavedFile As Map = mMediaResults.Get(sKey)
		Dim sSavedDataURL As String = ValueAsString(mSavedFile.GetDefault("DataURL", "")).Trim
		If sSavedDataURL <> "" Then
			control.DataURL = sSavedDataURL
		Else
			control.MimeType = ValueAsString(mSavedFile.GetDefault("MimeType", ""))
			control.FileBase64 = ValueAsString(mSavedFile.GetDefault("FileBase64", ""))
			If IsNumber(mSavedFile.GetDefault("FileSize", 0)) Then control.FileSize = mSavedFile.GetDefault("FileSize", 0)
		End If
	End If
	control.Tag = sKey
	mControls.Put(sKey, control)
	Dim iFileH As Int = Max(70dip, control.mBase.Height)
	mItemsHeight = mItemsHeight + iFileH + ResolveReservedFieldGapPx(mItem, mProps)
End Sub

Private Sub AddCaptureRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim sKind As String = mItem.Get("Kind")
	Dim mProps As Map = mItem.Get("Properties")
	Dim iCapH As Int = AddRowCaption(mItem.Get("Title"), mItemsHeight, 26dip)
	Dim iBtnSize As Int = ResolveCaptureSizeDip(mProps, "propsize", 48dip)
	Dim iIconSize As Int = ResolveCaptureSizeDip(mProps, "propiconsize", Max(16dip, Round(iBtnSize * 0.5)))
	Dim iBtnLeft As Int = ResolveHorizontalOffset(mProps, iBtnSize, "left")
	Dim iButtonTop As Int = mItemsHeight + iCapH
	Dim button As B4XDaisyButton
	button.Initialize(Me, "FormCapture")
	button.Circle = True
	button.ButtonSizeDip = iBtnSize
	button.IconSize = iIconSize
	button.IconName = CaptureButtonIcon(sKind, ValueAsString(mProps.GetDefault("propicon", "")))
	button.Text = ""
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
	If sColor <> "" Then button.Variant = sColor
	Dim sTextColor As String = ValueAsString(mProps.GetDefault("proptextcolor", "")).Trim
	Dim iTextCol As Int = 0
	If sTextColor.ToLowerCase = "white" Then
		iTextCol = xui.Color_White
	Else If sTextColor.ToLowerCase = "black" Then
		iTextCol = xui.Color_Black
	Else
		iTextCol = ResolvePropColorInt(sTextColor, True)
	End If
	If iTextCol = 0 And sColor <> "" Then
		iTextCol = B4XDaisyVariants.ResolveTextColorVariant(sColor, xui.Color_White)
	End If
	If iTextCol = 0 Then iTextCol = xui.Color_White
	button.TextColor = iTextCol
	button.IconColor = iTextCol
	button.Tag = CreateMap("Key": sKey, "Kind": sKind)
	button.AddToParent(mRows, iBtnLeft, iButtonTop, iBtnSize, iBtnSize)
	mControls.Put(sKey, button)
	If sKind = "fileinputprogress" Then
		Dim iRadialBg As Int = ResolvePropColorInt(sColor, False)
		If iRadialBg = 0 Then iRadialBg = B4XDaisyVariants.GetTokenColor("--color-primary", xui.Color_RGB(87, 13, 248))
		Dim radialControl As B4XDaisyRadialProgress
		radialControl.Initialize(Me, "FormUploadProgress")
		radialControl.AddToParent(mRows, iBtnLeft, iButtonTop, iBtnSize, iBtnSize)
		radialControl.BackgroundColor = iRadialBg
		radialControl.TextColor = iTextCol
		radialControl.TrackColor = B4XDaisyVariants.AlphaColor(iTextCol, 0.25)
		radialControl.Thickness = "3dip"
		radialControl.MaxValue = 100
		radialControl.Value = 0
		radialControl.Visible = False
		Dim pickerControl As B4XDaisyFileInput
		pickerControl.Initialize(Me, "FormFile")
		pickerControl.AddToParent(mRows, 0, iButtonTop, 48dip, 40dip)
		pickerControl.Accept = ValueAsString(mProps.GetDefault("propaccept", ""))
		If mProps.ContainsKey("propmaxsize") Then pickerControl.SetMaxSizeSpec(mProps.Get("propmaxsize"))
		If mValues.Get(sKey) <> Null Then pickerControl.FileName = ValueAsString(mValues.Get(sKey))
		If mMediaResults.ContainsKey(sKey) Then
			Dim mSavedPicker As Map = mMediaResults.Get(sKey)
			Dim sSavedPickerDataURL As String = ValueAsString(mSavedPicker.GetDefault("DataURL", "")).Trim
			If sSavedPickerDataURL <> "" Then
				pickerControl.DataURL = sSavedPickerDataURL
			Else
				pickerControl.MimeType = ValueAsString(mSavedPicker.GetDefault("MimeType", ""))
				pickerControl.FileBase64 = ValueAsString(mSavedPicker.GetDefault("FileBase64", ""))
				If IsNumber(mSavedPicker.GetDefault("FileSize", 0)) Then pickerControl.FileSize = mSavedPicker.GetDefault("FileSize", 0)
			End If
		End If
		pickerControl.Tag = sKey
		pickerControl.mBase.Visible = False
		If mUploadStates.ContainsKey(sKey) Then
			Dim mUp As Map = mUploadStates.Get(sKey)
			Dim bUpActive As Boolean = ValueAsBoolean(mUp.GetDefault("Active", False))
			Dim iUpVal As Int = ValueAsInt(mUp.GetDefault("Value", 0))
			If bUpActive Then
				button.Visible = False
				radialControl.Visible = True
				radialControl.Value = iUpVal
			End If
		End If
		Dim lblErr As Label
		lblErr.Initialize("")
		lblErr.TextSize = 12
		lblErr.TextColor = xui.Color_Red
		Dim vErr As B4XView = lblErr
		vErr.Visible = False
		mRows.AddView(vErr, 8dip, iButtonTop + iBtnSize + 2dip, mRowWidth, 20dip)
		mAuxControls.Put(sKey, CreateMap("Button": button, "Progress": radialControl, "Picker": pickerControl, "Error": vErr))
	End If
	Dim iActualSize As Int = Max(iBtnSize, button.mBase.Height)
	Dim sResult As String = ValueAsString(mValues.Get(sKey))
	Dim iRowH As Int = iCapH + iActualSize + 2dip
	Dim iNextTop As Int = iButtonTop + iActualSize + 4dip
	If mMediaResults.ContainsKey(sKey) Then
		Dim mMedia As Map = mMediaResults.Get(sKey)
		Dim sMediaDir As String = ValueAsString(mMedia.GetDefault("Dir", ""))
		Dim sMediaFile As String = ValueAsString(mMedia.GetDefault("FileName", ""))
		Dim sMediaMime As String = ValueAsString(mMedia.GetDefault("MimeType", "")).ToLowerCase
		Dim lMediaSize As Long = 0
		If IsNumber(mMedia.GetDefault("FileSize", 0)) Then lMediaSize = mMedia.GetDefault("FileSize", 0)
		If (sKind = "camera" Or sMediaMime.StartsWith("image/")) And sMediaDir <> "" And sMediaFile <> "" Then
			Try
				If sMediaDir = "ContentDir" Or File.Exists(sMediaDir, sMediaFile) Then
					Dim bmpPreview As B4XBitmap = LoadBitmapSample(sMediaDir, sMediaFile, 480, 480)
					If bmpPreview.IsInitialized Then
						Dim iPreviewSize As Int = 88dip
						Dim iPreviewLeft As Int = ResolveHorizontalOffset(mProps, iPreviewSize, "left")
						Dim imgPreview As B4XDaisyImage
						imgPreview.Initialize(Me, "")
						imgPreview.AddToParent(mRows, iPreviewLeft, iNextTop, iPreviewSize, iPreviewSize)
						imgPreview.Rounded = True
						imgPreview.CornersRadius = 8dip
						imgPreview.ResizeMode = "FIT"
						imgPreview.setBitmap(bmpPreview)
						iNextTop = iNextTop + iPreviewSize + 4dip
						iRowH = iRowH + iPreviewSize + 4dip
					End If
				End If
			Catch
				If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.AddCaptureRowPreview: " & LastException.Message)
			End Try
		End If
		If sResult <> "" And sMediaMime <> "" And lMediaSize > 0 Then
			sResult = sResult & CRLF & sMediaMime & " (" & NumberFormat2(lMediaSize / 1024, 1, 1, 1, False) & " KB)"
		Else If sResult <> "" And sMediaMime <> "" Then
			sResult = sResult & " (" & sMediaMime & ")"
		End If
	End If
	If sResult.Trim.Length > 0 Then
		Dim vCap As B4XView = AddRowCaptionView(sResult, iNextTop)
		Dim iResultCapH As Int = 26dip
		If vCap.IsInitialized Then iResultCapH = Max(26dip, vCap.Height)
		iNextTop = iNextTop + iResultCapH
		iRowH = iRowH + iResultCapH
	End If
	If sKind = "fileinputprogress" And mAuxControls.ContainsKey(sKey) Then
		Dim oAuxRow As Object = mAuxControls.Get(sKey)
		If oAuxRow Is Map Then
			Dim mAuxRow As Map = oAuxRow
			If mAuxRow.ContainsKey("Error") Then
				Dim vErrRow As B4XView = mAuxRow.Get("Error")
				If vErrRow.IsInitialized Then
					vErrRow.Top = iNextTop
					If mValidationErrors.ContainsKey(sKey) Then
						vErrRow.Text = ValueAsString(mValidationErrors.Get(sKey))
						vErrRow.Visible = True
						iRowH = iRowH + 22dip
					End If
				End If
			End If
		End If
	End If
	mItemsHeight = mItemsHeight + iRowH + ResolveRowGapPx
End Sub

Private Sub ResolveCaptureSizeDip(mProps As Map, sPropKey As String, iDefaultDip As Int) As Int
	Dim sRaw As String = ValueAsString(mProps.GetDefault(sPropKey, "")).ToLowerCase.Trim
	Select Case sRaw
		Case ""
			Return iDefaultDip
		Case "xs"
			Return 24dip
		Case "sm"
			Return 32dip
		Case "md"
			Return 40dip
		Case "lg"
			Return 48dip
		Case "xl"
			Return 56dip
	End Select
	If sRaw.EndsWith("dp") And sRaw.EndsWith("dip") = False Then
		sRaw = sRaw.SubString2(0, sRaw.Length - 2) & "dip"
	End If
	Return Max(12dip, Round(B4XDaisyVariants.TailwindSizeToDip(sRaw, iDefaultDip)))
End Sub

Private Sub AddImageRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim sKind As String = mItem.Get("Kind")
	Dim mProps As Map = mItem.Get("Properties")
	If sKind = "avatargroup" Then
		Dim group As B4XDaisyAvatarGroup
		group.Initialize(Me, "FormAvatarGroup")
		Dim iGroupSize As Int = Max(16dip, ResolveCaptureSizeDip(mProps, "propsize", 48dip))
		' Pass dip string so both AvatarGroup.Relayout and Avatar.setAvatarSize scale identically.
		group.AvatarSize = Round(iGroupSize / 1dip) & "dip"
		Dim images As List = ValueAsList(mProps.GetDefault("propoptions", mValues.Get(sKey)))
		For Each imagePath As String In images
			Dim avatar As B4XDaisyAvatar
			avatar.Initialize(Me, "FormAvatar")
			avatar.Avatar = imagePath
			avatar.Mask = ValueAsString(mProps.GetDefault("propshape", "circle"))
			group.AddAvatar(avatar)
		Next
		Dim iGroupHeight As Int = Max(24dip, iGroupSize + 4dip)
		Dim sGroupCaption As String = ValueAsString(mItem.Get("Title"))
		Dim iGroupCapH As Int = GetRowCaptionSlot(sGroupCaption, 22dip)
		group.AddToParent(mRows, 8dip, mItemsHeight + iGroupCapH, mRowWidth, iGroupHeight)
		AddRowCaption(sGroupCaption, mItemsHeight, 22dip)
		mControls.Put(sKey, group)
		mItemsHeight = mItemsHeight + iGroupCapH + iGroupHeight + 2dip
	Else
		Dim singleAvatar As B4XDaisyAvatar
		singleAvatar.Initialize(Me, "FormAvatar")
		Dim iImgWidth As Int = 64dip
		Dim iImgHeight As Int = 64dip
		If ValueAsString(mProps.GetDefault("propsize", "")).Trim <> "" Then
			Dim iResolvedSize As Int = Max(16dip, ResolveCaptureSizeDip(mProps, "propsize", 64dip))
			iImgWidth = iResolvedSize
			iImgHeight = iResolvedSize
		Else If sKind = "image" Then
			iImgWidth = Max(16dip, ResolveCaptureSizeDip(mProps, "propwidth", 64dip))
			iImgHeight = Max(16dip, ResolveCaptureSizeDip(mProps, "propheight", 64dip))
		End If
		Dim iAvatarLeft As Int = ResolveHorizontalOffset(mProps, iImgWidth, "center")
		Dim sCaption As String = ValueAsString(mItem.Get("Title"))
		Dim iCaptionH As Int = GetRowCaptionSlot(sCaption, 22dip)
		If sKind = "avatarplaceholder" Then
			singleAvatar.AddToParent(mRows, iAvatarLeft, mItemsHeight + iCaptionH, iImgWidth, iImgHeight)
			singleAvatar.AvatarType = "text"
			singleAvatar.PlaceHolder = ValueAsString(mValues.Get(sKey))
			Dim sAvatarTextSize As String = ValueAsString(mProps.GetDefault("proptextsize", "")).Trim
			If sAvatarTextSize.Length > 0 Then singleAvatar.TextSize = sAvatarTextSize
			AddRowCaption(sCaption, mItemsHeight, 22dip)
		Else
			Dim sImageSource As String = ValueAsString(mProps.GetDefault("propurl", mValues.Get(sKey)))
			Dim bIsDataUrl As Boolean = sImageSource.ToLowerCase.Trim.StartsWith("data:")
			Dim bUrlCaption As Boolean = sImageSource.StartsWith("http://") Or sImageSource.StartsWith("https://")
			Dim sCaptionText As String = sCaption
			Dim iCaptionSlot As Int = 22dip
			If bUrlCaption Then
				If sCaption.Trim.Length > 0 Then
					sCaptionText = sCaption.Trim & CRLF & sImageSource
					iCaptionSlot = 42dip
				Else
					sCaptionText = sImageSource
				End If
			End If
			iCaptionH = GetRowCaptionSlot(sCaptionText, iCaptionSlot)
			singleAvatar.AddToParent(mRows, iAvatarLeft, mItemsHeight + iCaptionH, iImgWidth, iImgHeight)
			singleAvatar.AvatarType = "image"
			If bIsDataUrl Then
				singleAvatar.DataURL = sImageSource
			Else If bUrlCaption = False Then
				singleAvatar.Avatar = sImageSource
			End If
			AddRowCaption(sCaptionText, mItemsHeight, iCaptionSlot)
		End If
		singleAvatar.Mask = ValueAsString(mProps.GetDefault("propshape", "circle"))
		Dim sAvatarColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
		If sAvatarColor <> "" Then singleAvatar.Variant = sAvatarColor
		Dim iAvatarTextCol As Int = ResolvePropColorInt(ValueAsString(mProps.GetDefault("proptextcolor", "")), True)
		If iAvatarTextCol <> 0 Then singleAvatar.TextColor = iAvatarTextCol
		mControls.Put(sKey, singleAvatar)
		mItemsHeight = mItemsHeight + iCaptionH + iImgHeight + 2dip
	End If
	Dim sHint As String = ValueAsString(mItem.Get("Hint"))
	If sHint <> "" Then AddHintRow(sHint)
	mItemsHeight = mItemsHeight + ResolveItemGapPx(mProps)
End Sub

Private Sub AddValueRow(mItem As Map)
	Dim sKey As String = ValueAsString(mItem.Get("Key"))
	Dim mProps As Map = mItem.Get("Properties")
	Dim sValue As String = ValueAsString(mValues.Get(sKey))
	Dim sTitle As String = ValueAsString(mItem.Get("Title")).Trim
	Dim sCaptionText As String = sValue
	If sTitle.Length > 0 Then
		If sValue.Trim.Length > 0 Then
			sCaptionText = sTitle & CRLF & sValue
		Else
			sCaptionText = sTitle
		End If
	End If
	Dim lblView As B4XView = AddRowCaptionView(sCaptionText, mItemsHeight)
	If lblView.IsInitialized Then
		Dim sLblSize As String = ValueAsString(mProps.GetDefault("proptextsize", "")).Trim
		Dim bLblBold As Boolean = ValueAsBoolean(mProps.GetDefault("propbold", False))
		If sLblSize.Length > 0 Or bLblBold Then
			Dim fFontSize As Float = 14
			If sLblSize.Length > 0 Then
				If IsNumber(sLblSize) Then
					fFontSize = Max(8, ValueAsFloat(sLblSize))
				Else
					Dim mMetrics As Map = B4XDaisyVariants.TailwindTextMetrics(sLblSize, 14, 20)
					fFontSize = mMetrics.GetDefault("font_size", 14)
				End If
			End If
			If bLblBold Then
				lblView.Font = xui.CreateDefaultBoldFont(fFontSize)
			Else
				lblView.Font = xui.CreateDefaultFont(fFontSize)
			End If
		End If
		Dim sLblAlign As String = ValueAsString(mProps.GetDefault("propalign", "")).ToLowerCase.Trim
		Select Case sLblAlign
			Case "c", "center"
				lblView.SetTextAlignment("CENTER", "CENTER")
			Case "r", "right"
				lblView.SetTextAlignment("CENTER", "RIGHT")
			Case "l", "left"
				lblView.SetTextAlignment("CENTER", "LEFT")
		End Select
		If mProps.ContainsKey("propheight") Then
			lblView.Height = Max(16dip, ResolveCaptureSizeDip(mProps, "propheight", lblView.Height))
		End If
		Dim sTextColRaw As String = ValueAsString(mProps.GetDefault("proptextcolor", "")).Trim
		If sTextColRaw.Length > 0 Then
			Dim iLblTextCol As Int = ResolvePropColorInt(sTextColRaw, True)
			If iLblTextCol <> 0 Then lblView.TextColor = iLblTextCol
		Else
			Dim iColor As Int = ResolveLinkTextColor(ValueAsString(mProps.GetDefault("propcolor", "")))
			If iColor <> 0 Then lblView.TextColor = iColor
		End If
		If sKey <> "" Then mControls.Put(sKey, lblView)
		mItemsHeight = mItemsHeight + Max(16dip, lblView.Height) + 2dip + ResolveItemGapPx(mProps)
	Else
		mItemsHeight = mItemsHeight + ResolveItemGapPx(mProps)
	End If
End Sub

Private Sub AddLinkRow(mItem As Map)
	Dim sKey As String = mItem.Get("Key")
	Dim sKind As String = mItem.Get("Kind")
	Dim mProps As Map = mItem.Get("Properties")
	Dim sDisplay As String = ValueAsString(mValues.Get(sKey))
	Dim sUrl As String = sDisplay
	If sKind = "email" And sUrl.Length > 0 And sUrl.ToLowerCase.StartsWith("mailto:") = False Then sUrl = "mailto:" & sUrl
	Dim iCapH As Int = AddRowCaption(ValueAsString(mItem.Get("Title")), mItemsHeight, 24dip)
	Dim linkControl As B4XDaisyText
	linkControl.Initialize(Me, "FormLink")
	linkControl.AddToParent(mRows, 8dip, mItemsHeight + iCapH, mRowWidth, 28dip)
	linkControl.Text = sDisplay
	linkControl.Link = True
	linkControl.Underline = True
	linkControl.Url = sUrl
	Dim iLinkCol As Int = ResolveLinkTextColor(ValueAsString(mProps.GetDefault("propcolor", "")))
	If iLinkCol <> 0 Then linkControl.TextColor = iLinkCol
	linkControl.Tag = CreateMap("Key": sKey, "Value": sUrl)
	mControls.Put(sKey, linkControl)
	mItemsHeight = mItemsHeight + iCapH + Max(28dip, linkControl.GetComputedHeight) + ResolveRowGapPx
End Sub

Private Sub AddRowCaption(sText As String, iTop As Int, iSlotHeight As Int) As Int
	Dim iCapH As Int = GetRowCaptionSlot(sText, iSlotHeight)
	If iCapH = 0 Then Return 0
	AddRowCaptionView(sText, iTop)
	Return iCapH
End Sub

Private Sub GetRowCaptionSlot(sText As String, iSlotHeight As Int) As Int
	If sText = Null Then Return 0
	If sText.Trim.Length = 0 Then Return 0
	Return iSlotHeight
End Sub

Private Sub AddRowCaptionView(sText As String, iTop As Int) As B4XView
	Dim empty As B4XView
	If sText = Null Then Return empty
	If sText.Trim.Length = 0 Then Return empty
	Dim lbl As Label
	lbl.Initialize("")
	lbl.Text = sText
	lbl.TextSize = 14
	Dim view As B4XView = lbl
	view.TextColor = B4XDaisyVariants.GetTokenColor("--color-base-content", 0xFF333333)
	Dim iHeight As Int = 26dip
	If sText.Contains(CRLF) Then iHeight = 42dip
	mRows.AddView(view, mRowLeft, iTop, mRowWidth, iHeight)
	Return view
End Sub

Private Sub ResolvePropColorInt(sColor As String, bTextPalette As Boolean) As Int
	If sColor = Null Then Return 0
	Dim sTrim As String = sColor.Trim
	If sTrim.Length = 0 Then Return 0
	If sTrim.StartsWith("#") Then Return B4XDaisyVariants.ResolveColorValue(sTrim, 0)
	If bTextPalette Then Return B4XDaisyVariants.ResolveTextColorVariant(sTrim, 0)
	Return B4XDaisyVariants.ResolveBackgroundColorVariant(sTrim, 0)
End Sub

Private Sub ResolveLinkTextColor(sColor As String) As Int
	If sColor = Null Then Return 0
	Dim sTrim As String = sColor.Trim
	If sTrim.Length = 0 Then Return 0
	If sTrim.StartsWith("#") Then Return B4XDaisyVariants.ResolveColorValue(sTrim, 0)
	If sTrim.ToLowerCase.StartsWith("link-") Then Return B4XDaisyVariants.ResolveTextColorVariant(sTrim, 0)
	Return B4XDaisyVariants.ResolveTextColorVariant("link-" & sTrim.ToLowerCase, 0)
End Sub

Private Sub ResolveGroupItemColor(mProps As Map) As String
	Dim sActive As String = ValueAsString(mProps.GetDefault("propactivecolor", "")).Trim
	If sActive <> "" Then Return sActive
	Return ValueAsString(mProps.GetDefault("propcolor", "")).Trim
End Sub

Private Sub ResolveGroupBackgroundColor(mProps As Map) As Int
	Dim oRaw As Object = mProps.GetDefault("propbgcolor", Null)
	If oRaw <> Null Then
		If IsNumber(oRaw) Then
			Dim iNumCol As Int = oRaw
			If iNumCol <> 0 And iNumCol <> 0x00FFFFFF Then Return iNumCol
		Else
			Dim sRaw As String = ValueAsString(oRaw).Trim
			If sRaw <> "" Then
				Dim iStrCol As Int = ResolvePropColorInt(sRaw, False)
				If iStrCol = 0 Then iStrCol = B4XDaisyVariants.ResolveColorValue(sRaw, 0)
				If iStrCol <> 0 Then Return iStrCol
			End If
		End If
	End If
	Return 0
End Sub

Private Sub ResolveHorizontalOffset(mProps As Map, iItemWidth As Int, sDefaultAlign As String) As Int
	Dim sAlign As String = ValueAsString(mProps.GetDefault("propalign", sDefaultAlign)).ToLowerCase.Trim
	If sAlign = "" Then sAlign = sDefaultAlign.ToLowerCase.Trim
	Select Case sAlign
		Case "c", "center"
			Return mRowLeft + Max(0, (mRowWidth - iItemWidth) / 2)
		Case "r", "right"
			Return mRowLeft + Max(0, mRowWidth - iItemWidth)
		Case Else
			Return mRowLeft
	End Select
End Sub

Private Sub ApplyVariantAndColorsToInput(vInput As B4XDaisyInput, mProps As Map)
	Dim sColor As String = ValueAsString(mProps.GetDefault("propcolor", "")).Trim
	If sColor <> "" Then vInput.Variant = sColor
	Dim iTextCol As Int = ResolvePropColorInt(ValueAsString(mProps.GetDefault("proptextcolor", "")), True)
	If iTextCol <> 0 Then vInput.TextColor = iTextCol
	Dim iBgCol As Int = ResolvePropColorInt(ValueAsString(mProps.GetDefault("propbgcolor", "")), False)
	If iBgCol <> 0 Then vInput.BackgroundColor = iBgCol
End Sub

Private Sub CaptureButtonIcon(sKind As String, sOverride As String) As String
	Dim sRaw As String = sOverride.Trim
	If sRaw.StartsWith("./assets/") Then sRaw = sRaw.SubString(9)
	If sRaw.Length > 0 Then
		If sRaw.ToLowerCase = "upload" Or sRaw.ToLowerCase = "arrow-up-from-bracket-solid.svg" Then
			If File.Exists(File.DirAssets, sRaw) Then Return sRaw
			Return "upload-solid.svg"
		End If
		Return sRaw
	End If
	Select Case sKind
		Case "fileinputprogress"
			Return "upload-solid.svg"
		Case "camera"
			Return "camera-solid.svg"
		Case "camcorder"
			Return "video-solid.svg"
		Case "microphone"
			Return "microphone-solid.svg"
	End Select
	Return "camera-solid.svg"
End Sub

Private Sub ResolveInputType(sKind As String) As String
	Select sKind
		Case "password"
			Return "password"
		Case "number"
			Return "number"
		Case "telephone"
			Return "phone"
		Case "email"
			Return "email"
		Case "datepicker"
			Return "date"
		Case "datetimepicker"
			Return "datetime"
		Case "timepicker"
			Return "time"
		Case "colorpicker"
			Return "color"
		Case "dialer"
			Return "stepper"
		Case Else
			Return "text"
	End Select
End Sub

Private Sub AddHintRow(sText As String)
	Dim lbl As Label
	lbl.Initialize("")
	lbl.Text = sText
	lbl.TextSize = 12
	Dim v As B4XView = lbl
	mRows.AddView(v, 8dip, mItemsHeight, mRowWidth, 30dip)
	mItemsHeight = mItemsHeight + 30dip
End Sub

Private Sub IsSearchMatch(mItem As Map) As Boolean
	If mQuery.Trim.Length = 0 Then Return True
	Dim sKey As String = ValueAsString(mItem.Get("Key"))
	Dim sValue As String = ValueAsString(mValues.GetDefault(sKey, ""))
	Dim sText As String = (sKey & " " & ValueAsString(mItem.Get("Title")) & " " & ValueAsString(mItem.Get("Hint")) & " " & sValue).ToLowerCase
	Return sText.Contains(mQuery.ToLowerCase.Trim)
End Sub

Private Sub SectionHasMatch(iSection As Int) As Boolean
	For i = iSection + 1 To mItems.Size - 1
		Dim item As Map = mItems.Get(i)
		Dim sChildKind As String = ValueAsString(item.Get("Kind"))
		If sChildKind = "section" Then Exit
		If sChildKind = "divider" Then Continue
		Dim props As Map = item.Get("Properties")
		If ValueAsBoolean(props.GetDefault("propvisible", True)) And IsSearchMatch(item) Then Return True
	Next
	Return False
End Sub
#End Region

#Region Value Updates and Events
Private Sub FormCalendar_DateSelected(DateTick As Long)
	If Sender Is B4XDaisyCalendar Then
		Dim cal As B4XDaisyCalendar = Sender
		Dim sKey As String = ValueAsString(cal.Tag)
		If sKey = "" Or mDefaults.ContainsKey(sKey) = False Then Return
		HandleControlChange
	End If
End Sub

Private Sub FormInput_TextChanged(sOld As String, sNew As String)
	If Sender Is B4XDaisyInput Then
		Dim inpTxt As B4XDaisyInput = Sender
		SyncRowHeight(inpTxt.mBase)
	End If
	HandleControlChange
End Sub

Private Sub FormInput_DateSelected(DateTick As Long, FormattedDate As String)
	HandleControlChange
End Sub

Private Sub FormInput_DateTimeSelected(DateTimeTick As Long, FormattedDateTime As String)
	HandleControlChange
End Sub

Private Sub FormInput_TimeSelected(Hour As Int, Minute As Int)
	HandleControlChange
End Sub

Private Sub FormInput_ColorSelected(iColor As Int, sHex As String)
	HandleControlChange
End Sub

Private Sub FormInput_PrependClick
	RaiseInputIconClick(Sender, "_PrependClick")
End Sub

Private Sub FormInput_AppendClick
	RaiseInputIconClick(Sender, "_AppendClick")
End Sub

Private Sub RaiseInputIconClick(oInput As Object, sEventSuffix As String)
	If (oInput Is B4XDaisyInput) = False Then Return
	Dim inp As B4XDaisyInput = oInput
	Dim sKey As String = ValueAsString(inp.Tag)
	If sKey = "" Then Return
	If xui.SubExists(mCallBack, mEventName & sEventSuffix, 1) Then
		CallSub2(mCallBack, mEventName & sEventSuffix, sKey)
	End If
	If xui.SubExists(mCallBack, mEventName & "_" & sKey & sEventSuffix, 0) Then
		CallSub(mCallBack, mEventName & "_" & sKey & sEventSuffix)
	End If
End Sub

Private Sub FormSelect_Changed(iIndex As Int, sKey As String, sValue As String)
	HandleControlChange
End Sub

Private Sub FormToggle_Checked(bChecked As Boolean)
	HandleControlChange
End Sub

Private Sub FormCheckbox_Checked(bChecked As Boolean)
	HandleControlChange
End Sub

Private Sub FormRange_Changed(iValue As Int)
	HandleControlChange
End Sub

Private Sub FormDualRange_Changed(iLower As Int, iUpper As Int)
	HandleControlChange
End Sub

Private Sub FormRadio_Changed(lstSelectedIds As List)
	HandleControlChange
End Sub

Private Sub FormCheckboxGroup_Changed(lstSelectedIds As List)
	HandleControlChange
End Sub

Private Sub FormToggleGroup_Changed(lstSelectedIds As List)
	HandleControlChange
End Sub

Private Sub FormBadgeGroup_Changed(lstSelectedIds As List)
	HandleControlChange
End Sub

Private Sub FormFilter_Changed(lstKeys As List)
	If Sender Is B4XDaisyFilter Then
		Dim filterControl As B4XDaisyFilter = Sender
		If filterControl.Tag Is Map Then
			Dim mTagMap As Map = filterControl.Tag
			Dim iOldHeight As Int = ValueAsInt(mTagMap.GetDefault("Height", filterControl.mBase.Height))
			Dim iNewHeight As Int = Max(48dip, filterControl.mBase.Height)
			If iNewHeight <> iOldHeight Then
				AdjustRowHeightDelta(filterControl.mBase, iOldHeight, iNewHeight)
				mTagMap.Put("Height", iNewHeight)
			End If
		End If
	End If
	HandleControlChange
End Sub

Private Sub FormRating_Changed(fValue As Float)
	HandleControlChange
End Sub

Private Sub FormSignature_Changed
	HandleControlChange
End Sub

Private Sub FormSignature_Saved(sData As String)
	HandleControlChange
End Sub

Private Sub FormOTP_Input(sValue As String)
	HandleControlChange
End Sub

Private Sub FormOTP_Changed(sValue As String)
	HandleControlChange
End Sub

Private Sub FormOTP_Complete(sValue As String)
	HandleControlChange
	If (Sender Is B4XDaisyOTP) = False Then Return
	Dim otpCtrl As B4XDaisyOTP = Sender
	Dim sKey As String = ValueAsString(otpCtrl.Tag).Trim
	If sKey <> "" And SubExists(mCallBack, mEventName & "_OTPComplete") Then
		CallSub3(mCallBack, mEventName & "_OTPComplete", sKey, sValue)
	End If
End Sub

Private Sub FormOTP_DescriptionClick
	If (Sender Is B4XDaisyOTP) = False Then Return
	Dim otpCtrl As B4XDaisyOTP = Sender
	Dim sKey As String = ValueAsString(otpCtrl.Tag).Trim
	If sKey <> "" And SubExists(mCallBack, mEventName & "_OTPDescriptionClick") Then
		CallSub2(mCallBack, mEventName & "_OTPDescriptionClick", sKey)
	End If
End Sub

Private Sub FormFile_FileSelected(sFileName As String)
	If mUpdating Then Return
	If (Sender Is B4XDaisyFileInput) = False Then Return
	Dim fileCtrl As B4XDaisyFileInput = Sender
	Dim sKey As String = ValueAsString(fileCtrl.Tag).Trim
	If sKey = "" Or mDefaults.ContainsKey(sKey) = False Then Return
	Dim mItem As Map = GetItem(sKey)
	Dim sKind As String = mItem.Get("Kind")
	If fileCtrl.ExceedsSize Or fileCtrl.ErrorText.Length > 0 Then
		Dim sErr As String = fileCtrl.ErrorText
		If sErr = "" Then sErr = "Selected file is invalid."
		SetValidationError(sKey, sErr)
		ShowPropertyError(sKey, sErr)
		If SubExists(mCallBack, mEventName & "_FileError") Then CallSub3(mCallBack, mEventName & "_FileError", sKey, sErr)
		If sKind = "fileinputprogress" And mReady Then Refresh
		Return
	End If
	mValidationErrors.Remove(sKey)
	ClearPropertyError(sKey)
	Dim sDataURL As String = fileCtrl.DataURL
	Dim fileInfo As Map = CreateMap("FileName": fileCtrl.FileName, "RealName": fileCtrl.FileName, "FileBase64": fileCtrl.FileBase64, "MimeType": fileCtrl.MimeType, "FileSize": fileCtrl.FileSize, "DataURL": sDataURL)
	If SubExists(mCallBack, mEventName & "_FileSelected") Then CallSub3(mCallBack, mEventName & "_FileSelected", sKey, fileInfo)
	If sKind = "fileinputprogress" Then
		SetCaptureResult(sKey, fileInfo)
	Else
		mMediaResults.Put(sKey, fileInfo)
		HandleControlChange
	End If
End Sub

Private Sub FormCapture_Click(oTag As Object)
	Dim mAction As Map = oTag
	Dim sKey As String = mAction.Get("Key")
	Dim sKind As String = mAction.Get("Kind")
	If sKind = "fileinputprogress" And mAuxControls.ContainsKey(sKey) Then
		Dim oAux As Object = mAuxControls.Get(sKey)
		If oAux Is Map Then
			Dim mAux As Map = oAux
			Dim pickerInput As B4XDaisyFileInput = mAux.Get("Picker")
			If pickerInput.IsInitialized Then
				pickerInput.OpenFileChooser
				Return
			End If
		End If
	End If
	If SubExists(mCallBack, mEventName & "_CaptureRequested") Then CallSub3(mCallBack, mEventName & "_CaptureRequested", sKey, sKind)
End Sub

Private Sub FormLink_Click(oTag As Object)
	Dim mLink As Map = oTag
	If SubExists(mCallBack, mEventName & "_LinkClicked") Then CallSub3(mCallBack, mEventName & "_LinkClicked", mLink.Get("Key"), mLink.Get("Value"))
End Sub

Private Sub FormSearch_TextChanged(sOld As String, sNew As String)
	If mUpdating Then Return
	mQuery = sNew
	If mReady Then Refresh
	If SubExists(mCallBack, mEventName & "_SearchChanged") Then CallSub2(mCallBack, mEventName & "_SearchChanged", mQuery)
End Sub

Private Sub FormSearch_FocusChanged(bHasFocus As Boolean)
	If bHasFocus Then
		mFocusedKey = ""
		Dim emptyView As B4XView
		mFocusedView = emptyView
	End If
End Sub

Private Sub FormInput_FocusChanged(bHasFocus As Boolean)
	If Sender Is B4XDaisyInput Then
		Dim inp As B4XDaisyInput = Sender
		SyncRowHeight(inp.mBase)
		If bHasFocus Then
			mFocusedKey = ValueAsString(inp.Tag)
			mFocusedView = inp.View
			If mImeOpen Then CallSubDelayed2(Me, "ScrollFocusedViewDeferred", mFocusedView)
		End If
	End If
End Sub

Private Sub FormInput_Click(oTag As Object)
	If (Sender Is B4XDaisyInput) = False Then Return
	Dim inp As B4XDaisyInput = Sender
	Dim sInType As String = inp.InputType.ToLowerCase.Trim
	If sInType = "date" Or sInType = "time" Or sInType = "datetime" Or sInType = "color" Then HideSoftKeyboard
End Sub

Private Sub FormInput_EnterPressed(sText As String)
	If (Sender Is B4XDaisyInput) = False Then Return
	Dim inp As B4XDaisyInput = Sender
	If inp.SingleLine = False Then Return
	Dim sKey As String = ValueAsString(inp.Tag).Trim
	If sKey = "" Then Return
	If FocusNextKeyboardField(sKey) = False Then
		If xui.SubExists(mCallBack, mEventName & "_EnterPressed", 1) Then
			CallSub2(mCallBack, mEventName & "_EnterPressed", sKey)
		End If
	End If
End Sub

Private Sub FormOTP_Focus
	If Sender Is B4XDaisyOTP Then
		Dim otpCtrl As B4XDaisyOTP = Sender
		mFocusedKey = ValueAsString(otpCtrl.Tag)
		mFocusedView = otpCtrl.View
		If mImeOpen Then CallSubDelayed2(Me, "ScrollFocusedViewDeferred", mFocusedView)
	End If
End Sub

Private Sub FormOTP_Blur
	If Sender Is B4XDaisyOTP Then
		Dim otpCtrl As B4XDaisyOTP = Sender
		If mFocusedKey = ValueAsString(otpCtrl.Tag) Then
			mFocusedKey = ""
			Dim emptyView As B4XView
			mFocusedView = emptyView
		End If
	End If
End Sub

Private Sub FormSelect_Click(oTag As Object)
	HideSoftKeyboard
End Sub

Private Sub FormSegment_Changed(sValue As String)
	HideSoftKeyboard
	HandleControlChange
End Sub

Private Sub FormShineButton_CheckChanged(bChecked As Boolean)
	HideSoftKeyboard
	HandleControlChange
End Sub

Private Sub FormSwap_Changed(sState As String, bChecked As Boolean)
	HideSoftKeyboard
	HandleControlChange
End Sub

Private Sub FormBadge_Checked(sId As String, bChecked As Boolean)
	HideSoftKeyboard
	HandleControlChange
End Sub

Private Sub FormBadge_Click(oTag As Object)
	HideSoftKeyboard
	If (Sender Is B4XDaisyBadge) = False Then Return
	Dim badgeCtrl As B4XDaisyBadge = Sender
	Dim sKey As String = ValueAsString(badgeCtrl.Tag).Trim
	If sKey <> "" And SubExists(mCallBack, mEventName & "_BadgeClick") Then CallSub2(mCallBack, mEventName & "_BadgeClick", sKey)
End Sub

Private Sub FormBadge_CloseClick(oTag As Object)
	HideSoftKeyboard
	If (Sender Is B4XDaisyBadge) = False Then Return
	Dim badgeCtrl As B4XDaisyBadge = Sender
	Dim sKey As String = ValueAsString(badgeCtrl.Tag).Trim
	If sKey <> "" And SubExists(mCallBack, mEventName & "_BadgeCloseClick") Then CallSub2(mCallBack, mEventName & "_BadgeCloseClick", sKey)
End Sub

Private Sub FormButton_Click(oTag As Object)
	HideSoftKeyboard
	If (Sender Is B4XDaisyButton) = False Then Return
	Dim btnCtrl As B4XDaisyButton = Sender
	Dim sKey As String = ValueAsString(btnCtrl.Tag).Trim
	If sKey = "" Then Return
	If SubExists(mCallBack, mEventName & "_ButtonClick") Then CallSub2(mCallBack, mEventName & "_ButtonClick", sKey)
	If SubExists(mCallBack, mEventName & "_ActionClicked") Then CallSub3(mCallBack, mEventName & "_ActionClicked", sKey, mValues.Get(sKey))
End Sub

Private Sub FormToolbar_Click(oTag As Object)
	HideSoftKeyboard
	If (Sender Is B4XDaisyButton) = False Then Return
	Dim btnCtrl As B4XDaisyButton = Sender
	Dim sActionId As String = ValueAsString(btnCtrl.Tag).Trim
	If sActionId.Length = 0 Then Return
	If SubExists(mCallBack, mEventName & "_ToolbarAction") Then CallSub2(mCallBack, mEventName & "_ToolbarAction", sActionId)
End Sub

Private Sub FormBreadcrumbs_ItemClick(sItemId As String)
	HideSoftKeyboard
	If (Sender Is B4XDaisyBreadcrumbs) = False Then Return
	Dim bcCtrl As B4XDaisyBreadcrumbs = Sender
	Dim sKey As String = ValueAsString(bcCtrl.Tag).Trim
	If sKey <> "" And SubExists(mCallBack, mEventName & "_BreadcrumbClick") Then CallSub3(mCallBack, mEventName & "_BreadcrumbClick", sKey, sItemId)
End Sub

Private Sub FormSvgIcon_Click(oTag As Object)
	HideSoftKeyboard
	If (Sender Is B4XDaisySvgIcon) = False Then Return
	Dim svgCtrl As B4XDaisySvgIcon = Sender
	Dim sKey As String = ValueAsString(svgCtrl.Tag).Trim
	If sKey = "" Then Return
	If SubExists(mCallBack, mEventName & "_SvgIconClick") Then CallSub2(mCallBack, mEventName & "_SvgIconClick", sKey)
	If SubExists(mCallBack, mEventName & "_ActionClicked") Then CallSub3(mCallBack, mEventName & "_ActionClicked", sKey, mValues.Get(sKey))
End Sub

Private Sub FormAlert_Click(oTag As Object)
	HideSoftKeyboard
	RaiseAlertEvent(Sender, oTag)
End Sub

Private Sub FormAlert_ActionClick(oTag As Object)
	HideSoftKeyboard
	RaiseAlertEvent(Sender, oTag)
End Sub

Private Sub FormInfoCard_Click(oTag As Object)
	HideSoftKeyboard
	If (Sender Is B4XDaisyInfoCard) = False Then Return
	Dim infoCtrl As B4XDaisyInfoCard = Sender
	Dim sKey As String = ValueAsString(infoCtrl.Tag).Trim
	If sKey = "" Then Return
	If SubExists(mCallBack, mEventName & "_InfoCardClick") Then CallSub3(mCallBack, mEventName & "_InfoCardClick", sKey, oTag)
	If SubExists(mCallBack, mEventName & "_ActionClicked") Then CallSub3(mCallBack, mEventName & "_ActionClicked", sKey, mValues.Get(sKey))
End Sub

Private Sub RaiseAlertEvent(oSender As Object, oTag As Object)
	If (oSender Is B4XDaisyAlert) = False Then Return
	Dim alertCtrl As B4XDaisyAlert = oSender
	Dim sKey As String = ValueAsString(alertCtrl.Tag).Trim
	If sKey <> "" And SubExists(mCallBack, mEventName & "_AlertClick") Then CallSub3(mCallBack, mEventName & "_AlertClick", sKey, oTag)
End Sub

Private Sub FormCodeView_Copy
	If (Sender Is B4XDaisyCodeView) = False Then Return
	Dim codeCtrl As B4XDaisyCodeView = Sender
	Dim sKey As String = ValueAsString(codeCtrl.Tag).Trim
	If sKey <> "" And SubExists(mCallBack, mEventName & "_CodeCopied") Then CallSub2(mCallBack, mEventName & "_CodeCopied", sKey)
End Sub

Private Sub FormPDFView_LoadComplete(iPages As Int)
	If (Sender Is B4XDaisyPDFView) = False Then Return
	Dim sKey As String = FindControlKey(Sender)
	If sKey <> "" And SubExists(mCallBack, mEventName & "_PDFLoadComplete") Then CallSub3(mCallBack, mEventName & "_PDFLoadComplete", sKey, iPages)
End Sub

Private Sub FormPDFView_PageChanged(iPage As Int, iTotalPages As Int)
	If (Sender Is B4XDaisyPDFView) = False Then Return
	Dim sKey As String = FindControlKey(Sender)
	If sKey <> "" And SubExists(mCallBack, mEventName & "_PDFPageChanged") Then
		CallSub3(mCallBack, mEventName & "_PDFPageChanged", sKey, CreateMap("Page": iPage, "TotalPages": iTotalPages))
	End If
End Sub

Private Sub FindControlKey(oTarget As Object) As String
	If oTarget = Null Then Return ""
	For Each sKey As String In mControls.Keys
		If mControls.Get(sKey) = oTarget Then Return sKey
	Next
	Return ""
End Sub

Private Sub HandleControlChange
	If mUpdating Then Return
	Dim changed As Map
	changed.Initialize
	For Each sKey As String In mControls.Keys
		Dim oValue As Object = ReadControlValue(sKey)
		If ValuesEqual(mValues.Get(sKey), oValue) = False Then
			mValues.Put(sKey, oValue)
			Dim bHadError As Boolean = mValidationErrors.ContainsKey(sKey)
			mValidationErrors.Remove(sKey)
			If bHadError Then ClearPropertyError(sKey)
			changed.Put(sKey, oValue)
			If SubExists(mCallBack, mEventName & "_PropertyChange") Then CallSub3(mCallBack, mEventName & "_PropertyChange", sKey, oValue)
		End If
	Next
	If changed.Size > 0 And SubExists(mCallBack, mEventName & "_Change") Then CallSub2(mCallBack, mEventName & "_Change", GetPropertyBag)
End Sub

Private Sub ReadValuesFromControls
	If mReady = False Then Return
	For Each sKey As String In mControls.Keys
		mValues.Put(sKey, ReadControlValue(sKey))
	Next
End Sub

Private Sub ReadControlValue(sKey As String) As Object
	Dim mItem As Map = GetItem(sKey)
	Dim sKind As String = mItem.Get("Kind")
	Select Case sKind
		Case "toggle"
			Dim toggleControl As B4XDaisyToggle = mControls.Get(sKey)
			Return toggleControl.Checked
		Case "checkbox"
			Dim checkboxControl As B4XDaisyCheckbox = mControls.Get(sKey)
			Return checkboxControl.Checked
		Case "select"
			Dim selectControl As B4XDaisySelect = mControls.Get(sKey)
			Return selectControl.Value
		Case "range"
			Dim rangeControl As B4XDaisyRange = mControls.Get(sKey)
			Return rangeControl.Value
		Case "multirange", "dualrange"
			Dim dualRangeControl As B4XDaisyDualRange = mControls.Get(sKey)
			Return dualRangeControl.LowerValue & ";" & dualRangeControl.UpperValue
		Case "radiogroup"
			Dim radioControl As B4XDaisyRadioGroup = mControls.Get(sKey)
			Return radioControl.Checked
		Case "checkboxgroup"
			Dim checkboxGroupControl As B4XDaisyCheckboxGroup = mControls.Get(sKey)
			Return checkboxGroupControl.Checked
		Case "togglegroup"
			Dim toggleGroupControl As B4XDaisyToggleGroup = mControls.Get(sKey)
			Return toggleGroupControl.Checked
		Case "groupselect"
			Dim badgeGroupControl As B4XDaisyBadgeGroupSelect = mControls.Get(sKey)
			Return badgeGroupControl.Selected
		Case "filter"
			Dim filterControl As B4XDaisyFilter = mControls.Get(sKey)
			Return filterControl.Checked
		Case "rating"
			Dim ratingControl As B4XDaisyRating = mControls.Get(sKey)
			Return ratingControl.Value
		Case "signature"
			Dim sigControl As B4XDaisySignature = mControls.Get(sKey)
			Return sigControl.DataURL
		Case "otp", "inputotp"
			Dim otpValueCtrl As B4XDaisyOTP = mControls.Get(sKey)
			Return otpValueCtrl.Value
		Case "segment"
			Dim segValCtrl As B4XDaisySegment = mControls.Get(sKey)
			Return segValCtrl.GetValue
		Case "shinebutton"
			Dim shineValCtrl As B4XDaisyShineButton = mControls.Get(sKey)
			Return shineValCtrl.Checked
		Case "swap"
			Dim swapValCtrl As B4XDaisySwap = mControls.Get(sKey)
			If mDefaults.Get(sKey) Is Boolean Then Return swapValCtrl.Checked
			Return swapValCtrl.State
		Case "badge"
			Dim badgeValCtrl As B4XDaisyBadge = mControls.Get(sKey)
			If badgeValCtrl.Toggle Then Return badgeValCtrl.Checked
			Return badgeValCtrl.Text
		Case "progress"
			Dim progressControl As B4XDaisyProgress = mControls.Get(sKey)
			Return progressControl.Value
		Case "radialprogress"
			Dim radialControl As B4XDaisyRadialProgress = mControls.Get(sKey)
			Return radialControl.Value
		Case "fileinput"
			Dim fileControl As B4XDaisyFileInput = mControls.Get(sKey)
			If fileControl.ExceedsSize Or fileControl.ErrorText.Length > 0 Then Return ""
			Return fileControl.FileName
		Case "calendar"
			Dim calValCtrl As B4XDaisyCalendar = mControls.Get(sKey)
			Dim lCalTick As Long = calValCtrl.GetDate
			If lCalTick <= 0 Then Return ""
			Dim mCalProps As Map = GetItemProperties(GetItem(sKey))
			Return FormatFormDateTick(lCalTick, ValueAsString(mCalProps.GetDefault("propdateformat", "yyyy-MM-dd")))
		Case "datepicker"
			Dim dpValCtrl As B4XDaisyInput = mControls.Get(sKey)
			Dim mDPValProps As Map = GetItemProperties(mItem)
			Dim sDPValFmt As String = ValueAsString(mDPValProps.GetDefault("propdateformat", "yyyy-MM-dd"))
			Dim sDPValDisplay As String = ValueAsString(mDPValProps.GetDefault("propdisplayformat", "")).Trim
			If sDPValDisplay.Length = 0 Then sDPValDisplay = sDPValFmt
			Return ConvertFormDateText(dpValCtrl.Text, sDPValDisplay, sDPValFmt)
		Case "timepicker"
			Dim tpValCtrl As B4XDaisyInput = mControls.Get(sKey)
			Dim mTPValProps As Map = GetItemProperties(mItem)
			Dim sTPValFmt As String = ValueAsString(mTPValProps.GetDefault("propdateformat", "HH:mm"))
			If sTPValFmt.Trim.Length = 0 Then sTPValFmt = "HH:mm"
			Dim sTPValDisplay As String = ValueAsString(mTPValProps.GetDefault("propdisplayformat", "HH:mm"))
			If sTPValDisplay.Trim.Length = 0 Then sTPValDisplay = sTPValFmt
			Return ConvertFormTimeText(tpValCtrl.Text, sTPValDisplay, sTPValFmt)
		Case "fileinputprogress", "camera", "camcorder", "microphone", "avatar", "avatarplaceholder", "avatargroup", "image", "label", "email", "link", "placeholder", _
			"breadcrumbs", "button", "actionbutton", "pdfviewer", "pdfview", "pdf", "svgicon", "icon", "alert", "aura", "codeview", "code", "countdown", "infocard"
			Return mValues.Get(sKey)
		Case Else
			Dim control As B4XDaisyInput = mControls.Get(sKey)
			Return control.Text
	End Select
End Sub

Private Sub ValuesEqual(oLeft As Object, oRight As Object) As Boolean
	If oLeft = Null And oRight = Null Then Return True
	If oLeft = Null Or oRight = Null Then Return False
	Return ValueAsString(oLeft) = ValueAsString(oRight)
End Sub

Private Sub GetItem(sKey As String) As Map
	If sKey.Trim.Length = 0 Then Return CreateMap("Kind": "text")
	For Each item As Map In mItems
		If ValueAsString(item.GetDefault("Key", "")) = sKey Then Return item
	Next
	Return CreateMap("Kind": "text")
End Sub

Private Sub FindItemIndex(sKey As String) As Int
	If sKey.Trim.Length = 0 Then Return -1
	For i = 0 To mItems.Size - 1
		Dim item As Map = mItems.Get(i)
		If ValueAsString(item.GetDefault("Key", "")) = sKey Then Return i
	Next
	Return -1
End Sub

Private Sub ValueAsString(oValue As Object) As String
	If oValue = Null Then Return ""
	Return "" & oValue
End Sub

Private Sub ValueAsBoolean(oValue As Object) As Boolean
	If oValue = Null Then Return False
	If oValue Is Boolean Then Return oValue
	Return ValueAsString(oValue).ToLowerCase = "true" Or ValueAsString(oValue) = "1"
End Sub

Private Sub ValueAsInt(oValue As Object) As Int
	If oValue = Null Then Return 0
	If oValue Is Int Then Return oValue
	Dim sVal As String = ValueAsString(oValue).Trim
	If IsNumber(sVal) Then
		Dim dVal As Double = sVal
		Return dVal
	End If
	Return 0
End Sub

Private Sub ValueAsFloat(oValue As Object) As Float
	If oValue = Null Then Return 0
	If oValue Is Float Then Return oValue
	Dim sVal As String = ValueAsString(oValue).Trim
	If IsNumber(sVal) Then
		Dim dVal As Double = sVal
		Return dVal
	End If
	Return 0
End Sub

Private Sub ValueAsList(oValue As Object) As List
	If oValue Is List Then Return oValue
	Dim result As List
	result.Initialize
	If oValue <> Null And GetType(oValue).StartsWith("[") Then
		#If B4A Or B4J
		Try
			Dim joArrCls As JavaObject
			joArrCls.InitializeStatic("java.lang.reflect.Array")
			Dim iArrLen As Int = joArrCls.RunMethod("getLength", Array(oValue))
			For i = 0 To iArrLen - 1
				result.Add(joArrCls.RunMethod("get", Array(oValue, i)))
			Next
			Return result
		Catch
			If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.ValueAsList: " & LastException.Message)
		End Try
		#Else
		If oValue Is Object() Then
			Dim arrObj() As Object = oValue
			For Each oElem As Object In arrObj
				result.Add(oElem)
			Next
			Return result
		End If
		#End If
	End If
	Dim sValue As String = ValueAsString(oValue)
	If sValue.Length = 0 Then Return result
	sValue = sValue.Replace(",", ";").Replace("|", ";")
	For Each sPart As String In Regex.Split(";", sValue)
		If sPart.Trim.Length > 0 Then result.Add(sPart.Trim)
	Next
	Return result
End Sub
#End Region

#Region Layout and Properties
'Resizes the form viewport and refreshes rows if the width changed.
'<code>
'Form.Base_Resize(Width, Height)
'</code>
Public Sub Base_Resize(iWidth As Double, iHeight As Double)
	If mBase.IsInitialized = False Or mReady = False Then Return
	Dim iTargetW As Int = Max(1dip, iWidth)
	mRestoredHeight = Max(1dip, iHeight)
	ResizeViewportOnly(iTargetW, iHeight)
	If mReady And (mRows.NumberOfViews = 0 Or mLastBuiltWidth <> iTargetW) Then Refresh
End Sub

Private Sub ResizeViewportOnly(iWidth As Double, iHeight As Double)
	If mBase.IsInitialized = False Or mReady = False Then Return
	Dim w As Int = Max(1dip, iWidth)
	Dim h As Int = Max(1dip, iHeight)
	mBase.SetLayoutAnimated(0, mBase.Left, mBase.Top, w, h)
	Dim iTitleH As Int = GetHeaderTitleHeight
	mSearchHeight = CalcHeaderHeight
	If mHeaderPanel.IsInitialized Then
		mHeaderPanel.Visible = (mSearchHeight > 0)
		mHeaderPanel.SetLayoutAnimated(0, 0, 0, w, mSearchHeight)
	End If
	mHeader.Visible = (iTitleH > 0)
	mHeader.SetLayoutAnimated(0, 8dip, 2dip, Max(1dip, w - 16dip), 28dip)
	If mShowSearch And mSearch.IsInitialized Then
		Dim iSearchWidth As Int = Max(1dip, w - 16dip)
		mSearch.SetLayoutAnimated(0, 8dip, iTitleH, iSearchWidth, 46dip)
		mSearch.Base_Resize(iSearchWidth, 46dip)
	End If
	If mbHasActionsBar Then RebuildToolbarActions
	mScroll.SetLayoutAnimated(0, 0, mSearchHeight, w, Max(1dip, h - mSearchHeight))
	mRows.Width = w
	If mItemsHeight > 0 Then mRows.Height = Max(mItemsHeight + 8dip, mScroll.Height)
End Sub

'Adjusts the form viewport height when the Android soft keyboard opens or closes and scrolls the focused field into view.
'<code>
'Form.IME_HeightChanged(NewHeight, OldHeight)
'</code>
Public Sub IME_HeightChanged(iNewHeight As Int, iOldHeight As Int)
	#If B4A
	Try
		If mBase.IsInitialized = False Or mReady = False Then Return
		If iNewHeight < iOldHeight Then
			mImeOpen = True
			Dim iTargetH As Int = Max(1dip, iNewHeight - mBase.Top)
			If mBase.Parent.IsInitialized And mBase.Parent.Height > mBase.Top Then
				iTargetH = Min(iTargetH, Max(1dip, mBase.Parent.Height - mBase.Top))
			End If
			ResizeViewportOnly(mBase.Width, iTargetH)
			Sleep(50)
			If mFocusedView.IsInitialized Then
				ScrollControlIntoView(mFocusedView, 24dip)
			End If
		Else
			mImeOpen = False
			Dim iRestoreH As Int = mRestoredHeight
			If mBase.Parent.IsInitialized And mBase.Parent.Height > mBase.Top Then
				iRestoreH = Max(1dip, mBase.Parent.Height - mBase.Top)
			Else If iRestoreH <= 0 Then
				iRestoreH = Max(1dip, iNewHeight - mBase.Top)
			End If
			ResizeViewportOnly(mBase.Width, iRestoreH)
		End If
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.IME_HeightChanged: " & LastException.Message)
	End Try
	#End If
End Sub

Private Sub ScrollFocusedViewDeferred(vTarget As B4XView)
	If vTarget.IsInitialized Then ScrollControlIntoView(vTarget, 24dip)
End Sub

Private Sub ScrollControlIntoView(vTarget As B4XView, iMarginDip As Int)
	#If B4A
	Try
		If mScroll.IsInitialized = False Or mRows.IsInitialized = False Or vTarget.IsInitialized = False Then Return
		Dim iTopInRows As Int = 0
		Dim vCur As B4XView = vTarget
		Dim iGuard As Int = 0
		Do While vCur.IsInitialized And vCur <> mRows And iGuard < 12
			iTopInRows = iTopInRows + vCur.Top
			Dim vPar As B4XView = vCur.Parent
			If vPar.IsInitialized = False Then Exit
			vCur = vPar
			iGuard = iGuard + 1
		Loop
		If vCur <> mRows Then Return
		Dim iViewH As Int = Max(40dip, vTarget.Height)
		Dim iCurScroll As Int = mScroll.ScrollPosition
		Dim iViewportH As Int = Max(1dip, mScroll.Height)
		Dim iMaxScroll As Int = Max(0, mRows.Height - iViewportH)
		Dim iBottomInRows As Int = iTopInRows + iViewH + iMarginDip
		If iTopInRows - iMarginDip < iCurScroll Then
			mScroll.ScrollPosition = Max(0, Min(iMaxScroll, iTopInRows - iMarginDip))
		Else If iBottomInRows > iCurScroll + iViewportH Then
			mScroll.ScrollPosition = Max(0, Min(iMaxScroll, iBottomInRows - iViewportH))
		End If
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.ScrollControlIntoView: " & LastException.Message)
	End Try
	#End If
End Sub

Private Sub FocusNextKeyboardField(sCurrentKey As String) As Boolean
	Dim iCur As Int = FindItemIndex(sCurrentKey)
	If iCur < 0 Then
		HideSoftKeyboard
		Return False
	End If
	For i = iCur + 1 To mItems.Size - 1
		Dim mNextItem As Map = mItems.Get(i)
		Dim sNextKind As String = ValueAsString(mNextItem.Get("Kind"))
		If IsKeyboardEditableKind(sNextKind) Then
			Dim mNextProps As Map = mNextItem.Get("Properties")
			If ValueAsBoolean(mNextProps.GetDefault("propvisible", True)) And ValueAsBoolean(mNextProps.GetDefault("propenabled", True)) And ValueAsBoolean(mNextProps.GetDefault("propreadonly", False)) = False Then
				Dim sNextKey As String = ValueAsString(mNextItem.Get("Key"))
				If mControls.ContainsKey(sNextKey) Then
					SetPropertyFocus(sNextKey)
					If mFocusedView.IsInitialized Then ScrollControlIntoView(mFocusedView, 24dip)
					Return True
				End If
			End If
		End If
	Next
	HideSoftKeyboard
	Return False
End Sub

Private Sub HideSoftKeyboard
	#If B4A
	Try
		If mBase.IsInitialized = False Then Return
		Dim joCtxt As JavaObject
		joCtxt.InitializeContext
		Dim joImm As JavaObject = joCtxt.RunMethod("getSystemService", Array("input_method"))
		Dim joBase As JavaObject = mBase
		Dim oToken As Object = joBase.RunMethod("getWindowToken", Null)
		If oToken <> Null Then joImm.RunMethod("hideSoftInputFromWindow", Array(oToken, 0))
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.HideSoftKeyboard: " & LastException.Message)
	End Try
	#End If
End Sub

Private Sub GetHeaderTitleHeight As Int
	If mTitle = Null Then Return 0dip
	If mTitle.Trim.Length = 0 Then Return 0dip
	Return 30dip
End Sub

Private Sub CalcHeaderHeight As Int
	Dim iTitleH As Int = GetHeaderTitleHeight
	Dim iTotalH As Int = iTitleH
	If mShowSearch Then iTotalH = iTitleH + 50dip
	If mShowActions Then iTotalH = iTotalH + 46dip
	Return iTotalH
End Sub

'Sets the heading text above the form rows (blank collapses the header when search and actions are hidden).
'<code>
'Form.Title = "User Profile"
'</code>
Public Sub setTitle(sValue As String)
	Dim iPrevTitleH As Int = GetHeaderTitleHeight
	If sValue = Null Then
		mTitle = ""
	Else
		mTitle = sValue
	End If
	If mHeader.IsInitialized Then mHeader.Text = mTitle
	If mReady And iPrevTitleH <> GetHeaderTitleHeight Then
		ResizeViewportOnly(mBase.Width, mBase.Height)
	End If
End Sub

'Gets the heading text above the form rows (blank collapses the header when search and actions are hidden).
'<code>
'Dim vTitle As String = Form.Title
'</code>
Public Sub getTitle As String
	Return mTitle
End Sub

'Sets whether the built-in search bar is shown above the form rows.
'<code>
'Form.ShowSearch = True
'</code>
Public Sub setShowSearch(bValue As Boolean)
	mShowSearch = bValue
	If bValue = False Then mQuery = ""
	If mReady Then
		mReady = False
		InitializeBase
		Base_Resize(mBase.Width, mBase.Height)
		Refresh
	End If
End Sub

'Gets whether the built-in search bar is shown above the form rows.
'<code>
'Dim vShowSearch As Boolean = Form.ShowSearch
'</code>
Public Sub getShowSearch As Boolean
	Return mShowSearch
End Sub

'Sets whether the top horizontal action toolbar is shown.
'<code>
'Form.ShowActions = True
'</code>
Public Sub setShowActions(bValue As Boolean)
	If mShowActions = bValue Then Return
	mShowActions = bValue
	If mReady Then RebuildActionsBase
End Sub

'Gets whether the top horizontal action toolbar is shown.
'<code>
'Dim vShowActions As Boolean = Form.ShowActions
'</code>
Public Sub getShowActions As Boolean
	Return mShowActions
End Sub

'Shows or hides the top horizontal toolbar actions bar.
'<code>
'Form.ShowActions(False)
'</code>
Public Sub ShowActions(bValue As Boolean)
	setShowActions(bValue)
End Sub

'Adds or updates a button in the top toolbar action bar.
'<code>
'Form.AddToolbarAction("save", "Save", "primary")
'</code>
Public Sub AddToolbarAction(sId As String, sCaption As String, sVariant As String)
	PutToolbarAction(sId, sCaption, sVariant)
End Sub

'Alias for AddToolbarAction using a color/variant token.
'<code>
'Form.AddToolbarActionButton("export", "Export", "accent")
'</code>
Public Sub AddToolbarActionButton(sId As String, sCaption As String, sColor As String)
	PutToolbarAction(sId, sCaption, sColor)
End Sub

'Shows or hides a specific button in the top toolbar.
'<code>
'Form.SetToolbarButtonVisible("save", True)
'</code>
Public Sub SetToolbarButtonVisible(sId As String, bVisible As Boolean)
	Dim iIndex As Int = FindToolbarActionIndex(sId)
	If iIndex < 0 Then Return
	Dim action As Map = mToolbarActions.Get(iIndex)
	action.Put("visible", bVisible)
	mToolbarActions.Set(iIndex, action)
	If mReady Then RebuildToolbarActions
End Sub

'Enables or disables a specific button in the top toolbar.
'<code>
'Form.SetToolbarButtonEnable("save", False)
'</code>
Public Sub SetToolbarButtonEnable(sId As String, bEnabled As Boolean)
	Dim iIndex As Int = FindToolbarActionIndex(sId)
	If iIndex < 0 Then Return
	Dim action As Map = mToolbarActions.Get(iIndex)
	action.Put("enabled", bEnabled)
	mToolbarActions.Set(iIndex, action)
	If mToolbarButtons.ContainsKey(sId) Then
		Dim btn As B4XDaisyButton = mToolbarButtons.Get(sId)
		btn.Enabled = bEnabled
	End If
End Sub

'Sets whether the built-in Save toolbar action is shown.
'<code>
'Form.HasSave = True
'</code>
Public Sub setHasSave(bValue As Boolean)
	If bValue Then
		PutToolbarAction("save", "Save", "primary")
	Else
		RemoveToolbarAction("save")
	End If
End Sub

'Gets whether the built-in Save toolbar action is shown.
'<code>
'Dim vHasSave As Boolean = Form.HasSave
'</code>
Public Sub getHasSave As Boolean
	Return HasToolbarAction("save")
End Sub

'Sets whether the built-in Delete toolbar action is shown.
'<code>
'Form.HasDelete = True
'</code>
Public Sub setHasDelete(bValue As Boolean)
	If bValue Then
		PutToolbarAction("delete", "Delete", "error")
	Else
		RemoveToolbarAction("delete")
	End If
End Sub

'Gets whether the built-in Delete toolbar action is shown.
'<code>
'Dim vHasDelete As Boolean = Form.HasDelete
'</code>
Public Sub getHasDelete As Boolean
	Return HasToolbarAction("delete")
End Sub

'Sets whether the built-in Back toolbar action is shown.
'<code>
'Form.HasBack = True
'</code>
Public Sub setHasBack(bValue As Boolean)
	If bValue Then
		PutToolbarAction("back", "Back", "neutral")
	Else
		RemoveToolbarAction("back")
	End If
End Sub

'Gets whether the built-in Back toolbar action is shown.
'<code>
'Dim vHasBack As Boolean = Form.HasBack
'</code>
Public Sub getHasBack As Boolean
	Return HasToolbarAction("back")
End Sub

'Sets whether the built-in Refresh toolbar action is shown.
'<code>
'Form.HasRefresh = True
'</code>
Public Sub setHasRefresh(bValue As Boolean)
	If bValue Then
		PutToolbarAction("refresh", "Refresh", "secondary")
	Else
		RemoveToolbarAction("refresh")
	End If
End Sub

'Gets whether the built-in Refresh toolbar action is shown.
'<code>
'Dim vHasRefresh As Boolean = Form.HasRefresh
'</code>
Public Sub getHasRefresh As Boolean
	Return HasToolbarAction("refresh")
End Sub

'Sets whether the built-in Add New toolbar action is shown.
'<code>
'Form.HasAddNew = True
'</code>
Public Sub setHasAddNew(bValue As Boolean)
	If bValue Then
		PutToolbarAction("add", "Add New", "success")
	Else
		RemoveToolbarAction("add")
	End If
End Sub

'Gets whether the built-in Add New toolbar action is shown.
'<code>
'Dim vHasAddNew As Boolean = Form.HasAddNew
'</code>
Public Sub getHasAddNew As Boolean
	Return HasToolbarAction("add")
End Sub

Private Sub FindToolbarActionIndex(sId As String) As Int
	For i = 0 To mToolbarActions.Size - 1
		Dim action As Map = mToolbarActions.Get(i)
		If ValueAsString(action.GetDefault("id", "")) = sId Then Return i
	Next
	Return -1
End Sub

Private Sub HasToolbarAction(sId As String) As Boolean
	Return FindToolbarActionIndex(sId) >= 0
End Sub

Private Sub PutToolbarAction(sId As String, sCaption As String, sVariant As String)
	Dim sKey As String = sId.Trim
	If sKey.Length = 0 Then Return
	Dim wasVisible As Boolean = mShowActions
	Dim iIndex As Int = FindToolbarActionIndex(sKey)
	Dim action As Map = CreateMap("id": sKey, "caption": sCaption, "variant": sVariant, "visible": True, "enabled": True)
	If iIndex >= 0 Then
		mToolbarActions.Set(iIndex, action)
	Else
		mToolbarActions.Add(action)
	End If
	mShowActions = True
	If mReady Then
		If wasVisible Then
			RebuildToolbarActions
		Else
			RebuildActionsBase
		End If
	End If
End Sub

Private Sub RemoveToolbarAction(sId As String)
	Dim iIndex As Int = FindToolbarActionIndex(sId)
	If iIndex >= 0 Then mToolbarActions.RemoveAt(iIndex)
	If mReady Then RebuildToolbarActions
End Sub

Private Sub RebuildActionsBase
	If mBase.IsInitialized = False Then Return
	mReady = False
	InitializeBase
	Base_Resize(mBase.Width, mBase.Height)
	Refresh
End Sub

Private Sub RebuildToolbarActions
	If mActionsPanel.IsInitialized = False Then Return
	mActionsPanel.RemoveAllViews
	mToolbarButtons.Clear
	Dim iWidth As Int = Max(1dip, mBase.Width)
	Dim iX As Int = 8dip
	For Each action As Map In mToolbarActions
		If ValueAsBoolean(action.GetDefault("visible", True)) = False Then Continue
		Dim sId As String = ValueAsString(action.GetDefault("id", "")).Trim
		If sId.Length = 0 Then Continue
		Dim sCaption As String = ValueAsString(action.GetDefault("caption", "")).Trim
		If sCaption.Length = 0 Then sCaption = sId
		Dim btn As B4XDaisyButton
		btn.Initialize(Me, "FormToolbar")
		btn.Text = sCaption
		Dim sVariant As String = ValueAsString(action.GetDefault("variant", "primary")).Trim
		If sVariant.Length > 0 Then btn.Variant = sVariant
		btn.Size = "sm"
		btn.Tag = sId
		btn.Enabled = ValueAsBoolean(action.GetDefault("enabled", True))
		Dim iBtnW As Int = Max(72dip, 28dip + sCaption.Length * 9dip)
		btn.AddToParent(mActionsPanel, iX, 4dip, iBtnW, 38dip)
		mToolbarButtons.Put(sId, btn)
		iX = iX + iBtnW + 8dip
	Next
	mActionsScroll.SetLayoutAnimated(0, 0, Max(0, mSearchHeight - 46dip), iWidth, 46dip)
	mActionsPanel.Height = 46dip
	mActionsPanel.Width = Max(iWidth, iX)
End Sub

#Region Bottom Actions
Private Sub GetBottomActionIds As List
	Dim lstIds As List
	lstIds.Initialize
	If mActionsVisible = False Then Return lstIds
	Dim sType As String = mActionType.ToLowerCase.Trim
	Dim bShowYes As Boolean = False
	Dim bShowNo As Boolean = False
	Dim bShowCancel As Boolean = False
	Select Case sType
		Case "yes"
			bShowYes = True
		Case "no"
			bShowNo = True
		Case "cancel"
			bShowCancel = True
		Case "yes-no"
			bShowYes = True
			bShowNo = True
		Case "yes-no-cancel"
			bShowYes = True
			bShowNo = True
			bShowCancel = True
	End Select
	If bShowYes And mYesVisible Then lstIds.Add("yes")
	If bShowNo And mNoVisible Then lstIds.Add("no")
	If bShowCancel And mCancelVisible Then lstIds.Add("cancel")
	Return lstIds
End Sub

Private Sub RefreshBottomActions
	RefreshIfReady
End Sub

Private Sub AppendBottomActions
	mBottomButtons.Clear
	Dim lstIds As List = GetBottomActionIds
	If lstIds.Size = 0 Then Return
	Dim iRowW As Int = Max(1dip, mRowWidth)
	Dim iBarTop As Int = mItemsHeight + ResolveRowGapPx
	Dim iBtnH As Int = 40dip
	Dim iGap As Int = 8dip
	Dim iCount As Int = lstIds.Size
	Dim iAvail As Int = Max(1dip, iRowW - iGap * (iCount - 1))
	Dim iBtnW As Int = Max(1dip, iAvail / iCount)
	Dim iRem As Int = Max(0, iAvail - iBtnW * iCount)
	Dim pnl As Panel
	pnl.Initialize("")
	mBottomPanel = pnl
	mRows.AddView(mBottomPanel, 8dip, iBarTop, iRowW, iBtnH)
	For i = 0 To iCount - 1
		Dim sId As String = lstIds.Get(i)
		Dim btn As B4XDaisyButton
		btn.Initialize(Me, "FormBottomAction")
		btn.Tag = sId
		ApplyBottomButtonConfig(btn, sId)
		Dim iBtnX As Int = i * iBtnW + Min(i, iRem) + i * iGap
		Dim iThisW As Int = iBtnW
		If i < iRem Then iThisW = iThisW + 1
		btn.AddToParent(mBottomPanel, iBtnX, 0, iThisW, iBtnH)
		mBottomButtons.Put(sId, btn)
	Next
	mItemsHeight = iBarTop + iBtnH + ResolveRowGapPx
End Sub

Private Sub ApplyBottomButtonConfig(oBtn As B4XDaisyButton, sId As String)
	Select Case sId
		Case "yes"
			oBtn.Text = mYesCaption
			ApplyBottomButtonColor(oBtn, mYesColor, mYesTextColor)
			oBtn.Loading = mYesLoading
			oBtn.Enabled = Not(mYesLoading)
		Case "no"
			oBtn.Text = mNoCaption
			ApplyBottomButtonColor(oBtn, mNoColor, mNoTextColor)
			oBtn.Loading = mNoLoading
			oBtn.Enabled = Not(mNoLoading)
		Case "cancel"
			oBtn.Text = mCancelCaption
			ApplyBottomButtonColor(oBtn, mCancelColor, mCancelTextColor)
			oBtn.Loading = mCancelLoading
			oBtn.Enabled = Not(mCancelLoading)
	End Select
	If mButtonsSize <> Null And mButtonsSize.Trim.Length > 0 Then oBtn.Size = mButtonsSize.Trim.ToLowerCase
	If mButtonsShadow <> Null And mButtonsShadow.Trim.Length > 0 Then oBtn.Shadow = mButtonsShadow
	If mButtonsRounded <> Null And mButtonsRounded.Trim.Length > 0 Then oBtn.Rounded = MapBottomRoundedToken(mButtonsRounded)
End Sub

Private Sub ApplyBottomButtonColor(oBtn As B4XDaisyButton, sColor As String, sTextColor As String)
	Dim sVariant As String = ""
	If sColor <> Null Then sVariant = sColor.Trim.ToLowerCase
	If sVariant = "gray" Then sVariant = "neutral"
	Select Case sVariant
		Case "primary", "secondary", "accent", "neutral", "info", "success", "warning", "error", "none"
			oBtn.Variant = sVariant
		Case Else
			Dim iBg As Int = ResolveBottomColor(sColor)
			If iBg <> 0 Then oBtn.BackgroundColor = iBg
	End Select
	Dim iText As Int = ResolveBottomColor(sTextColor)
	If iText <> 0 Then oBtn.TextColor = iText
End Sub

Private Sub ResolveBottomColor(sValue As String) As Int
	If sValue = Null Then Return 0
	Dim sTrim As String = sValue.Trim
	If sTrim.Length = 0 Then Return 0
	If sTrim.StartsWith("0x") Or sTrim.StartsWith("0X") Then
		sTrim = "#" & sTrim.SubString(2)
	End If
	If sTrim.StartsWith("#") Then Return B4XDaisyVariants.ResolveColorValue(sTrim, 0)
	Dim sLow As String = sTrim.ToLowerCase
	If sLow = "gray" Then sLow = "neutral"
	Dim iVariant As Int = B4XDaisyVariants.ResolveTextColorVariant(sLow, 0)
	If iVariant <> 0 Then Return iVariant
	Return B4XDaisyVariants.ResolveBackgroundColorVariant(sLow, 0)
End Sub

Private Sub MapBottomRoundedToken(sToken As String) As String
	Dim sLow As String = sToken.Trim.ToLowerCase
	If sLow.StartsWith("rounded-") Then Return sLow
	Select Case sLow
		Case "none", "0"
			Return "rounded-none"
		Case "rounded"
			Return "rounded"
		Case "sm", "md", "lg", "xl", "2xl", "3xl"
			Return "rounded-" & sLow
		Case "full"
			Return "rounded-full"
		Case Else
			Return "theme"
	End Select
End Sub

Private Sub FormBottomAction_Click(oTag As Object)
	HideSoftKeyboard
	If (Sender Is B4XDaisyButton) = False Then Return
	Dim btnCtrl As B4XDaisyButton = Sender
	Dim sActionId As String = ValueAsString(btnCtrl.Tag).Trim.ToLowerCase
	If sActionId.Length = 0 Then Return
	RaiseBottomAction(sActionId)
End Sub

Private Sub RaiseBottomAction(sActionId As String)
	Dim sSuffix As String = ""
	Select Case sActionId
		Case "yes"
			sSuffix = "Yes_Click"
		Case "no"
			sSuffix = "No_Click"
		Case "cancel"
			sSuffix = "Cancel_Click"
	End Select
	If sSuffix.Length = 0 Then Return
	If xui.SubExists(mCallBack, mEventName & "_" & sSuffix, 0) Then
		CallSub(mCallBack, mEventName & "_" & sSuffix)
	End If
End Sub

'Sets whether the bottom Yes/No/Cancel action bar is shown.
'<code>
'Form.ActionsVisible = False
'</code>
Public Sub setActionsVisible(bValue As Boolean)
	mActionsVisible = bValue
	RefreshBottomActions
End Sub

'Gets whether the bottom Yes/No/Cancel action bar is shown.
'<code>
'Dim vActionsVisible As Boolean = Form.ActionsVisible
'</code>
Public Sub getActionsVisible As Boolean
	Return mActionsVisible
End Sub

'Sets which bottom action buttons are displayed (cancel, no, yes, yes-no, yes-no-cancel).
'<code>
'Form.ActionType = Form.ACTIONTYPE_YES_NO
'</code>
Public Sub setActionType(sValue As String)
	If sValue = Null Then sValue = "yes-no"
	mActionType = sValue.Trim.ToLowerCase
	RefreshBottomActions
End Sub

'Gets which bottom action buttons are displayed (cancel, no, yes, yes-no, yes-no-cancel).
'<code>
'Dim vActionType As String = Form.ActionType
'</code>
Public Sub getActionType As String
	Return mActionType
End Sub

'Sets whether the bottom Yes button is visible.
'<code>
'Form.YesVisible = True
'</code>
Public Sub setYesVisible(bValue As Boolean)
	mYesVisible = bValue
	RefreshBottomActions
End Sub

'Gets whether the bottom Yes button is visible.
'<code>
'Dim vYesVisible As Boolean = Form.YesVisible
'</code>
Public Sub getYesVisible As Boolean
	Return mYesVisible
End Sub

'Sets whether the bottom No button is visible.
'<code>
'Form.NoVisible = False
'</code>
Public Sub setNoVisible(bValue As Boolean)
	mNoVisible = bValue
	RefreshBottomActions
End Sub

'Gets whether the bottom No button is visible.
'<code>
'Dim vNoVisible As Boolean = Form.NoVisible
'</code>
Public Sub getNoVisible As Boolean
	Return mNoVisible
End Sub

'Sets whether the bottom Cancel button is visible.
'<code>
'Form.CancelVisible = True
'</code>
Public Sub setCancelVisible(bValue As Boolean)
	mCancelVisible = bValue
	RefreshBottomActions
End Sub

'Gets whether the bottom Cancel button is visible.
'<code>
'Dim vCancelVisible As Boolean = Form.CancelVisible
'</code>
Public Sub getCancelVisible As Boolean
	Return mCancelVisible
End Sub

'Sets the caption of the bottom Yes button.
'<code>
'Form.YesCaption = "Save"
'</code>
Public Sub setYesCaption(sValue As String)
	If sValue = Null Then sValue = ""
	mYesCaption = sValue
	RefreshBottomActions
End Sub

'Gets the caption of the bottom Yes button.
'<code>
'Dim vYesCaption As String = Form.YesCaption
'</code>
Public Sub getYesCaption As String
	Return mYesCaption
End Sub

'Sets the caption of the bottom No button.
'<code>
'Form.NoCaption = "Reject"
'</code>
Public Sub setNoCaption(sValue As String)
	If sValue = Null Then sValue = ""
	mNoCaption = sValue
	RefreshBottomActions
End Sub

'Gets the caption of the bottom No button.
'<code>
'Dim vNoCaption As String = Form.NoCaption
'</code>
Public Sub getNoCaption As String
	Return mNoCaption
End Sub

'Sets the caption of the bottom Cancel button.
'<code>
'Form.CancelCaption = "Close"
'</code>
Public Sub setCancelCaption(sValue As String)
	If sValue = Null Then sValue = ""
	mCancelCaption = sValue
	RefreshBottomActions
End Sub

'Gets the caption of the bottom Cancel button.
'<code>
'Dim vCancelCaption As String = Form.CancelCaption
'</code>
Public Sub getCancelCaption As String
	Return mCancelCaption
End Sub

'Sets the color variant or hex color of the bottom Yes button.
'<code>
'Form.YesColor = "primary"
'</code>
Public Sub setYesColor(sValue As String)
	If sValue = Null Then sValue = ""
	mYesColor = sValue
	RefreshBottomActions
End Sub

'Gets the color variant or hex color of the bottom Yes button.
'<code>
'Dim vYesColor As String = Form.YesColor
'</code>
Public Sub getYesColor As String
	Return mYesColor
End Sub

'Sets the color variant or hex color of the bottom No button.
'<code>
'Form.NoColor = "error"
'</code>
Public Sub setNoColor(sValue As String)
	If sValue = Null Then sValue = ""
	mNoColor = sValue
	RefreshBottomActions
End Sub

'Gets the color variant or hex color of the bottom No button.
'<code>
'Dim vNoColor As String = Form.NoColor
'</code>
Public Sub getNoColor As String
	Return mNoColor
End Sub

'Sets the color variant or hex color of the bottom Cancel button.
'<code>
'Form.CancelColor = "neutral"
'</code>
Public Sub setCancelColor(sValue As String)
	If sValue = Null Then sValue = ""
	mCancelColor = sValue
	RefreshBottomActions
End Sub

'Gets the color variant or hex color of the bottom Cancel button.
'<code>
'Dim vCancelColor As String = Form.CancelColor
'</code>
Public Sub getCancelColor As String
	Return mCancelColor
End Sub

'Sets the text color of the bottom Yes button.
'<code>
'Form.YesTextColor = "#ffffff"
'</code>
Public Sub setYesTextColor(sValue As String)
	If sValue = Null Then sValue = ""
	mYesTextColor = sValue
	RefreshBottomActions
End Sub

'Gets the text color of the bottom Yes button.
'<code>
'Dim vYesTextColor As String = Form.YesTextColor
'</code>
Public Sub getYesTextColor As String
	Return mYesTextColor
End Sub

'Sets the text color of the bottom No button.
'<code>
'Form.NoTextColor = "#ffffff"
'</code>
Public Sub setNoTextColor(sValue As String)
	If sValue = Null Then sValue = ""
	mNoTextColor = sValue
	RefreshBottomActions
End Sub

'Gets the text color of the bottom No button.
'<code>
'Dim vNoTextColor As String = Form.NoTextColor
'</code>
Public Sub getNoTextColor As String
	Return mNoTextColor
End Sub

'Sets the text color of the bottom Cancel button.
'<code>
'Form.CancelTextColor = "#ffffff"
'</code>
Public Sub setCancelTextColor(sValue As String)
	If sValue = Null Then sValue = ""
	mCancelTextColor = sValue
	RefreshBottomActions
End Sub

'Gets the text color of the bottom Cancel button.
'<code>
'Dim vCancelTextColor As String = Form.CancelTextColor
'</code>
Public Sub getCancelTextColor As String
	Return mCancelTextColor
End Sub

'Sets whether the bottom Yes button displays a loading spinner.
'<code>
'Form.YesLoading = True
'</code>
Public Sub setYesLoading(bValue As Boolean)
	mYesLoading = bValue
	RefreshBottomActions
End Sub

'Gets whether the bottom Yes button displays a loading spinner.
'<code>
'Dim vYesLoading As Boolean = Form.YesLoading
'</code>
Public Sub getYesLoading As Boolean
	Return mYesLoading
End Sub

'Sets whether the bottom No button displays a loading spinner.
'<code>
'Form.NoLoading = False
'</code>
Public Sub setNoLoading(bValue As Boolean)
	mNoLoading = bValue
	RefreshBottomActions
End Sub

'Gets whether the bottom No button displays a loading spinner.
'<code>
'Dim vNoLoading As Boolean = Form.NoLoading
'</code>
Public Sub getNoLoading As Boolean
	Return mNoLoading
End Sub

'Sets whether the bottom Cancel button displays a loading spinner.
'<code>
'Form.CancelLoading = False
'</code>
Public Sub setCancelLoading(bValue As Boolean)
	mCancelLoading = bValue
	RefreshBottomActions
End Sub

'Gets whether the bottom Cancel button displays a loading spinner.
'<code>
'Dim vCancelLoading As Boolean = Form.CancelLoading
'</code>
Public Sub getCancelLoading As Boolean
	Return mCancelLoading
End Sub

'Sets the shadow token applied to bottom action buttons.
'<code>
'Form.ButtonsShadow = "md"
'</code>
Public Sub setButtonsShadow(sValue As String)
	If sValue = Null Then sValue = "md"
	mButtonsShadow = sValue
	RefreshBottomActions
End Sub

'Gets the shadow token applied to bottom action buttons.
'<code>
'Dim vButtonsShadow As String = Form.ButtonsShadow
'</code>
Public Sub getButtonsShadow As String
	Return mButtonsShadow
End Sub

'Sets the border radius token applied to bottom action buttons.
'<code>
'Form.ButtonsRounded = "rounded-md"
'</code>
Public Sub setButtonsRounded(sValue As String)
	If sValue = Null Then sValue = "md"
	mButtonsRounded = sValue
	RefreshBottomActions
End Sub

'Gets the border radius token applied to bottom action buttons.
'<code>
'Dim vButtonsRounded As String = Form.ButtonsRounded
'</code>
Public Sub getButtonsRounded As String
	Return mButtonsRounded
End Sub

'Sets the DaisyUI size token applied to bottom action buttons.
'<code>
'Form.ButtonsSize = "md"
'</code>
Public Sub setButtonsSize(sValue As String)
	If sValue = Null Then sValue = "md"
	mButtonsSize = sValue
	RefreshBottomActions
End Sub

'Gets the DaisyUI size token applied to bottom action buttons.
'<code>
'Dim vButtonsSize As String = Form.ButtonsSize
'</code>
Public Sub getButtonsSize As String
	Return mButtonsSize
End Sub
#End Region

'Sets the default vertical gap between form rows in dip.
'<code>
'Form.RowGap = 12
'</code>
Public Sub setRowGap(iValue As Int)
	mRowGap = Max(0, iValue)
	If mReady Then Refresh
End Sub

'Gets the default vertical gap between form rows in dip.
'<code>
'Dim vRowGap As Int = Form.RowGap
'</code>
Public Sub getRowGap As Int
	Return mRowGap
End Sub

Private Sub ResolveRowGapPx As Int
	Return Max(0, mRowGap) * 1dip
End Sub

Private Sub ResolveItemGapPx(mProps As Map) As Int
	If mProps.IsInitialized And mProps.ContainsKey("proprowgap") Then
		Return Max(0, ValueAsInt(mProps.Get("proprowgap"))) * 1dip
	End If
	Return ResolveRowGapPx
End Sub

Private Sub ResolveReservedFieldGapPx(mItem As Map, mProps As Map) As Int
	If mProps.IsInitialized And mProps.ContainsKey("proprowgap") Then
		Return Max(0, ValueAsInt(mProps.Get("proprowgap"))) * 1dip
	End If
	Dim bReserved As Boolean = False
	If ValueAsBoolean(mProps.GetDefault("proprequired", False)) Then bReserved = True
	If ValueAsString(mItem.Get("Hint")).Trim.Length > 0 Then bReserved = True
	If ValueAsString(mProps.GetDefault("propvalidationpattern", "")).Trim.Length > 0 Then bReserved = True
	If ValueAsInt(mProps.GetDefault("propmaxlen", 0)) > 0 Then bReserved = True
	If ValueAsInt(mProps.GetDefault("propminlen", 0)) > 0 Then bReserved = True
	If ValueAsString(mProps.GetDefault("properrortext", "")).Trim.Length > 0 Then bReserved = True
	If ValueAsString(mProps.GetDefault("proprequirederror", "")).Trim.Length > 0 Then bReserved = True
	If ValueAsString(mProps.GetDefault("proppatternerror", "")).Trim.Length > 0 Then bReserved = True
	If bReserved Then Return 0dip
	Return ResolveRowGapPx
End Sub

'Sets the left, right, top, and bottom content padding in dip.
'<code>
'Form.HorizontalPadding = 16
'</code>
Public Sub setHorizontalPadding(iValue As Int)
	mHorizontalPadding = Max(0, iValue)
	If mReady Then Refresh
End Sub

'Gets the left, right, top, and bottom content padding in dip.
'<code>
'Dim vHorizontalPadding As Int = Form.HorizontalPadding
'</code>
Public Sub getHorizontalPadding As Int
	Return mHorizontalPadding
End Sub

'Sets the maximum centered row width in dip (0 uses full available width).
'<code>
'Form.MaxContentWidth = 460
'</code>
Public Sub setMaxContentWidth(iValue As Int)
	mMaxContentWidth = Max(0, iValue)
	If mReady Then Refresh
End Sub

'Gets the maximum centered row width in dip (0 uses full available width).
'<code>
'Dim vMaxContentWidth As Int = Form.MaxContentWidth
'</code>
Public Sub getMaxContentWidth As Int
	Return mMaxContentWidth
End Sub

'Sets whether group borders are emphasized using the input border color.
'<code>
'Form.EmphasizeGroupBorders = True
'</code>
Public Sub setEmphasizeGroupBorders(bValue As Boolean)
	mEmphasizeGroupBorders = bValue
	If mReady Then Refresh
End Sub

'Gets whether group borders are emphasized using the input border color.
'<code>
'Dim vEmphasizeGroupBorders As Boolean = Form.EmphasizeGroupBorders
'</code>
Public Sub getEmphasizeGroupBorders As Boolean
	Return mEmphasizeGroupBorders
End Sub

'Sets whether InputBorder styling is applied by default to group controls.
'<code>
'Form.InputGroupBorders = True
'</code>
Public Sub setInputGroupBorders(bValue As Boolean)
	mInputGroupBorders = bValue
	If mReady Then Refresh
End Sub

'Gets whether InputBorder styling is applied by default to group controls.
'<code>
'Dim vInputGroupBorders As Boolean = Form.InputGroupBorders
'</code>
Public Sub getInputGroupBorders As Boolean
	Return mInputGroupBorders
End Sub

'Sets whether Filter fields default to single-select mode.
'<code>
'Form.FilterSingleSelect = True
'</code>
Public Sub setFilterSingleSelect(bValue As Boolean)
	mFilterSingleSelect = bValue
	If mReady Then Refresh
End Sub

'Gets whether Filter fields default to single-select mode.
'<code>
'Dim vFilterSingleSelect As Boolean = Form.FilterSingleSelect
'</code>
Public Sub getFilterSingleSelect As Boolean
	Return mFilterSingleSelect
End Sub

'Sets the custom user tag object associated with the form.
'<code>
'Form.Tag = "profile_form"
'</code>
Public Sub setTag(oValue As Object)
	mTag = oValue
	If mBase.IsInitialized Then mBase.Tag = oValue
End Sub

'Gets the custom user tag object associated with the form.
'<code>
'Dim vTag As Object = Form.Tag
'</code>
Public Sub getTag As Object
	Return mTag
End Sub

'Sets whether the form view is visible.
'<code>
'Form.Visible = True
'</code>
Public Sub setVisible(bValue As Boolean)
	mVisible = bValue
	If mBase.IsInitialized Then mBase.Visible = mVisible
End Sub

'Gets whether the form view is visible.
'<code>
'Dim vVisible As Boolean = Form.Visible
'</code>
Public Sub getVisible As Boolean
	Return mVisible
End Sub

'Sets the explicit ARGB background color override for the form surface.
'<code>
'Form.BackgroundColor = xui.Color_RGB(245, 247, 250)
'</code>
Public Sub setBackgroundColor(iValue As Int)
	mBackColor = iValue
	mbHasBackColor = True
	ApplySurfaceBackground
End Sub

'Gets the explicit ARGB background color override for the form surface.
'<code>
'Dim vBackgroundColor As Int = Form.BackgroundColor
'</code>
Public Sub getBackgroundColor As Int
	If mbHasBackColor Then Return mBackColor
	Return ResolveSurfaceBackgroundColor
End Sub

'Sets the DaisyUI theme background color variant for the form surface.
'<code>
'Form.BackgroundColorVariant = "base-100"
'</code>
Public Sub setBackgroundColorVariant(sVariantName As String)
	mVariant = sVariantName
	mbHasBackColor = False
	ApplySurfaceBackground
End Sub

'Sets the DaisyUI theme background color variant name.
'<code>
'Form.Variant = "base-100"
'</code>
Public Sub setVariant(sValue As String)
	mVariant = sValue
	mbHasBackColor = False
	ApplySurfaceBackground
End Sub

'Gets the DaisyUI theme background color variant name.
'<code>
'Dim vVariant As String = Form.Variant
'</code>
Public Sub getVariant As String
	Return mVariant
End Sub

'Re-applies the current DaisyUI theme surface and text colors to the form.
'<code>
'Form.UpdateTheme
'</code>
Public Sub UpdateTheme
	ApplySurfaceBackground
	RefreshIfReady
End Sub

Private Sub ResolveSurfaceBackgroundColor As Int
	If mbHasBackColor Then
		If mBackColor <> 0 And mBackColor <> xui.Color_Transparent Then Return mBackColor
	End If
	Dim sVar As String = mVariant.ToLowerCase.Trim
	If sVar <> "" And sVar <> "none" Then
		Return B4XDaisyVariants.ResolveBackgroundColorVariant(sVar, B4XDaisyVariants.GetTokenColor("--color-base-100", xui.Color_White))
	End If
	Try
		If mBase.IsInitialized Then
			Dim vParent As B4XView = mBase.Parent
			If vParent.IsInitialized And vParent.Color <> 0 And vParent.Color <> xui.Color_Transparent Then Return vParent.Color
		End If
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.ResolveSurfaceBackgroundColor: " & LastException.Message)
	End Try
	Return B4XDaisyVariants.GetTokenColor("--color-base-100", xui.Color_White)
End Sub

Private Sub ApplySurfaceBackground
	Dim iBg As Int = ResolveSurfaceBackgroundColor
	If mBase.IsInitialized Then
		If mbHasBackColor And (mBackColor = 0 Or mBackColor = xui.Color_Transparent) Then
			mBase.Color = xui.Color_Transparent
		Else
			mBase.Color = iBg
		End If
	End If
	If mHeaderPanel.IsInitialized Then mHeaderPanel.Color = iBg
	If mHeader.IsInitialized Then mHeader.TextColor = B4XDaisyVariants.GetTokenColor("--color-base-content", 0xFF333333)
End Sub

Private Sub ApplyCalendarLimits(sKey As String)
	If mControls.ContainsKey(sKey) = False Then Return
	Dim calCtrl As B4XDaisyCalendar = mControls.Get(sKey)
	ApplyCalendarLimitsToCalendar(GetItem(sKey), calCtrl)
End Sub

Private Sub ApplyCalendarLimitsToCalendar(mItem As Map, calCtrl As B4XDaisyCalendar)
	Dim mProps As Map = GetItemProperties(mItem)
	Dim sFmt As String = ValueAsString(mProps.GetDefault("propdateformat", "yyyy-MM-dd"))
	Dim lMin As Long = ParseFormDateTick(ValueAsString(mProps.GetDefault("propmin", "")), sFmt)
	Dim lMax As Long = ParseFormDateTick(ValueAsString(mProps.GetDefault("propmax", "")), sFmt)
	calCtrl.SetLimits(lMin, lMax)
End Sub

Private Sub ParseFormDateTick(sValue As String, sFormat As String) As Long
	If sValue = Null Then Return 0
	Dim sTrim As String = sValue.Trim
	If sTrim.Length = 0 Then Return 0
	Dim sFmt As String = sFormat.Trim
	If sFmt.Length = 0 Then sFmt = "yyyy-MM-dd"
	Dim lTick As Long = 0
	Dim sOldFmt As String = DateTime.DateFormat
	Try
		DateTime.DateFormat = sFmt
		lTick = DateTime.DateParse(sTrim)
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.ParseFormDateTick: " & LastException.Message)
		lTick = 0
	End Try
	If lTick <= 0 And sFmt <> "yyyy-MM-dd" Then
		Try
			DateTime.DateFormat = "yyyy-MM-dd"
			lTick = DateTime.DateParse(sTrim)
		Catch
			lTick = 0
		End Try
	End If
	DateTime.DateFormat = sOldFmt
	Return lTick
End Sub

Private Sub FormatFormDateTick(lTicks As Long, sFormat As String) As String
	If lTicks <= 0 Then Return ""
	Dim sFmt As String = sFormat.Trim
	If sFmt.Length = 0 Then sFmt = "yyyy-MM-dd"
	Dim sOldFmt As String = DateTime.DateFormat
	Dim sResult As String = ""
	Try
		DateTime.DateFormat = sFmt
		sResult = DateTime.Date(lTicks)
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.FormatFormDateTick: " & LastException.Message)
		sResult = ""
	End Try
	DateTime.DateFormat = sOldFmt
	Return sResult
End Sub

Private Sub ConvertFormDateText(sValue As String, sFromFmt As String, sToFmt As String) As String
	If sValue = Null Then Return ""
	If sValue.Trim.Length = 0 Then Return sValue
	If sFromFmt.Trim = sToFmt.Trim Then Return sValue
	Dim lTick As Long = ParseFormDateTick(sValue, sFromFmt)
	If lTick <= 0 Then Return sValue
	Dim sOut As String = FormatFormDateTick(lTick, sToFmt)
	If sOut.Length = 0 Then Return sValue
	Return sOut
End Sub

Private Sub ParseFormTimeTick(sValue As String, sFormat As String) As Long
	If sValue = Null Then Return 0
	Dim sTrim As String = sValue.Trim
	If sTrim.Length = 0 Then Return 0
	Dim sFmt As String = sFormat.Trim
	If sFmt.Length = 0 Then sFmt = "HH:mm"
	Dim lTick As Long = 0
	Dim sOldFmt As String = DateTime.TimeFormat
	Try
		DateTime.TimeFormat = sFmt
		lTick = DateTime.TimeParse(sTrim)
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.ParseFormTimeTick: " & LastException.Message)
		lTick = 0
	End Try
	DateTime.TimeFormat = sOldFmt
	Return lTick
End Sub

Private Sub FormatFormTimeTick(lTick As Long, sFormat As String) As String
	If lTick <= 0 Then Return ""
	Dim sFmt As String = sFormat.Trim
	If sFmt.Length = 0 Then sFmt = "HH:mm"
	Dim sOldFmt As String = DateTime.TimeFormat
	Dim sOut As String = ""
	Try
		DateTime.TimeFormat = sFmt
		sOut = DateTime.Time(lTick)
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XDaisyForm.FormatFormTimeTick: " & LastException.Message)
		sOut = ""
	End Try
	DateTime.TimeFormat = sOldFmt
	Return sOut
End Sub

Private Sub ConvertFormTimeText(sValue As String, sFromFmt As String, sToFmt As String) As String
	If sValue = Null Then Return ""
	If sValue.Trim.Length = 0 Then Return sValue
	If sFromFmt.Trim = sToFmt.Trim Then Return sValue
	Dim lTick As Long = ParseFormTimeTick(sValue, sFromFmt)
	If lTick <= 0 Then Return sValue
	Dim sOut As String = FormatFormTimeTick(lTick, sToFmt)
	If sOut.Length = 0 Then Return sValue
	Return sOut
End Sub

'Returns the root B4XView container of the form.
'<code>
'Dim vForm As B4XView = Form.GetView
'</code>
Public Sub GetView As B4XView
	Return mBase
End Sub
#End Region
