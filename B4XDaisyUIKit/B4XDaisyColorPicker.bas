B4A=true
Group=Default Group\DaisyUIKit
ModulesStructureVersion=1
Type=Class
Version=14.2
@EndOfDesignText@
#IgnoreWarnings:12,9

#Region Events
    #Event: ColorSelected (Color As Int, Hex As String)
    #Event: Cancelled
#End Region

#Region Designer Properties
    #DesignerProperty: Key: InitialColor, DisplayName: Initial Color, FieldType: Color, DefaultValue: 0xFF4F46E5, Description: Initial selected color.
    #DesignerProperty: Key: TitleText, DisplayName: Title Text, FieldType: String, DefaultValue: Select color, Description: Header title text displayed above the color wheel.
    #DesignerProperty: Key: ShowHeader, DisplayName: Show Header, FieldType: Boolean, DefaultValue: True, Description: Show header row with title and hex readout.
    #DesignerProperty: Key: ShowActions, DisplayName: Show Actions, FieldType: Boolean, DefaultValue: True, Description: Show bottom Cancel and OK buttons.
    #DesignerProperty: Key: WheelThickness, DisplayName: Wheel Thickness, FieldType: Int, DefaultValue: 20, Description: Hue ring thickness in dip.
    #DesignerProperty: Key: HandleSize, DisplayName: Handle Size, FieldType: Int, DefaultValue: 20, Description: Draggable knob diameter in dip.
    #DesignerProperty: Key: ShowColorIndicator, DisplayName: Show Color Indicator, FieldType: Boolean, DefaultValue: True, Description: Show selected color preview inside the wheel.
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
    Private mAnchor, mHost, mOverlay, mPopup, mTitleLabel, mHexLabel As B4XView
    Private mCancelBtn, mOkBtn As B4XDaisyButton
    Private mWheel As B4XDaisyColorWheel
    Private mOpen As Boolean
    Private mEmbedded As Boolean
    Private mVisible As Boolean = True
    Private mSelectedColor As Int
    Private mPopupH As Int
    Private mTitleText As String = "Select color"
    Private mShowHeader As Boolean = True
    Private mShowActions As Boolean = True
    Private mWheelThicknessDip As Int = 20
    Private mHandleSizeDip As Int = 20
    Private mShowColorIndicator As Boolean = True
    Private mRounded As String = "rounded-box"
    Private mcBackgroundColor As Int = 0
    Private mOkText As String = "OK"
    Private mCancelText As String = "Cancel"
    Private mOkVariant As String = "primary"
    Private mCancelVariant As String = "ghost"
    Private mButtonsSize As String = "md"
    Private mActionsJustify As String = "end"
    Private Const PAD As Int = 12dip
    Private Const POPUP_W As Int = 320dip
    Private Const HEADER_H As Int = 20dip
    Private Const WHEEL_W As Int = 200dip
    Private Const WHEEL_H As Int = 232dip
    Private Const ACTIONS_H As Int = 56dip
End Sub

Public Sub Initialize (Callback As Object, EventName As String)
    mCallback = Callback
    mEventName = EventName
End Sub

''' <summary>Opens a color wheel popup anchored to the supplied input.</summary>
Public Sub Open (Anchor As B4XView, InitialColor As Int)
    If mOpen Or Anchor.IsInitialized = False Then Return
    mAnchor = Anchor
    mSelectedColor = InitialColor
    If mSelectedColor = 0 Then mSelectedColor = xui.Color_Black
    mHost = ResolveHost(Anchor)
    If mHost.IsInitialized = False Then Return
    BuildPopup
    mOpen = True
End Sub

''' <summary>Designer entry point for placing B4XDaisyColorPicker directly in the Abstract Designer.</summary>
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
    If mSelectedColor = 0 Then mSelectedColor = xui.Color_Black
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
    mSelectedColor = B4XDaisyVariants.GetPropColor(mProps, "InitialColor", 0xFF4F46E5)
    mTitleText = B4XDaisyVariants.GetPropString(mProps, "TitleText", mTitleText)
    mShowHeader = B4XDaisyVariants.GetPropBool(mProps, "ShowHeader", mShowHeader)
    mShowActions = B4XDaisyVariants.GetPropBool(mProps, "ShowActions", mShowActions)
    mWheelThicknessDip = Max(4, B4XDaisyVariants.GetPropInt(mProps, "WheelThickness", mWheelThicknessDip))
    mHandleSizeDip = Max(8, B4XDaisyVariants.GetPropInt(mProps, "HandleSize", mHandleSizeDip))
    mShowColorIndicator = B4XDaisyVariants.GetPropBool(mProps, "ShowColorIndicator", mShowColorIndicator)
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

Public Sub setShowHeader (bValue As Boolean)
    mShowHeader = bValue
End Sub

Public Sub getShowHeader As Boolean
    Return mShowHeader
End Sub

Public Sub setShowActions (bValue As Boolean)
    mShowActions = bValue
End Sub

Public Sub getShowActions As Boolean
    Return mShowActions
End Sub

Public Sub setWheelThickness (iValue As Int)
    mWheelThicknessDip = Max(4, iValue)
    If mWheel.IsInitialized Then mWheel.setWheelThickness(mWheelThicknessDip * 1dip)
End Sub

Public Sub getWheelThickness As Int
    Return mWheelThicknessDip
End Sub

Public Sub setHandleSize (iValue As Int)
    mHandleSizeDip = Max(8, iValue)
    If mWheel.IsInitialized Then mWheel.setHandleSize(mHandleSizeDip * 1dip)
End Sub

Public Sub getHandleSize As Int
    Return mHandleSizeDip
End Sub

Public Sub setShowColorIndicator (bValue As Boolean)
    mShowColorIndicator = bValue
    If mWheel.IsInitialized Then mWheel.setShowColorIndicator(mShowColorIndicator)
End Sub

Public Sub getShowColorIndicator As Boolean
    Return mShowColorIndicator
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

''' <summary>Embeds the color picker directly inside a host container (e.g., a sheet modal).</summary>
Public Sub AddToParent (vParent As B4XView, iLeft As Int, iTop As Int, iWidth As Int, iHeight As Int, iInitialColor As Int)
    If vParent.IsInitialized = False Then Return
    If mPopup.IsInitialized Then mPopup.RemoveViewFromParent
    mAnchor = Null
    mOverlay = Null
    mHost = vParent
    mEmbedded = True
    mSelectedColor = iInitialColor
    If mSelectedColor = 0 Then mSelectedColor = xui.Color_Black
    Dim iCardW As Int = iWidth
    If iCardW <= 0 Then iCardW = Min(POPUP_W, Max(240dip, GetSafeWidth(vParent)))
    BuildCard(iCardW, False)
    Dim iFinalH As Int = mPopupH
    If iHeight > 0 Then iFinalH = iHeight
    vParent.AddView(mPopup, iLeft, iTop, iCardW, iFinalH)
    mOpen = True
End Sub

''' <summary>Returns the computed height of the color picker card.</summary>
Public Sub GetPreferredHeight As Int
    Return mPopupH
End Sub

''' <summary>Returns the currently selected color.</summary>
Public Sub GetColor As Int
    Return mSelectedColor
End Sub

''' <summary>Updates the selected color and refreshes the wheel and hex label.</summary>
Public Sub SetColor (iColor As Int)
    mSelectedColor = iColor
    If mWheel.IsInitialized Then mWheel.setColor(iColor)
    If mHexLabel.IsInitialized Then mHexLabel.Text = ColorToHex(mSelectedColor)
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
    Dim popupW As Int = Min(iCap, Max(200dip, hostW - 8dip))
    If iAnchorW >= 240dip Then popupW = Min(iAnchorW, hostW - 8dip)
    BuildCard(popupW, True)
    Dim popupH As Int = mPopupH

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
    Dim iWheelY As Int = PAD
    If mShowHeader Then iWheelY = PAD + HEADER_H + 8dip
    Dim iActionsY As Int = iWheelY + WHEEL_H + 8dip
    If mShowActions Then
        mPopupH = iActionsY + ACTIONS_H + PAD
    Else
        mPopupH = iWheelY + WHEEL_H + PAD
    End If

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

    If mShowHeader Then
        Dim title As Label
        title.Initialize("")
        title.Text = mTitleText
        title.TextSize = 12
        title.SingleLine = True
        Dim titleView As B4XView = title
        mTitleLabel = titleView
        mTitleLabel.SetTextAlignment("CENTER", "LEFT")
        mTitleLabel.TextColor = ColorOnSurfaceVariant
        mPopup.AddView(mTitleLabel, PAD, PAD, Max(1dip, iPopupW - PAD * 2 - 90dip), HEADER_H)

        Dim hexLbl As Label
        hexLbl.Initialize("")
        hexLbl.Text = ColorToHex(mSelectedColor)
        hexLbl.TextSize = 14
        hexLbl.SingleLine = True
        Dim hexView As B4XView = hexLbl
        mHexLabel = hexView
        mHexLabel.SetTextAlignment("CENTER", "RIGHT")
        mHexLabel.TextColor = ColorPrimary
        mPopup.AddView(mHexLabel, iPopupW - PAD - 90dip, PAD, 90dip, HEADER_H)
    Else
        mTitleLabel = Null
        mHexLabel = Null
    End If

    Dim cw As B4XDaisyColorWheel
    cw.Initialize(Me, "wheel")
    mWheel = cw
    Dim iWheelX As Int = (iPopupW - WHEEL_W) / 2
    mWheel.AddToParent(mPopup, iWheelX, iWheelY, WHEEL_W, WHEEL_H)
    mWheel.setShowColorIndicator(mShowColorIndicator)
    mWheel.setWheelThickness(mWheelThicknessDip * 1dip)
    mWheel.setHandleSize(mHandleSizeDip * 1dip)
    mWheel.setColor(mSelectedColor)

    If mShowActions Then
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
        btnO.Initialize(Me, "ok")
        mOkBtn = btnO
        mOkBtn.Text = mOkText
        mOkBtn.Size = mButtonsSize
        mOkBtn.Shadow = "none"
        ApplyActionButtonVariant(mOkBtn, mOkVariant)
        mOkBtn.AddToParent(mPopup, iStartX + iCancelW + iGap, iBtnY, iOkW, iBtnH)
    Else
        mOkBtn = Null
        mCancelBtn = Null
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

Private Sub wheel_Changed (iColor As Int)
    mSelectedColor = iColor
    If mHexLabel.IsInitialized Then mHexLabel.Text = ColorToHex(mSelectedColor)
End Sub

Private Sub ok_Click (oTag As Object)
    Dim iColor As Int = mSelectedColor
    Dim sHex As String = ColorToHex(iColor)
    If mEmbedded = False Then Close
    If mCallback <> Null And xui.SubExists(mCallback, mEventName & "_ColorSelected", 2) Then
        CallSub3(mCallback, mEventName & "_ColorSelected", iColor, sHex)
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

Public Sub Close
    If mOpen = False And mOverlay.IsInitialized = False Then Return
    mOpen = False
    If mPopup.IsInitialized Then mPopup.RemoveViewFromParent
    If mOverlay.IsInitialized Then mOverlay.RemoveViewFromParent
    mPopup = Null
    mOverlay = Null
    mWheel = Null
    mTitleLabel = Null
    mHexLabel = Null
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
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColorPicker.ResolveHost: " & LastException.Message)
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
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColorPicker.GetAnchorRect: " & LastException.Message)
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
                If B4XDaisyApp.DebugLogs Then Log("B4XDaisyColorPicker.GetAnchorRect: " & LastException.Message)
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

Private Sub ColorToHex (iC As Int) As String
    Dim r As Int = Bit.And(Bit.ShiftRight(iC, 16), 0xFF)
    Dim g As Int = Bit.And(Bit.ShiftRight(iC, 8), 0xFF)
    Dim b As Int = Bit.And(iC, 0xFF)
    Return "#" & IntToHex2(r) & IntToHex2(g) & IntToHex2(b)
End Sub

Private Sub IntToHex2 (iValue As Int) As String
    Dim hexChars As String = "0123456789abcdef"
    Dim high As Int = Bit.ShiftRight(iValue, 4)
    Dim low As Int = Bit.And(iValue, 0x0F)
    Return hexChars.CharAt(high) & hexChars.CharAt(low)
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
#End Region
