B4A=true
Group=Default Group\Pages
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@
#IgnoreWarnings:12,9

#Region Variables
Sub Class_Globals
	Private lastWidth As Int
	Private Root As B4XView
	Private xui As XUI
	Private pageScroll As B4XDaisyPageScroll
	Private pnlHost As B4XView
	Private calBasic As B4XDaisyCalendar
	Private calLimited As B4XDaisyCalendar
	Private calCompact As B4XDaisyCalendar
	Private calStyled As B4XDaisyCalendar
	Private calSharp As B4XDaisyCalendar
	Private calCustom As B4XDaisyCalendar
	Private calDefaults As B4XDaisyCalendar
	Private calRange As B4XDaisyCalendar
	Private calHoliday As B4XDaisyCalendar
	Private calWeeks As B4XDaisyCalendar
	Private calRangeCircle As B4XDaisyCalendar
End Sub
#End Region

#Region Initialization
Public Sub Initialize As Object
	Return Me
End Sub

Private Sub B4XPage_Created(Root1 As B4XView)
	Root = Root1
	lastWidth = Root1.Width

	pageScroll.Initialize(Me, "pageScroll")
	pageScroll.AddToParent(Root, 0, 0, Root.Width, Root.Height)
	pnlHost = pageScroll.Panel

	RenderExamples(Root.Width, Root.Height)
End Sub
#End Region

#Region Rendering
Private Sub RenderExamples(Width As Int, Height As Int)
	pageScroll.Clear

	Dim maxW As Int = pageScroll.UsableWidth
	Dim padding As Int = pageScroll.PagePadding
	Dim gap As Int = pageScroll.YGap
	Dim y As Int = padding

	' Example 1: Basic calendar
	y = pageScroll.AddSectionTitle("1. Basic calendar", y, False)

	calBasic.Initialize(Me, "calBasic")
	calBasic.SetDate(DateTime.Now)
	Dim iBasicH As Int = calBasic.GetPreferredHeight
	calBasic.AddToParent(pnlHost, padding, y, maxW, iBasicH)
	y = y + iBasicH + gap

	' Example 2: Date-limited calendar
	y = pageScroll.AddSectionTitle("2. Date-limited calendar (2026)", y, False)

	calLimited.Initialize(Me, "calLimited")
	calLimited.SetLimits(DateUtils.SetDate(2026, 1, 1), DateUtils.SetDate(2026, 12, 31))
	calLimited.SetDate(DateUtils.SetDate(2026, 6, 15))
	Dim iLimitedH As Int = calLimited.GetPreferredHeight
	calLimited.AddToParent(pnlHost, padding, y, maxW, iLimitedH)
	y = y + iLimitedH + gap

	' Example 3: Compact calendar (Sunday-first, outside-month days, smaller size)
	y = pageScroll.AddSectionTitle("3. Compact calendar (smaller width and height)", y, False)

	calCompact.Initialize(Me, "calCompact")
	calCompact.SetWeekStartsOnMonday(False)
	calCompact.SetOutsideMonthVisible(True)
	calCompact.SetMonth(2026, 12)
	calCompact.SetDate(DateUtils.SetDate(2026, 12, 21))
	Dim iCompactW As Int = Max(180dip, Floor(maxW * 0.72))
	Dim iCompactH As Int = Max(120dip, Round(calCompact.GetPreferredHeight * 0.8))
	calCompact.AddToParent(pnlHost, padding + (maxW - iCompactW) / 2, y, iCompactW, iCompactH)
	y = y + iCompactH + gap

	' Example 4: Rounded + shadow surface
	y = pageScroll.AddSectionTitle("4. Rounded (rounded-2xl) + Shadow (lg)", y, False)

	calStyled.Initialize(Me, "calStyled")
	calStyled.SetRounded("rounded-2xl")
	calStyled.SetShadow("lg")
	calStyled.SetValue("2026-06-15")
	Dim iStyledH As Int = calStyled.GetPreferredHeight
	Dim iStyledW As Int = Max(180dip, maxW - 32dip)
	calStyled.AddToParent(pnlHost, padding + 16dip, y, iStyledW, iStyledH)
	y = y + iStyledH + 28dip + gap

	' Example 5: Sharp corners + strong shadow
	y = pageScroll.AddSectionTitle("5. Rounded (rounded-none) + Shadow (xl)", y, False)

	calSharp.Initialize(Me, "calSharp")
	calSharp.SetRounded("rounded-none")
	calSharp.SetShadow("xl")
	calSharp.SetDate(DateUtils.SetDate(2026, 6, 15))
	Dim iSharpH As Int = calSharp.GetPreferredHeight
	Dim iSharpW As Int = Max(180dip, maxW - 32dip)
	calSharp.AddToParent(pnlHost, padding + 16dip, y, iSharpW, iSharpH)
	y = y + iSharpH + 28dip + gap

	' Example 6: Custom colors
	y = pageScroll.AddSectionTitle("6. Custom colors", y, False)

	calCustom.Initialize(Me, "calCustom")
	calCustom.SetBackgroundColor(xui.Color_RGB(238, 242, 255))
	calCustom.SetTextColor(xui.Color_RGB(30, 41, 59))
	calCustom.SetSelectedColor(xui.Color_RGB(79, 70, 229))
	calCustom.SetSelectedTextColor(xui.Color_RGB(255, 255, 255))
	calCustom.SetTodayColor(xui.Color_RGB(37, 99, 235))
	calCustom.SetTodayTextColor(xui.Color_RGB(255, 255, 255))
	calCustom.SetHeaderTextColor(xui.Color_RGB(55, 48, 163))
	calCustom.SetWeekdayColor(xui.Color_RGB(100, 116, 139))
	calCustom.SetOutsideMonthColor(xui.Color_RGB(148, 163, 184))
	calCustom.SetDisabledColor(xui.Color_RGB(203, 213, 225))
	calCustom.SetBorderColor(xui.Color_RGB(165, 180, 252))
	calCustom.SetOutsideMonthVisible(True)
	calCustom.SetLimits(DateUtils.SetDate(2026, 6, 8), DateUtils.SetDate(2026, 6, 22))
	calCustom.SetValue("2026-06-15")
	Dim iCustomH As Int = calCustom.GetPreferredHeight
	calCustom.AddToParent(pnlHost, padding, y, maxW, iCustomH)
	y = y + iCustomH + gap

	' Example 7: Today vs selected (DaisyUI defaults)
	y = pageScroll.AddSectionTitle("7. Today vs selected (DaisyUI defaults)", y, False)

	calDefaults.Initialize(Me, "calDefaults")
	Dim lNowCal As Long = DateTime.Now
	Dim iNowYear As Int = DateTime.GetYear(lNowCal)
	Dim iNowMonth As Int = DateTime.GetMonth(lNowCal)
	Dim iSelDay As Int = 15
	If DateTime.GetDayOfMonth(lNowCal) = 15 Then iSelDay = 16
	calDefaults.SetMonth(iNowYear, iNowMonth)
	calDefaults.SetDate(DateUtils.SetDate(iNowYear, iNowMonth, iSelDay))
	Dim iDefaultsH As Int = calDefaults.GetPreferredHeight
	calDefaults.AddToParent(pnlHost, padding, y, maxW, iDefaultsH)
	y = y + iDefaultsH + gap

	' Example 8: Range selection (field tiles)
	y = pageScroll.AddSectionTitle("8. Range selection (field tiles)", y, False)

	calRange.Initialize(Me, "calRange")
	calRange.SetCellShape("field")
	calRange.SetRangeSelectionEnabled(True)
	calRange.SetMonth(2026, 12)
	calRange.SetRange(DateUtils.SetDate(2026, 12, 7), DateUtils.SetDate(2026, 12, 18))
	Dim iRangeH As Int = calRange.GetPreferredHeight
	calRange.AddToParent(pnlHost, padding, y, maxW, iRangeH)
	y = y + iRangeH + gap

	' Example 9: Holiday and multi-event markers (up to 3 colored dots per day)
	y = pageScroll.AddSectionTitle("9. Holiday and multi-event markers", y, False)

	calHoliday.Initialize(Me, "calHoliday")
	Dim lstHolidays As List
	lstHolidays.Initialize
	lstHolidays.Add(DateUtils.SetDate(2026, 12, 16))
	lstHolidays.Add(DateUtils.SetDate(2026, 12, 23))
	lstHolidays.Add(DateUtils.SetDate(2026, 12, 25))
	calHoliday.SetHolidayDates(lstHolidays)
	Dim evMap As Map
	evMap.Initialize
	Dim evThree As List
	evThree.Initialize
	evThree.Add(xui.Color_RGB(79, 70, 229))
	evThree.Add(xui.Color_RGB(245, 158, 11))
	evThree.Add(xui.Color_RGB(16, 185, 129))
	evMap.Put("2026-12-03", evThree)
	Dim evTwo As List
	evTwo.Initialize
	evTwo.Add(xui.Color_RGB(239, 68, 68))
	evTwo.Add(xui.Color_RGB(59, 130, 246))
	evMap.Put("2026-12-10", evTwo)
	evMap.Put("2026-12-23", xui.Color_RGB(16, 185, 129))
	calHoliday.SetEvents(evMap)
	calHoliday.SetDate(DateUtils.SetDate(2026, 12, 1))
	Dim iHolidayH As Int = calHoliday.GetPreferredHeight
	calHoliday.AddToParent(pnlHost, padding, y, maxW, iHolidayH)
	y = y + iHolidayH + gap

	' Example 10: Week numbers, field tiles and comfortable density
	y = pageScroll.AddSectionTitle("10. Week numbers, field tiles + comfortable density", y, False)

	calWeeks.Initialize(Me, "calWeeks")
	calWeeks.SetWeekNumbersVisible(True)
	calWeeks.SetCellShape("field")
	calWeeks.SetDensity("comfortable")
	calWeeks.SetValue("2026-12-15")
	Dim iWeeksH As Int = calWeeks.GetPreferredHeight
	calWeeks.AddToParent(pnlHost, padding, y, maxW, iWeeksH)
	y = y + iWeeksH + gap

	' Example 11: Range selection (circle markers)
	y = pageScroll.AddSectionTitle("11. Range selection (circle markers)", y, False)

	calRangeCircle.Initialize(Me, "calRangeCircle")
	calRangeCircle.SetRangeSelectionEnabled(True)
	calRangeCircle.SetMonth(2026, 12)
	calRangeCircle.SetRange(DateUtils.SetDate(2026, 12, 7), DateUtils.SetDate(2026, 12, 18))
	calRangeCircle.SetDate(DateUtils.SetDate(2026, 12, 23))
	Dim iRangeCircleH As Int = calRangeCircle.GetPreferredHeight
	calRangeCircle.AddToParent(pnlHost, padding, y, maxW, iRangeCircleH)
	y = y + iRangeCircleH + gap

	pageScroll.AutoFit
End Sub
#End Region

#Region Page Events
Private Sub B4XPage_Resize(Width As Int, Height As Int)
	If lastWidth = Width Then Return
	lastWidth = Width
	If pageScroll.IsInitialized Then pageScroll.Base_Resize(Width, Height)
	RenderExamples(Width, Height)
End Sub

Private Sub B4XPage_Appear
	CallSubDelayed(B4XPages.MainPage, "Page_Ready")
End Sub
#End Region

#Region Component Events
Private Sub calBasic_DateSelected(DateTick As Long)
	ShowDateSelected("Basic", DateTick)
End Sub

Private Sub calBasic_MonthChanged(Year As Int, Month As Int)
	If B4XDaisyApp.DebugLogs Then Log("Basic calendar month: " & Month & "/" & Year)
End Sub

Private Sub calLimited_DateSelected(DateTick As Long)
	ShowDateSelected("Limited", DateTick)
End Sub

Private Sub calCompact_DateSelected(DateTick As Long)
	ShowDateSelected("Compact", DateTick)
End Sub

Private Sub calRange_RangeSelected(StartTick As Long, EndTick As Long)
	Dim sOldFormat As String = DateTime.DateFormat
	Dim sStart As String = ""
	Dim sEnd As String = ""
	Try
		DateTime.DateFormat = "yyyy-MM-dd"
		sStart = DateTime.Date(StartTick)
		sEnd = DateTime.Date(EndTick)
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XPageCalendar.calRange_RangeSelected: " & LastException.Message)
	End Try
	DateTime.DateFormat = sOldFormat
	B4XPages.MainPage.ShowToast("Range selected: " & sStart & " .. " & sEnd, False)
End Sub

Private Sub ShowDateSelected(CalendarName As String, DateTick As Long)
	Dim sOldFormat As String = DateTime.DateFormat
	Dim sDate As String = ""
	Try
		DateTime.DateFormat = "yyyy-MM-dd"
		sDate = DateTime.Date(DateTick)
	Catch
		If B4XDaisyApp.DebugLogs Then Log("B4XPageCalendar.ShowDateSelected: " & LastException.Message)
		sDate = ""
	End Try
	DateTime.DateFormat = sOldFormat
	B4XPages.MainPage.ShowToast(CalendarName & " date selected: " & sDate, False)
End Sub
#End Region
