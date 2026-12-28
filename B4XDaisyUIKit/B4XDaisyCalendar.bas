B4A=true
Group=Default Group\DaisyUIKit
ModulesStructureVersion=1
Type=Class
Version=14.2
@EndOfDesignText@
#IgnoreWarnings:12,9

#Region Events
    #Event: DateSelected (DateTick As Long)
    #Event: MonthChanged (Year As Int, Month As Int)
    #Event: RangeSelected (StartTick As Long, EndTick As Long)
#End Region

#Region Designer Properties
#DesignerProperty: Key: WeekStartsOnMonday, DisplayName: Week Starts Monday, FieldType: Boolean, DefaultValue: True, Description: Start weeks on Monday instead of Sunday.
#DesignerProperty: Key: HeaderVisible, DisplayName: Header Visible, FieldType: Boolean, DefaultValue: True, Description: Show the month header with previous/next navigation.
#DesignerProperty: Key: WeekdaysVisible, DisplayName: Weekdays Visible, FieldType: Boolean, DefaultValue: True, Description: Show the weekday label row above the day grid.
#DesignerProperty: Key: OutsideMonthVisible, DisplayName: Outside Month Visible, FieldType: Boolean, DefaultValue: False, Description: Show days from the previous and next months in the grid.
#DesignerProperty: Key: TodayVisible, DisplayName: Today Visible, FieldType: Boolean, DefaultValue: True, Description: Highlight today's date with a filled circle.
#DesignerProperty: Key: Value, DisplayName: Value, FieldType: String, DefaultValue: , Description: Initial selected date as yyyy-MM-dd (empty = current month, no selection).
#DesignerProperty: Key: Rounded, DisplayName: Rounded, FieldType: String, DefaultValue: theme, List: theme|rounded-none|rounded-sm|rounded|rounded-md|rounded-lg|rounded-xl|rounded-2xl|rounded-3xl|rounded-full, Description: Corner radius mode applied to the calendar surface.
#DesignerProperty: Key: Shadow, DisplayName: Shadow, FieldType: String, DefaultValue: none, List: none|xs|sm|md|lg|xl|2xl, Description: Elevation shadow level applied to the calendar surface.
#DesignerProperty: Key: BorderWidth, DisplayName: Border Width, FieldType: Int, DefaultValue: 1, Description: Border width in dip (0 = no border).
#DesignerProperty: Key: BorderColor, DisplayName: Border Color, FieldType: Color, DefaultValue: 0, Description: Border color (0 = theme base-300).
#DesignerProperty: Key: BackgroundColor, DisplayName: Background Color, FieldType: Color, DefaultValue: 0, Description: Surface background color (0 = theme base-200).
#DesignerProperty: Key: TextColor, DisplayName: Text Color, FieldType: Color, DefaultValue: 0, Description: Day and weekday text color (0 = theme base-content).
#DesignerProperty: Key: ActiveColor, DisplayName: Active Color, FieldType: Color, DefaultValue: 0, Description: Legacy alias for Selected Color (0 = unset).
#DesignerProperty: Key: ActiveTextColor, DisplayName: Active Text Color, FieldType: Color, DefaultValue: 0, Description: Legacy alias for Selected Text Color (0 = unset).
#DesignerProperty: Key: TodayColor, DisplayName: Today Color, FieldType: Color, DefaultValue: 0, Description: Today's date fill color (0 = theme primary).
#DesignerProperty: Key: TodayTextColor, DisplayName: Today Text Color, FieldType: Color, DefaultValue: 0, Description: Text color on today's date (0 = theme primary-content).
#DesignerProperty: Key: SelectedColor, DisplayName: Selected Color, FieldType: Color, DefaultValue: 0, Description: Selected day fill color (0 = theme base-content).
#DesignerProperty: Key: SelectedTextColor, DisplayName: Selected Text Color, FieldType: Color, DefaultValue: 0, Description: Selected day text color (0 = theme base-100).
#DesignerProperty: Key: HeaderTextColor, DisplayName: Header Text Color, FieldType: Color, DefaultValue: 0, Description: Month title and navigation chevron color (0 = text color).
#DesignerProperty: Key: WeekdayColor, DisplayName: Weekday Color, FieldType: Color, DefaultValue: 0, Description: Weekday label text color (0 = muted text color).
#DesignerProperty: Key: OutsideMonthColor, DisplayName: Outside Month Color, FieldType: Color, DefaultValue: 0, Description: Text color for days from adjacent months (0 = muted text color).
#DesignerProperty: Key: DisabledColor, DisplayName: Disabled Color, FieldType: Color, DefaultValue: 0, Description: Text color for disabled dates (0 = muted 62% blend).
#DesignerProperty: Key: WeekNumbersVisible, DisplayName: Week Numbers Visible, FieldType: Boolean, DefaultValue: False, Description: Show ISO week numbers in a muted left column.
#DesignerProperty: Key: Density, DisplayName: Density, FieldType: String, DefaultValue: default, List: compact|default|comfortable, Description: Scale header/weekday/day rows, day tiles and fonts.
#DesignerProperty: Key: CellShape, DisplayName: Cell Shape, FieldType: String, DefaultValue: circle, List: circle|field, Description: Day cell shape: circle dot or rounded-field tile.
#DesignerProperty: Key: CellRounded, DisplayName: Cell Rounded, FieldType: String, DefaultValue: theme, List: theme|rounded-none|rounded-sm|rounded|rounded-md|rounded-lg|rounded-xl|rounded-2xl|rounded-3xl|rounded-full, Description: Corner radius for field cells (theme = radius-field).
#DesignerProperty: Key: RangeSelectionEnabled, DisplayName: Range Selection Enabled, FieldType: Boolean, DefaultValue: False, Description: Tap a start and end date to select a range (raises RangeSelected).
#End Region

#Region Component Code
Sub Class_Globals
    Private xui As XUI
    Public mBase As B4XView
    Private mCallback As Object
    Private mEventName As String
    Private mTag As Object
    Private mYear As Int
    Private mMonth As Int
    Private mSelectedTick As Long
    Private mMinTick As Long
    Private mMaxTick As Long
    Private mWeekStartsMonday As Boolean = True
    Private mHeaderVisible As Boolean = True
    Private mWeekdaysVisible As Boolean = True
    Private mOutsideMonthVisible As Boolean = False
    Private mTodayVisible As Boolean = True
    Private mHeader, mPrev, mNext As B4XView
    Private mPrevIcon, mNextIcon As B4XDaisySvgIcon
    Private mCells As List
    Private mCellDots As List
    Private mCellLabels As List
    Private mWeekLabels As List
    Private mSelectable As List
    Private mPickerItems As List
    Private mMode As Int = 0
    Private mCentury As Int = 0
    Private mDotRadius As Int = 20dip
    Private Const HEADER_H As Int = 56dip
    Private Const WEEK_H As Int = 48dip
    Private Const DAY_CELL_H As Int = 48dip
    Private Const DAY_SIZE As Int = 40dip
    Private Const MIN_DAY_SIZE As Int = 14dip
    Private Const MAX_DAY_SIZE As Int = 80dip
    Private mHeaderH As Int = 56dip
    Private mWeekH As Int = 48dip
    Private mDayCellH As Int = 48dip
    Private mDayFontSize As Int = 16
    Private mWeekFontSize As Int = 16
    Private mHeaderFontSize As Int = 16
    Private mRounded As String = "theme"
    Private mShadow As String = "none"
    Private mBorderWidth As Int = 1
    Private mBorderColor As Int = 0
    Private mBackgroundColor As Int = 0
    Private mTextColor As Int = 0
    Private mActiveColor As Int = 0
    Private mActiveTextColor As Int = 0
    Private mTodayColor As Int = 0
    Private mTodayTextColor As Int = 0
    Private mSelectedColor As Int = 0
    Private mSelectedTextColor As Int = 0
    Private mHeaderTextColor As Int = 0
    Private mWeekdayColor As Int = 0
    Private mOutsideMonthColor As Int = 0
    Private mDisabledColor As Int = 0
    Private mPressedIndex As Int = -1
    Private mNavPressed As String = ""
    Private mWeekNumbersVisible As Boolean = False
    Private mDensity As String = "default"
    Private mCellShape As String = "circle"
    Private mCellRounded As String = "theme"
    Private mRangeEnabled As Boolean = False
    Private mRangeStart As Long = 0
    Private mRangeEnd As Long = 0
    Private mHolidayTicks As List
    Private mEvents As Map
    Private mWeekNumLabels As List
    Private mCellMarkers As List
    Private mCellStrips As List
    Private mCellRadius As Float = 0
    Private mRangeRadius As Float = 0
    Private mMarkerSize As Int = 4dip
End Sub

Public Sub Initialize (Callback As Object, EventName As String)
    mCallback = Callback
    mEventName = EventName
    mCells.Initialize
    mCellDots.Initialize
    mCellLabels.Initialize
    mWeekLabels.Initialize
    mSelectable.Initialize
    mPickerItems.Initialize
    mHolidayTicks.Initialize
    mEvents.Initialize
    mWeekNumLabels.Initialize
    mCellMarkers.Initialize
    mCellStrips.Initialize
    For i = 0 To 41
        mSelectable.Add(True)
    Next
    mYear = DateTime.GetYear(DateTime.Now)
    mMonth = DateTime.GetMonth(DateTime.Now)
    mCentury = Floor(mYear / 100) * 100
End Sub

Public Sub AddToParent (Parent As B4XView, Left As Int, Top As Int, Width As Int, Height As Int) As B4XView
    Dim p As Panel
    p.Initialize("")
    DesignerCreateView(p, Null, CreateMap())
    Parent.AddView(mBase, Left, Top, Width, Height)
    Base_Resize(Width, Height)
    Return mBase
End Sub

Public Sub CreateView (iWidth As Int, iHeight As Int) As B4XView
    Dim props As Map
    props.Initialize
    props.Put("WeekStartsOnMonday", mWeekStartsMonday)
    props.Put("HeaderVisible", mHeaderVisible)
    props.Put("WeekdaysVisible", mWeekdaysVisible)
    props.Put("OutsideMonthVisible", mOutsideMonthVisible)
    props.Put("TodayVisible", mTodayVisible)
    props.Put("Value", "")
    props.Put("Rounded", mRounded)
    props.Put("Shadow", mShadow)
    props.Put("BorderWidth", mBorderWidth)
    props.Put("BorderColor", mBorderColor)
    props.Put("BackgroundColor", mBackgroundColor)
    props.Put("TextColor", mTextColor)
    props.Put("ActiveColor", mActiveColor)
    props.Put("ActiveTextColor", mActiveTextColor)
    props.Put("TodayColor", mTodayColor)
    props.Put("TodayTextColor", mTodayTextColor)
    props.Put("SelectedColor", mSelectedColor)
    props.Put("SelectedTextColor", mSelectedTextColor)
    props.Put("HeaderTextColor", mHeaderTextColor)
    props.Put("WeekdayColor", mWeekdayColor)
    props.Put("OutsideMonthColor", mOutsideMonthColor)
    props.Put("DisabledColor", mDisabledColor)
    props.Put("WeekNumbersVisible", mWeekNumbersVisible)
    props.Put("Density", mDensity)
    props.Put("CellShape", mCellShape)
    props.Put("CellRounded", mCellRounded)
    props.Put("RangeSelectionEnabled", mRangeEnabled)
    Dim p As Panel
    p.Initialize("")
    Dim b As B4XView = p
    b.Color = xui.Color_Transparent
    b.SetLayoutAnimated(0, 0, 0, iWidth, iHeight)
    DesignerCreateView(b, Null, props)
    Return mBase
End Sub

Public Sub DesignerCreateView (Base As Object, Lbl As Label, Props As Map)
    mBase = Base
    If mTag = Null Then mTag = mBase.Tag
    mBase.Tag = Me
    mBase.Color = xui.Color_Transparent
    ApplyDesignerProps(Props)
    Dim title As Label
    title.Initialize("title")
    title.TextSize = mHeaderFontSize
    mHeader = title
    mBase.AddView(mHeader, 48dip, 0, 200dip, HEADER_H)
    mHeader.SetTextAlignment("CENTER", "CENTER")
    mHeader.As(Label).SingleLine = True
    mHeader.As(Label).Typeface = Typeface.DEFAULT_BOLD
    mHeader.TextColor = ResolveHeaderText
    mHeader.Tag = Me
    Dim previous As Panel
    previous.Initialize("prev")
    mPrev = previous
    mPrev.Color = xui.Color_Transparent
    mBase.AddView(mPrev, 0, 0, 48dip, HEADER_H)
    Dim svgPrev As B4XDaisySvgIcon
    svgPrev.Initialize(Me, "")
    mPrevIcon = svgPrev
    Dim vPrevIcon As B4XView = mPrevIcon.CreateView(24dip, 24dip)
    mPrev.AddView(vPrevIcon, 12dip, 16dip, 24dip, 24dip)
    mPrevIcon.Base_Resize(24dip, 24dip)
    mPrevIcon.setClickable(False)
    mPrevIcon.setSvgAsset("chevron-left-solid.svg")
    mPrevIcon.setColor(ResolveHeaderText)
    Dim nextPanel As Panel
    nextPanel.Initialize("next")
    mNext = nextPanel
    mNext.Color = xui.Color_Transparent
    mBase.AddView(mNext, 240dip, 0, 48dip, HEADER_H)
    Dim svgNext As B4XDaisySvgIcon
    svgNext.Initialize(Me, "")
    mNextIcon = svgNext
    Dim vNextIcon As B4XView = mNextIcon.CreateView(24dip, 24dip)
    mNext.AddView(vNextIcon, 12dip, 16dip, 24dip, 24dip)
    mNextIcon.Base_Resize(24dip, 24dip)
    mNextIcon.setClickable(False)
    mNextIcon.setSvgAsset("chevron-right-solid.svg")
    mNextIcon.setColor(ResolveHeaderText)
    For i = 0 To 6
        Dim w As Label
        w.Initialize("")
        w.TextSize = mWeekFontSize
        w.SingleLine = True
        Dim wv As B4XView = w
        wv.SetTextAlignment("CENTER", "CENTER")
        wv.TextColor = ResolveWeekday
        mBase.AddView(wv, 0, 0, 1dip, WEEK_H)
        mWeekLabels.Add(wv)
    Next
    For i = 0 To 5
        Dim wn As Label
        wn.Initialize("")
        wn.TextSize = mWeekFontSize
        wn.SingleLine = True
        Dim wnv As B4XView = wn
        wnv.SetTextAlignment("CENTER", "CENTER")
        wnv.TextColor = ResolveWeekday
        wnv.Visible = False
        mBase.AddView(wnv, 0, 0, 1dip, 1dip)
        mWeekNumLabels.Add(wnv)
    Next
    For i = 0 To 41
        Dim cell As Panel
        cell.Initialize("day")
        Dim cv As B4XView = cell
        cv.Tag = i
        cv.Color = xui.Color_Transparent
        Dim strip As Panel
        strip.Initialize("")
        Dim sv As B4XView = strip
        sv.Color = xui.Color_Transparent
        sv.Visible = False
        cv.AddView(sv, 0, 0, 1dip, 1dip)
        mCellStrips.Add(sv)
        Dim dot As Panel
        dot.Initialize("")
        Dim dv As B4XView = dot
        dv.Tag = i
        cv.AddView(dv, 0, 0, DAY_SIZE, DAY_SIZE)
        Dim lblDay As Label
        lblDay.Initialize("")
        lblDay.TextSize = mDayFontSize
        lblDay.SingleLine = True
        Dim lv As B4XView = lblDay
        lv.Tag = i
        lv.SetTextAlignment("CENTER", "CENTER")
        dv.AddView(lv, 0, 0, DAY_SIZE, DAY_SIZE)
        #If B4A
        Try
            Dim jo As JavaObject = lv
            jo.RunMethod("setIncludeFontPadding", Array(False))
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyCalendar.DesignerCreateView: " & LastException.Message)
        End Try
        #End If
        For k = 0 To 2
            Dim marker As Panel
            marker.Initialize("")
            Dim mv As B4XView = marker
            mv.Color = xui.Color_Transparent
            mv.Visible = False
            dv.AddView(mv, 0, 0, mMarkerSize, mMarkerSize)
            mCellMarkers.Add(mv)
        Next
        mBase.AddView(cv, 0, 0, 1dip, 1dip)
        mCells.Add(cv)
        mCellDots.Add(dv)
        mCellLabels.Add(lv)
    Next
    Layout(mBase.Width, mBase.Height)
    Refresh
End Sub

Private Sub ApplyDesignerProps (mProps As Map)
    mWeekStartsMonday = B4XDaisyVariants.GetPropBool(mProps, "WeekStartsOnMonday", mWeekStartsMonday)
    mHeaderVisible = B4XDaisyVariants.GetPropBool(mProps, "HeaderVisible", mHeaderVisible)
    mWeekdaysVisible = B4XDaisyVariants.GetPropBool(mProps, "WeekdaysVisible", mWeekdaysVisible)
    mOutsideMonthVisible = B4XDaisyVariants.GetPropBool(mProps, "OutsideMonthVisible", mOutsideMonthVisible)
    mTodayVisible = B4XDaisyVariants.GetPropBool(mProps, "TodayVisible", mTodayVisible)
    mRounded = B4XDaisyVariants.NormalizeRounded(B4XDaisyVariants.GetPropString(mProps, "Rounded", mRounded))
    mShadow = B4XDaisyVariants.NormalizeShadow(B4XDaisyVariants.GetPropString(mProps, "Shadow", mShadow))
    mBorderWidth = B4XDaisyVariants.GetPropInt(mProps, "BorderWidth", mBorderWidth)
    mBorderColor = B4XDaisyVariants.GetPropColor(mProps, "BorderColor", mBorderColor)
    mBackgroundColor = B4XDaisyVariants.GetPropColor(mProps, "BackgroundColor", mBackgroundColor)
    mTextColor = B4XDaisyVariants.GetPropColor(mProps, "TextColor", mTextColor)
    mActiveColor = B4XDaisyVariants.GetPropColor(mProps, "ActiveColor", mActiveColor)
    mActiveTextColor = B4XDaisyVariants.GetPropColor(mProps, "ActiveTextColor", mActiveTextColor)
    mTodayColor = B4XDaisyVariants.GetPropColor(mProps, "TodayColor", mTodayColor)
    mTodayTextColor = B4XDaisyVariants.GetPropColor(mProps, "TodayTextColor", mTodayTextColor)
    mSelectedColor = B4XDaisyVariants.GetPropColor(mProps, "SelectedColor", mSelectedColor)
    mSelectedTextColor = B4XDaisyVariants.GetPropColor(mProps, "SelectedTextColor", mSelectedTextColor)
    mHeaderTextColor = B4XDaisyVariants.GetPropColor(mProps, "HeaderTextColor", mHeaderTextColor)
    mWeekdayColor = B4XDaisyVariants.GetPropColor(mProps, "WeekdayColor", mWeekdayColor)
    mOutsideMonthColor = B4XDaisyVariants.GetPropColor(mProps, "OutsideMonthColor", mOutsideMonthColor)
    mDisabledColor = B4XDaisyVariants.GetPropColor(mProps, "DisabledColor", mDisabledColor)
    mWeekNumbersVisible = B4XDaisyVariants.GetPropBool(mProps, "WeekNumbersVisible", mWeekNumbersVisible)
    mDensity = NormalizeDensity(B4XDaisyVariants.GetPropString(mProps, "Density", mDensity))
    mCellShape = NormalizeCellShape(B4XDaisyVariants.GetPropString(mProps, "CellShape", mCellShape))
    mCellRounded = B4XDaisyVariants.NormalizeRounded(B4XDaisyVariants.GetPropString(mProps, "CellRounded", mCellRounded))
    mRangeEnabled = B4XDaisyVariants.GetPropBool(mProps, "RangeSelectionEnabled", mRangeEnabled)
    Dim sValue As String = B4XDaisyVariants.GetPropString(mProps, "Value", "")
    If sValue.Trim.Length > 0 Then
        Dim lValue As Long = ParseValueTick(sValue)
        If lValue > 0 Then
            mSelectedTick = lValue
            mYear = DateTime.GetYear(lValue)
            mMonth = DateTime.GetMonth(lValue)
            mCentury = Floor(mYear / 100) * 100
        End If
    End If
End Sub

Public Sub Base_Resize (Width As Double, Height As Double)
    Layout(Width, Height)
    RefreshMode
End Sub

Private Sub DensityScale As Float
    Select mDensity
        Case "compact"
            Return 0.85
        Case "comfortable"
            Return 1.15
        Case Else
            Return 1.0
    End Select
End Sub

Private Sub Layout (Width As Double, Height As Double)
    If mHeader.IsInitialized = False Then Return
    Dim iW As Int = Max(1dip, Width)
    Dim bDay As Boolean = (mMode = 0)
    Dim bHeader As Boolean = mHeaderVisible
    Dim bWeek As Boolean = mWeekdaysVisible And bDay
    Dim bWeekNums As Boolean = mWeekNumbersVisible And bDay
    Dim fDens As Float = DensityScale
    Dim iBaseHeaderH As Int = Max(1dip, Round(HEADER_H * fDens))
    Dim iBaseWeekH As Int = Max(1dip, Round(WEEK_H * fDens))
    Dim iBaseDayH As Int = Max(1dip, Round(DAY_CELL_H * fDens))
    Dim iBaseDaySize As Int = Max(8dip, Round(DAY_SIZE * fDens))

    Dim fBaseH As Float = 6 * iBaseDayH
    If bHeader Then fBaseH = fBaseH + iBaseHeaderH
    If bDay Then
        If bWeek Then fBaseH = fBaseH + iBaseWeekH
    Else
        fBaseH = fBaseH + iBaseWeekH
    End If
    Dim fTargetH As Float = Height
    If fTargetH <= 0 Then fTargetH = fBaseH
    Dim fScale As Float = fTargetH / fBaseH
    fScale = Max(0.45, Min(3.0, fScale))

    If bHeader Then
        mHeaderH = Max(1dip, Round(iBaseHeaderH * fScale))
    Else
        mHeaderH = 0
    End If
    If bWeek Then
        mWeekH = Max(1dip, Round(iBaseWeekH * fScale))
    Else
        mWeekH = 0
    End If
    mDayCellH = Max(1dip, Round(iBaseDayH * fScale))

    Dim y As Int = 0
    Dim button As Int = Max(1dip, Min(iW / 7, Min(mHeaderH, Round(48dip * fScale * fDens))))
    If bHeader Then
        mHeader.Visible = True
        mPrev.Visible = True
        mNext.Visible = True
        mPrev.SetLayoutAnimated(0, 0, 0, button, mHeaderH)
        mNext.SetLayoutAnimated(0, iW - button, 0, button, mHeaderH)
        LayoutChevronIcon(mPrevIcon, button, mHeaderH)
        LayoutChevronIcon(mNextIcon, button, mHeaderH)
        mHeader.SetLayoutAnimated(0, button, 0, Max(1dip, iW - 2 * button), mHeaderH)
        mHeaderFontSize = Max(10, Min(28, Round(16 * fDens * mHeaderH / iBaseHeaderH)))
        mHeader.As(Label).TextSize = mHeaderFontSize
        y = mHeaderH
    Else
        mHeader.Visible = False
        mPrev.Visible = False
        mNext.Visible = False
    End If

    Dim iGridX As Int = 0
    Dim iGridW As Int = iW
    If bWeekNums Then
        iGridX = Min(Max(18dip, Round(36dip * fDens * fScale)), iW / 4)
        iGridW = Max(1dip, iW - iGridX)
    End If

    mWeekFontSize = Max(9, Min(28, Round(16 * fDens * mWeekH / iBaseWeekH)))
    If bWeek Then
        For i = 0 To 6
            Dim v As B4XView = mWeekLabels.Get(i)
            Dim x1 As Int = iGridX + i * iGridW / 7
            Dim x2 As Int = iGridX + (i + 1) * iGridW / 7
            v.Visible = True
            v.SetLayoutAnimated(0, x1, y, Max(1dip, x2 - x1), mWeekH)
        Next
        y = y + mWeekH
    Else
        For i = 0 To 6
            Dim v As B4XView = mWeekLabels.Get(i)
            v.Visible = False
            v.SetLayoutAnimated(0, 0, 0, 0, 0)
        Next
    End If

    Dim iDayTop As Int = y
    mMarkerSize = Max(3dip, Round(4dip * fScale))
    Dim iMinDot As Int = 0
    For i = 0 To 41
        Dim cell As B4XView = mCells.Get(i)
        Dim dot As B4XView = mCellDots.Get(i)
        Dim lbl As B4XView = mCellLabels.Get(i)
        Dim strip As B4XView = mCellStrips.Get(i)
        Dim col As Int = i Mod 7
        Dim row As Int = Floor(i / 7)
        Dim x1 As Int = iGridX + col * iGridW / 7
        Dim x2 As Int = iGridX + (col + 1) * iGridW / 7
        Dim cw As Int = Max(1dip, x2 - x1)
        Dim iScaledDot As Int = Round(iBaseDaySize * fScale)
        Dim iDot As Int = Min(MAX_DAY_SIZE, Min(iScaledDot, Min(cw - 2dip, mDayCellH - 2dip)))
        iDot = Max(MIN_DAY_SIZE, iDot)
        If iMinDot = 0 Or iDot < iMinDot Then iMinDot = iDot
        cell.Visible = bDay
        dot.Visible = bDay
        lbl.Visible = bDay
        cell.SetLayoutAnimated(0, x1, iDayTop + row * mDayCellH, cw, mDayCellH)
        dot.SetLayoutAnimated(0, (cw - iDot) / 2, (mDayCellH - iDot) / 2, iDot, iDot)
        lbl.SetLayoutAnimated(0, 0, 0, iDot, iDot)
        strip.Visible = bDay
        strip.SetLayoutAnimated(0, 0, (mDayCellH - iDot) / 2, cw, iDot)
        HideCellMarkers(i)
    Next
    For r = 0 To 5
        Dim wnv As B4XView = mWeekNumLabels.Get(r)
        wnv.Visible = bWeekNums
        If bWeekNums Then
            wnv.SetLayoutAnimated(0, 0, iDayTop + r * mDayCellH, Max(1dip, iGridX), mDayCellH)
        Else
            wnv.SetLayoutAnimated(0, 0, 0, 0, 0)
        End If
    Next
    If iMinDot = 0 Then iMinDot = iBaseDaySize
    mDotRadius = Max(8dip, iMinDot / 2)
    mDayFontSize = Max(9, Min(28, Round(16 * fDens * iMinDot / iBaseDaySize)))
    Dim fFieldRadius As Float = B4XDaisyVariants.GetRadiusFieldDip(8dip)
    If mCellRounded <> "theme" Then fFieldRadius = B4XDaisyVariants.ResolveRoundedDip(mCellRounded, fFieldRadius)
    mCellRadius = Max(0, Round(fFieldRadius * fScale * fDens))
    mRangeRadius = Max(0, Round(B4XDaisyVariants.GetRadiusFieldDip(8dip) * fScale * fDens))
End Sub

Public Sub GetPreferredHeight As Int
    Dim fDens As Float = DensityScale
    Dim iH As Int = 0
    If mHeaderVisible Then iH = iH + Round(HEADER_H * fDens)
    If mWeekdaysVisible Then iH = iH + Round(WEEK_H * fDens)
    iH = iH + 6 * Round(DAY_CELL_H * fDens)
    Return iH
End Sub

Private Sub LayoutChevronIcon (svgIcon As B4XDaisySvgIcon, iButtonW As Int, iHeaderH As Int)
    If svgIcon.IsInitialized = False Then Return
    Dim iSize As Int = Max(12dip, Min(Min(iButtonW - 12dip, iHeaderH - 16dip), 32dip))
    Dim v As B4XView = svgIcon.mBase
    If v.IsInitialized = False Then Return
    v.SetLayoutAnimated(0, (iButtonW - iSize) / 2, (iHeaderH - iSize) / 2, iSize, iSize)
    svgIcon.Base_Resize(iSize, iSize)
End Sub

Private Sub ColorSurfaceToken As Int
    Return B4XDaisyVariants.GetTokenColor("--color-base-200", 0xFFE5E8ED)
End Sub

Private Sub ResolveBackground As Int
    If mBackgroundColor <> 0 Then Return mBackgroundColor
    Return ColorSurfaceToken
End Sub

Private Sub ResolveText As Int
    If mTextColor <> 0 Then Return mTextColor
    Return B4XDaisyVariants.GetTokenColor("--color-base-content", 0xFF181C20)
End Sub

Private Sub ResolveTodayColor As Int
    If mTodayColor <> 0 Then Return mTodayColor
    Return B4XDaisyVariants.GetTokenColor("--color-primary", 0xFF3F627D)
End Sub

Private Sub ResolveTodayText As Int
    If mTodayTextColor <> 0 Then Return mTodayTextColor
    Return B4XDaisyVariants.GetTokenColor("--color-primary-content", 0xFFFFFFFF)
End Sub

Private Sub ResolveSelectedColor As Int
    If mSelectedColor <> 0 Then Return mSelectedColor
    If mActiveColor <> 0 Then Return mActiveColor
    Return B4XDaisyVariants.GetTokenColor("--color-base-content", 0xFF181C20)
End Sub

Private Sub ResolveSelectedText As Int
    If mSelectedTextColor <> 0 Then Return mSelectedTextColor
    If mActiveTextColor <> 0 Then Return mActiveTextColor
    Return B4XDaisyVariants.GetTokenColor("--color-base-100", xui.Color_White)
End Sub

Private Sub ResolvePressedSurface As Int
    Return B4XDaisyVariants.GetTokenColor("--color-base-300", 0xFFDEDBEB)
End Sub

Private Sub ResolveRangeMiddle As Int
    Return B4XDaisyVariants.GetTokenColor("--color-base-300", 0xFFDEDBEB)
End Sub

Private Sub ResolveHolidayColor As Int
    Return B4XDaisyVariants.GetTokenColor("--color-error", 0xFFEF4444)
End Sub

Private Sub ResolveHolidayText As Int
    Return B4XDaisyVariants.GetTokenColor("--color-error-content", 0xFFFFFFFF)
End Sub

Private Sub ResolveHolidayTint As Int
    Return B4XDaisyVariants.Blend(ResolveBackground, ResolveHolidayColor, 0.1)
End Sub

Private Sub ResolveEventMarker As Int
    Return B4XDaisyVariants.GetTokenColor("--color-primary", 0xFF3F627D)
End Sub

Private Sub NormalizeDensity (sValue As String) As String
    Dim sTrim As String = ""
    If sValue <> Null Then sTrim = sValue.Trim.ToLowerCase
    If sTrim = "compact" Or sTrim = "comfortable" Then Return sTrim
    Return "default"
End Sub

Private Sub NormalizeCellShape (sValue As String) As String
    Dim sTrim As String = ""
    If sValue <> Null Then sTrim = sValue.Trim.ToLowerCase
    If sTrim = "field" Then Return "field"
    Return "circle"
End Sub

Private Sub ListContainsTick (lst As List, lTick As Long) As Boolean
    If lst.IsInitialized = False Then Return False
    For k = 0 To lst.Size - 1
        If lst.Get(k) = lTick Then Return True
    Next
    Return False
End Sub

Private Sub IsHoliday (lTick As Long) As Boolean
    Return ListContainsTick(mHolidayTicks, lTick)
End Sub

Private Sub IsEvent (lTick As Long) As Boolean
    If mEvents.IsInitialized = False Then Return False
    Return mEvents.ContainsKey(lTick)
End Sub

Private Sub GetEventColors (lTick As Long) As List
    If mEvents.IsInitialized Then
        If mEvents.ContainsKey(lTick) Then Return mEvents.Get(lTick)
    End If
    Dim empty As List
    empty.Initialize
    Return empty
End Sub

Private Sub HideCellMarkers (iCell As Int)
    If mCellMarkers.IsInitialized = False Then Return
    For k = 0 To 2
        Dim mk As B4XView = mCellMarkers.Get(iCell * 3 + k)
        mk.Visible = False
    Next
End Sub

Private Sub ApplyEventMarkers (iCell As Int, vDot As B4XView, lstColors As List, iDefaultColor As Int)
    Dim iCount As Int = Min(3, lstColors.Size)
    If iCount <= 0 Or vDot.Width <= 0 Or vDot.Height <= 0 Then Return
    Dim iDia As Int = mMarkerSize
    If iCount > 1 Then iDia = Max(2dip, Min(mMarkerSize, (vDot.Width - 4dip) / (iCount + 1)))
    Dim iGap As Int = Max(1dip, iDia / 2)
    Dim iTotal As Int = iCount * iDia + (iCount - 1) * iGap
    Dim iStartX As Int = (vDot.Width - iTotal) / 2
    Dim iBottomPad As Int = Max(2dip, Round(vDot.Height * 0.075))
    Dim iY As Int = vDot.Height - iDia - iBottomPad
    For k = 0 To iCount - 1
        Dim mk As B4XView = mCellMarkers.Get(iCell * 3 + k)
        Dim iColor As Int = lstColors.Get(k)
        If iColor = 0 Then iColor = iDefaultColor
        mk.SetLayoutAnimated(0, iStartX + k * (iDia + iGap), iY, iDia, iDia)
        mk.SetColorAndBorder(iColor, 0, xui.Color_Transparent, iDia / 2)
        mk.Visible = True
    Next
End Sub

Private Sub ISOWeekNumber (lTick As Long) As Int
    Dim iDow As Int = DateTime.GetDayOfWeek(lTick) - 1
    If iDow = 0 Then iDow = 7
    Dim lThursday As Long = lTick + (4 - iDow) * DateTime.TicksPerDay
    Return Floor((DateTime.GetDayOfYear(lThursday) - 1) / 7) + 1
End Sub

Private Sub ClearCellBackground (v As B4XView)
    v.SetColorAndBorder(xui.Color_Transparent, 0, xui.Color_Transparent, 0)
End Sub

Private Sub ApplyCellBackground (v As B4XView, iColor As Int, fTL As Float, fTR As Float, fBR As Float, fBL As Float)
    If fTL = fTR And fTR = fBR And fBR = fBL Then
        v.SetColorAndBorder(iColor, 0, xui.Color_Transparent, fTL)
        Return
    End If
    #If B4A
    Try
        Dim gd As JavaObject
        gd.InitializeNewInstance("android.graphics.drawable.GradientDrawable", Null)
        gd.RunMethod("setColor", Array(iColor))
        Dim radii() As Float = Array As Float(Max(0, fTL), Max(0, fTL), Max(0, fTR), Max(0, fTR), Max(0, fBR), Max(0, fBR), Max(0, fBL), Max(0, fBL))
        gd.RunMethod("setCornerRadii", Array(radii))
        Dim jo As JavaObject = v
        jo.RunMethod("setBackground", Array(gd))
        Return
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyCalendar.ApplyCellBackground: " & LastException.Message)
    End Try
    #End If
    v.SetColorAndBorder(iColor, 0, xui.Color_Transparent, fTL)
End Sub

Private Sub ApplyCircleRangeStrip (strip As B4XView, cell As B4XView, dot As B4XView, iColor As Int, bStart As Boolean, bEnd As Boolean)
    Dim iH As Int = dot.Width
    If iH <= 0 Or cell.Width <= 0 Then
        strip.Visible = False
        Return
    End If
    If bStart And bEnd Then
        strip.Visible = False
        Return
    End If
    Dim iY As Int = (cell.Height - iH) / 2
    Dim fCap As Float = iH / 2
    If bStart Then
        Dim iX As Int = (cell.Width - iH) / 2
        strip.SetLayoutAnimated(0, iX, iY, cell.Width - iX, iH)
        ApplyCellBackground(strip, iColor, fCap, 0, 0, fCap)
    Else If bEnd Then
        strip.SetLayoutAnimated(0, 0, iY, (cell.Width + iH) / 2, iH)
        ApplyCellBackground(strip, iColor, 0, fCap, fCap, 0)
    Else
        strip.SetLayoutAnimated(0, 0, iY, cell.Width, iH)
        ApplyCellBackground(strip, iColor, 0, 0, 0, 0)
    End If
    strip.Visible = True
End Sub

Private Sub ResolvePickerFill As Int
    Return B4XDaisyVariants.GetTokenColor("--color-primary", 0xFF3F627D)
End Sub

Private Sub ResolvePickerText As Int
    Return B4XDaisyVariants.GetTokenColor("--color-primary-content", 0xFFFFFFFF)
End Sub

Private Sub ResolveMixSurface As Int
    If mBackgroundColor <> 0 Then Return mBackgroundColor
    Return ColorSurfaceToken
End Sub

Private Sub ResolveMuted As Int
    Return B4XDaisyVariants.Blend(ResolveText, ResolveMixSurface, 0.35)
End Sub

Private Sub ResolveHeaderText As Int
    If mHeaderTextColor <> 0 Then Return mHeaderTextColor
    Return ResolveText
End Sub

Private Sub ResolveWeekday As Int
    If mWeekdayColor <> 0 Then Return mWeekdayColor
    Return B4XDaisyVariants.Blend(ResolveText, ResolveMixSurface, 0.4)
End Sub

Private Sub ResolveBorderColor As Int
    If mBorderColor <> 0 Then Return mBorderColor
    Return B4XDaisyVariants.GetTokenColor("--color-base-300", 0xFFDEDBEB)
End Sub

Private Sub ResolveOutsideMonth As Int
    If mOutsideMonthColor <> 0 Then Return mOutsideMonthColor
    Return ResolveMuted
End Sub

Private Sub ResolveDisabled As Int
    If mDisabledColor <> 0 Then Return mDisabledColor
    Return B4XDaisyVariants.Blend(ResolveText, ResolveMixSurface, 0.62)
End Sub

Public Sub SetHeaderVisible (Value As Boolean)
    mHeaderVisible = Value
    If Value = False Then mMode = 0
    If mBase.IsInitialized = False Then Return
    If mHeader.IsInitialized Then
        Layout(mBase.Width, mBase.Height)
        RefreshMode
    End If
End Sub

Public Sub SetWeekdaysVisible (Value As Boolean)
    mWeekdaysVisible = Value
    If mBase.IsInitialized = False Then Return
    If mHeader.IsInitialized Then
        Layout(mBase.Width, mBase.Height)
        RefreshMode
    End If
End Sub

Public Sub SetOutsideMonthVisible (Value As Boolean)
    mOutsideMonthVisible = Value
    If mBase.IsInitialized = False Then Return
    RefreshMode
End Sub

Public Sub SetTodayVisible (Value As Boolean)
    mTodayVisible = Value
    If mBase.IsInitialized = False Then Return
    RefreshMode
End Sub

Public Sub SetDate (Ticks As Long)
    mSelectedTick = Ticks
    If Ticks <> 0 Then
        mYear = DateTime.GetYear(Ticks)
        mMonth = DateTime.GetMonth(Ticks)
        mCentury = Floor(mYear / 100) * 100
    End If
    If mBase.IsInitialized = False Then Return
    RefreshMode
End Sub

Public Sub SetMonth (Year As Int, Month As Int)
    mYear = Year
    mMonth = Month
    Do While mMonth < 1
        mMonth = mMonth + 12
        mYear = mYear - 1
    Loop
    Do While mMonth > 12
        mMonth = mMonth - 12
        mYear = mYear + 1
    Loop
    If mBase.IsInitialized = False Then Return
    RefreshMode
End Sub

Public Sub ShowMonth (Year As Int, Month As Int)
    SetMonth(Year, Month)
End Sub

Public Sub GetYear As Int
    Return mYear
End Sub

Public Sub GetMonth As Int
    Return mMonth
End Sub

Public Sub SetLimits (MinTick As Long, MaxTick As Long)
    mMinTick = MinTick
    mMaxTick = MaxTick
    If mBase.IsInitialized = False Then Return
    RefreshMode
End Sub

Public Sub SetWeekStartsOnMonday (Value As Boolean)
    mWeekStartsMonday = Value
    If mBase.IsInitialized = False Then Return
    RefreshMode
End Sub

Public Sub getHeaderVisible As Boolean
    Return mHeaderVisible
End Sub

Public Sub getWeekdaysVisible As Boolean
    Return mWeekdaysVisible
End Sub

Public Sub getOutsideMonthVisible As Boolean
    Return mOutsideMonthVisible
End Sub

Public Sub getTodayVisible As Boolean
    Return mTodayVisible
End Sub

Public Sub getWeekStartsOnMonday As Boolean
    Return mWeekStartsMonday
End Sub

Public Sub setRounded (sValue As String)
    mRounded = B4XDaisyVariants.NormalizeRounded(sValue)
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getRounded As String
    Return mRounded
End Sub

Public Sub setShadow (sValue As String)
    mShadow = B4XDaisyVariants.NormalizeShadow(sValue)
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getShadow As String
    Return mShadow
End Sub

Public Sub setBorderWidth (iValue As Int)
    mBorderWidth = Max(0, iValue)
    If mBase.IsInitialized = False Then Return
    RefreshSurface
End Sub

Public Sub getBorderWidth As Int
    Return mBorderWidth
End Sub

Public Sub setBorderColor (iValue As Int)
    mBorderColor = iValue
    If mBase.IsInitialized = False Then Return
    RefreshSurface
End Sub

Public Sub getBorderColor As Int
    Return mBorderColor
End Sub

Public Sub setBackgroundColor (iValue As Int)
    mBackgroundColor = iValue
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getBackgroundColor As Int
    Return mBackgroundColor
End Sub

Public Sub setTextColor (iValue As Int)
    mTextColor = iValue
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getTextColor As Int
    Return mTextColor
End Sub

Public Sub setActiveColor (iValue As Int)
    mActiveColor = iValue
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getActiveColor As Int
    Return mActiveColor
End Sub

Public Sub setActiveTextColor (iValue As Int)
    mActiveTextColor = iValue
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getActiveTextColor As Int
    Return mActiveTextColor
End Sub

Public Sub setTodayColor (iValue As Int)
    mTodayColor = iValue
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getTodayColor As Int
    Return mTodayColor
End Sub

Public Sub setTodayTextColor (iValue As Int)
    mTodayTextColor = iValue
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getTodayTextColor As Int
    Return mTodayTextColor
End Sub

Public Sub setSelectedColor (iValue As Int)
    mSelectedColor = iValue
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getSelectedColor As Int
    Return mSelectedColor
End Sub

Public Sub setSelectedTextColor (iValue As Int)
    mSelectedTextColor = iValue
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getSelectedTextColor As Int
    Return mSelectedTextColor
End Sub

Public Sub setHeaderTextColor (iValue As Int)
    mHeaderTextColor = iValue
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getHeaderTextColor As Int
    Return mHeaderTextColor
End Sub

Public Sub setWeekdayColor (iValue As Int)
    mWeekdayColor = iValue
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getWeekdayColor As Int
    Return mWeekdayColor
End Sub

Public Sub setOutsideMonthColor (iValue As Int)
    mOutsideMonthColor = iValue
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getOutsideMonthColor As Int
    Return mOutsideMonthColor
End Sub

Public Sub setDisabledColor (iValue As Int)
    mDisabledColor = iValue
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getDisabledColor As Int
    Return mDisabledColor
End Sub

Public Sub setWeekNumbersVisible (bValue As Boolean)
    mWeekNumbersVisible = bValue
    If mBase.IsInitialized = False Then Return
    If mHeader.IsInitialized Then
        Layout(mBase.Width, mBase.Height)
        RefreshMode
    End If
End Sub

Public Sub getWeekNumbersVisible As Boolean
    Return mWeekNumbersVisible
End Sub

Public Sub setDensity (sValue As String)
    mDensity = NormalizeDensity(sValue)
    If mBase.IsInitialized = False Then Return
    If mHeader.IsInitialized Then
        Layout(mBase.Width, mBase.Height)
        RefreshMode
    End If
End Sub

Public Sub getDensity As String
    Return mDensity
End Sub

Public Sub setCellShape (sValue As String)
    mCellShape = NormalizeCellShape(sValue)
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getCellShape As String
    Return mCellShape
End Sub

Public Sub setCellRounded (sValue As String)
    mCellRounded = B4XDaisyVariants.NormalizeRounded(sValue)
    If mBase.IsInitialized = False Then Return
    If mHeader.IsInitialized Then Layout(mBase.Width, mBase.Height)
    Refresh
End Sub

Public Sub getCellRounded As String
    Return mCellRounded
End Sub

Public Sub setRangeSelectionEnabled (bValue As Boolean)
    mRangeEnabled = bValue
    If bValue = False Then
        mRangeStart = 0
        mRangeEnd = 0
    End If
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getRangeSelectionEnabled As Boolean
    Return mRangeEnabled
End Sub

Public Sub SetRange (StartTick As Long, EndTick As Long)
    If StartTick <= 0 Or EndTick <= 0 Then
        ClearRange
        Return
    End If
    Dim lA As Long = NormalizeTick(StartTick)
    Dim lB As Long = NormalizeTick(EndTick)
    If lA > lB Then
        Dim lTmp As Long = lA
        lA = lB
        lB = lTmp
    End If
    mRangeStart = lA
    mRangeEnd = lB
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub ClearRange
    mRangeStart = 0
    mRangeEnd = 0
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub GetRangeStart As Long
    Return mRangeStart
End Sub

Public Sub GetRangeEnd As Long
    Return mRangeEnd
End Sub

Public Sub SetHolidayDates (Dates As List)
    mHolidayTicks = NormalizeDateList(Dates)
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub SetEventDates (Dates As List)
    Dim ticks As List = NormalizeDateList(Dates)
    Dim ev As Map
    ev.Initialize
    For k = 0 To ticks.Size - 1
        Dim lstColors As List
        lstColors.Initialize
        lstColors.Add(0)
        ev.Put(ticks.Get(k), lstColors)
    Next
    mEvents = ev
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub SetEvents (Events As Map)
    Dim result As Map
    result.Initialize
    If Events <> Null Then
        For Each oKey As Object In Events.Keys
            Dim lTick As Long = ParseDateKey(oKey)
            If lTick > 0 Then
                result.Put(lTick, NormalizeEventColors(Events.Get(oKey)))
            End If
        Next
    End If
    mEvents = result
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub AddEvent (DateValue As Object, ColorValue As Object)
    Dim lTick As Long = ParseDateKey(DateValue)
    If lTick <= 0 Then Return
    If mEvents.IsInitialized = False Then mEvents.Initialize
    Dim lstNew As List = NormalizeEventColors(ColorValue)
    Dim lstMerged As List
    lstMerged.Initialize
    If mEvents.ContainsKey(lTick) Then
        Dim lstExisting As List = mEvents.Get(lTick)
        For k = 0 To lstExisting.Size - 1
            If lstMerged.Size < 3 Then lstMerged.Add(lstExisting.Get(k))
        Next
    End If
    For k = 0 To lstNew.Size - 1
        If lstMerged.Size < 3 Then lstMerged.Add(lstNew.Get(k))
    Next
    mEvents.Put(lTick, lstMerged)
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub UpdateEvent (DateValue As Object, ColorValue As Object)
    Dim lTick As Long = ParseDateKey(DateValue)
    If lTick <= 0 Then Return
    If mEvents.IsInitialized = False Then mEvents.Initialize
    mEvents.Put(lTick, NormalizeEventColors(ColorValue))
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub RemoveEvent (DateValue As Object)
    Dim lTick As Long = ParseDateKey(DateValue)
    If lTick <= 0 Then Return
    If mEvents.IsInitialized = False Then Return
    If mEvents.ContainsKey(lTick) Then mEvents.Remove(lTick)
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub ClearEvents
    If mEvents.IsInitialized = False Then mEvents.Initialize
    mEvents.Clear
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub RefreshEvents
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Private Sub ParseDateKey (oKey As Object) As Long
    Dim lTick As Long = 0
    If oKey Is String Then
        lTick = ParseValueTick(oKey)
    Else If IsNumber(oKey) Then
        lTick = oKey
    End If
    Return NormalizeTick(lTick)
End Sub

Private Sub NormalizeEventColors (oValue As Object) As List
    Dim lstResult As List
    lstResult.Initialize
    If oValue Is List Then
        Dim src As List = oValue
        Dim iMax As Int = Min(3, src.Size)
        For k = 0 To iMax - 1
            lstResult.Add(ResolveEventColorInput(src.Get(k)))
        Next
    Else If oValue <> Null Then
        lstResult.Add(ResolveEventColorInput(oValue))
    End If
    If lstResult.Size = 0 Then lstResult.Add(0)
    Return lstResult
End Sub

Private Sub ResolveEventColorInput (oValue As Object) As Int
    If oValue = Null Then Return 0
    If oValue Is String Then Return B4XDaisyVariants.ResolveColorValue(oValue, 0)
    If IsNumber(oValue) Then Return oValue
    Return 0
End Sub

Private Sub NormalizeTick (lTick As Long) As Long
    If lTick <= 0 Then Return 0
    Return DateUtils.SetDate(DateTime.GetYear(lTick), DateTime.GetMonth(lTick), DateTime.GetDayOfMonth(lTick))
End Sub

Private Sub NormalizeDateList (Dates As List) As List
    Dim result As List
    result.Initialize
    If Dates = Null Then Return result
    For k = 0 To Dates.Size - 1
        Dim entry As Object = Dates.Get(k)
        Dim lTick As Long = 0
        If entry Is String Then
            lTick = ParseValueTick(entry)
        Else If IsNumber(entry) Then
            Try
                lTick = entry
            Catch
                lTick = 0
            End Try
        End If
        lTick = NormalizeTick(lTick)
        If lTick > 0 Then result.Add(lTick)
    Next
    Return result
End Sub

Public Sub UpdateTheme
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub setBackgroundColorVariant (sVariant As String)
    Dim sTrim As String = ""
    If sVariant <> Null Then sTrim = sVariant.Trim
    If sTrim.Length = 0 Or sTrim.ToLowerCase = "none" Then
        mBackgroundColor = 0
    Else
        Dim resolved As Int = B4XDaisyVariants.ResolveBackgroundColorVariant(sTrim, 0)
        If resolved <> 0 Then mBackgroundColor = resolved
    End If
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub setTextColorVariant (sVariant As String)
    Dim sTrim As String = ""
    If sVariant <> Null Then sTrim = sVariant.Trim
    If sTrim.Length = 0 Or sTrim.ToLowerCase = "none" Then
        mTextColor = 0
    Else
        Dim resolved As Int = B4XDaisyVariants.ResolveTextColorVariant(sTrim, 0)
        If resolved <> 0 Then mTextColor = resolved
    End If
    If mBase.IsInitialized = False Then Return
    Refresh
End Sub

Public Sub getView As B4XView
    Return mBase
End Sub

Public Sub RemoveViewFromParent
    If mBase.IsInitialized Then mBase.RemoveViewFromParent
End Sub

Public Sub SetLayoutAnimated (iDuration As Int, iLeft As Int, iTop As Int, iWidth As Int, iHeight As Int)
    If mBase.IsInitialized = False Then Return
    mBase.SetLayoutAnimated(iDuration, iLeft, iTop, iWidth, iHeight)
    Base_Resize(iWidth, iHeight)
End Sub

Public Sub setLeft (iValue As Int)
    If mBase.IsInitialized Then mBase.Left = iValue
End Sub

Public Sub getLeft As Int
    If mBase.IsInitialized Then Return mBase.Left
    Return 0
End Sub

Public Sub setTop (iValue As Int)
    If mBase.IsInitialized Then mBase.Top = iValue
End Sub

Public Sub getTop As Int
    If mBase.IsInitialized Then Return mBase.Top
    Return 0
End Sub

Private Sub ResolveRadius As Float
    If mRounded = "theme" Then Return B4XDaisyVariants.GetRadiusBoxDip(12dip)
    Return B4XDaisyVariants.ResolveRoundedDip(mRounded, B4XDaisyVariants.GetRadiusBoxDip(12dip))
End Sub

Private Sub RefreshSurface
    If mBase.IsInitialized = False Then Return
    Dim iBg As Int = ResolveBackground
    Dim fBw As Float = Max(0, mBorderWidth) * 1dip
    mBase.SetColorAndBorder(iBg, fBw, ResolveBorderColor, ResolveRadius)
    B4XDaisyVariants.ApplyElevation(mBase, mShadow)
End Sub

Private Sub DaysInMonth (Year As Int, Month As Int) As Int
    Dim normalizedMonth As Int = Month
    Dim normalizedYear As Int = Year
    Do While normalizedMonth < 1
        normalizedMonth = normalizedMonth + 12
        normalizedYear = normalizedYear - 1
    Loop
    Do While normalizedMonth > 12
        normalizedMonth = normalizedMonth - 12
        normalizedYear = normalizedYear + 1
    Loop
    Dim nextMonth As Int = normalizedMonth + 1
    Dim nextYear As Int = normalizedYear
    If nextMonth > 12 Then
        nextMonth = 1
        nextYear = nextYear + 1
    End If
    Return DateTime.GetDayOfMonth(DateUtils.SetDate(nextYear, nextMonth, 1) - DateTime.TicksPerDay)
End Sub

Private Sub FirstWeekday As Int
    Dim tick As Long = DateUtils.SetDate(mYear, mMonth, 1)
    Dim day As Int = DateTime.GetDayOfWeek(tick) - 1
    If mWeekStartsMonday Then day = (day + 6) Mod 7
    Return day
End Sub

Private Sub Refresh
    If mBase.IsInitialized = False Or mCells.IsInitialized = False Or mCells.Size <> 42 Then Return
    RefreshSurface
    Dim bDay As Boolean = (mMode = 0)
    UpdateHeaderText
    Dim weekNames As List
    If mWeekStartsMonday Then
        weekNames = Array As String("M", "T", "W", "T", "F", "S", "S")
    Else
        weekNames = Array As String("S", "M", "T", "W", "T", "F", "S")
    End If
    Dim iOnSurface As Int = ResolveText
    Dim iOutside As Int = ResolveOutsideMonth
    Dim iHeader As Int = ResolveHeaderText
    Dim iWeekday As Int = ResolveWeekday
    Dim iTodayFill As Int = ResolveTodayColor
    Dim iTodayText As Int = ResolveTodayText
    Dim iSelectedFill As Int = ResolveSelectedColor
    Dim iSelectedText As Int = ResolveSelectedText
    Dim iPressedSurface As Int = ResolvePressedSurface
    Dim iDisabled As Int = ResolveDisabled
    Dim iRangeMiddle As Int = ResolveRangeMiddle
    Dim iHoliday As Int = ResolveHolidayColor
    Dim iHolidayText As Int = ResolveHolidayText
    Dim iHolidayTint As Int = ResolveHolidayTint
    Dim iEventMarker As Int = ResolveEventMarker
    mHeader.TextColor = iHeader
    mPrevIcon.setColor(iHeader)
    mNextIcon.setColor(iHeader)
    For i = 0 To 6
        Dim v As B4XView = mWeekLabels.Get(i)
        v.Text = weekNames.Get(i)
        v.TextColor = iWeekday
        v.Font = xui.CreateDefaultFont(mWeekFontSize)
        v.Visible = (mWeekdaysVisible And bDay)
    Next
    Dim first As Int = FirstWeekday
    Dim days As Int = DaysInMonth(mYear, mMonth)
    Dim prevDays As Int = DaysInMonth(mYear, mMonth - 1)
    Dim lNow As Long = DateTime.Now
    Dim lToday As Long = DateUtils.SetDate(DateTime.GetYear(lNow), DateTime.GetMonth(lNow), DateTime.GetDayOfMonth(lNow))
    Dim lMin As Long = 0
    If mMinTick > 0 Then lMin = DateUtils.SetDate(DateTime.GetYear(mMinTick), DateTime.GetMonth(mMinTick), DateTime.GetDayOfMonth(mMinTick))
    Dim lMax As Long = 0
    If mMaxTick > 0 Then lMax = DateUtils.SetDate(DateTime.GetYear(mMaxTick), DateTime.GetMonth(mMaxTick), DateTime.GetDayOfMonth(mMaxTick))
    Dim bRange As Boolean = (mRangeStart > 0 And mRangeEnd > 0)
    For i = 0 To 41
        Dim day As Int = i - first + 1
        Dim cellYear As Int = mYear
        Dim cellMonth As Int = mMonth
        Dim inMonth As Boolean = True
        If day < 1 Then
            day = prevDays + day
            cellMonth = mMonth - 1
            If cellMonth < 1 Then
                cellMonth = 12
                cellYear = mYear - 1
            End If
            inMonth = False
        Else If day > days Then
            day = day - days
            cellMonth = mMonth + 1
            If cellMonth > 12 Then
                cellMonth = 1
                cellYear = mYear + 1
            End If
            inMonth = False
        End If
        Dim ticks As Long = DateUtils.SetDate(cellYear, cellMonth, day)
        Dim cell As B4XView = mCells.Get(i)
        Dim dot As B4XView = mCellDots.Get(i)
        Dim lbl As B4XView = mCellLabels.Get(i)
        Dim strip As B4XView = mCellStrips.Get(i)
        Dim iDotR As Int = mDotRadius
        cell.Visible = bDay
        dot.Visible = bDay
        lbl.Visible = bDay
        HideCellMarkers(i)
        strip.Visible = False
        ClearCellBackground(cell)
        If (i Mod 7) = 0 And mWeekNumLabels.IsInitialized And mWeekNumLabels.Size = 6 Then
            Dim wnl As B4XView = mWeekNumLabels.Get(i / 7)
            wnl.Text = "" & ISOWeekNumber(ticks)
            wnl.TextColor = iWeekday
            wnl.Font = xui.CreateDefaultFont(mWeekFontSize)
            wnl.Visible = (mWeekNumbersVisible And bDay)
        End If
        Dim disabled As Boolean = (lMin > 0 And ticks < lMin) Or (lMax > 0 And ticks > lMax)
        Dim selected As Boolean = mSelectedTick > 0 And DateTime.GetYear(mSelectedTick) = cellYear And DateTime.GetMonth(mSelectedTick) = cellMonth And DateTime.GetDayOfMonth(mSelectedTick) = day
        Dim today As Boolean = mTodayVisible And ticks = lToday And inMonth
        Dim bHoliday As Boolean = IsHoliday(ticks)
        Dim evColors As List = GetEventColors(ticks)
        Dim bRangeStart As Boolean = bRange And ticks = mRangeStart
        Dim bRangeEnd As Boolean = bRange And ticks = mRangeEnd
        Dim bRangeMid As Boolean = bRange And ticks > mRangeStart And ticks < mRangeEnd
        Dim fDotRadius As Float = iDotR
        If mCellShape = "field" Then fDotRadius = mCellRadius
        If inMonth = False And mOutsideMonthVisible = False Then
            lbl.Text = ""
            dot.SetColorAndBorder(xui.Color_Transparent, 0, xui.Color_Transparent, fDotRadius)
            cell.Enabled = False
            dot.Enabled = False
            cell.Alpha = 1
            mSelectable.Set(i, False)
        Else
            lbl.Text = NumberFormat(day, 1, 0)
            lbl.Font = xui.CreateDefaultFont(mDayFontSize)
            Dim iTextColor As Int = iOnSurface
            Dim bBold As Boolean = False
            Dim iDotFill As Int = xui.Color_Transparent
            Dim fDotBorderW As Float = 0
            Dim iDotBorderColor As Int = xui.Color_Transparent
            If disabled Then
                If selected And bRangeStart = False And bRangeEnd = False Then
                    iDotFill = iSelectedFill
                    fDotBorderW = 1dip
                    iDotBorderColor = iSelectedFill
                    iTextColor = iDisabled
                Else If inMonth = False Then
                    iTextColor = iOutside
                Else
                    iTextColor = iDisabled
                End If
            Else If bRangeStart Or bRangeEnd Then
                If mCellShape = "circle" Then
                    iDotFill = iSelectedFill
                    fDotBorderW = 1dip
                    iDotBorderColor = iSelectedFill
                    ApplyCircleRangeStrip(strip, cell, dot, iRangeMiddle, bRangeStart, bRangeEnd)
                Else If bRangeStart And bRangeEnd Then
                    ApplyCellBackground(cell, iSelectedFill, mRangeRadius, mRangeRadius, mRangeRadius, mRangeRadius)
                Else If bRangeStart Then
                    ApplyCellBackground(cell, iSelectedFill, mRangeRadius, 0, 0, mRangeRadius)
                Else
                    ApplyCellBackground(cell, iSelectedFill, 0, mRangeRadius, mRangeRadius, 0)
                End If
                iTextColor = iSelectedText
            Else
                If bRangeMid Then
                    If mCellShape = "circle" Then
                        ApplyCircleRangeStrip(strip, cell, dot, iRangeMiddle, False, False)
                    Else
                        ApplyCellBackground(cell, iRangeMiddle, 0, 0, 0, 0)
                    End If
                End If
                If selected Then
                    iDotFill = iSelectedFill
                    fDotBorderW = 1dip
                    iDotBorderColor = iSelectedFill
                    iTextColor = iSelectedText
                Else If today Then
                    If bHoliday Then
                        iDotFill = iHoliday
                        fDotBorderW = 1dip
                        iDotBorderColor = iHoliday
                        iTextColor = iHolidayText
                    Else
                        iDotFill = iTodayFill
                        fDotBorderW = 1dip
                        iDotBorderColor = iTodayFill
                        iTextColor = iTodayText
                    End If
                    bBold = True
                Else If bHoliday Then
                    iTextColor = iHoliday
                    If inMonth = False Then iTextColor = iOutside
                Else
                    If inMonth = False Then
                        iTextColor = iOutside
                    Else
                        iTextColor = iOnSurface
                    End If
                End If
                If mPressedIndex = i And bRangeMid = False Then
                    If selected Then
                        ' selected keeps its look while pressed
                    Else If today Then
                        iDotFill = iPressedSurface
                        fDotBorderW = 1dip
                        iDotBorderColor = iTodayFill
                        iTextColor = iOnSurface
                        bBold = False
                    Else If bHoliday Then
                        iDotFill = iHolidayTint
                        fDotBorderW = 0
                        iDotBorderColor = xui.Color_Transparent
                        iTextColor = iHoliday
                    Else
                        iDotFill = iPressedSurface
                        fDotBorderW = 0
                        iDotBorderColor = xui.Color_Transparent
                        If inMonth = False Then
                            iTextColor = iOutside
                        Else
                            iTextColor = iOnSurface
                        End If
                    End If
                End If
            End If
            dot.SetColorAndBorder(iDotFill, fDotBorderW, iDotBorderColor, fDotRadius)
            If bBold Then lbl.Font = xui.CreateDefaultBoldFont(mDayFontSize)
            lbl.TextColor = iTextColor
            If evColors.Size > 0 Then ApplyEventMarkers(i, dot, evColors, iEventMarker)
            cell.Enabled = Not(disabled)
            dot.Enabled = Not(disabled)
            cell.Alpha = 1
            mSelectable.Set(i, Not(disabled))
        End If
    Next
End Sub

Private Sub RefreshMode
    If mBase.IsInitialized = False Then Return
    ClearPressedState
    ClearPickerItems
    Refresh
    If mMode > 0 Then BuildSelectionGrid(mMode - 1)
End Sub

Private Sub UpdateHeaderText
    If mHeader.IsInitialized = False Then Return
    Select mMode
        Case 0
            mHeader.Text = MonthName(mMonth) & " " & mYear
        Case 1
            mHeader.Text = "" & mYear
        Case 2
            Dim iFirst As Int = Floor(mYear / 10) * 10
            mHeader.Text = iFirst & "–" & (iFirst + 9)
        Case Else
            mHeader.Text = mCentury & "–" & (mCentury + 99)
    End Select
End Sub

Private Sub MonthName (iMonth As Int) As String
    Dim names As List = Array As String("January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December")
    Return names.Get(iMonth - 1)
End Sub

Private Sub ClearPickerItems
    If mPickerItems.IsInitialized = False Then
        mPickerItems.Initialize
        Return
    End If
    For i = mPickerItems.Size - 1 To 0 Step -1
        Dim vItem As B4XView = mPickerItems.Get(i)
        If vItem.IsInitialized Then vItem.RemoveViewFromParent
    Next
    mPickerItems.Clear
End Sub

Private Sub BuildSelectionGrid (Kind As Int)
    Dim iW As Int = Max(1dip, mBase.Width)
    Dim iContentTop As Int = 0
    If mHeaderVisible Then iContentTop = mHeaderH
    Dim iContentH As Int = mWeekH + 6 * mDayCellH
    Dim iActualH As Int = mBase.Height - iContentTop
    If iActualH > 0 Then iContentH = iActualH
    Dim cols As Int = 3
    Dim iPad As Int = 12dip
    Dim colW As Int = Max(1dip, (iW - iPad * 2) / cols)
    Dim itemW As Int = Min(72dip, Max(40dip, colW - 8dip))
    Dim iTextSize As Int = 16
    If Kind = 2 Then
        itemW = Max(40dip, colW - 4dip)
        iTextSize = 14
    End If
    Dim itemH As Int = 36dip
    Dim rowStep As Int = 48dip
    Dim iGridH As Int = 4 * rowStep
    Dim iGridTop As Int = iContentTop + Max(0, (iContentH - iGridH) / 2)
    Dim iSelected As Int = -1
    For i = 0 To 11
        Dim text As String
        Dim value As Int
        Select Kind
            Case 0
                value = i + 1
                text = MonthName(value).SubString2(0, 3)
                If value = mMonth Then iSelected = i
            Case 1
                Dim decadeStart As Int = Floor(mYear / 10) * 10
                value = decadeStart + i - 1
                text = "" & value
                If value = mYear Then iSelected = i
            Case Else
                value = mCentury + (i - 1) * 10
                text = value & "–" & (value + 9)
                If mYear >= value And mYear <= value + 9 Then iSelected = i
        End Select
        Dim item As Panel
        item.Initialize("pickitem")
        Dim v As B4XView = item
        v.Tag = CreateMap("kind": Kind, "value": value)
        Dim bSel As Boolean = (i = iSelected)
        If bSel Then
            v.SetColorAndBorder(ResolvePickerFill, 1dip, ResolvePickerFill, 18dip)
        Else
            v.SetColorAndBorder(ColorSurfaceToken, 1dip, ColorSurfaceToken, 18dip)
        End If
        Dim label As Label
        label.Initialize("")
        label.Text = text
        label.TextSize = iTextSize
        label.SingleLine = True
        Dim lv As B4XView = label
        lv.SetTextAlignment("CENTER", "CENTER")
        lv.TextColor = ResolveMuted
        If bSel Then lv.TextColor = ResolvePickerText
        v.AddView(lv, 0, 0, itemW, itemH)
        Dim col As Int = i Mod cols
        Dim row As Int = Floor(i / cols)
        Dim x As Int = iPad + col * colW + (colW - itemW) / 2
        Dim y As Int = iGridTop + row * rowStep
        mBase.AddView(v, x, y, itemW, itemH)
        mPickerItems.Add(v)
    Next
End Sub

Private Sub title_Click
    If mHeaderVisible = False Then Return
    If mMode < 3 Then
        mMode = mMode + 1
        If mMode = 3 Then mCentury = Floor(mYear / 100) * 100
        RefreshMode
    End If
End Sub

Private Sub MovePrev
    Select mMode
        Case 0
            mMonth = mMonth - 1
            If mMonth < 1 Then
                mMonth = 12
                mYear = mYear - 1
            End If
        Case 1: mYear = mYear - 1
        Case 2: mYear = mYear - 10
        Case Else: mCentury = mCentury - 100
    End Select
    If mMode < 3 Then SyncSelectedTick
    RefreshMode
    If mMode < 3 Then RaiseMonthChanged
End Sub

Private Sub MoveNext
    Select mMode
        Case 0
            mMonth = mMonth + 1
            If mMonth > 12 Then
                mMonth = 1
                mYear = mYear + 1
            End If
        Case 1: mYear = mYear + 1
        Case 2: mYear = mYear + 10
        Case Else: mCentury = mCentury + 100
    End Select
    If mMode < 3 Then SyncSelectedTick
    RefreshMode
    If mMode < 3 Then RaiseMonthChanged
End Sub

Private Sub pickitem_Click
    Dim item As B4XView = Sender
    Dim data As Map = item.Tag
    Dim value As Int = data.Get("value")
    Select mMode
        Case 1
            mMonth = value
            mMode = 0
        Case 2
            mYear = value
            mMode = 1
        Case 3
            If mYear < value Or mYear > value + 9 Then mYear = value
            mMode = 2
    End Select
    SyncSelectedTick
    RefreshMode
    RaiseMonthChanged
End Sub

Private Sub SyncSelectedTick
    Dim iDay As Int = 1
    If mSelectedTick > 0 Then iDay = DateTime.GetDayOfMonth(mSelectedTick)
    Dim iMaxDay As Int = DaysInMonth(mYear, mMonth)
    If iDay > iMaxDay Then iDay = iMaxDay
    If iDay < 1 Then iDay = 1
    mSelectedTick = DateUtils.SetDate(mYear, mMonth, iDay)
End Sub

Private Sub RaiseMonthChanged
    If mCallback <> Null And xui.SubExists(mCallback, mEventName & "_MonthChanged", 2) Then
        CallSub3(mCallback, mEventName & "_MonthChanged", mYear, mMonth)
    End If
End Sub

#Region Pressed Feedback
Private Sub ClearPressedState
    mPressedIndex = -1
    If mNavPressed <> "" Then
        If mPrev.IsInitialized Then ApplyNavPressed(mPrev, False)
        If mNext.IsInitialized Then ApplyNavPressed(mNext, False)
        mNavPressed = ""
    End If
End Sub

Private Sub day_Touch (iAction As Int, fX As Float, fY As Float)
    Dim v As B4XView = Sender
    If v.IsInitialized = False Then Return
    Dim i As Int = v.Tag
    If i < 0 Or i > 41 Then Return
    Select iAction
        Case v.TOUCH_ACTION_DOWN
            If mSelectable.Get(i) = False Then Return
            If mPressedIndex <> i Then
                mPressedIndex = i
                Refresh
            End If
        Case v.TOUCH_ACTION_MOVE
            If mPressedIndex = i Then
                If fX < 0 Or fY < 0 Or fX > v.Width Or fY > v.Height Then
                    mPressedIndex = -1
                    Refresh
                End If
            End If
        Case v.TOUCH_ACTION_UP
            If mPressedIndex = i Then
                mPressedIndex = -1
                SelectDay(i)
            End If
        Case Else
            If mPressedIndex = i Then
                mPressedIndex = -1
                Refresh
            End If
    End Select
End Sub

Private Sub prev_Touch (iAction As Int, fX As Float, fY As Float)
    NavTouch(mPrev, "prev", iAction, fX, fY)
End Sub

Private Sub next_Touch (iAction As Int, fX As Float, fY As Float)
    NavTouch(mNext, "next", iAction, fX, fY)
End Sub

Private Sub NavTouch (v As B4XView, sKey As String, iAction As Int, fX As Float, fY As Float)
    If v.IsInitialized = False Then Return
    Select iAction
        Case v.TOUCH_ACTION_DOWN
            If mNavPressed <> sKey Then
                mNavPressed = sKey
                ApplyNavPressed(v, True)
            End If
        Case v.TOUCH_ACTION_MOVE
            If mNavPressed = sKey Then
                If fX < 0 Or fY < 0 Or fX > v.Width Or fY > v.Height Then
                    mNavPressed = ""
                    ApplyNavPressed(v, False)
                End If
            End If
        Case v.TOUCH_ACTION_UP
            If mNavPressed = sKey Then
                Dim bInside As Boolean = Not(fX < 0 Or fY < 0 Or fX > v.Width Or fY > v.Height)
                mNavPressed = ""
                ApplyNavPressed(v, False)
                If bInside Then
                    If sKey = "prev" Then MovePrev Else MoveNext
                End If
            End If
        Case Else
            If mNavPressed = sKey Then
                mNavPressed = ""
                ApplyNavPressed(v, False)
            End If
    End Select
End Sub

Private Sub ApplyNavPressed (v As B4XView, bPressed As Boolean)
    If v.IsInitialized = False Then Return
    If bPressed Then
        v.SetColorAndBorder(ResolvePressedSurface, 0, xui.Color_Transparent, B4XDaisyVariants.GetRadiusFieldDip(8dip))
    Else
        v.SetColorAndBorder(xui.Color_Transparent, 0, xui.Color_Transparent, 0)
    End If
End Sub
#End Region

Private Sub SelectDay (i As Int)
    If i < 0 Or i > 41 Then Return
    If mSelectable.Get(i) = False Then Return
    Dim first As Int = FirstWeekday
    Dim day As Int = i - first + 1
    Dim year As Int = mYear
    Dim month As Int = mMonth
    If day < 1 Then
        month = month - 1
        If month < 1 Then
            month = 12
            year = year - 1
        End If
        day = DaysInMonth(year, month) + day
    Else If day > DaysInMonth(year, month) Then
        day = day - DaysInMonth(year, month)
        month = month + 1
        If month > 12 Then
            month = 1
            year = year + 1
        End If
    End If
    Dim lTick As Long = DateUtils.SetDate(year, month, day)
    mSelectedTick = lTick
    mYear = year
    mMonth = month
    Dim bRaiseRange As Boolean = False
    If mRangeEnabled Then
        If mRangeStart = 0 Or mRangeEnd > 0 Then
            mRangeStart = lTick
            mRangeEnd = 0
        Else
            If lTick < mRangeStart Then
                mRangeEnd = mRangeStart
                mRangeStart = lTick
            Else
                mRangeEnd = lTick
            End If
            bRaiseRange = True
        End If
    Else
        mRangeStart = 0
        mRangeEnd = 0
    End If
    Refresh
    If mCallback <> Null And xui.SubExists(mCallback, mEventName & "_DateSelected", 1) Then
        CallSub2(mCallback, mEventName & "_DateSelected", mSelectedTick)
    End If
    If bRaiseRange Then
        If mCallback <> Null And xui.SubExists(mCallback, mEventName & "_RangeSelected", 2) Then
            CallSub3(mCallback, mEventName & "_RangeSelected", mRangeStart, mRangeEnd)
        End If
    End If
End Sub

Public Sub GetDate As Long
    Return mSelectedTick
End Sub

Public Sub setValue (sValue As String)
    SetDate(ParseValueTick(sValue))
End Sub

Public Sub getValue As String
    If mSelectedTick <= 0 Then Return ""
    Dim sOld As String = DateTime.DateFormat
    Dim sResult As String = ""
    Try
        DateTime.DateFormat = "yyyy-MM-dd"
        sResult = DateTime.Date(mSelectedTick)
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyCalendar.getValue: " & LastException.Message)
        sResult = ""
    End Try
    DateTime.DateFormat = sOld
    Return sResult
End Sub

Private Sub ParseValueTick (sValue As String) As Long
    If sValue = Null Then Return 0
    Dim sText As String = sValue.Trim
    If sText.Length = 0 Then Return 0
    Dim sOld As String = DateTime.DateFormat
    Dim lTick As Long = 0
    Try
        DateTime.DateFormat = "yyyy-MM-dd"
        lTick = DateTime.DateParse(sText)
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyCalendar.ParseValueTick: " & LastException.Message)
        lTick = 0
    End Try
    DateTime.DateFormat = sOld
    Return lTick
End Sub

Public Sub setTag (oValue As Object)
    mTag = oValue
End Sub

Public Sub getTag As Object
    Return mTag
End Sub
#End Region
