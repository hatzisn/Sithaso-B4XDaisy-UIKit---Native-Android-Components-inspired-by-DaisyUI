B4A=true
Group=Default Group\DaisyUIKit
ModulesStructureVersion=1
Type=Class
Version=14.2
@EndOfDesignText@
#IgnoreWarnings:12,9

#Region Events
    #Event: TimeSelected (Hour As Int, Minute As Int)
    #Event: Cancelled
#End Region

#Region Designer Properties
    #DesignerProperty: Key: InitialHour, DisplayName: Initial Hour, FieldType: Int, DefaultValue: 9, MinRange: 0, MaxRange: 23, Description: Initial hour value (0-23).
    #DesignerProperty: Key: InitialMinute, DisplayName: Initial Minute, FieldType: Int, DefaultValue: 0, MinRange: 0, MaxRange: 59, Description: Initial minute value (0-59).
    #DesignerProperty: Key: Is24Hours, DisplayName: Is 24 Hours, FieldType: Boolean, DefaultValue: True, Description: Use 24-hour clock dial (False = 12-hour AM/PM).
    #DesignerProperty: Key: AmText, DisplayName: AM Label, FieldType: String, DefaultValue: AM, Description: Label shown for AM in 12-hour mode.
    #DesignerProperty: Key: PmText, DisplayName: PM Label, FieldType: String, DefaultValue: PM, Description: Label shown for PM in 12-hour mode.
    #DesignerProperty: Key: SeparatorText, DisplayName: Separator Text, FieldType: String, DefaultValue: :, Description: Separator character between hour and minute fields.
    #DesignerProperty: Key: ShowActions, DisplayName: Show Actions, FieldType: Boolean, DefaultValue: True, Description: Show bottom Cancel and OK buttons.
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
    Private mAnchor, mHost, mOverlay, mPopup As B4XView
    Private mHourField, mMinuteField, mHourLabel, mMinuteLabel, mSeparator As B4XView
    Private mAmBtn, mPmBtn, mAmLabel, mPmLabel As B4XView
    Private mDial As B4XView
    Private mCancelBtn, mDoneBtn As B4XDaisyButton
    Private mCanvas As B4XCanvas
    Private mOpen, mEmbedded, mIs24Hours, mSelectingMinute As Boolean
    Private mShowActions As Boolean = True
    Private mVisible As Boolean = True
    Private mRounded As String = "rounded-box"
    Private mcBackgroundColor As Int = 0
    Private mOkText As String = "OK"
    Private mCancelText As String = "Cancel"
    Private mOkVariant As String = "primary"
    Private mCancelVariant As String = "ghost"
    Private mButtonsSize As String = "md"
    Private mActionsJustify As String = "end"
    Private mAmText As String = "AM"
    Private mPmText As String = "PM"
    Private mSeparatorText As String = ":"
    Private mPressing, mDragged As Boolean
    Private mDownX, mDownY As Float
    Private mHour As Int
    Private mMinute As Int
    Private mContentW As Int
    Private mCardW As Int
    Private mCardH As Int
    Private Const PAD As Int = 12dip
    Private Const FIELD_W As Int = 100dip
    Private Const FIELD_W_24H As Int = 132dip
    Private Const FIELD_H As Int = 120dip
    Private Const SEP_W As Int = 16dip
    Private Const PERIOD_W As Int = 56dip
    Private Const PERIOD_GAP As Int = 8dip
    Private Const PERIOD_FIELD_GAP As Int = 16dip
    Private Const DISPLAY_GAP As Int = 12dip
    Private Const DIAL_SIZE As Int = 256dip
    Private Const ACTIONS_H As Int = 56dip
    Private Const DIAL_RADIUS_OUTER As Int = 101dip
    Private Const DIAL_RADIUS_INNER As Int = 69dip
    Private Const DIAL_HANDLE_RADIUS As Int = 24dip
    Private Const DIAL_CENTER_RADIUS As Int = 4dip
    Private Const DIAL_MAX_DISTANCE As Int = 74dip
End Sub

Public Sub Initialize (Callback As Object, EventName As String)
    mCallback = Callback
    mEventName = EventName
End Sub

''' <summary>Opens an anchored Material 3 Expressive clock dial initialized to the supplied time.</summary>
Public Sub Open (Anchor As B4XView, InitialHour As Int, InitialMinute As Int, Is24Hours As Boolean)
    If mOpen Or Anchor.IsInitialized = False Then Return
    mAnchor = Anchor
    mHour = Max(0, Min(23, InitialHour))
    mMinute = Max(0, Min(59, InitialMinute))
    mIs24Hours = Is24Hours
    mSelectingMinute = False
    mHost = ResolveHost(Anchor)
    If mHost.IsInitialized = False Then Return
    BuildPopup
    mOpen = True
    RefreshAll
End Sub

''' <summary>Designer entry point for placing B4XDaisyTimePicker directly in the Abstract Designer.</summary>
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
    mSelectingMinute = False
    ComputeMetrics
    Dim iCardW As Int = GetSafeWidth(mBase)
    If iCardW <= 0 Then iCardW = mCardW
    BuildCard(iCardW, False)
    Dim iBaseH As Int = GetSafeHeight(mBase)
    Dim iFinalH As Int = mCardH
    If iBaseH > 0 Then iFinalH = iBaseH
    mBase.AddView(mPopup, 0, 0, iCardW, iFinalH)
    mOpen = True
    RefreshAll
End Sub

Private Sub ApplyDesignerProps (mProps As Map)
    If mProps.IsInitialized = False Then Return
    mHour = Max(0, Min(23, B4XDaisyVariants.GetPropInt(mProps, "InitialHour", 9)))
    mMinute = Max(0, Min(59, B4XDaisyVariants.GetPropInt(mProps, "InitialMinute", 0)))
    mIs24Hours = B4XDaisyVariants.GetPropBool(mProps, "Is24Hours", True)
    mAmText = B4XDaisyVariants.GetPropString(mProps, "AmText", mAmText)
    mPmText = B4XDaisyVariants.GetPropString(mProps, "PmText", mPmText)
    mSeparatorText = B4XDaisyVariants.GetPropString(mProps, "SeparatorText", mSeparatorText)
    mShowActions = B4XDaisyVariants.GetPropBool(mProps, "ShowActions", mShowActions)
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

Public Sub Base_Resize (dWidth As Double, dHeight As Double)
    If mEmbedded = False Or mBase.IsInitialized = False Then Return
    Dim iW As Int = dWidth
    If iW <= 0 Then Return
    If mPopup.IsInitialized Then mPopup.RemoveViewFromParent
    ComputeMetrics
    BuildCard(iW, False)
    Dim iFinalH As Int = mCardH
    If dHeight > 0 Then iFinalH = dHeight
    mBase.AddView(mPopup, 0, 0, iW, iFinalH)
    RefreshAll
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

Public Sub setIs24Hours (bValue As Boolean)
    mIs24Hours = bValue
    If mOpen Then RefreshAll
End Sub

Public Sub getIs24Hours As Boolean
    Return mIs24Hours
End Sub

Public Sub setRounded (sValue As String)
    mRounded = sValue
End Sub

Public Sub getRounded As String
    Return mRounded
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
End Sub

Public Sub getBackgroundColor As Int
    Return mcBackgroundColor
End Sub

Public Sub setAmText (sValue As String)
    mAmText = sValue
End Sub

Public Sub getAmText As String
    Return mAmText
End Sub

Public Sub setPmText (sValue As String)
    mPmText = sValue
End Sub

Public Sub getPmText As String
    Return mPmText
End Sub

Public Sub setSeparatorText (sValue As String)
    mSeparatorText = sValue
End Sub

Public Sub getSeparatorText As String
    Return mSeparatorText
End Sub

''' <summary>Embeds the Material 3 Expressive clock dial time picker directly inside a host container (e.g., a sheet modal).</summary>
Public Sub AddToParent (vParent As B4XView, iLeft As Int, iTop As Int, iWidth As Int, iHeight As Int, iInitialHour As Int, iInitialMinute As Int, bIs24Hours As Boolean)
    If vParent.IsInitialized = False Then Return
    If mPopup.IsInitialized Then mPopup.RemoveViewFromParent
    mAnchor = Null
    mOverlay = Null
    mHost = vParent
    mEmbedded = True
    mHour = Max(0, Min(23, iInitialHour))
    mMinute = Max(0, Min(59, iInitialMinute))
    mIs24Hours = bIs24Hours
    mSelectingMinute = False
    ComputeMetrics
    Dim iCardW As Int = iWidth
    If iCardW <= 0 Then iCardW = mCardW
    BuildCard(iCardW, False)
    Dim iFinalH As Int = mCardH
    If iHeight > 0 Then iFinalH = iHeight
    vParent.AddView(mPopup, iLeft, iTop, iCardW, iFinalH)
    mOpen = True
    RefreshAll
End Sub

''' <summary>Returns the computed height of the time picker card.</summary>
Public Sub GetPreferredHeight As Int
    Return mCardH
End Sub

''' <summary>Returns the currently selected hour (0..23).</summary>
Public Sub GetHour As Int
    Return mHour
End Sub

''' <summary>Returns the currently selected minute (0..59).</summary>
Public Sub GetMinute As Int
    Return mMinute
End Sub

''' <summary>Updates the selected hour and minute and refreshes the clock display.</summary>
Public Sub SetTime (iHour As Int, iMinute As Int)
    mHour = Max(0, Min(23, iHour))
    mMinute = Max(0, Min(59, iMinute))
    RefreshAll
End Sub

Public Sub setShowActions (bValue As Boolean)
    mShowActions = bValue
End Sub

Public Sub getShowActions As Boolean
    Return mShowActions
End Sub

Private Sub ComputeMetrics
    If mIs24Hours Then
        mContentW = FIELD_W_24H * 2 + SEP_W
    Else
        mContentW = FIELD_W * 2 + SEP_W + PERIOD_FIELD_GAP + PERIOD_W
    End If
    mCardW = mContentW + PAD * 2
    If mShowActions Then
        mCardH = PAD + FIELD_H + DISPLAY_GAP + DIAL_SIZE + DISPLAY_GAP + ACTIONS_H + PAD
    Else
        mCardH = PAD + FIELD_H + DISPLAY_GAP + DIAL_SIZE + PAD
    End If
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

    ComputeMetrics
    Dim rect As Map = GetAnchorRect(mAnchor, mHost)
    Dim iAnchorW As Int = rect.Get("width")
    Dim iAnchorTop As Int = rect.Get("top")
    Dim iAnchorH As Int = rect.Get("height")
    Dim popupW As Int = Min(mCardW, Max(240dip, hostW - 8dip))
    If iAnchorW >= 240dip Then popupW = Min(iAnchorW, hostW - 8dip)
    Dim popupH As Int = mCardH
    BuildCard(popupW, True)

    Dim left As Int = rect.Get("left")
    If left + popupW > hostW - 4dip Then left = hostW - popupW - 4dip
    If left < 4dip Then left = 4dip
    Dim iBelow As Int = iAnchorTop + iAnchorH + 2dip
    Dim iSpaceBelow As Int = (hostH - 4dip) - iBelow
    Dim iSpaceAbove As Int = (iAnchorTop - 2dip) - 4dip
    Dim top As Int = iBelow
    If iSpaceBelow >= popupH Then
        top = iBelow
    Else If iSpaceAbove >= popupH Or iSpaceAbove > iSpaceBelow Then
        top = iAnchorTop - popupH - 2dip
    Else
        top = hostH - popupH - 4dip
    End If
    If top < 4dip Then top = 4dip
    mOverlay.AddView(mPopup, left, top, popupW, popupH)

    B4XDaisyVariants.DisableClippingRecursive(mHost)
    If mAnchor.IsInitialized Then B4XDaisyVariants.DisableClippingRecursive(mAnchor)
End Sub

Private Sub BuildCard (iPopupW As Int, bElevated As Boolean)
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

    Dim contentX As Int = Max(0, (iPopupW - mContentW) / 2)
    Dim displayY As Int = PAD
    Dim hourX As Int = contentX
    Dim hourW As Int = FIELD_W
    If mIs24Hours Then hourW = FIELD_W_24H
    Dim sepX As Int = hourX + hourW
    Dim minuteX As Int = sepX + SEP_W
    Dim minuteW As Int = hourW

    mHourField = CreateTimeField("hourfield", hourX, displayY, hourW, FIELD_H)
    mHourLabel = CreateTimeLabel("hourfield", mHourField, hourW, FIELD_H)
    mMinuteField = CreateTimeField("minutefield", minuteX, displayY, minuteW, FIELD_H)
    mMinuteLabel = CreateTimeLabel("minutefield", mMinuteField, minuteW, FIELD_H)

    Dim colon As Label
    colon.Initialize("")
    colon.Text = mSeparatorText
    colon.TextSize = 57
    Dim colonView As B4XView = colon
    mSeparator = colonView
    mSeparator.SetTextAlignment("CENTER", "CENTER")
    mSeparator.TextColor = ColorOnSurface
    mPopup.AddView(mSeparator, sepX, displayY - 4dip, SEP_W, FIELD_H)

    If mIs24Hours = False Then
        Dim periodX As Int = minuteX + minuteW + PERIOD_FIELD_GAP
        Dim btnH As Int = (FIELD_H - PERIOD_GAP) / 2
        mAmBtn = CreatePeriodButton("am", periodX, displayY, PERIOD_W, btnH)
        mAmLabel = CreatePeriodLabel("am", mAmBtn, PERIOD_W, btnH, mAmText)
        mPmBtn = CreatePeriodButton("pm", periodX, displayY + btnH + PERIOD_GAP, PERIOD_W, btnH)
        mPmLabel = CreatePeriodLabel("pm", mPmBtn, PERIOD_W, btnH, mPmText)
    End If

    Dim dialY As Int = displayY + FIELD_H + DISPLAY_GAP
    Dim dialPanel As Panel
    dialPanel.Initialize("face")
    mDial = dialPanel
    mDial.Color = xui.Color_Transparent
    mPopup.AddView(mDial, (iPopupW - DIAL_SIZE) / 2, dialY, DIAL_SIZE, DIAL_SIZE)
    Dim cvs As B4XCanvas
    cvs.Initialize(mDial)
    mCanvas = cvs

    If mShowActions Then
        Dim iActionsY As Int = dialY + DIAL_SIZE + DISPLAY_GAP
        Dim iBtnH As Int = 40dip
        Dim iCancelW As Int = MeasureActionButtonWidth(mCancelText)
        Dim iOkW As Int = MeasureActionButtonWidth(mOkText)
        Dim iGap As Int = 8dip
        Dim iTotalW As Int = iCancelW + iGap + iOkW
        Dim iStartX As Int = iPopupW - PAD - iTotalW
        Dim sJustify As String = mActionsJustify.ToLowerCase.Trim
        If sJustify = "start" Then
            iStartX = PAD
        Else If sJustify = "center" Then
            iStartX = (iPopupW - iTotalW) / 2
        End If
        If iStartX < PAD Then iStartX = PAD
        Dim iBtnY As Int = iActionsY + (ACTIONS_H - iBtnH) / 2

        Dim btnC As B4XDaisyButton
        btnC.Initialize(Me, "cancel")
        mCancelBtn = btnC
        mCancelBtn.Text = mCancelText
        mCancelBtn.Size = mButtonsSize
        mCancelBtn.Shadow = "none"
        ApplyActionButtonVariant(mCancelBtn, mCancelVariant)
        mCancelBtn.AddToParent(mPopup, iStartX, iBtnY, iCancelW, iBtnH)

        Dim btnO As B4XDaisyButton
        btnO.Initialize(Me, "done")
        mDoneBtn = btnO
        mDoneBtn.Text = mOkText
        mDoneBtn.Size = mButtonsSize
        mDoneBtn.Shadow = "none"
        ApplyActionButtonVariant(mDoneBtn, mOkVariant)
        mDoneBtn.AddToParent(mPopup, iStartX + iCancelW + iGap, iBtnY, iOkW, iBtnH)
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

Private Sub CreateTimeField (sEvent As String, iLeft As Int, iTop As Int, iWidth As Int, iHeight As Int) As B4XView
    Dim p As Panel
    p.Initialize(sEvent)
    Dim field As B4XView = p
    mPopup.AddView(field, iLeft, iTop, iWidth, iHeight)
    Return field
End Sub

Private Sub CreateTimeLabel (sEvent As String, vParent As B4XView, iWidth As Int, iHeight As Int) As B4XView
    Dim lbl As Label
    lbl.Initialize(sEvent)
    lbl.TextSize = 57
    lbl.SingleLine = True
    Dim v As B4XView = lbl
    v.SetTextAlignment("CENTER", "CENTER")
    vParent.AddView(v, 0, 0, iWidth, iHeight)
    #If B4A
    Try
        Dim jo As JavaObject = v
        jo.RunMethod("setIncludeFontPadding", Array(False))
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyTimePicker.CreateTimeLabel: " & LastException.Message)
    End Try
    #End If
    Return v
End Sub

Private Sub CreatePeriodButton (sEvent As String, iLeft As Int, iTop As Int, iWidth As Int, iHeight As Int) As B4XView
    Dim p As Panel
    p.Initialize(sEvent)
    Dim btn As B4XView = p
    mPopup.AddView(btn, iLeft, iTop, iWidth, iHeight)
    Return btn
End Sub

Private Sub CreatePeriodLabel (sEvent As String, vParent As B4XView, iWidth As Int, iHeight As Int, sText As String) As B4XView
    Dim lbl As Label
    lbl.Initialize(sEvent)
    lbl.Text = sText
    lbl.TextSize = 16
    lbl.SingleLine = True
    Dim v As B4XView = lbl
    v.SetTextAlignment("CENTER", "CENTER")
    vParent.AddView(v, 0, 0, iWidth, iHeight)
    Return v
End Sub

Private Sub RefreshAll
    If mPopup.IsInitialized = False Then Return
    RefreshFields
    RefreshPeriod
    DrawDial
End Sub

Private Sub RefreshFields
    If mIs24Hours Then
        mHourLabel.Text = NumberFormat(mHour, 2, 0)
    Else
        Dim h As Int = mHour Mod 12
        If h = 0 Then h = 12
        mHourLabel.Text = NumberFormat(h, 2, 0)
    End If
    mMinuteLabel.Text = NumberFormat(mMinute, 2, 0)
    If mSelectingMinute Then
        StyleField(mHourField, mHourLabel, False)
        StyleField(mMinuteField, mMinuteLabel, True)
    Else
        StyleField(mHourField, mHourLabel, True)
        StyleField(mMinuteField, mMinuteLabel, False)
    End If
End Sub

Private Sub StyleField (vField As B4XView, vLabel As B4XView, bSelected As Boolean)
    If vField.IsInitialized = False Then Return
    Dim iBg As Int = ColorSurfaceLowest
    Dim iFieldR As Int = B4XDaisyVariants.ResolveRoundedDip(mRounded, 16dip)
    If bSelected Then
        vField.SetColorAndBorder(iBg, 2dip, ColorPrimary, iFieldR)
        vLabel.TextColor = ColorPrimary
    Else
        vField.SetColorAndBorder(iBg, 1dip, iBg, iFieldR)
        vLabel.TextColor = ColorOnSurface
    End If
End Sub

Private Sub RefreshPeriod
    If mIs24Hours Then Return
    If mAmBtn.IsInitialized = False Then Return
    Dim bPm As Boolean = mHour >= 12
    StylePeriodButton(mAmBtn, mAmLabel, bPm = False)
    StylePeriodButton(mPmBtn, mPmLabel, bPm)
End Sub

Private Sub StylePeriodButton (vBtn As B4XView, vLabel As B4XView, bSelected As Boolean)
    If vBtn.IsInitialized = False Then Return
    If bSelected Then
        Dim iSelBg As Int = ColorPrimaryContainer
        vBtn.SetColorAndBorder(iSelBg, 1dip, iSelBg, 12dip)
        vLabel.TextColor = ColorOnPrimaryContainer
        vLabel.As(Label).Typeface = Typeface.DEFAULT_BOLD
    Else
        Dim iUnBg As Int = ColorSurfaceLowest
        vBtn.SetColorAndBorder(iUnBg, 1dip, iUnBg, 28dip)
        vLabel.TextColor = ColorOnSurfaceVariant
        vLabel.As(Label).Typeface = Typeface.DEFAULT
    End If
End Sub

Private Sub DrawDial
    If mDial.IsInitialized = False Then Return
    mCanvas.ClearRect(mCanvas.TargetRect)
    Dim cx As Float = mDial.Width / 2
    Dim cy As Float = mDial.Height / 2
    Dim rFace As Float = Min(cx, cy)
    Dim fScale As Float = (rFace * 2) / DIAL_SIZE
    mCanvas.DrawCircle(cx, cy, rFace, ColorSurfaceLowest, True, 1dip)
    Dim rOuter As Float = DIAL_RADIUS_OUTER * fScale
    Dim rInner As Float = DIAL_RADIUS_INNER * fScale
    Dim rHandle As Float = DIAL_HANDLE_RADIUS * fScale
    Dim rCenter As Float = DIAL_CENTER_RADIUS * fScale
    Dim iPrimary As Int = ColorPrimary
    Dim dAngle As Double
    Dim dRadius As Float
    If mSelectingMinute Then
        dAngle = mMinute * 6
        dRadius = rOuter
    Else
        dAngle = (mHour Mod 12) * 30
        If mIs24Hours And mHour >= 12 Then
            dRadius = rInner
        Else
            dRadius = rOuter
        End If
    End If
    Dim rad As Double = dAngle * cPI / 180
    Dim sx As Float = cx + Sin(rad) * dRadius
    Dim sy As Float = cy - Cos(rad) * dRadius
    mCanvas.DrawLine(cx, cy, sx, sy, iPrimary, 2dip)
    mCanvas.DrawCircle(cx, cy, rCenter, iPrimary, True, 1dip)
    mCanvas.DrawCircle(sx, sy, rHandle, iPrimary, True, 1dip)

    Dim fnt As B4XFont = xui.CreateDefaultFont(16)
    Dim iSelText As Int = ColorOnPrimary
    Dim iUnselText As Int = ColorOnSurface
    If mIs24Hours And mSelectingMinute = False Then
        For i = 0 To 11
            Dim ang As Double = i * 30 * cPI / 180
            Dim xO As Float = cx + Sin(ang) * rOuter
            Dim yO As Float = cy - Cos(ang) * rOuter
            DrawDialLabel(NumberFormat(i, 2, 0), xO, yO, fnt, i = mHour, iSelText, iUnselText)
            Dim xI As Float = cx + Sin(ang) * rInner
            Dim yI As Float = cy - Cos(ang) * rInner
            If i = mHour Then
                mCanvas.DrawCircle(xI, yI, 15dip * fScale, ColorSurfaceLowest, True, 0)
            End If
            DrawDialLabel(NumberFormat(i + 12, 1, 0), xI, yI, fnt, (i + 12) = mHour, iSelText, iUnselText)
        Next
    Else
        For i = 0 To 11
            Dim ang As Double = i * 30 * cPI / 180
            Dim xP As Float = cx + Sin(ang) * rOuter
            Dim yP As Float = cy - Cos(ang) * rOuter
            Dim sText As String
            Dim bSel As Boolean
            If mSelectingMinute Then
                Dim v As Int = i * 5
                sText = NumberFormat(v, 2, 0)
                Dim closest As Int = (Round(mMinute / 5) * 5) Mod 60
                bSel = (closest = v)
            Else
                Dim h As Int = i
                If h = 0 Then h = 12
                sText = "" & h
                Dim hd As Int = mHour Mod 12
                If hd = 0 Then hd = 12
                bSel = (hd = h)
            End If
            DrawDialLabel(sText, xP, yP, fnt, bSel, iSelText, iUnselText)
        Next
    End If
    mCanvas.Invalidate
End Sub

Private Sub DrawDialLabel (sText As String, x As Float, y As Float, fnt As B4XFont, bSelected As Boolean, iSel As Int, iUnsel As Int)
    Dim r As B4XRect = mCanvas.MeasureText(sText, fnt)
    Dim ty As Float = y - (r.Top + r.Bottom) / 2
    Dim iColor As Int = iUnsel
    If bSelected Then iColor = iSel
    mCanvas.DrawText(sText, x, ty, fnt, iColor, "CENTER")
End Sub

Private Sub hourfield_Click
    mSelectingMinute = False
    RefreshAll
End Sub

Private Sub minutefield_Click
    mSelectingMinute = True
    RefreshAll
End Sub

Private Sub am_Click
    mHour = mHour Mod 12
    RefreshAll
End Sub

Private Sub pm_Click
    mHour = (mHour Mod 12) + 12
    RefreshAll
End Sub

#If B4A
Private Sub DisallowParentIntercept (Action As Int)
    If Action = 0 Or Action = 2 Then
        Dim current As JavaObject = mDial
        Do While current.IsInitialized
            Dim parentView As JavaObject
            Try
                parentView = current.RunMethod("getParent", Null)
            Catch
                Exit
            End Try
            If parentView.IsInitialized = False Then Exit
            Try
                parentView.RunMethod("requestDisallowInterceptTouchEvent", Array(True))
            Catch
            End Try
            Try
                Dim parentClass As String = GetType(parentView)
                If parentClass.Contains("ViewRootImpl") Then Exit
            Catch
                Exit
            End Try
            current = parentView
        Loop
    End If
End Sub
#End If

Private Sub face_Touch (Action As Int, X As Float, Y As Float)
    If mDial.IsInitialized = False Then Return
    #If B4A
    DisallowParentIntercept(Action)
    #End If
    If Action = mDial.TOUCH_ACTION_DOWN Then
        mPressing = True
        mDragged = False
        mDownX = X
        mDownY = Y
    Else If Action = mDial.TOUCH_ACTION_MOVE Then
        If mPressing = False Then Return
        If Abs(X - mDownX) > 4dip Or Abs(Y - mDownY) > 4dip Then mDragged = True
        If mDragged Then ApplyDialTouch(X, Y, False)
    Else If Action = mDial.TOUCH_ACTION_UP Then
        If mPressing = False Then Return
        mPressing = False
        ApplyDialTouch(X, Y, Not(mDragged))
        If mSelectingMinute = False Then mSelectingMinute = True
        RefreshAll
    Else
        mPressing = False
    End If
End Sub

Private Sub ApplyDialTouch (X As Float, Y As Float, bSnap As Boolean)
    Dim cx As Float = mDial.Width / 2
    Dim cy As Float = mDial.Height / 2
    Dim fScale As Float = mDial.Width / DIAL_SIZE
    Dim ang As Double = ATan2(X - cx, cy - Y) * 180 / cPI
    If ang < 0 Then ang = ang + 360
    If mSelectingMinute Then
        Dim m As Int
        If bSnap Then
            m = (Round(ang / 30) * 5) Mod 60
        Else
            m = Round(ang / 6) Mod 60
        End If
        If m < 0 Then m = m + 60
        mMinute = m
    Else
        Dim idx As Int = Round(ang / 30) Mod 12
        If idx < 0 Then idx = idx + 12
        If mIs24Hours Then
            Dim dx As Float = X - cx
            Dim dy As Float = Y - cy
            Dim dist As Double = Sqrt(dx * dx + dy * dy)
            If dist < (DIAL_MAX_DISTANCE * fScale) Then
                mHour = idx + 12
            Else
                mHour = idx
            End If
        Else
            If mHour >= 12 Then
                mHour = idx + 12
            Else
                mHour = idx
            End If
        End If
    End If
    RefreshAll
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

Private Sub done_Click (oTag As Object)
    Dim hour As Int = mHour
    Dim minute As Int = mMinute
    If mEmbedded = False Then Close
    If mCallback <> Null And xui.SubExists(mCallback, mEventName & "_TimeSelected", 2) Then
        CallSub3(mCallback, mEventName & "_TimeSelected", hour, minute)
    End If
End Sub

Private Sub outside_Click
    Close
End Sub

Private Sub popup_Click
    ' Consume taps inside the card so they do not reach the outside overlay and close the picker.
End Sub

Public Sub Close
    If mOpen = False And mOverlay.IsInitialized = False Then Return
    mOpen = False
    mPressing = False
    If mPopup.IsInitialized Then mPopup.RemoveViewFromParent
    If mOverlay.IsInitialized Then mOverlay.RemoveViewFromParent
    mPopup = Null
    mOverlay = Null
    mDial = Null
    mCanvas = Null
    mHourField = Null
    mMinuteField = Null
    mHourLabel = Null
    mMinuteLabel = Null
    mSeparator = Null
    mAmBtn = Null
    mPmBtn = Null
    mAmLabel = Null
    mPmLabel = Null
    mCancelBtn = Null
    mDoneBtn = Null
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
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyTimePicker.ResolveHost: " & LastException.Message)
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
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyTimePicker.GetAnchorRect: " & LastException.Message)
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
                If B4XDaisyApp.DebugLogs Then Log("B4XDaisyTimePicker.GetAnchorRect: " & LastException.Message)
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

Private Sub ColorSurfaceContainer As Int
    If mcBackgroundColor <> 0 Then Return mcBackgroundColor
    Return B4XDaisyVariants.GetTokenColor("--color-base-200", 0xFFEBEEF3)
End Sub

Private Sub ColorSurfaceLowest As Int
    Return B4XDaisyVariants.GetTokenColor("--color-base-100", 0xFFFFFFFF)
End Sub

Private Sub ColorPrimary As Int
    Return B4XDaisyVariants.GetTokenColor("--color-primary", 0xFF3F627D)
End Sub

Private Sub ColorOnPrimary As Int
    Return B4XDaisyVariants.GetTokenColor("--color-primary-content", 0xFFFFFFFF)
End Sub

Private Sub ColorOnSurface As Int
    Return B4XDaisyVariants.GetTokenColor("--color-base-content", 0xFF181C20)
End Sub

Private Sub ColorOnSurfaceVariant As Int
    Return B4XDaisyVariants.Blend(ColorOnSurface, ColorSurfaceLowest, 0.35)
End Sub

Private Sub ColorPrimaryContainer As Int
    Return B4XDaisyVariants.Blend(ColorPrimary, ColorSurfaceLowest, 0.78)
End Sub

Private Sub ColorOnPrimaryContainer As Int
    Dim iSurface As Int = ColorSurfaceLowest
    Dim iLum As Int = (Bit.And(Bit.ShiftRight(iSurface, 16), 0xFF) * 299 + Bit.And(Bit.ShiftRight(iSurface, 8), 0xFF) * 587 + Bit.And(iSurface, 0xFF) * 114) / 1000
    If iLum < 128 Then Return B4XDaisyVariants.Blend(ColorPrimary, 0xFFFFFFFF, 0.25)
    Return B4XDaisyVariants.Blend(ColorPrimary, 0xFF000000, 0.3)
End Sub
#End Region
