B4A=true
Group=Default Group\DaisyUIKit
ModulesStructureVersion=1
Type=Class
Version=14.2
@EndOfDesignText@
#IgnoreWarnings:12,9

#Region Events
    #Event: DateSelected (DateTick As Long)
    #Event: Cancelled
#End Region

#Region Designer Properties
    #DesignerProperty: Key: TitleText, DisplayName: Title Text, FieldType: String, DefaultValue: Select date, Description: Small header title displayed above the date headline.
    #DesignerProperty: Key: Value, DisplayName: Value, FieldType: String, DefaultValue: , Description: Initial selected date as yyyy-MM-dd (empty = today).
    #DesignerProperty: Key: MinDate, DisplayName: Min Date, FieldType: String, DefaultValue: , Description: Minimum selectable date as yyyy-MM-dd (empty = unbounded).
    #DesignerProperty: Key: MaxDate, DisplayName: Max Date, FieldType: String, DefaultValue: , Description: Maximum selectable date as yyyy-MM-dd (empty = unbounded).
    #DesignerProperty: Key: ShowHeader, DisplayName: Show Header, FieldType: Boolean, DefaultValue: True, Description: Show the top header area (title, headline, divider).
    #DesignerProperty: Key: ShowTitle, DisplayName: Show Title, FieldType: Boolean, DefaultValue: True, Description: Show the small header title line.
    #DesignerProperty: Key: ShowHeadline, DisplayName: Show Headline, FieldType: Boolean, DefaultValue: True, Description: Show the large selected-date headline.
    #DesignerProperty: Key: ShowNavigation, DisplayName: Show Navigation, FieldType: Boolean, DefaultValue: True, Description: Show month navigation bar in the calendar.
    #DesignerProperty: Key: ShowWeekdays, DisplayName: Show Weekdays, FieldType: Boolean, DefaultValue: True, Description: Show weekday labels above the day grid.
    #DesignerProperty: Key: ShowActions, DisplayName: Show Actions, FieldType: Boolean, DefaultValue: True, Description: Show bottom Cancel and OK buttons.
    #DesignerProperty: Key: ShowOutsideMonth, DisplayName: Show Outside Month, FieldType: Boolean, DefaultValue: False, Description: Show days from adjacent months.
    #DesignerProperty: Key: ShowToday, DisplayName: Show Today, FieldType: Boolean, DefaultValue: True, Description: Highlight today's date in the calendar.
    #DesignerProperty: Key: WeekStartsOnMonday, DisplayName: Week Starts Monday, FieldType: Boolean, DefaultValue: False, Description: Start calendar weeks on Monday instead of Sunday.
    #DesignerProperty: Key: HeadlineFormat, DisplayName: Headline Format, FieldType: String, DefaultValue: EEE, MMM d, Description: Date format pattern for the large selected-date headline.
    #DesignerProperty: Key: DateFormat, DisplayName: Date Format, FieldType: String, DefaultValue: yyyy-MM-dd, Description: Format used to parse Designer Value, MinDate, and MaxDate strings.
    #DesignerProperty: Key: Rounded, DisplayName: Rounded, FieldType: String, DefaultValue: rounded-box, List: rounded-none|rounded-sm|rounded|rounded-md|rounded-lg|rounded-xl|rounded-2xl|rounded-3xl|rounded-box, Description: Corner radius token for the picker card.
    #DesignerProperty: Key: BackgroundColor, DisplayName: Background Color, FieldType: Color, DefaultValue: 0, Description: Picker surface background color (0 = theme base-200).
    #DesignerProperty: Key: OkText, DisplayName: OK Button Text, FieldType: String, DefaultValue: OK, Description: Caption for the confirm action button.
    #DesignerProperty: Key: CancelText, DisplayName: Cancel Button Text, FieldType: String, DefaultValue: Cancel, Description: Caption for the cancel action button.
    #DesignerProperty: Key: OkVariant, DisplayName: OK Button Variant, FieldType: String, DefaultValue: primary, List: none|neutral|primary|secondary|accent|info|success|warning|error|ghost|outline|soft|dash|link, Description: DaisyUI variant or style for the OK button.
    #DesignerProperty: Key: CancelVariant, DisplayName: Cancel Button Variant, FieldType: String, DefaultValue: ghost, List: none|neutral|primary|secondary|accent|info|success|warning|error|ghost|outline|soft|dash|link, Description: DaisyUI variant or style for the Cancel button.
    #DesignerProperty: Key: ButtonsSize, DisplayName: Buttons Size, FieldType: String, DefaultValue: md, List: xs|sm|md|lg, Description: Size token for the action buttons.
    #DesignerProperty: Key: ActionsJustify, DisplayName: Actions Justify, FieldType: String, DefaultValue: end, List: start|center|end, Description: Horizontal alignment of the bottom action buttons.
    #DesignerProperty: Key: Visible, DisplayName: Visible, FieldType: Boolean, DefaultValue: True, Description: Visible state.
#End Region

#Region Component Code
Sub Class_Globals
    Private xui As XUI
    Public mBase As B4XView
    Private mCallback As Object
    Private mEventName As String
    Private mTag As Object
    Private mAnchor, mHost, mOverlay, mPopup, mTitleLabel, mHeadlineLabel, mDivider As B4XView
    Private mCancelBtn, mOkBtn As B4XDaisyButton
    Private mCalendar As B4XDaisyCalendar
    Private mOpen As Boolean
    Private mEmbedded As Boolean
    Private mVisible As Boolean = True
    Private mSelectedTick As Long
    Private mMinTick As Long
    Private mMaxTick As Long
    Private mTitleText As String = "Select date"
    Private mRounded As String = "rounded-box"
    Private mcBackgroundColor As Int = 0
    Private mOkText As String = "OK"
    Private mCancelText As String = "Cancel"
    Private mOkVariant As String = "primary"
    Private mCancelVariant As String = "ghost"
    Private mButtonsSize As String = "md"
    Private mActionsJustify As String = "end"
    Private mShowHeader As Boolean = True
    Private mShowTitle As Boolean = True
    Private mShowHeadline As Boolean = True
    Private mShowNavigation As Boolean = True
    Private mShowWeekdays As Boolean = True
    Private mShowActions As Boolean = True
    Private mShowOutsideMonth As Boolean = False
    Private mShowToday As Boolean = True
    Private mWeekStartsOnMonday As Boolean = False
    Private mHeadlineFormat As String = "EEE, MMM d"
    Private mDateFormat As String = "yyyy-MM-dd"
    Private mHeaderH As Int
    Private mCalY As Int
    Private mCalH As Int
    Private mActionsY As Int
    Private mContentX As Int
    Private mPopupW As Int
    Private mPopupH As Int
    Private Const PAD As Int = 12dip
    Private Const ACTIONS_H As Int = 56dip
    Private Const POPUP_W As Int = 360dip
End Sub

Public Sub Initialize (Callback As Object, EventName As String)
    mCallback = Callback
    mEventName = EventName
End Sub

''' <summary>Opens a Material 3 Expressive calendar anchored to its input.</summary>
Public Sub Open (Anchor As B4XView, InitialTick As Long, MinTick As Long, MaxTick As Long)
    If mOpen Or Anchor.IsInitialized = False Then Return
    mAnchor = Anchor
    mSelectedTick = InitialTick
    mMinTick = MinTick
    mMaxTick = MaxTick
    If mSelectedTick <= 0 Then mSelectedTick = DateTime.Now
    mHost = ResolveHost(Anchor)
    If mHost.IsInitialized = False Then Return
    BuildPopup
    mOpen = True
End Sub

''' <summary>Designer entry point for placing B4XDaisyDatePicker directly in the Abstract Designer.</summary>
Public Sub DesignerCreateView (oBase As Object, lblLbl As Label, mProps As Map)
    mBase = oBase
    If mTag = Null Then mTag = mBase.Tag
    mBase.Tag = Me
    mBase.Color = xui.Color_Transparent
    ApplyDesignerProps(mProps)
    mBase.Visible = mVisible
    mAnchor = Null
    mOverlay = Null
    mHost = mBase
    mEmbedded = True
    If mSelectedTick <= 0 Then mSelectedTick = DateTime.Now
    Dim iCardW As Int = GetSafeWidth(mBase)
    If iCardW <= 0 Then iCardW = POPUP_W
    BuildCard(iCardW, False)
    Dim iBaseH As Int = GetSafeHeight(mBase)
    Dim iFinalH As Int = mPopupH
    If iBaseH > 0 Then iFinalH = iBaseH
    mBase.AddView(mPopup, 0, 0, iCardW, iFinalH)
    mOpen = True
End Sub

Private Sub ApplyDesignerProps (mProps As Map)
    If mProps.IsInitialized = False Then Return
    mTitleText = B4XDaisyVariants.GetPropString(mProps, "TitleText", mTitleText)
    Dim sValue As String = B4XDaisyVariants.GetPropString(mProps, "Value", "")
    If sValue.Trim.Length > 0 Then mSelectedTick = ParseIsoDate(sValue)
    Dim sMin As String = B4XDaisyVariants.GetPropString(mProps, "MinDate", "")
    If sMin.Trim.Length > 0 Then mMinTick = ParseIsoDate(sMin)
    Dim sMax As String = B4XDaisyVariants.GetPropString(mProps, "MaxDate", "")
    If sMax.Trim.Length > 0 Then mMaxTick = ParseIsoDate(sMax)
    mShowHeader = B4XDaisyVariants.GetPropBool(mProps, "ShowHeader", mShowHeader)
    mShowTitle = B4XDaisyVariants.GetPropBool(mProps, "ShowTitle", mShowTitle)
    mShowHeadline = B4XDaisyVariants.GetPropBool(mProps, "ShowHeadline", mShowHeadline)
    mShowNavigation = B4XDaisyVariants.GetPropBool(mProps, "ShowNavigation", mShowNavigation)
    mShowWeekdays = B4XDaisyVariants.GetPropBool(mProps, "ShowWeekdays", mShowWeekdays)
    mShowActions = B4XDaisyVariants.GetPropBool(mProps, "ShowActions", mShowActions)
    mShowOutsideMonth = B4XDaisyVariants.GetPropBool(mProps, "ShowOutsideMonth", mShowOutsideMonth)
    mShowToday = B4XDaisyVariants.GetPropBool(mProps, "ShowToday", mShowToday)
    mWeekStartsOnMonday = B4XDaisyVariants.GetPropBool(mProps, "WeekStartsOnMonday", mWeekStartsOnMonday)
    mHeadlineFormat = B4XDaisyVariants.GetPropString(mProps, "HeadlineFormat", mHeadlineFormat)
    mDateFormat = B4XDaisyVariants.GetPropString(mProps, "DateFormat", mDateFormat)
    mRounded = B4XDaisyVariants.GetPropString(mProps, "Rounded", mRounded)
    mcBackgroundColor = B4XDaisyVariants.GetPropColor(mProps, "BackgroundColor", mcBackgroundColor)
    mOkText = B4XDaisyVariants.GetPropString(mProps, "OkText", mOkText)
    mCancelText = B4XDaisyVariants.GetPropString(mProps, "CancelText", mCancelText)
    mOkVariant = B4XDaisyVariants.GetPropString(mProps, "OkVariant", mOkVariant)
    mCancelVariant = B4XDaisyVariants.GetPropString(mProps, "CancelVariant", mCancelVariant)
    mButtonsSize = B4XDaisyVariants.GetPropString(mProps, "ButtonsSize", mButtonsSize)
    mActionsJustify = B4XDaisyVariants.GetPropString(mProps, "ActionsJustify", mActionsJustify)
    mVisible = B4XDaisyVariants.GetPropBool(mProps, "Visible", mVisible)
End Sub

Private Sub ParseIsoDate (sDate As String) As Long
    Dim sOldFmt As String = DateTime.DateFormat
    Dim lResult As Long = 0
    Dim sFmt As String = mDateFormat.Trim
    If sFmt.Length = 0 Then sFmt = "yyyy-MM-dd"
    Try
        DateTime.DateFormat = sFmt
        lResult = DateTime.DateParse(sDate.Trim)
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyDatePicker.ParseIsoDate: " & LastException.Message)
        lResult = 0
    End Try
    If lResult <= 0 And sFmt <> "yyyy-MM-dd" Then
        Try
            DateTime.DateFormat = "yyyy-MM-dd"
            lResult = DateTime.DateParse(sDate.Trim)
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyDatePicker.ParseIsoDate fallback: " & LastException.Message)
            lResult = 0
        End Try
    End If
    DateTime.DateFormat = sOldFmt
    Return lResult
End Sub

Public Sub Base_Resize (dWidth As Double, dHeight As Double)
    If mEmbedded = False Or mBase.IsInitialized = False Then Return
    Dim iW As Int = dWidth
    If iW <= 0 Then Return
    If mPopup.IsInitialized Then mPopup.RemoveViewFromParent
    BuildCard(iW, False)
    Dim iFinalH As Int = mPopupH
    If dHeight > 0 Then iFinalH = dHeight
    mBase.AddView(mPopup, 0, 0, iW, iFinalH)
End Sub

Public Sub View As B4XView
    If mBase.IsInitialized Then Return mBase
    Return mPopup
End Sub

Public Sub setTag (oValue As Object)
    mTag = oValue
End Sub

Public Sub getTag As Object
    Return mTag
End Sub

Public Sub setVisible (bValue As Boolean)
    mVisible = bValue
    If mBase.IsInitialized Then mBase.Visible = bValue
End Sub

Public Sub getVisible As Boolean
    Return mVisible
End Sub

Public Sub setTitleText (sValue As String)
    mTitleText = sValue
    If mTitleLabel.IsInitialized Then mTitleLabel.Text = mTitleText
End Sub

Public Sub getTitleText As String
    Return mTitleText
End Sub

Public Sub setRounded (sValue As String)
    mRounded = sValue
End Sub

Public Sub getRounded As String
    Return mRounded
End Sub

''' <summary>Embeds the Material 3 Expressive date picker directly inside a host container (e.g., a sheet modal).</summary>
Public Sub AddToParent (vParent As B4XView, iLeft As Int, iTop As Int, iWidth As Int, iHeight As Int, lInitialTick As Long, lMinTick As Long, lMaxTick As Long)
    If vParent.IsInitialized = False Then Return
    If mPopup.IsInitialized Then mPopup.RemoveViewFromParent
    mAnchor = Null
    mOverlay = Null
    mHost = vParent
    mEmbedded = True
    mSelectedTick = lInitialTick
    mMinTick = lMinTick
    mMaxTick = lMaxTick
    If mSelectedTick <= 0 Then mSelectedTick = DateTime.Now
    Dim iCardW As Int = iWidth
    If iCardW <= 0 Then iCardW = Min(POPUP_W, Max(240dip, GetSafeWidth(vParent)))
    BuildCard(iCardW, False)
    Dim iFinalH As Int = mPopupH
    If iHeight > 0 Then iFinalH = iHeight
    vParent.AddView(mPopup, iLeft, iTop, mPopupW, iFinalH)
    mOpen = True
End Sub

''' <summary>Returns the computed height of the date picker card.</summary>
Public Sub GetPreferredHeight As Int
    Return mPopupH
End Sub

''' <summary>Returns the currently selected date tick.</summary>
Public Sub GetDate As Long
    If mCalendar.IsInitialized Then Return mCalendar.GetDate
    Return mSelectedTick
End Sub

''' <summary>Updates the selected date tick and refreshes the calendar and headline.</summary>
Public Sub SetDate (lTick As Long)
    If lTick <= 0 Then Return
    mSelectedTick = lTick
    If mCalendar.IsInitialized Then mCalendar.SetDate(lTick)
    RefreshHeadline
End Sub

Private Sub BuildPopup
    mEmbedded = False
    Dim hostW As Int = GetSafeWidth(mHost)
    Dim hostH As Int = GetSafeHeight(mHost)
    If hostW <= 0 Then hostW = 100%x
    If hostH <= 0 Then hostH = 100%y
    Dim overlayPanel As Panel
    overlayPanel.Initialize("outside")
    mOverlay = overlayPanel
    mOverlay.Color = xui.Color_Transparent
    mOverlay.SetLayoutAnimated(0, 0, 0, hostW, hostH)
    mHost.AddView(mOverlay, 0, 0, hostW, hostH)
    #If B4A
    Dim joOverlay As JavaObject = mOverlay
    joOverlay.RunMethod("setClickable", Array(True))
    #End If
    mOverlay.BringToFront

    Dim rect As Map = GetAnchorRect(mAnchor, mHost)
    Dim iAnchorW As Int = rect.Get("width")
    Dim iAnchorTop As Int = rect.Get("top")
    Dim iAnchorH As Int = rect.Get("height")
    Dim iNinety As Int = Floor(hostW * 0.9)
    Dim iCap As Int = Min(POPUP_W, Max(240dip, iNinety))
    Dim iCardW As Int = Min(iCap, Max(200dip, hostW - 8dip))
    If iAnchorW >= 240dip Then iCardW = Min(iAnchorW, hostW - 8dip)
    BuildCard(iCardW, True)

    Dim left As Int = rect.Get("left")
    If left + mPopupW > hostW - 4dip Then left = hostW - mPopupW - 4dip
    If left < 4dip Then left = 4dip
    Dim iBelow As Int = iAnchorTop + iAnchorH + 2dip
    Dim iSpaceBelow As Int = (hostH - 4dip) - iBelow
    Dim iSpaceAbove As Int = (iAnchorTop - 2dip) - 4dip
    Dim top As Int = iBelow
    If iSpaceBelow >= mPopupH Then
        top = iBelow
    Else If iSpaceAbove >= mPopupH Or iSpaceAbove > iSpaceBelow Then
        top = iAnchorTop - mPopupH - 2dip
    Else
        top = hostH - mPopupH - 4dip
    End If
    If top < 4dip Then top = 4dip
    mOverlay.AddView(mPopup, left, top, mPopupW, mPopupH)

    B4XDaisyVariants.DisableClippingRecursive(mHost)
    If mAnchor.IsInitialized Then B4XDaisyVariants.DisableClippingRecursive(mAnchor)
End Sub

Private Sub BuildCard (iCardW As Int, bElevated As Boolean)
    mPopupW = iCardW
    mContentX = PAD
    Dim card As Panel
    card.Initialize("popup")
    mPopup = card
    Dim iSurface As Int = ColorSurfaceContainer
    Dim iRadius As Int = B4XDaisyVariants.ResolveRoundedDip(mRounded, 16dip)
    If bElevated Then
        mPopup.SetColorAndBorder(iSurface, 1dip, iSurface, iRadius)
        B4XDaisyVariants.ApplyElevation(mPopup, "md")
    Else
        mPopup.SetColorAndBorder(iSurface, 0, xui.Color_Transparent, iRadius)
    End If

    mHeaderH = 0
    If mShowHeader Then
        Dim iTitleH As Int = 0
        Dim iHeadlineH As Int = 0
        If mShowTitle Then iTitleH = 16dip
        If mShowHeadline Then iHeadlineH = 44dip
        If iTitleH > 0 Or iHeadlineH > 0 Then
            Dim hdrY As Int = 16dip
            If mShowTitle Then
                Dim title As Label
                title.Initialize("")
                title.Text = mTitleText
                title.TextSize = 12
                title.SingleLine = True
                Dim titleView As B4XView = title
                mTitleLabel = titleView
                mTitleLabel.SetTextAlignment("CENTER", "LEFT")
                mTitleLabel.TextColor = ColorOnSurfaceVariant
                mPopup.AddView(mTitleLabel, 24dip, hdrY, mPopupW - 48dip, iTitleH)
                hdrY = hdrY + iTitleH + 4dip
            End If
            If mShowHeadline Then
                Dim headline As Label
                headline.Initialize("")
                headline.Text = FormatHeadline(mSelectedTick)
                headline.TextSize = 32
                headline.SingleLine = True
                Dim headlineView As B4XView = headline
                mHeadlineLabel = headlineView
                mHeadlineLabel.SetTextAlignment("CENTER", "LEFT")
                mHeadlineLabel.TextColor = ColorOnSurfaceVariant
                mPopup.AddView(mHeadlineLabel, 24dip, hdrY, mPopupW - 48dip, iHeadlineH)
                hdrY = hdrY + iHeadlineH
                #If B4A
                Try
                    Dim joH As JavaObject = mHeadlineLabel
                    joH.RunMethod("setIncludeFontPadding", Array(False))
                Catch
                    If B4XDaisyApp.DebugLogs Then Log("B4XDaisyDatePicker.BuildCard: " & LastException.Message)
                End Try
                #End If
            End If
            mHeaderH = hdrY + 16dip
            Dim div As Panel
            div.Initialize("")
            mDivider = div
            mDivider.Color = ColorOutlineVariant
            mPopup.AddView(mDivider, 0, mHeaderH, mPopupW, 1dip)
            mHeaderH = mHeaderH + 1dip
        End If
    End If

    mCalY = mHeaderH
    Dim iCalW As Int = Max(1dip, mPopupW - PAD * 2)
    Dim cal As B4XDaisyCalendar
    cal.Initialize(Me, "calendar")
    mCalendar = cal
    mCalendar.SetHeaderVisible(mShowNavigation)
    mCalendar.SetWeekdaysVisible(mShowWeekdays)
    mCalendar.SetWeekStartsOnMonday(mWeekStartsOnMonday)
    mCalendar.SetOutsideMonthVisible(mShowOutsideMonth)
    mCalendar.SetTodayVisible(mShowToday)
    mCalendar.setBackgroundColor(iSurface)
    mCalendar.setBorderWidth(0)
    mCalendar.SetLimits(mMinTick, mMaxTick)
    mCalendar.SetDate(mSelectedTick)
    mCalH = mCalendar.GetPreferredHeight
    mCalendar.AddToParent(mPopup, mContentX, mCalY, iCalW, mCalH)

    mActionsY = mCalY + mCalH
    If mShowActions Then
        Dim iBtnH As Int = 40dip
        Dim iCancelW As Int = MeasureActionButtonWidth(mCancelText)
        Dim iOkW As Int = MeasureActionButtonWidth(mOkText)
        Dim iGap As Int = 8dip
        Dim iTotalW As Int = iCancelW + iGap + iOkW
        Dim iStartX As Int = mPopupW - PAD - iTotalW
        Dim sJustify As String = mActionsJustify.ToLowerCase.Trim
        If sJustify = "start" Then
            iStartX = PAD
        Else If sJustify = "center" Then
            iStartX = (mPopupW - iTotalW) / 2
        End If
        If iStartX < PAD Then iStartX = PAD
        Dim iBtnY As Int = mActionsY + (ACTIONS_H - iBtnH) / 2

        Dim btnC As B4XDaisyButton
        btnC.Initialize(Me, "cancel")
        mCancelBtn = btnC
        mCancelBtn.Text = mCancelText
        mCancelBtn.Size = mButtonsSize
        mCancelBtn.Shadow = "none"
        ApplyActionButtonVariant(mCancelBtn, mCancelVariant)
        mCancelBtn.AddToParent(mPopup, iStartX, iBtnY, iCancelW, iBtnH)

        Dim btnO As B4XDaisyButton
        btnO.Initialize(Me, "ok")
        mOkBtn = btnO
        mOkBtn.Text = mOkText
        mOkBtn.Size = mButtonsSize
        mOkBtn.Shadow = "none"
        ApplyActionButtonVariant(mOkBtn, mOkVariant)
        mOkBtn.AddToParent(mPopup, iStartX + iCancelW + iGap, iBtnY, iOkW, iBtnH)
        mPopupH = mActionsY + ACTIONS_H
    Else
        mPopupH = mActionsY + 8dip
    End If
End Sub

Private Sub MeasureActionButtonWidth (sCaption As String) As Int
    Dim sText As String = sCaption
    If sText = Null Then sText = ""
    Dim iMeasured As Int = B4XDaisyVariants.MeasureTextWidthSafe(sText, 14, Typeface.DEFAULT_BOLD, 32)
    Return Max(80dip, iMeasured)
End Sub

Private Sub ApplyActionButtonVariant (btnTarget As B4XDaisyButton, sVariant As String)
    Dim sV As String = sVariant.ToLowerCase.Trim
    Select Case sV
        Case "ghost", "outline", "soft", "dash", "link"
            btnTarget.Style = sV
        Case Else
            btnTarget.Style = "solid"
            btnTarget.Variant = sV
    End Select
End Sub

Private Sub ResolveHost (Anchor As B4XView) As B4XView
    Dim current As B4XView = Anchor
    Dim bestHost As B4XView = Anchor
    Do While current.IsInitialized
        Try
            Dim iW As Int = GetSafeWidth(current)
            Dim iH As Int = GetSafeHeight(current)
            If iW > 0 And iH > 0 Then
                Dim sClass As String = GetType(current)
                If sClass.Contains("BALayout") Or sClass.Contains("Panel") Then bestHost = current
            End If
            Dim nextView As B4XView = current.Parent
            If nextView.IsInitialized = False Then Exit
            current = nextView
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyDatePicker.ResolveHost: " & LastException.Message)
            Exit
        End Try
    Loop
    Return bestHost
End Sub

Private Sub GetSafeWidth (vView As B4XView) As Int
    #If B4A
    Try
        Dim w As Int = vView.Width
        If w > 0 Then Return w
        Dim jo As JavaObject = vView
        Return jo.RunMethod("getWidth", Null)
    Catch
        Try
            Dim jo As JavaObject = vView
            Return jo.RunMethod("getWidth", Null)
        Catch
            Return 0
        End Try
    End Try
    #Else
    Return vView.Width
    #End If
End Sub

Private Sub GetSafeHeight (vView As B4XView) As Int
    #If B4A
    Try
        Dim h As Int = vView.Height
        If h > 0 Then Return h
        Dim jo As JavaObject = vView
        Return jo.RunMethod("getHeight", Null)
    Catch
        Try
            Dim jo As JavaObject = vView
            Return jo.RunMethod("getHeight", Null)
        Catch
            Return 0
        End Try
    End Try
    #Else
    Return vView.Height
    #End If
End Sub

Private Sub GetAnchorRect (Anchor As B4XView, Host As B4XView) As Map
    Dim left As Int = 0
    Dim top As Int = 0
    Dim iWidth As Int = GetSafeWidth(Anchor)
    Dim iHeight As Int = GetSafeHeight(Anchor)
    Dim bScreenOk As Boolean = False
    #If B4A
    Try
        Dim joAnchor As JavaObject = Anchor
        Dim aLoc() As Int = joAnchor.RunMethod("getLocationOnScreen", Null)
        Dim joHost As JavaObject = Host
        Dim hLoc() As Int = joHost.RunMethod("getLocationOnScreen", Null)
        left = aLoc(0) - hLoc(0)
        top = aLoc(1) - hLoc(1)
        bScreenOk = True
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyDatePicker.GetAnchorRect: " & LastException.Message)
    End Try
    #End If
    If bScreenOk = False Then
        Dim current As B4XView = Anchor
        Do While current.IsInitialized
            If IsSameView(current, Host) Then Exit
            Try
                left = left + current.Left
                top = top + current.Top
                Dim nextView As B4XView = current.Parent
                If nextView.IsInitialized = False Then Exit
                current = nextView
            Catch
                If B4XDaisyApp.DebugLogs Then Log("B4XDaisyDatePicker.GetAnchorRect: " & LastException.Message)
                Exit
            End Try
        Loop
    End If
    Return CreateMap("left": left, "top": top, "width": iWidth, "height": iHeight)
End Sub

Private Sub IsSameView (vA As B4XView, vB As B4XView) As Boolean
    If vA.IsInitialized = False Or vB.IsInitialized = False Then Return False
    Return vA = vB
End Sub

Private Sub FormatHeadline (Ticks As Long) As String
    Dim sOld As String = DateTime.DateFormat
    Dim sResult As String = ""
    Dim sFmt As String = mHeadlineFormat.Trim
    If sFmt.Length = 0 Then sFmt = "EEE, MMM d"
    Try
        DateTime.DateFormat = sFmt
        sResult = DateTime.Date(Ticks)
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyDatePicker.FormatHeadline: " & LastException.Message)
        sResult = DateTime.Date(Ticks)
    End Try
    DateTime.DateFormat = sOld
    Return sResult
End Sub

Private Sub ColorSurfaceContainer As Int
    If mcBackgroundColor <> 0 Then Return mcBackgroundColor
    Return B4XDaisyVariants.GetTokenColor("--color-base-200", 0xFFE5E8ED)
End Sub

Private Sub ColorPrimary As Int
    Return B4XDaisyVariants.GetTokenColor("--color-primary", 0xFF3F627D)
End Sub

Private Sub ColorOnSurfaceVariant As Int
    Dim iBase As Int = B4XDaisyVariants.GetTokenColor("--color-base-content", 0xFF181C20)
    Return B4XDaisyVariants.Blend(iBase, ColorSurfaceContainer, 0.35)
End Sub

Private Sub ColorOutlineVariant As Int
    Dim iBase As Int = B4XDaisyVariants.GetTokenColor("--color-base-300", 0xFFCAC4D0)
    Return iBase
End Sub

Private Sub RefreshHeadline
    If mHeadlineLabel.IsInitialized = False Then Return
    Dim lTick As Long = mSelectedTick
    If mCalendar.IsInitialized Then lTick = mCalendar.GetDate
    If lTick <= 0 Then lTick = mSelectedTick
    mHeadlineLabel.Text = FormatHeadline(lTick)
End Sub

Private Sub calendar_DateSelected (DateTick As Long)
    mSelectedTick = DateTick
    RefreshHeadline
End Sub

Private Sub calendar_MonthChanged (Year As Int, Month As Int)
    If mCalendar.IsInitialized Then mSelectedTick = mCalendar.GetDate
    RefreshHeadline
End Sub

Private Sub ok_Click (oTag As Object)
    Dim result As Long = mSelectedTick
    If mCalendar.IsInitialized Then result = mCalendar.GetDate
    If mEmbedded = False Then Close
    If mCallback <> Null And xui.SubExists(mCallback, mEventName & "_DateSelected", 1) Then
        CallSub2(mCallback, mEventName & "_DateSelected", result)
    End If
End Sub

Private Sub cancel_Click (oTag As Object)
    If mEmbedded Then
        If mCallback <> Null And xui.SubExists(mCallback, mEventName & "_Cancelled", 0) Then
            CallSub(mCallback, mEventName & "_Cancelled")
        End If
    Else
        Close
    End If
End Sub

Private Sub outside_Click
    Close
End Sub

Private Sub popup_Click
    ' Consume taps inside the card so they do not reach the outside overlay and close the picker.
End Sub

Public Sub setShowHeader (bValue As Boolean)
    mShowHeader = bValue
End Sub

Public Sub getShowHeader As Boolean
    Return mShowHeader
End Sub

Public Sub setShowTitle (bValue As Boolean)
    mShowTitle = bValue
End Sub

Public Sub getShowTitle As Boolean
    Return mShowTitle
End Sub

Public Sub setShowHeadline (bValue As Boolean)
    mShowHeadline = bValue
End Sub

Public Sub getShowHeadline As Boolean
    Return mShowHeadline
End Sub

Public Sub setShowNavigation (bValue As Boolean)
    mShowNavigation = bValue
End Sub

Public Sub getShowNavigation As Boolean
    Return mShowNavigation
End Sub

Public Sub setShowWeekdays (bValue As Boolean)
    mShowWeekdays = bValue
End Sub

Public Sub getShowWeekdays As Boolean
    Return mShowWeekdays
End Sub

Public Sub setShowActions (bValue As Boolean)
    mShowActions = bValue
End Sub

Public Sub getShowActions As Boolean
    Return mShowActions
End Sub

Public Sub setShowOutsideMonth (bValue As Boolean)
    mShowOutsideMonth = bValue
End Sub

Public Sub getShowOutsideMonth As Boolean
    Return mShowOutsideMonth
End Sub

Public Sub setShowToday (bValue As Boolean)
    mShowToday = bValue
End Sub

Public Sub getShowToday As Boolean
    Return mShowToday
End Sub

Public Sub setOkText (sValue As String)
    mOkText = sValue
End Sub

Public Sub getOkText As String
    Return mOkText
End Sub

Public Sub setCancelText (sValue As String)
    mCancelText = sValue
End Sub

Public Sub getCancelText As String
    Return mCancelText
End Sub

Public Sub setOkVariant (sValue As String)
    mOkVariant = sValue
End Sub

Public Sub getOkVariant As String
    Return mOkVariant
End Sub

Public Sub setCancelVariant (sValue As String)
    mCancelVariant = sValue
End Sub

Public Sub getCancelVariant As String
    Return mCancelVariant
End Sub

Public Sub setButtonsSize (sValue As String)
    mButtonsSize = sValue
End Sub

Public Sub getButtonsSize As String
    Return mButtonsSize
End Sub

Public Sub setActionsJustify (sValue As String)
    mActionsJustify = sValue
End Sub

Public Sub getActionsJustify As String
    Return mActionsJustify
End Sub

Public Sub setBackgroundColor (iValue As Int)
    mcBackgroundColor = iValue
    If mCalendar.IsInitialized Then mCalendar.setBackgroundColor(ColorSurfaceContainer)
End Sub

Public Sub getBackgroundColor As Int
    Return mcBackgroundColor
End Sub

Public Sub setWeekStartsOnMonday (bValue As Boolean)
    mWeekStartsOnMonday = bValue
    If mCalendar.IsInitialized Then mCalendar.SetWeekStartsOnMonday(bValue)
End Sub

Public Sub getWeekStartsOnMonday As Boolean
    Return mWeekStartsOnMonday
End Sub

Public Sub setHeadlineFormat (sValue As String)
    mHeadlineFormat = sValue
    RefreshHeadline
End Sub

Public Sub getHeadlineFormat As String
    Return mHeadlineFormat
End Sub

Public Sub setDateFormat (sValue As String)
    mDateFormat = sValue
End Sub

Public Sub getDateFormat As String
    Return mDateFormat
End Sub

Public Sub Close
    If mOpen = False And mOverlay.IsInitialized = False Then Return
    mOpen = False
    If mPopup.IsInitialized Then mPopup.RemoveViewFromParent
    If mOverlay.IsInitialized Then mOverlay.RemoveViewFromParent
    mPopup = Null
    mOverlay = Null
    mCalendar = Null
    mTitleLabel = Null
    mHeadlineLabel = Null
    mDivider = Null
    mCancelBtn = Null
    mOkBtn = Null
End Sub

Public Sub getIsOpen As Boolean
    Return mOpen
End Sub

Public Sub Release
    Close
    mCallback = Null
    mAnchor = Null
    mHost = Null
End Sub
#End Region
