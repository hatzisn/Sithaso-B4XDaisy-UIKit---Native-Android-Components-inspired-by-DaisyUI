B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Class
Version=9.85
@EndOfDesignText@
#Region Shared Files
	'#CustomBuildAction: folders ready, %WINDIR%\System32\Robocopy.exe,"..\..\Shared Files" "..\Files"
	'Ctrl + click to sync files: ide://run?file=%WINDIR%\System32\Robocopy.exe&args=..\..\Shared+Files&args=..\Files&FilesSync=True
#End Region
'LibDownloader: ide://run?file=%JAVABIN%\java.exe&Args=-jar&Args=%ADDITIONAL%\..\B4X\libget-non-ui.jar&Args=%PROJECT%&Args=true
'Export as zip: ide://run?File=%B4X%\Zipper.jar&Args=%PROJECT_NAME%.zip

'https://github.com/users/Mashiane/projects/1
'https://www.b4x.com/android/forum/threads/b4x-b4a-b4xdaisy-ui-kit-native-components-inspired-by-daisyui-tailwind.170352/

#IgnoreWarnings:12,9

Sub Class_Globals
	Public MapFrom As String
	Private Root As B4XView
	Private xui As XUI
	Private PendingDashboardOnReopen As Boolean
	Public ChatPage As B4XPageChat
	Public AlertPage As B4XPageAlert
	Public AvatarPage As B4XPageAvatar
	Public BadgePage As B4XPageBadge
	Public CardPage As B4XPageCard
	Public KbdPage As B4XPageKbd
	Public DividerPage As B4XPageDivider
	Public IndicatorPage As B4XPageIndicator
	Public StatusPage As B4XPageStatus
	Public LoadingPage As B4XPageLoading
	Public MaskPage As B4XPageMask
	Public StackPage As B4XPageStack
	Public SvgIconPage As B4XPageSvgIcon
	Public SwapPage As B4XPageSwap
	Public RadialProgressPage As B4XPageRadialProgress
	Public ProgressPage As B4XPageProgress
	Public DashboardPage As B4XPageDashboard
	Public ActionSheetPage As B4XPageActionSheet
	Public ToastPage As B4XPageToast
	Public TooltipPage As B4XPageTooltip
	Public SegmentPage As B4XPageSegment
	Public ColorWheelPage As B4XPageColorWheel
	Public CalendarPage As B4XPageCalendar
	Public SignaturePadPage As B4XPageSignaturePad
	Public SheetModalPage As B4XPageSheetModal
	
	Public NavbarPage As B4XPageNavbar
	Private WindowPage As B4XPageWindow
	Private FieldSetPage As B4XPageFieldset
	Public ButtonPage As B4XPageButton
	Public HeroPage As B4XPageHero
	Public SkeletonPage As B4XPageSkeleton
	Public StatPage As B4XPageStat
	Public InfoCardPage As B4XPageInfoCard
	Public CarouselPage As B4XPageCarousel
	Public OverlayPage As B4XPageOverlay
	Public CollapsePage As B4XPageCollapse
	Public AccordionPage As B4XPageAccordion
	Public CountdownPage As B4XPageCountdown
	Public DiffPage As B4XPageDiff
	Public ListPage As B4XPageList
	Public List1KPage As B4XPageList1K
	Public CanvasSpinner As B4XPageCanvasSpinner
	Public AuraPage As B4XPageAura
	Public EasingPage As B4XPageEasing
	Public TextRotatePage As B4XPageTextRotate
	Public TimelinePage As B4XPageTimeline
	Public Hover3dPage As B4XPageHover3d
	Private AppLoader As B4XDaisyCanvasSpinner
	Public SweetAlert As B4XDaisySweetAlert
	Public FabPage As B4XPageFab
	Public FabNavbarPage As B4XPageFabNavbar
	Public FabFlowerPage As B4XPageFabFlower
	Public BoomMenuPage As B4XPageBoomMenu
	Public MenuPage As B4XPageMenu
	Public MenuRuntimePage As B4XPageMenuRuntime
	Public MenuRuntime2Page As B4XPageMenuRuntime2
	Public DropdownPage As B4XPageDropdown
	Public ModalPage As B4XPageModal
	Public LinkPage As B4XPageLink
	Public BreadcrumbsPage As B4XPageBreadcrumbs
	Public DockPage As B4XPageDock
	Public PaginationPage As B4XPagePagination
	Public StepsPage As B4XPageSteps
	Public TabPage As B4XPageTab
	Public TextPage As B4XPageText
	Public InputPage As B4XPageInput
	Public OTPPage As B4XPageOTP
	Public CheckboxPage As B4XPageCheckbox
	Public RadioPage As B4XPageRadio
	Public TogglePage As B4XPageToggle
	Public RangePage As B4XPageRange
	Public DualRangePage As B4XPageDualRange
	Public RatingPage As B4XPageRating
	Public TextareaPage As B4XPageTextarea
	Public SelectPage As B4XPageSelect
	Public FormPage As B4XPageForm
	Public PickerPage As B4XPagePicker
	Public RadioGroupPage As B4XPageRadioGroup
	Public CheckboxGroupPage As B4XPageCheckboxGroup
	Public ToggleGroupPage As B4XPageToggleGroup
	Public IconButtonPage As B4XPageIconButton
	Public FileInputPage As B4XPageFileInput
	Public MediaPickerPage As B4XPageMediaPicker
	Public SweetAlertPage As B4XPageSweetAlert
	Public SweetAlertInputsPage As B4XPageSweetAlertInputs
	Public FilterPage As B4XPageFilter
	Public PageScrollDemo As B4XPageScrollDemo
	Public NavScrollDockPage As B4XPageNavScrollDock
	Public EnjoyHintPage As B4XPageEnjoyHint
	Public ShineButtonPage As B4XPageShineButton
	Public TagSpherePage As B4XPageTagSphere
	Public PDFViewPage As B4XPagePDFView
	Private ActiveAlert As B4XDaisyAlert
	Private FabBasicPage As B4XPageFabBasic
	Public DrawerPage As B4XPageDrawer
	Public DrawerTreePage As B4XPageDrawerTree
	Public DrawerRailPage As B4XPageDrawerRail
	Public DrawerDockPage As B4XPageDrawerDock
	Public DeclarativeDemoPage As B4XPageDeclarativeDemo
	Public FlexLayoutDemoPage As B4XPageFlexLayoutDemo
	Public CodeViewPage As B4XPageCodeView
	Public FocusPage As B4XPageFocus
End Sub

Public Sub Initialize
	B4XPages.GetManager.LogEvents = False
	B4XPages.GetManager.TransitionAnimationDuration = 0
End Sub

Private Sub B4XPage_Created (Root1 As B4XView)
	Root = Root1
	Root.RemoveAllViews
	PendingDashboardOnReopen = False
	
	'Initialize global loader unconditionally to prevent NullPointerExceptions
	AppLoader.Initialize(Me, "AppLoader")
	SweetAlert.Initialize(Me, Root, "SweetAlert")
	'dont log trace logs
	B4XDaisyApp.DebugLogs = False

	Sleep(0)
	'Attach and show global loader during ShowSplashScreen initialization
	If Root.Parent.IsInitialized Then
		AppLoader.Show(Root.Parent)
	End If

	'load the other pages
	Wait For (ShowSplashScreen) Complete (Unused As Boolean)

	'Show dashboard as the app start page.
	ShowPageWithLoader("dashboard")
	'just check if animations are enabled
	Dim bHasAnimation As Boolean = B4XDaisyVariants.AreSystemAnimationsEnabled
	If B4XDaisyApp.DebugLogs Then Log($"Animation Enabled: ${bHasAnimation}"$)
	If bHasAnimation = False Then
		'ensure animation is turned on
		B4XDaisyVariants.ForceAnimatorDurationScale(1)
	End If
End Sub


Private Sub B4XPage_Appear
	If PendingDashboardOnReopen Then
		PendingDashboardOnReopen = False
		ShowPageWithLoader("dashboard")
	End If
End Sub

Private Sub B4XPage_Resize (Width As Int, Height As Int)
	If AppLoader.IsInitialized Then AppLoader.Resize(Width, Height)
	If SweetAlert.View.IsInitialized And SweetAlert.View.Visible Then
		SweetAlert.SetLayoutAnimated(0, 0, 0, Width, Height)
		SweetAlert.Refresh
	End If
End Sub

Sub ShowSplashScreen As ResumableSub
	#If B4i
		Main.NavControl.NavigationBarVisible = False
	#End If
	'ponytail: register only dashboard at startup; demo pages register lazily on navigation in EnsurePageRegistered to avoid cold-start ART verification ANRs
	Sleep(0)
	If Not(DashboardPage.IsInitialized) Then
		DashboardPage.Initialize
		B4XPages.AddPage("dashboard", DashboardPage)
	End If
	Return True
End Sub

Private Sub EnsurePageRegistered(sPageId As String)
	If sPageId = Null Then Return
	Dim sKey As String = sPageId.ToLowerCase.Trim
	Select Case sKey
		Case "dashboard"
			If Not(DashboardPage.IsInitialized) Then
				DashboardPage.Initialize
				B4XPages.AddPage("dashboard", DashboardPage)
			End If
		Case "stat"
			If Not(StatPage.IsInitialized) Then
				StatPage.Initialize
				B4XPages.AddPage("stat", StatPage)
			End If
		Case "infocard"
			If Not(InfoCardPage.IsInitialized) Then
				InfoCardPage.Initialize
				B4XPages.AddPage("infocard", InfoCardPage)
			End If
		Case "chat"
			If Not(ChatPage.IsInitialized) Then
				ChatPage.Initialize
				B4XPages.AddPage("chat", ChatPage)
			End If
		Case "alert"
			If Not(AlertPage.IsInitialized) Then
				AlertPage.Initialize
				B4XPages.AddPage("alert", AlertPage)
			End If
		Case "avatar"
			If Not(AvatarPage.IsInitialized) Then
				AvatarPage.Initialize
				B4XPages.AddPage("avatar", AvatarPage)
			End If
		Case "badge"
			If Not(BadgePage.IsInitialized) Then
				BadgePage.Initialize
				B4XPages.AddPage("badge", BadgePage)
			End If
		Case "card"
			If Not(CardPage.IsInitialized) Then
				CardPage.Initialize
				B4XPages.AddPage("card", CardPage)
			End If
		Case "drawer"
			If Not(DrawerPage.IsInitialized) Then
				DrawerPage.Initialize
				B4XPages.AddPage("Drawer", DrawerPage)
			End If
		Case "drawertree"
			If Not(DrawerTreePage.IsInitialized) Then
				DrawerTreePage.Initialize
				B4XPages.AddPage("drawertree", DrawerTreePage)
			End If
		Case "drawerrail"
			If Not(DrawerRailPage.IsInitialized) Then
				DrawerRailPage.Initialize
				B4XPages.AddPage("drawerrail", DrawerRailPage)
			End If
		Case "drawerdock"
			If Not(DrawerDockPage.IsInitialized) Then
				DrawerDockPage.Initialize
				B4XPages.AddPage("drawerdock", DrawerDockPage)
			End If
		Case "filter"
			If Not(FilterPage.IsInitialized) Then
				FilterPage.Initialize
				B4XPages.AddPage("filter", FilterPage)
			End If
		Case "file-input"
			If Not(FileInputPage.IsInitialized) Then
				FileInputPage.Initialize
				B4XPages.AddPage("file-input", FileInputPage)
			End If
		Case "media-picker"
			If Not(MediaPickerPage.IsInitialized) Then
				MediaPickerPage.Initialize
				B4XPages.AddPage("media-picker", MediaPickerPage)
			End If
		Case "checkbox-group"
			If Not(CheckboxGroupPage.IsInitialized) Then
				CheckboxGroupPage.Initialize
				B4XPages.AddPage("checkbox-group", CheckboxGroupPage)
			End If
		Case "toggle-group"
			If Not(ToggleGroupPage.IsInitialized) Then
				ToggleGroupPage.Initialize
				B4XPages.AddPage("toggle-group", ToggleGroupPage)
			End If
		Case "radio-group"
			If Not(RadioGroupPage.IsInitialized) Then
				RadioGroupPage.Initialize
				B4XPages.AddPage("radio-group", RadioGroupPage)
			End If
		Case "select"
			If Not(SelectPage.IsInitialized) Then
				SelectPage.Initialize
				B4XPages.AddPage("select", SelectPage)
			End If
		Case "form"
			If Not(FormPage.IsInitialized) Then
				FormPage.Initialize
				B4XPages.AddPage("form", FormPage)
			End If
		Case "picker"
			If Not(PickerPage.IsInitialized) Then
				PickerPage.Initialize
				B4XPages.AddPage("picker", PickerPage)
			End If
		Case "rating"
			If Not(RatingPage.IsInitialized) Then
				RatingPage.Initialize
				B4XPages.AddPage("rating", RatingPage)
			End If
		Case "textarea"
			If Not(TextareaPage.IsInitialized) Then
				TextareaPage.Initialize
				B4XPages.AddPage("textarea", TextareaPage)
			End If
		Case "range"
			If Not(RangePage.IsInitialized) Then
				RangePage.Initialize
				B4XPages.AddPage("range", RangePage)
			End If
		Case "dualrange"
			If Not(DualRangePage.IsInitialized) Then
				DualRangePage.Initialize
				B4XPages.AddPage("dualrange", DualRangePage)
			End If
		Case "toggle"
			If Not(TogglePage.IsInitialized) Then
				TogglePage.Initialize
				B4XPages.AddPage("toggle", TogglePage)
			End If
		Case "radio"
			If Not(RadioPage.IsInitialized) Then
				RadioPage.Initialize
				B4XPages.AddPage("radio", RadioPage)
			End If
		Case "checkbox"
			If Not(CheckboxPage.IsInitialized) Then
				CheckboxPage.Initialize
				B4XPages.AddPage("checkbox", CheckboxPage)
			End If
		Case "input"
			If Not(InputPage.IsInitialized) Then
				InputPage.Initialize
				B4XPages.AddPage("input", InputPage)
			End If
		Case "otp"
			If Not(OTPPage.IsInitialized) Then
				OTPPage.Initialize
				B4XPages.AddPage("otp", OTPPage)
			End If
		Case "typography"
			If Not(TextPage.IsInitialized) Then
				TextPage.Initialize
				B4XPages.AddPage("typography", TextPage)
			End If
		Case "tab"
			If Not(TabPage.IsInitialized) Then
				TabPage.Initialize
				B4XPages.AddPage("tab", TabPage)
			End If
		Case "steps"
			If Not(StepsPage.IsInitialized) Then
				StepsPage.Initialize
				B4XPages.AddPage("steps", StepsPage)
			End If
		Case "dock"
			If Not(DockPage.IsInitialized) Then
				DockPage.Initialize
				B4XPages.AddPage("dock", DockPage)
			End If
		Case "pagination"
			If Not(PaginationPage.IsInitialized) Then
				PaginationPage.Initialize
				B4XPages.AddPage("pagination", PaginationPage)
			End If
		Case "breadcrumbs"
			If Not(BreadcrumbsPage.IsInitialized) Then
				BreadcrumbsPage.Initialize
				B4XPages.AddPage("breadcrumbs", BreadcrumbsPage)
			End If
		Case "link"
			If Not(LinkPage.IsInitialized) Then
				LinkPage.Initialize
				B4XPages.AddPage("link", LinkPage)
			End If
		Case "modal"
			If Not(ModalPage.IsInitialized) Then
				ModalPage.Initialize
				B4XPages.AddPage("modal", ModalPage)
			End If
		Case "dropdown"
			If Not(DropdownPage.IsInitialized) Then
				DropdownPage.Initialize
				B4XPages.AddPage("dropdown", DropdownPage)
			End If
		Case "menu"
			If Not(MenuPage.IsInitialized) Then
				MenuPage.Initialize
				B4XPages.AddPage("menu", MenuPage)
			End If
		Case "menu_runtime"
			If Not(MenuRuntimePage.IsInitialized) Then
				MenuRuntimePage.Initialize
				B4XPages.AddPage("menu_runtime", MenuRuntimePage)
			End If
		Case "menu_runtime2"
			If Not(MenuRuntime2Page.IsInitialized) Then
				MenuRuntime2Page.Initialize
				B4XPages.AddPage("menu_runtime2", MenuRuntime2Page)
			End If
		Case "fab"
			If Not(FabPage.IsInitialized) Then
				FabPage.Initialize
				B4XPages.AddPage("fab", FabPage)
			End If
		Case "fab_basic"
			If Not(FabBasicPage.IsInitialized) Then
				FabBasicPage.Initialize
				B4XPages.AddPage("fab_basic", FabBasicPage)
			End If
		Case "fab_navbar"
			If Not(FabNavbarPage.IsInitialized) Then
				FabNavbarPage.Initialize
				B4XPages.AddPage("fab_navbar", FabNavbarPage)
			End If
		Case "fab_flower"
			If Not(FabFlowerPage.IsInitialized) Then
				FabFlowerPage.Initialize
				B4XPages.AddPage("fab_flower", FabFlowerPage)
			End If
		Case "boommenu"
			If Not(BoomMenuPage.IsInitialized) Then
				BoomMenuPage.Initialize
				B4XPages.AddPage("boommenu", BoomMenuPage)
			End If
		Case "diff"
			If Not(DiffPage.IsInitialized) Then
				DiffPage.Initialize
				B4XPages.AddPage("diff", DiffPage)
			End If
		Case "list"
			If Not(ListPage.IsInitialized) Then
				ListPage.Initialize
				B4XPages.AddPage("list", ListPage)
			End If
		Case "list1k"
			If Not(List1KPage.IsInitialized) Then
				List1KPage.Initialize
				B4XPages.AddPage("list1k", List1KPage)
			End If
		Case "actionsheet"
			If Not(ActionSheetPage.IsInitialized) Then
				ActionSheetPage.Initialize
				B4XPages.AddPage("actionsheet", ActionSheetPage)
			End If
		Case "sheetmodal"
			If Not(SheetModalPage.IsInitialized) Then
				SheetModalPage.Initialize
				B4XPages.AddPage("sheetmodal", SheetModalPage)
			End If
		Case "skeleton"
			If Not(SkeletonPage.IsInitialized) Then
				SkeletonPage.Initialize
				B4XPages.AddPage("skeleton", SkeletonPage)
			End If
		Case "hero"
			If Not(HeroPage.IsInitialized) Then
				HeroPage.Initialize
				B4XPages.AddPage("hero", HeroPage)
			End If
		Case "button"
			If Not(ButtonPage.IsInitialized) Then
				ButtonPage.Initialize
				B4XPages.AddPage("button", ButtonPage)
			End If
		Case "kbd"
			If Not(KbdPage.IsInitialized) Then
				KbdPage.Initialize
				B4XPages.AddPage("kbd", KbdPage)
			End If
		Case "divider"
			If Not(DividerPage.IsInitialized) Then
				DividerPage.Initialize
				B4XPages.AddPage("divider", DividerPage)
			End If
		Case "indicator"
			If Not(IndicatorPage.IsInitialized) Then
				IndicatorPage.Initialize
				B4XPages.AddPage("indicator", IndicatorPage)
			End If
		Case "status"
			If Not(StatusPage.IsInitialized) Then
				StatusPage.Initialize
				B4XPages.AddPage("status", StatusPage)
			End If
		Case "loading"
			If Not(LoadingPage.IsInitialized) Then
				LoadingPage.Initialize
				B4XPages.AddPage("loading", LoadingPage)
			End If
		Case "mask"
			If Not(MaskPage.IsInitialized) Then
				MaskPage.Initialize
				B4XPages.AddPage("mask", MaskPage)
			End If
		Case "stack"
			If Not(StackPage.IsInitialized) Then
				StackPage.Initialize
				B4XPages.AddPage("stack", StackPage)
			End If
		Case "svg_icon"
			If Not(SvgIconPage.IsInitialized) Then
				SvgIconPage.Initialize
				B4XPages.AddPage("svg_icon", SvgIconPage)
			End If
		Case "swap"
			If Not(SwapPage.IsInitialized) Then
				SwapPage.Initialize
				B4XPages.AddPage("swap", SwapPage)
			End If
		Case "radialprogress"
			If Not(RadialProgressPage.IsInitialized) Then
				RadialProgressPage.Initialize
				B4XPages.AddPage("radialprogress", RadialProgressPage)
			End If
		Case "progress"
			If Not(ProgressPage.IsInitialized) Then
				ProgressPage.Initialize
				B4XPages.AddPage("progress", ProgressPage)
			End If
		Case "toast"
			If Not(ToastPage.IsInitialized) Then
				ToastPage.Initialize
				B4XPages.AddPage("toast", ToastPage)
			End If
		Case "tooltip"
			If Not(TooltipPage.IsInitialized) Then
				TooltipPage.Initialize
				B4XPages.AddPage("tooltip", TooltipPage)
			End If
		Case "segment"
			If Not(SegmentPage.IsInitialized) Then
				SegmentPage.Initialize
				B4XPages.AddPage("segment", SegmentPage)
			End If
		Case "colorwheel"
			If Not(ColorWheelPage.IsInitialized) Then
				ColorWheelPage.Initialize
				B4XPages.AddPage("colorwheel", ColorWheelPage)
			End If
		Case "calendar"
			If Not(CalendarPage.IsInitialized) Then
				CalendarPage.Initialize
				B4XPages.AddPage("calendar", CalendarPage)
			End If
		Case "signaturepad"
			If Not(SignaturePadPage.IsInitialized) Then
				SignaturePadPage.Initialize
				B4XPages.AddPage("signaturepad", SignaturePadPage)
			End If
		Case "navbar"
			If Not(NavbarPage.IsInitialized) Then
				NavbarPage.Initialize
				B4XPages.AddPage("navbar", NavbarPage)
			End If
		Case "window"
			If Not(WindowPage.IsInitialized) Then
				WindowPage.Initialize
				B4XPages.AddPage("window", WindowPage)
			End If
		Case "fieldset"
			If Not(FieldSetPage.IsInitialized) Then
				FieldSetPage.Initialize
				B4XPages.AddPage("fieldset", FieldSetPage)
			End If
		Case "carousel"
			If Not(CarouselPage.IsInitialized) Then
				CarouselPage.Initialize
				B4XPages.AddPage("carousel", CarouselPage)
			End If
		Case "overlay"
			If Not(OverlayPage.IsInitialized) Then
				OverlayPage.Initialize
				B4XPages.AddPage("overlay", OverlayPage)
			End If
		Case "collapse"
			If Not(CollapsePage.IsInitialized) Then
				CollapsePage.Initialize
				B4XPages.AddPage("collapse", CollapsePage)
			End If
		Case "accordion"
			If Not(AccordionPage.IsInitialized) Then
				AccordionPage.Initialize
				B4XPages.AddPage("accordion", AccordionPage)
			End If
		Case "countdown"
			If Not(CountdownPage.IsInitialized) Then
				CountdownPage.Initialize
				B4XPages.AddPage("countdown", CountdownPage)
			End If
		Case "cspinner"
			If Not(CanvasSpinner.IsInitialized) Then
				CanvasSpinner.Initialize
				B4XPages.AddPage("cspinner", CanvasSpinner)
			End If
		Case "aura"
			If Not(AuraPage.IsInitialized) Then
				AuraPage.Initialize
				B4XPages.AddPage("aura", AuraPage)
			End If
		Case "easing"
			If Not(EasingPage.IsInitialized) Then
				EasingPage.Initialize
				B4XPages.AddPage("easing", EasingPage)
			End If
		Case "textrotate"
			If Not(TextRotatePage.IsInitialized) Then
				TextRotatePage.Initialize
				B4XPages.AddPage("textrotate", TextRotatePage)
			End If
		Case "timeline"
			If Not(TimelinePage.IsInitialized) Then
				TimelinePage.Initialize
				B4XPages.AddPage("timeline", TimelinePage)
			End If
		Case "hover3d"
			If Not(Hover3dPage.IsInitialized) Then
				Hover3dPage.Initialize
				B4XPages.AddPage("hover3d", Hover3dPage)
			End If
		Case "iconbutton"
			If Not(IconButtonPage.IsInitialized) Then
				IconButtonPage.Initialize
				B4XPages.AddPage("iconbutton", IconButtonPage)
			End If
		Case "sweetalert"
			If Not(SweetAlertPage.IsInitialized) Then
				SweetAlertPage.Initialize
				B4XPages.AddPage("sweetalert", SweetAlertPage)
			End If
		Case "sweetalertinputs"
			If Not(SweetAlertInputsPage.IsInitialized) Then
				SweetAlertInputsPage.Initialize
				B4XPages.AddPage("sweetalertinputs", SweetAlertInputsPage)
			End If
		Case "pdfview"
			If Not(PDFViewPage.IsInitialized) Then
				PDFViewPage.Initialize
				B4XPages.AddPage("pdfview", PDFViewPage)
			End If
		Case "pagescrolldemo"
			If Not(PageScrollDemo.IsInitialized) Then
				PageScrollDemo.Initialize
				B4XPages.AddPage("pagescrolldemo", PageScrollDemo)
			End If
		Case "navscrolldock"
			If Not(NavScrollDockPage.IsInitialized) Then
				NavScrollDockPage.Initialize
				B4XPages.AddPage("navscrolldock", NavScrollDockPage)
			End If
		Case "enjoyhint"
			If Not(EnjoyHintPage.IsInitialized) Then
				EnjoyHintPage.Initialize
				B4XPages.AddPage("enjoyhint", EnjoyHintPage)
			End If
		Case "shinebutton"
			If Not(ShineButtonPage.IsInitialized) Then
				ShineButtonPage.Initialize
				B4XPages.AddPage("shinebutton", ShineButtonPage)
			End If
		Case "tagsphere"
			If Not(TagSpherePage.IsInitialized) Then
				TagSpherePage.Initialize
				B4XPages.AddPage("tagsphere", TagSpherePage)
			End If
		Case "declarativedemo"
			If Not(DeclarativeDemoPage.IsInitialized) Then
				DeclarativeDemoPage.Initialize
				B4XPages.AddPage("declarativedemo", DeclarativeDemoPage)
			End If
		Case "flexlayoutdemo"
			If Not(FlexLayoutDemoPage.IsInitialized) Then
				FlexLayoutDemoPage.Initialize
				B4XPages.AddPage("flexlayoutdemo", FlexLayoutDemoPage)
			End If
		Case "codeview"
			If Not(CodeViewPage.IsInitialized) Then
				CodeViewPage.Initialize
				B4XPages.AddPage("codeview", CodeViewPage)
			End If
		Case "focus"
			If Not(FocusPage.IsInitialized) Then
				FocusPage.Initialize
				B4XPages.AddPage("focus", FocusPage)
			End If
	End Select
End Sub

'Return True to close, False to cancel

Private Sub B4XPage_CloseRequest As ResumableSub
	Dim sf As Object = ShowSwalConfirm("Close B4XDaisyUIKit?", "Are you sure you want to close the application?", "Yes", "No")
	Wait For (sf) Complete (Result As B4XDaisySweetAlertResult)
	If Result.IsConfirmed Then
		PendingDashboardOnReopen = True
		Return True
	End If
	ShowPageWithLoader("dashboard")
	Return False
End Sub


Sub Activity_KeyPress (KeyCode As Int) As Boolean
	If KeyCode = KeyCodes.KEYCODE_BACK Then
		Return B4XPages.Delegate.Activity_KeyPress(KeyCode)
	End If
	B4XPages.GetManager.RaiseEvent(B4XPages.GetManager.GetTopPage, "B4XPage_KeyPress", Array(KeyCode))
	Return False
End Sub

'/**
'* Shows the page loader, waits a bit, and then shows the target page.
'*/

Public Sub ShowPageWithLoader(PageId As String)
	Try
		Dim pInStack As Boolean = PageInStack(PageId)
		If pInStack Then
			If B4XDaisyApp.DebugLogs Then Log($"Page Already In Stack: ${PageId}"$)
		End If
		AppLoader.Show(Root.Parent)
		Sleep(150)
		EnsurePageRegistered(PageId)
		B4XPages.ShowPage(PageId)
		'how many stacked pages are there
		Dim iStacked As Int = CountStackedPages
		If B4XDaisyApp.DebugLogs Then Log($"Stacked Pages Count: ${iStacked}"$)
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XMainPage.ShowPageWithLoader: " & LastException.Message)
		#If B4A
		Dim jo As JavaObject = LastException
		jo.RunMethod("printStackTrace", Null)
		#End If
		If B4XDaisyApp.DebugLogs Then Log("B4XMainPage.ShowPageWithLoader: " & LastException.Message)
		If AppLoader.IsInitialized Then AppLoader.Hide
	End Try
End Sub

'/**
'* Closes the given page (removing it from the B4XPages navigation stack via
'* B4XPages.ClosePage) while showing the transition loader, then lets the
'* B4XPages manager reveal the previous page. Use this from a page's
'* navbar_Back instead of ShowPageWithLoader so back navigation actually pops
'* the page from mStackOfPageIds and the page collection does not keep growing.
'*/
Public Sub ClosePageWithLoader(Page As Object)
	Try
		AppLoader.Show(Root.Parent)
		Sleep(150)
		B4XPages.ClosePage(Page)
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XMainPage.ClosePageWithLoader: " & LastException.Message)
		#If B4A
		Dim jo As JavaObject = LastException
		jo.RunMethod("printStackTrace", Null)
		#End If
		If B4XDaisyApp.DebugLogs Then Log("B4XMainPage.ClosePageWithLoader: " & LastException.Message)
		If AppLoader.IsInitialized Then AppLoader.Hide
	End Try
End Sub

Sub PagePause
	If AppLoader.IsInitialized Then AppLoader.Show(Root.Parent)
End Sub

Sub PageResume
	If AppLoader.IsInitialized Then AppLoader.Hide
End Sub

Public Sub Page_Ready
	#If B4A
	Dim top As B4XPageInfo = B4XPages.GetManager.GetTopPage
	If top <> Null And top.Root.IsInitialized And Root.Parent.IsInitialized Then
		If top.Root.Width <> Root.Parent.Width Or top.Root.Height <> Root.Parent.Height Then
			top.Root.SetLayoutAnimated(0, 0, 0, Root.Parent.Width, Root.Parent.Height)
			B4XPages.GetManager.RaiseEvent(top, "B4XPage_Resize", Array(Root.Parent.Width, Root.Parent.Height))
		End If
	End If
	#End If
	If AppLoader.IsInitialized Then AppLoader.Hide
End Sub

' Displays a simple status/information Sweet Alert.
Public Sub ShowSwalAlert(Title As String, Text As String, Icon As String, AllowOutside As Boolean) As ResumableSub
	Dim TopPage As B4XPageInfo = B4XPages.GetManager.GetTopPage
	If TopPage <> Null And TopPage.Root.IsInitialized Then
		SweetAlert.Parent = TopPage.Root
	Else If Root.Parent.IsInitialized Then
		SweetAlert.Parent = Root.Parent
	Else
		SweetAlert.Parent = Root
	End If
	SweetAlert.Title = Title
	SweetAlert.Text = Text
	SweetAlert.Icon = Icon
	SweetAlert.AllowOutsideClick = AllowOutside
	SweetAlert.ShowConfirmButton = True
	SweetAlert.ConfirmButtonText = "OK"
	SweetAlert.ShowCancelButton = False
	SweetAlert.ShowDenyButton = False
	SweetAlert.TimerMs = 0
	Wait For (SweetAlert.ShowAsync) Complete (Result As B4XDaisySweetAlertResult)
	Return Result
End Sub

' Displays a confirmation Sweet Alert with backdrop clicks disabled (AllowOutsideClick = False).
' Returns an integer matching xui.DialogResponse_Positive (-1), xui.DialogResponse_Cancel (-2) or xui.DialogResponse_Negative (-3).
Public Sub ShowSwalConfirm(Title As String, Text As String, ConfirmText As String, CancelText As String) As ResumableSub
	Dim TopPage As B4XPageInfo = B4XPages.GetManager.GetTopPage
	If TopPage <> Null And TopPage.Root.IsInitialized Then
		SweetAlert.Parent = TopPage.Root
	Else If Root.Parent.IsInitialized Then
		SweetAlert.Parent = Root.Parent
	Else
		SweetAlert.Parent = Root
	End If
	SweetAlert.Title = Title
	SweetAlert.Text = Text
	SweetAlert.Icon = "question"
	SweetAlert.AllowOutsideClick = False
	SweetAlert.ShowConfirmButton = True
	SweetAlert.ConfirmButtonText = ConfirmText
	SweetAlert.ShowCancelButton = True
	SweetAlert.CancelButtonText = CancelText
	SweetAlert.ShowDenyButton = False
	SweetAlert.TimerMs = 0
	Wait For (SweetAlert.ShowAsync) Complete (Result As B4XDaisySweetAlertResult)
	Return Result
End Sub

' Displays a floating DaisyUI alert notification on the active page.
' Position supports: "top-right", "top-left", "top-center", "bottom-left", "bottom-right", "middle-center" (default "top-right").
' The alert automatically dismisses after DurationMs. If DurationMs is 0, it stays until tapped.
Public Sub ShowToastAlert(Title As String, Text As String, AlertVariant As String, DurationMs As Int, Position As String) As B4XDaisyAlert
	If ActiveAlert <> Null And ActiveAlert.IsInitialized Then
		Try
			ActiveAlert.RemoveViewFromParent
		Catch
			If B4XDaisyApp.DebugLogs Then Log("B4XMainPage.ShowToastAlert: " & LastException.Message)
		End Try
		ActiveAlert = Null
	End If

	Dim TopPage As B4XPageInfo = B4XPages.GetManager.GetTopPage
	If TopPage = Null Or TopPage.Root.IsInitialized = False Then Return Null

	Dim alert As B4XDaisyAlert
	alert.Initialize(Me, "GlobalAlert")
	alert.SetTitle(Title)
	alert.SetText(Text)
	alert.SetVariant(AlertVariant)
	alert.SetStyle("solid")
	alert.SetIconVisible(True)
	alert.SetIconSize("6")
	alert.SetShadow("md")
	alert.setRounded("rounded-box")
	alert.Tag = alert
	
	Dim alertWidth As Int
	Dim alertLeft As Int
	Dim alertTop As Int = 16dip
	
	Dim pos As String = Position.ToLowerCase
	If pos = "" Then pos = "top-right"
	
	Select Case pos
		Case "top-right", "bottom-right"
			alertWidth = Min(320dip, TopPage.Root.Width - 32dip)
			alertLeft = TopPage.Root.Width - alertWidth - 16dip
		Case "top-left", "bottom-left"
			alertWidth = Min(320dip, TopPage.Root.Width - 32dip)
			alertLeft = 16dip
		Case "middle-center", "top-center", "bottom-center"
			alertWidth = Min(320dip, TopPage.Root.Width - 32dip)
			alertLeft = (TopPage.Root.Width - alertWidth) / 2
		Case Else
			alertWidth = TopPage.Root.Width - 32dip
			alertLeft = 16dip
	End Select
	
	alert.AddToParent(TopPage.Root, alertLeft, alertTop, alertWidth, 0)
	
	Dim alertHeight As Int = alert.GetComputedHeight
	Select Case pos
		Case "bottom-right", "bottom-left", "bottom-center"
			alertTop = TopPage.Root.Height - alertHeight - 16dip
			alert.mBase.Top = alertTop
		Case "middle-center"
			alertTop = (TopPage.Root.Height - alertHeight) / 2
			alert.mBase.Top = alertTop
	End Select
	
	alert.mBase.BringToFront
	
	ActiveAlert = alert
	
	If DurationMs > 0 Then
		DismissAlertAfterDelay(alert, DurationMs)
	End If
	
	Return alert
End Sub

Public Sub ShowToast(Message As String, LongDuration As Boolean) As B4XDaisyAlert
	Dim duration As Int
	If LongDuration Then duration = 3500 Else duration = 2500
	Return ShowToastAlert("", Message, "info", duration, "bottom-center")
End Sub

Public Sub ShowToastError(Message As String, LongDuration As Boolean) As B4XDaisyAlert
	Dim duration As Int
	If LongDuration Then duration = 3500 Else duration = 2500
	Return ShowToastAlert("Error", Message, "error", duration, "bottom-center")
End Sub

Public Sub ShowToastSuccess(Message As String, LongDuration As Boolean) As B4XDaisyAlert
	Dim duration As Int
	If LongDuration Then duration = 3500 Else duration = 2500
	Return ShowToastAlert("Success", Message, "success", duration, "bottom-center")
End Sub

Public Sub ShowToastWarning(Message As String, LongDuration As Boolean) As B4XDaisyAlert
	Dim duration As Int
	If LongDuration Then duration = 3500 Else duration = 2500
	Return ShowToastAlert("Warning", Message, "warning", duration, "bottom-center")
End Sub

Private Sub DismissAlertAfterDelay(Alert1 As B4XDaisyAlert, DelayMs As Int)
	Sleep(DelayMs)
	Try
		If Alert1 = ActiveAlert Then
			Alert1.RemoveViewFromParent
			ActiveAlert = Null
		End If
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XMainPage.DismissAlertAfterDelay: " & LastException.Message)
	End Try
End Sub

Private Sub GlobalAlert_Click(Tag As Object)
	Dim alert As B4XDaisyAlert = Tag
	Try
		alert.RemoveViewFromParent
		If ActiveAlert = alert Then ActiveAlert = Null
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XMainPage.GlobalAlert_Click: " & LastException.Message)
	End Try
End Sub

Sub CountStackedPages As Int
	Return B4XPages.GetManager.mStackOfPageIds.Size 
End Sub

Sub PageInStack(pageID As String) As Boolean
	Dim idxPOs As Int = B4XPages.GetManager.mStackOfPageIds.AsList.IndexOf(pageID)
	If idxPOs = -1 Then
		Return False 
	End If
	Return True
End Sub