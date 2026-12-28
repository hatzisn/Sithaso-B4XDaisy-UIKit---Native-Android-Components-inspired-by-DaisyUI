B4A=true
Group=Default Group\DaisyUIKit
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@
#Event: Copy
#DesignerProperty: Key: Language, DisplayName: Language, FieldType: String, DefaultValue: javascript, Description: Source language (javascript, b4x, java, json, xml, sql, python, php, css, html, bash).
#DesignerProperty: Key: Theme, DisplayName: Theme, FieldType: String, DefaultValue: daisyui, List: daisyui|dark|light|dracula|monokai|github, Description: Syntax and surface theme.
#DesignerProperty: Key: ShowHeader, DisplayName: Show Header, FieldType: Boolean, DefaultValue: True, Description: Show mockup-code header.
#DesignerProperty: Key: ShowLineNumbers, DisplayName: Show Line Numbers, FieldType: Boolean, DefaultValue: True, Description: Show line-number gutter.
#DesignerProperty: Key: ShowCopyButton, DisplayName: Show Copy Button, FieldType: Boolean, DefaultValue: True, Description: Show copy action in header.
#DesignerProperty: Key: FontSize, DisplayName: Font Size, FieldType: Int, DefaultValue: 14, Description: Monospaced code font size in sp.
#DesignerProperty: Key: TextSize, DisplayName: Text Size, FieldType: String, DefaultValue: sm, List: xs|sm|md|lg|xl|2xl|text-xs|text-sm|text-base|text-lg|text-xl|text-2xl, Description: Code text size token (xs, sm, md, lg, xl, 2xl) or sp value.
#DesignerProperty: Key: LineHeight, DisplayName: Line Height, FieldType: Int, DefaultValue: 22, Description: Code row height in dip.
#DesignerProperty: Key: AutoHeight, DisplayName: Auto Height, FieldType: Boolean, DefaultValue: True, Description: Automatically expand height to fit all code lines.
#DesignerProperty: Key: AutoFormat, DisplayName: Auto Format, FieldType: Boolean, DefaultValue: False, Description: Automatically format and indent source code before display.
#DesignerProperty: Key: Code, DisplayName: Code, FieldType: String, DefaultValue:, Description: Source code to display.
#DesignerProperty: Key: Visible, DisplayName: Visible, FieldType: Boolean, DefaultValue: True, Description: Show or hide component.
#IgnoreWarnings:12,9

' B4XDaisyCodeView - native read-only source viewer.
' DaisyUI mockup-code inspired presentation, rendered with B4XCanvas.
' No WebView, HTML, JavaScript renderer or third-party code-viewer dependency.

Sub Class_Globals
    Private xui As XUI
    Public mBase As B4XView
    Private mCallback As Object
    Private mEventName As String
    Private mTag As Object

    Private mCode As String = ""
    Private mDisplayCode As String = ""
    Private mLanguage As String = "javascript"
    Private mTheme As String = "daisyui"
    Private mShowHeader As Boolean = True
    Private mShowLineNumbers As Boolean = True
    Private mShowCopyButton As Boolean = True
    Private mFontSize As Int = 14
    Private msTextSize As String = "sm"
    Private mLineHeight As Int = 22
    Private mbAutoHeight As Boolean = True
    Private mbAutoFormat As Boolean = False
    Private mVisible As Boolean = True
    Private mHighlightLine As Int = -1
    Private mTypeface As Typeface

    Private mSurface As B4XView
    Private mClipHost As B4XView
    Private mHeader As B4XView
    Private mHeaderDivider As B4XView
    Private mLanguageLabel As B4XView
    Private mCopyButton As B4XView
    Private mDot1 As B4XView
    Private mDot2 As B4XView
    Private mDot3 As B4XView
    Private mHScroll As HorizontalScrollView
    Private mVScroll As ScrollView
    Private mDrawPanel As B4XView
    Private mCanvas As B4XCanvas
    Private mCanvasReady As Boolean
    Private mTokenizer As B4XDaisyCodeTokenizer
    Private mCodeFont As B4XFont
    Private mLineNumberFont As B4XFont

    Private cBackground As Int
    Private cHeader As Int
    Private cForeground As Int
    Private cGutter As Int
    Private cGutterText As Int
    Private cKeyword As Int
    Private cString As Int
    Private cComment As Int
    Private cNumber As Int
    Private cFunction As Int
    Private cType As Int
    Private cConstant As Int
    Private cOperator As Int
    Private cPunctuation As Int
    Private cHighlight As Int
    Private cBorder As Int

    Private mPadding As Int = 12dip
    Private mHeaderHeight As Int = 42dip
    Private mGutterWidth As Int = 0
    Private mContentWidth As Int
    Private mContentHeight As Int
    Private mViewportWidth As Int
    Private mViewportHeight As Int
    Private mTouchStartX As Float
    Private mTouchStartY As Float
    Private mLineCount As Int
    Private mCodeLines() As String
    Private mTokenLines As List
    Private mTokensDirty As Boolean = True
    Private mInRefresh As Boolean
End Sub

#Region Initialization
Public Sub Initialize(Callback As Object, EventName As String)
    mCallback = Callback
    mEventName = EventName
    mBase = xui.CreatePanel("")
    mBase.SetLayoutAnimated(0, 0, 0, 300dip, 220dip)
    mBase.Color = xui.Color_Transparent
    mTypeface = Typeface.MONOSPACE
    mTokenizer.Initialize
    BuildView
End Sub

Public Sub DesignerCreateView(Base As Object, Lbl As Label, Props As Map)
    mBase = Base
    mTag = mBase.Tag
    mBase.Tag = Me
    mBase.Color = xui.Color_Transparent

    mLanguage = B4XDaisyVariants.GetPropString(Props, "Language", mLanguage)
    mTheme = B4XDaisyVariants.GetPropString(Props, "Theme", mTheme)
    mShowHeader = B4XDaisyVariants.GetPropBool(Props, "ShowHeader", mShowHeader)
    mShowLineNumbers = B4XDaisyVariants.GetPropBool(Props, "ShowLineNumbers", mShowLineNumbers)
    mShowCopyButton = B4XDaisyVariants.GetPropBool(Props, "ShowCopyButton", mShowCopyButton)
    Dim iDefaultFontSize As Int = mFontSize
    mFontSize = Max(8, Min(32, B4XDaisyVariants.GetPropInt(Props, "FontSize", mFontSize)))
    msTextSize = B4XDaisyVariants.NormalizeSizeSpec(B4XDaisyVariants.GetPropString(Props, "TextSize", msTextSize), "sm")
    If mFontSize = iDefaultFontSize Or msTextSize.ToLowerCase <> "sm" Then
        mFontSize = ResolveTextSize(msTextSize, mFontSize)
    End If
    mLineHeight = Max(12, Min(64, B4XDaisyVariants.GetPropInt(Props, "LineHeight", mLineHeight)))
    mbAutoHeight = B4XDaisyVariants.GetPropBool(Props, "AutoHeight", mbAutoHeight)
    mbAutoFormat = B4XDaisyVariants.GetPropBool(Props, "AutoFormat", mbAutoFormat)
    mCode = B4XDaisyVariants.GetPropString(Props, "Code", mCode)
    mVisible = B4XDaisyVariants.GetPropBool(Props, "Visible", mVisible)

    mTypeface = Typeface.MONOSPACE
    mTokenizer.Initialize
    BuildView
    Refresh
End Sub

Private Sub BuildView
    If mBase.IsInitialized = False Then Return
    mBase.RemoveAllViews
    mSurface = xui.CreatePanel("")
    mBase.AddView(mSurface, 0, 0, mBase.Width, mBase.Height)

    mClipHost = xui.CreatePanel("")
    mSurface.AddView(mClipHost, 1dip, 1dip, Max(1dip, mBase.Width - 2dip), Max(1dip, mBase.Height - 2dip))
    #If B4A
    Try
        Dim joClipHost As JavaObject = mClipHost
        joClipHost.RunMethod("setClipToOutline", Array(True))
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyCodeView.BuildView: " & LastException.Message)
    End Try
    #End If

    Dim headerPanel As Panel
    headerPanel.Initialize("")
    mHeader = headerPanel
    mClipHost.AddView(mHeader, 0, 0, Max(1dip, mBase.Width - 2dip), mHeaderHeight)

    Dim dividerPanel As Panel
    dividerPanel.Initialize("")
    mHeaderDivider = dividerPanel
    mHeader.AddView(mHeaderDivider, 0, mHeaderHeight - 1dip, Max(1dip, mBase.Width - 2dip), 1dip)

    Dim dot As Panel
    dot.Initialize("")
    mDot1 = dot
    mHeader.AddView(mDot1, 12dip, 15dip, 10dip, 10dip)
    Dim dotB As Panel
    dotB.Initialize("")
    mDot2 = dotB
    mHeader.AddView(mDot2, 27dip, 15dip, 10dip, 10dip)
    Dim dotC As Panel
    dotC.Initialize("")
    mDot3 = dotC
    mHeader.AddView(mDot3, 42dip, 15dip, 10dip, 10dip)

    Dim lbl As Label
    lbl.Initialize("")
    mLanguageLabel = lbl
    mHeader.AddView(mLanguageLabel, 62dip, 0, 150dip, mHeaderHeight)

    Dim btn As Label
    btn.Initialize("copy")
    mCopyButton = btn
    mHeader.AddView(mCopyButton, Max(0, mBase.Width - 58dip), 5dip, 48dip, 32dip)
    mCopyButton.Text = "Copy"
    mCopyButton.SetTextAlignment("CENTER", "CENTER")
    mCopyButton.Font = xui.CreateDefaultBoldFont(11)

    mHScroll.Initialize(0, "")
    mClipHost.AddView(mHScroll, 0, mHeaderHeight, Max(1dip, mBase.Width - 2dip), Max(1dip, mBase.Height - mHeaderHeight - 2dip))
    Dim joH As JavaObject = mHScroll
    joH.RunMethod("setHorizontalScrollBarEnabled", Array(False))
    joH.RunMethod("setVerticalScrollBarEnabled", Array(False))

    mVScroll.Initialize(0)
    Dim joV As JavaObject = mVScroll
    joV.RunMethod("setVerticalScrollBarEnabled", Array(False))
    joV.RunMethod("setHorizontalScrollBarEnabled", Array(False))
    mHScroll.Panel.AddView(mVScroll, 0, 0, Max(1dip, mBase.Width - 2dip), Max(1dip, mBase.Height - mHeaderHeight - 2dip))

    #If B4A
    AttachTouchDisallow(mHScroll)
    AttachTouchDisallow(mVScroll)
    #End If

    Dim drawPanel As Panel
    drawPanel.Initialize("")
    mDrawPanel = drawPanel
    mVScroll.Panel.AddView(mDrawPanel, 0, 0, mBase.Width, 1dip)
    mCanvas.Initialize(mDrawPanel)
    mCanvasReady = True
    ApplyTheme
End Sub
#End Region

#Region Theme
Private Sub ApplyTheme
    Dim themeName As String = mTheme.ToLowerCase
    Dim dark As Boolean = False

    Select Case themeName
        Case "daisyui"
            ' Follow the active B4XDaisyVariants / ThemeController palette.
            cBackground = B4XDaisyVariants.GetTokenColor("--color-base-100", 0xFFFFFFFF)
            cHeader = B4XDaisyVariants.GetTokenColor("--color-base-200", 0xFFF0F1F3)
            cForeground = B4XDaisyVariants.GetTokenColor("--color-base-content", 0xFF30343B)
            cBorder = B4XDaisyVariants.GetTokenColor("--color-base-300", 0xFFD5D9DE)
            dark = IsDarkColor(cBackground)
        Case "dark"
            dark = True
            cBackground = 0xFF191E24
            cHeader = 0xFF11161C
            cForeground = 0xFFE5E7EB
            cBorder = 0xFF303943
        Case "dracula"
            dark = True
            cBackground = 0xFF282A36
            cHeader = 0xFF21222C
            cForeground = 0xFFF8F8F2
            cBorder = 0xFF44475A
        Case "monokai"
            dark = True
            cBackground = 0xFF272822
            cHeader = 0xFF1E1F1C
            cForeground = 0xFFF8F8F2
            cBorder = 0xFF49483E
        Case Else
            cBackground = 0xFFFFFFFF
            cHeader = 0xFFF1F3F5
            cForeground = 0xFF24292F
            cBorder = 0xFFD0D7DE
    End Select

    cGutter = IIf(dark, 0xFF202832, 0xFFF4F5F6)
    cGutterText = IIf(dark, 0xFF89939F, 0xFF858C95)
    cKeyword = IIf(themeName = "monokai", 0xFFF92672, IIf(themeName = "dracula", 0xFFFF79C6, IIf(dark, 0xFF82AAFF, 0xFFCF222E)))
    cString = IIf(themeName = "monokai", 0xFFE6DB74, IIf(themeName = "dracula", 0xFFF1FA8C, IIf(dark, 0xFFC3E88D, 0xFF0A3069)))
    cComment = IIf(dark, 0xFF78838F, 0xFF6E7781)
    cNumber = IIf(dark, 0xFFF78C6C, 0xFF0550AE)
    cFunction = IIf(dark, 0xFF82AAFF, 0xFF8250DF)
    cType = IIf(dark, 0xFFFFCB6B, 0xFF953800)
    cConstant = IIf(dark, 0xFFF78C6C, 0xFF0550AE)
    cOperator = cForeground
    cPunctuation = cForeground
    cHighlight = IIf(dark, 0x443B82F6, 0x223B82F6)

    If mSurface.IsInitialized Then
        mSurface.SetColorAndBorder(cBackground, 1dip, cBorder, 8dip)
    End If
    If mClipHost.IsInitialized Then
        mClipHost.SetColorAndBorder(cBackground, 0, cBackground, 7dip)
    End If
    If mHeader.IsInitialized Then
        mHeader.Color = cHeader
    End If
    If mHeaderDivider.IsInitialized Then
        mHeaderDivider.Color = cBorder
    End If
    If mDot1.IsInitialized Then mDot1.SetColorAndBorder(0xFFFF5F57, 0, 0xFFFF5F57, 100dip)
    If mDot2.IsInitialized Then mDot2.SetColorAndBorder(0xFFFFBD2E, 0, 0xFFFFBD2E, 100dip)
    If mDot3.IsInitialized Then mDot3.SetColorAndBorder(0xFF28C840, 0, 0xFF28C840, 100dip)
    UpdateHeader
End Sub

Private Sub IsDarkColor(Value As Int) As Boolean
    Dim colorClass As JavaObject
    colorClass.InitializeStatic("android.graphics.Color")
    Dim red As Int = colorClass.RunMethod("red", Array(Value))
    Dim green As Int = colorClass.RunMethod("green", Array(Value))
    Dim blue As Int = colorClass.RunMethod("blue", Array(Value))
    Dim luminance As Float = (0.299 * red + 0.587 * green + 0.114 * blue) / 255
    Return luminance < 0.5
End Sub

Private Sub UpdateHeader
    If mLanguageLabel.IsInitialized Then
        mLanguageLabel.Text = mLanguage.ToUpperCase
        mLanguageLabel.TextColor = cForeground
        mLanguageLabel.SetTextAlignment("CENTER", "LEFT")
        mLanguageLabel.Font = xui.CreateDefaultBoldFont(11)
    End If
    If mCopyButton.IsInitialized Then
        mCopyButton.TextColor = cForeground
        mCopyButton.Color = xui.Color_Transparent
        mCopyButton.Visible = mShowCopyButton And mShowHeader
    End If
End Sub
#End Region

#Region Rendering
Public Sub Refresh
    If mBase.IsInitialized = False Or mInRefresh Then Return
    mInRefresh = True
    ApplyTheme
    mBase.Visible = mVisible
    Dim iInnerW As Int = Max(1dip, mBase.Width - 2dip)
    Dim iInnerH As Int = Max(1dip, mBase.Height - 2dip)
    mSurface.SetLayoutAnimated(0, 0, 0, mBase.Width, mBase.Height)
    mClipHost.SetLayoutAnimated(0, 1dip, 1dip, iInnerW, iInnerH)
    mHeader.SetLayoutAnimated(0, 0, 0, iInnerW, mHeaderHeight)
    If mHeaderDivider.IsInitialized Then
        mHeaderDivider.SetLayoutAnimated(0, 0, mHeaderHeight - 1dip, iInnerW, 1dip)
        mHeaderDivider.Visible = mShowHeader
    End If
    mLanguageLabel.SetLayoutAnimated(0, 62dip, 0, Max(1dip, iInnerW - 126dip), mHeaderHeight)
    mCopyButton.SetLayoutAnimated(0, Max(0, iInnerW - 56dip), 5dip, 48dip, 32dip)
    mHeader.Visible = mShowHeader
    Dim iCodeTop As Int = IIf(mShowHeader, mHeaderHeight, 0)
    Dim iHostHeight As Int = Max(1dip, iInnerH - iCodeTop)
    mHScroll.SetLayoutAnimated(0, 0, iCodeTop, iInnerW, iHostHeight)
    UpdateHeader
    DrawCode
    mInRefresh = False
End Sub

Private Sub DrawCode
    If mCanvasReady = False Or mBase.IsInitialized = False Then Return

    mCodeFont = xui.CreateFont(mTypeface, mFontSize)
    Dim iLineNumberSize As Int = Max(10, mFontSize - 2)
    mLineNumberFont = xui.CreateFont(Typeface.MONOSPACE, iLineNumberSize)
    If mTokensDirty Or mTokenLines.IsInitialized = False Then
        If mbAutoFormat Then
            mDisplayCode = mTokenizer.FormatCode(mCode, mLanguage)
        Else
            mDisplayCode = mCode
        End If
        mTokenLines = mTokenizer.Tokenize(mDisplayCode, mLanguage)
        mTokensDirty = False
    End If
    Dim sNormalized As String = mDisplayCode.Replace(Chr(13) & Chr(10), Chr(10)).Replace(Chr(13), Chr(10)).Replace(CRLF, Chr(10))
    mCodeLines = SplitLines(sNormalized)
    mLineCount = mCodeLines.Length

    Dim joCodePaint As JavaObject = CreateMeasurePaint(mFontSize, mTypeface)
    Dim joNumPaint As JavaObject = CreateMeasurePaint(iLineNumberSize, Typeface.MONOSPACE)
    Dim fMaxNumWidth As Float = MeasureAdvanceWidth(joNumPaint, mLineCount.As(String))
    mGutterWidth = IIf(mShowLineNumbers, Max(38dip, Ceil(fMaxNumWidth) + 18dip), 0)

    Dim fMaxTextWidth As Float = 0
    For Each sLine As String In mCodeLines
        fMaxTextWidth = Max(fMaxTextWidth, MeasureAdvanceWidth(joCodePaint, ExpandTabs(sLine)))
    Next

    Dim iCodeTop As Int = IIf(mShowHeader, mHeaderHeight, 0)
    mViewportWidth = Max(1dip, mBase.Width - 2dip)
    mViewportHeight = Max(1dip, mBase.Height - 2dip - iCodeTop)
    Dim iCodeWidth As Int = Ceil(fMaxTextWidth) + mPadding * 2 + mGutterWidth + 8dip
    mContentWidth = Max(mViewportWidth, iCodeWidth)

    mDrawPanel.SetLayoutAnimated(0, 0, 0, mContentWidth, Max(1dip, mViewportHeight))
    mCanvas.Initialize(mDrawPanel)
    Dim rcSample As B4XRect = mCanvas.MeasureText("Mg", mCodeFont)
    Dim iRowHeight As Int = GetRowHeightPx(rcSample.Height)
    Dim iRequiredCodeHeight As Int = Max(1dip, mPadding * 2 + mLineCount * iRowHeight)
    If mbAutoHeight Then
        Dim iInnerH As Int = iCodeTop + iRequiredCodeHeight
        Dim iTargetBaseHeight As Int = iInnerH + 2dip
        If mBase.Height <> iTargetBaseHeight Then
            mBase.Height = iTargetBaseHeight
            mSurface.Height = iTargetBaseHeight
            mClipHost.Height = iInnerH
        End If
        mViewportHeight = iRequiredCodeHeight
        mHScroll.SetLayoutAnimated(0, 0, iCodeTop, mViewportWidth, mViewportHeight)
    End If
    mContentHeight = Max(mViewportHeight, iRequiredCodeHeight)

    ' The outer HorizontalScrollView owns the content width. The inner ScrollView
    ' owns vertical movement. This avoids WebView and keeps both axes native.
    mHScroll.Panel.Width = mContentWidth
    mHScroll.Panel.Height = mViewportHeight
    mVScroll.SetLayoutAnimated(0, 0, 0, mContentWidth, mViewportHeight)
    mVScroll.Panel.Width = mContentWidth
    mVScroll.Panel.Height = mContentHeight
    mDrawPanel.SetLayoutAnimated(0, 0, 0, mContentWidth, mContentHeight)
    mDrawPanel.Color = cBackground

    mCanvas.Initialize(mDrawPanel)
    mCanvas.ClearRect(mCanvas.TargetRect)
    mCanvas.DrawRect(mCanvas.TargetRect, cBackground, True, 0)

    Dim rcGutter As B4XRect
    rcGutter.Initialize(0, 0, mGutterWidth, mContentHeight)
    If mShowLineNumbers Then mCanvas.DrawRect(rcGutter, cGutter, True, 0)

    Dim fBaselineOffset As Float = -rcSample.Top
    For i = 0 To mLineCount - 1
        Dim iLineTop As Int = mPadding + i * iRowHeight
        Dim fBaseline As Float = iLineTop + (iRowHeight - rcSample.Height) / 2 + fBaselineOffset
        If i + 1 = mHighlightLine Then
            Dim rcHighlight As B4XRect
            rcHighlight.Initialize(mGutterWidth, iLineTop, mContentWidth, iLineTop + iRowHeight)
            mCanvas.DrawRect(rcHighlight, cHighlight, True, 0)
        End If
        If mShowLineNumbers Then
            mCanvas.DrawText((i + 1).As(String), mGutterWidth - 9dip, fBaseline, mLineNumberFont, cGutterText, "RIGHT")
        End If
        If i < mTokenLines.Size Then
            Dim lstTokens As List = mTokenLines.Get(i)
            DrawTokenLine(lstTokens, mPadding + mGutterWidth, fBaseline, joCodePaint)
        End If
    Next
    mCanvas.Invalidate
End Sub

Private Sub GetRowHeightPx(fSampleHeight As Float) As Int
    Return Max(mLineHeight * 1dip, Ceil(fSampleHeight + 6dip))
End Sub

Private Sub SplitLines(sText As String) As String()
    Dim lstLines As List
    lstLines.Initialize
    Dim sLF As String = Chr(10)
    Dim iStart As Int = 0
    Do While True
        Dim iPos As Int = sText.IndexOf2(sLF, iStart)
        If iPos = -1 Then
            lstLines.Add(sText.SubString(iStart))
            Exit
        End If
        lstLines.Add(sText.SubString2(iStart, iPos))
        iStart = iPos + 1
    Loop
    Dim sResult(lstLines.Size) As String
    For i = 0 To lstLines.Size - 1
        sResult(i) = lstLines.Get(i)
    Next
    Return sResult
End Sub

Private Sub CreateMeasurePaint(fFontSize As Float, tfTypeface As Typeface) As JavaObject
    Dim joPaint As JavaObject
    #If B4A
    joPaint.InitializeNewInstance("android.graphics.Paint", Null)
    joPaint.RunMethod("setAntiAlias", Array(True))
    joPaint.RunMethod("setTypeface", Array(tfTypeface))
    Dim joContext As JavaObject
    joContext.InitializeContext
    Dim joRes As JavaObject = joContext.RunMethod("getResources", Null)
    Dim joMetrics As JavaObject = joRes.RunMethod("getDisplayMetrics", Null)
    Dim fScaledDensity As Float = joMetrics.GetField("scaledDensity")
    Dim fTextSizePx As Float = fFontSize * fScaledDensity
    joPaint.RunMethod("setTextSize", Array(fTextSizePx))
    #End If
    Return joPaint
End Sub

Private Sub MeasureAdvanceWidth(joPaint As JavaObject, sText As String) As Float
    If sText.Length = 0 Then Return 0
    #If B4A
    Return joPaint.RunMethod("measureText", Array(sText))
    #Else
    Dim rcBounds As B4XRect = mCanvas.MeasureText(sText, mCodeFont)
    Return rcBounds.Width
    #End If
End Sub

Private Sub ExpandTabs(Value As String) As String
    Return Value.Replace(Chr(9), "    ")
End Sub

Private Sub DrawTokenLine(lstTokens As List, fStartX As Float, fBaseline As Float, joCodePaint As JavaObject)
    Dim fX As Float = fStartX
    For Each mToken As Map In lstTokens
        Dim sValue As String = ExpandTabs(mToken.Get("Text"))
        Dim sKind As String = mToken.Get("Kind")
        Dim iColor As Int = ResolveTokenColor(sKind)
        mCanvas.DrawText(sValue, fX, fBaseline, mCodeFont, iColor, "LEFT")
        fX = fX + MeasureAdvanceWidth(joCodePaint, sValue)
    Next
End Sub

Private Sub ResolveTokenColor(Kind As String) As Int
    Select Case Kind
        Case "keyword"
            Return cKeyword
        Case "string"
            Return cString
        Case "comment"
            Return cComment
        Case "number"
            Return cNumber
        Case "function"
            Return cFunction
        Case "type"
            Return cType
        Case "constant"
            Return cConstant
        Case "operator"
            Return cOperator
        Case "punctuation"
            Return cPunctuation
        Case Else
            Return cForeground
    End Select
End Sub
#End Region

#Region Public API
Public Sub setCode(sValue As String)
    mCode = sValue
    mTokensDirty = True
    If mVScroll.IsInitialized Then mVScroll.ScrollPosition = 0
    If mHScroll.IsInitialized Then mHScroll.ScrollPosition = 0
    DrawCode
End Sub

Public Sub getCode As String
    Return mCode
End Sub

Public Sub setLanguage(Value As String)
    mLanguage = Value.Trim.ToLowerCase
    mTokensDirty = True
    UpdateHeader
    DrawCode
End Sub

Public Sub getLanguage As String
    Return mLanguage
End Sub

Public Sub setTheme(Value As String)
    mTheme = Value.Trim.ToLowerCase
    Refresh
End Sub

Public Sub getTheme As String
    Return mTheme
End Sub

Public Sub setShowLineNumbers(Value As Boolean)
    mShowLineNumbers = Value
    DrawCode
End Sub

Public Sub getShowLineNumbers As Boolean
    Return mShowLineNumbers
End Sub

Public Sub setShowHeader(Value As Boolean)
    mShowHeader = Value
    Refresh
End Sub

Public Sub getShowHeader As Boolean
    Return mShowHeader
End Sub

Public Sub setShowCopyButton(Value As Boolean)
    mShowCopyButton = Value
    UpdateHeader
End Sub

Public Sub getShowCopyButton As Boolean
    Return mShowCopyButton
End Sub

Public Sub setFontSize(Value As Int)
    mFontSize = Max(8, Min(32, Value))
    msTextSize = mFontSize.As(String)
    DrawCode
End Sub

Public Sub getFontSize As Int
    Return mFontSize
End Sub

Public Sub setTextSize(sValue As String)
    msTextSize = B4XDaisyVariants.NormalizeSizeSpec(sValue, "sm")
    mFontSize = ResolveTextSize(msTextSize, mFontSize)
    DrawCode
End Sub

Public Sub getTextSize As String
    Return msTextSize
End Sub

Private Sub ResolveTextSize(sValue As String, iFallback As Int) As Int
    Dim sSpec As String = B4XDaisyVariants.NormalizeSizeSpec(sValue, "")
    If sSpec.Length = 0 Then Return Max(8, Min(32, iFallback))
    Dim fResolved As Float = B4XDaisyVariants.TailwindTextFontSize(sSpec, iFallback)
    Return Max(8, Min(32, Round(fResolved)))
End Sub

Public Sub setLineHeight(Value As Int)
    mLineHeight = Max(12, Min(64, Value))
    DrawCode
End Sub

Public Sub getLineHeight As Int
    Return mLineHeight
End Sub

Public Sub setAutoHeight(bValue As Boolean)
    mbAutoHeight = bValue
    DrawCode
End Sub

Public Sub getAutoHeight As Boolean
    Return mbAutoHeight
End Sub

Public Sub setAutoFormat(bValue As Boolean)
    mbAutoFormat = bValue
    mTokensDirty = True
    DrawCode
End Sub

Public Sub getAutoFormat As Boolean
    Return mbAutoFormat
End Sub

Public Sub FormatCode
    If mTokenizer.IsInitialized = False Then Return
    setCode(mTokenizer.FormatCode(mCode, mLanguage))
End Sub

Public Sub setWidth(iValue As Int)
    If mBase.IsInitialized = False Then Return
    Base_Resize(Max(1dip, iValue), mBase.Height)
End Sub

Public Sub getWidth As Int
    If mBase.IsInitialized Then Return mBase.Width
    Return 0
End Sub

Public Sub setHeight(iValue As Int)
    If mBase.IsInitialized = False Then Return
    Base_Resize(mBase.Width, Max(1dip, iValue))
End Sub

Public Sub getHeight As Int
    If mBase.IsInitialized Then Return mBase.Height
    Return 0
End Sub

Public Sub setVisible(Value As Boolean)
    mVisible = Value
    If mBase.IsInitialized Then mBase.Visible = Value
End Sub

Public Sub getVisible As Boolean
    Return mVisible
End Sub

Public Sub SetTypeface(Value As Typeface)
    mTypeface = Value
    DrawCode
End Sub

Public Sub HighlightLine(LineNumber As Int)
    mHighlightLine = LineNumber
    DrawCode
End Sub

Public Sub ClearHighlight
    mHighlightLine = -1
    DrawCode
End Sub

Public Sub ScrollToLine(LineNumber As Int)
    If mVScroll.IsInitialized = False Then Return
    Dim iRowHeight As Int = mLineHeight * 1dip
    If mCanvasReady And mCodeFont.IsInitialized Then
        Dim rcSample As B4XRect = mCanvas.MeasureText("Mg", mCodeFont)
        iRowHeight = GetRowHeightPx(rcSample.Height)
    End If
    Dim iTarget As Int = Max(0, mPadding + (LineNumber - 1) * iRowHeight)
    mVScroll.ScrollPosition = iTarget
End Sub

Public Sub ScrollToStart
    If mVScroll.IsInitialized Then mVScroll.ScrollPosition = 0
    If mHScroll.IsInitialized Then mHScroll.ScrollPosition = 0
End Sub

Public Sub CopyToClipboard
    Try
        Dim context As JavaObject
        context.InitializeContext
        Dim clipboard As JavaObject = context.RunMethod("getSystemService", Array("clipboard"))
        Dim clipClass As JavaObject
        clipClass.InitializeStatic("android.content.ClipData")
        Dim sCopyText As String = IIf(mbAutoFormat And mDisplayCode.Length > 0, mDisplayCode, mCode)
        Dim clip As JavaObject = clipClass.RunMethod("newPlainText", Array("code", sCopyText))
        clipboard.RunMethod("setPrimaryClip", Array(clip))
        If SubExists(mCallback, mEventName & "_Copy") Then CallSub(mCallback, mEventName & "_Copy")
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyCodeView.CopyToClipboard: " & LastException.Message)
    End Try
End Sub

Private Sub copy_Click
    CopyToClipboard
End Sub
#End Region

#Region Layout
Public Sub Base_Resize(Width As Double, Height As Double)
    If mBase.IsInitialized = False Or mSurface.IsInitialized = False Then Return
    mBase.SetLayoutAnimated(0, mBase.Left, mBase.Top, Width, Height)
    Refresh
End Sub

#If B4A
Private Sub AttachTouchDisallow(vView As B4XView)
    If vView.IsInitialized = False Then Return
    Try
        Dim joView As JavaObject = vView
        Dim oListener As Object = joView.CreateEventFromUI("android.view.View$OnTouchListener", "CodeTouch", False)
        joView.RunMethod("setOnTouchListener", Array(oListener))
    Catch
        If B4XDaisyApp.DebugLogs Then Log("B4XDaisyCodeView.AttachTouchDisallow: " & LastException.Message)
    End Try
End Sub

Private Sub CodeTouch_Event(sMethodName As String, oArgs() As Object) As Object
    If oArgs.Length > 1 Then
        Try
            Dim joEvent As JavaObject = oArgs(1)
            Dim iAction As Int = joEvent.RunMethod("getActionMasked", Null)
            Dim fX As Float = joEvent.RunMethod("getRawX", Null)
            Dim fY As Float = joEvent.RunMethod("getRawY", Null)
            If iAction = 0 Then
                mTouchStartX = fX
                mTouchStartY = fY
                If mContentHeight > mViewportHeight Then
                    B4XDaisyVariants.RequestDisallowParentIntercept(mBase, iAction)
                End If
            Else If iAction = 2 Then
                Dim fDx As Float = fX - mTouchStartX
                Dim fDy As Float = fY - mTouchStartY
                If Abs(fDx) > Abs(fDy) Then
                    If mContentWidth > mViewportWidth Then
                        B4XDaisyVariants.RequestDisallowParentIntercept(mBase, iAction)
                    End If
                Else If mContentHeight > mViewportHeight Then
                    Dim joV As JavaObject = mVScroll
                    Dim iDir As Int = IIf(fDy < 0, 1, -1)
                    Dim bCanScrollV As Boolean = joV.RunMethod("canScrollVertically", Array(iDir))
                    If bCanScrollV Then
                        B4XDaisyVariants.RequestDisallowParentIntercept(mBase, iAction)
                    End If
                End If
            End If
        Catch
            If B4XDaisyApp.DebugLogs Then Log("B4XDaisyCodeView.CodeTouch_Event: " & LastException.Message)
        End Try
    End If
    Return False
End Sub
#End If

Public Sub AddToParent(Parent As B4XView, Left As Int, Top As Int, Width As Int, Height As Int) As B4XView
    If Parent.IsInitialized = False Then Return mBase
    Parent.AddView(mBase, Left, Top, Width, Height)
    Refresh
    Return mBase
End Sub

Public Sub getView As B4XView
    Return mBase
End Sub

Public Sub GetComputedHeight As Int
    If mBase.IsInitialized = False Then Return 0
    Return mBase.Height
End Sub

Public Sub RemoveViewFromParent
    If mBase.IsInitialized Then mBase.RemoveViewFromParent
End Sub

Public Sub getTag As Object
    Return mTag
End Sub

Public Sub setTag(Value As Object)
    mTag = Value
End Sub
#End Region
