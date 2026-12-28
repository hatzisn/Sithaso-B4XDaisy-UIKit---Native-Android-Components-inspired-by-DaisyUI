B4A=true
Group=Default Group\DaisyUIKit
ModulesStructureVersion=1
Type=Class
Version=13.4
@EndOfDesignText@
' Stateful, line-oriented tokenizer for B4XDaisyCodeView.
' Produces List<Map> tokens. Each token contains Text and Kind.
#IgnoreWarnings:12,9

Sub Class_Globals
    Private mBlockComment As Boolean
    Private mTemplateString As Boolean
    Private mSmartString As Boolean
    Private mTripleQuote As String
    Private mHtmlComment As Boolean
    Private mKnownTypes As Map
End Sub

Public Sub Initialize
    Reset
End Sub

Public Sub Reset
    mBlockComment = False
    mTemplateString = False
    mSmartString = False
    mTripleQuote = ""
    mHtmlComment = False
    mKnownTypes.Initialize
End Sub

Public Sub Tokenize(Source As String, Language As String) As List
    Reset
    Dim output As List
    output.Initialize
    Dim normalized As String = Source.Replace(Chr(13) & Chr(10), Chr(10)).Replace(Chr(13), Chr(10)).Replace(CRLF, Chr(10))
    Dim lines() As String = SplitLines(normalized)
    For Each line As String In lines
        output.Add(TokenizeLine(line, Language))
    Next
    Return output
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

Private Sub TokenizeLine(Line As String, Language As String) As List
    Dim result As List
    result.Initialize
    Dim lang As String = Language.ToLowerCase
    Dim i As Int = 0
    Do While i < Line.Length
        Dim start As Int = i
        Dim ch As String = Line.SubString2(i, i + 1)
        Dim kind As String = "plain"
        Dim value As String = ""

        If mHtmlComment Then
            Dim htmlEnd As Int = Line.IndexOf2("-->", i)
            If htmlEnd = -1 Then
                value = Line.SubString(i)
                i = Line.Length
            Else
                value = Line.SubString2(i, htmlEnd + 3)
                i = htmlEnd + 3
                mHtmlComment = False
            End If
            kind = "comment"
        Else If mBlockComment Then
            Dim closeAt As Int = Line.IndexOf2("*/", i)
            If closeAt = -1 Then
                value = Line.SubString(i)
                i = Line.Length
            Else
                value = Line.SubString2(i, closeAt + 2)
                i = closeAt + 2
                mBlockComment = False
            End If
            kind = "comment"
        Else If mSmartString Then
            Dim smartEnd As Int = Line.IndexOf2(Chr(34) & "$", i)
            If smartEnd = -1 Then
                value = Line.SubString(i)
                i = Line.Length
            Else
                value = Line.SubString2(i, smartEnd + 2)
                i = smartEnd + 2
                mSmartString = False
            End If
            kind = "string"
        Else If mTemplateString Then
            Dim closeTemplate As Int = Line.IndexOf2("`", i)
            If closeTemplate = -1 Then
                value = Line.SubString(i)
                i = Line.Length
            Else
                value = Line.SubString2(i, closeTemplate + 1)
                i = closeTemplate + 1
                mTemplateString = False
            End If
            kind = "string"
        Else If mTripleQuote <> "" Then
            Dim tripleAt As Int = Line.IndexOf2(mTripleQuote, i)
            If tripleAt = -1 Then
                value = Line.SubString(i)
                i = Line.Length
            Else
                value = Line.SubString2(i, tripleAt + 3)
                i = tripleAt + 3
                mTripleQuote = ""
            End If
            kind = "string"
        Else If IsB4XLanguage(lang) And ch = "#" And IsB4XDirectiveStart(Line, i) Then
            value = Line.SubString(i)
            i = Line.Length
            kind = "keyword"
        Else If IsLineCommentStart(Line, i, lang) Then
            value = Line.SubString(i)
            i = Line.Length
            kind = "comment"
        Else If (lang = "html" Or lang = "xml" Or lang = "svg") And i + 4 <= Line.Length And Line.SubString2(i, i + 4) = "<!--" Then
            Dim htmlEnd As Int = Line.IndexOf2("-->", i + 4)
            If htmlEnd = -1 Then
                value = Line.SubString(i)
                i = Line.Length
                mHtmlComment = True
            Else
                value = Line.SubString2(i, htmlEnd + 3)
                i = htmlEnd + 3
            End If
            kind = "comment"
        Else If IsBlockCommentLanguage(lang) And ch = "/" And i + 1 < Line.Length And Line.SubString2(i, i + 2) = "/*" Then
            Dim endAt As Int = Line.IndexOf2("*/", i + 2)
            If endAt = -1 Then
                value = Line.SubString(i)
                i = Line.Length
                mBlockComment = True
            Else
                value = Line.SubString2(i, endAt + 2)
                i = endAt + 2
            End If
            kind = "comment"
        Else If (lang = "python" Or lang = "py") And (Line.SubString(i).StartsWith("'''") Or Line.SubString(i).StartsWith(Chr(34) & Chr(34) & Chr(34))) Then
            mTripleQuote = Line.SubString2(i, i + 3)
            Dim tripleEnd As Int = Line.IndexOf2(mTripleQuote, i + 3)
            If tripleEnd = -1 Then
                value = Line.SubString(i)
                i = Line.Length
            Else
                value = Line.SubString2(i, tripleEnd + 3)
                i = tripleEnd + 3
                mTripleQuote = ""
            End If
            kind = "string"
        Else If IsB4XLanguage(lang) And ch = "$" And i + 1 < Line.Length And Line.SubString2(i, i + 2) = "$" & Chr(34) Then
            Dim smartEnd As Int = Line.IndexOf2(Chr(34) & "$", i + 2)
            If smartEnd = -1 Then
                value = Line.SubString(i)
                i = Line.Length
                mSmartString = True
            Else
                value = Line.SubString2(i, smartEnd + 2)
                i = smartEnd + 2
            End If
            kind = "string"
        Else If ch = "'" Or ch = Chr(34) Or (ch = "`" And (lang = "javascript" Or lang = "js" Or lang = "typescript" Or lang = "ts")) Then
            Dim sQuoteChar As String = ch
            i = i + 1
            Dim escaped As Boolean = False
            Do While i < Line.Length
                Dim qch As String = Line.SubString2(i, i + 1)
                i = i + 1
                If escaped Then
                    escaped = False
                Else If qch = "\" Then
                    escaped = True
                Else If qch = sQuoteChar Then
                    If IsB4XLanguage(lang) And sQuoteChar = Chr(34) And i < Line.Length And Line.SubString2(i, i + 1) = sQuoteChar Then
                        i = i + 1
                    Else
                        Exit
                    End If
                End If
            Loop
            value = Line.SubString2(start, i)
            kind = "string"
            If sQuoteChar = "`" And i = Line.Length And (Line.Length = 0 Or Line.SubString2(i - 1, i) <> "`") Then mTemplateString = True
        Else If IsNumberStart(Line, i) Then
            i = ReadNumberEnd(Line, i, lang)
            value = Line.SubString2(start, i)
            kind = "number"
        Else If IsIdentifierStart(ch) Then
            i = i + 1
            Do While i < Line.Length
                If IsIdentifierPart(Line.SubString2(i, i + 1)) = False Then Exit
                i = i + 1
            Loop
            value = Line.SubString2(start, i)
            kind = ClassifyWord(value, Line, start, i, lang)
        Else
            Dim op As String = GetOperatorAt(Line, i)
            If op <> "" Then
                value = op
                i = i + op.Length
                kind = "operator"
            Else
                value = ch
                i = i + 1
                If ch = Chr(9) Then value = "    "
                If "()[]{}.,:;".Contains(ch) Then kind = "punctuation"
            End If
        End If

        AddToken(result, value, kind)
    Loop
    Return result
End Sub

Private Sub IsB4XDirectiveStart(Line As String, Position As Int) As Boolean
    If Position = 0 Then Return True
    Dim p As Int
    Dim ch As String
    For p = 0 To Position - 1
        ch = Line.SubString2(p, p + 1)
        If ch <> " " And ch <> Chr(9) Then Return False
    Next
    Return True
End Sub

Private Sub IsLineCommentStart(Line As String, Position As Int, Language As String) As Boolean
    Dim rest As String = Line.SubString(Position)
    If IsB4XLanguage(Language) And rest.StartsWith("'") Then Return True
    If (Language = "python" Or Language = "py" Or Language = "bash" Or Language = "sh" Or Language = "ruby" Or Language = "yaml" Or Language = "yml" Or Language = "r") And rest.StartsWith("#") Then Return True
    If (Language = "sql" Or Language = "lua" Or Language = "haskell") And rest.StartsWith("--") Then Return True
    If (Language = "javascript" Or Language = "js" Or Language = "typescript" Or Language = "ts" Or Language = "java" Or Language = "kotlin" Or Language = "kt" Or Language = "c" Or Language = "cpp" Or Language = "csharp" Or Language = "cs" Or Language = "go" Or Language = "rust" Or Language = "swift" Or Language = "dart" Or Language = "php") And rest.StartsWith("//") Then Return True
    If Language = "php" And rest.StartsWith("#") Then Return True
    Return False
End Sub

Private Sub IsB4XLanguage(Language As String) As Boolean
    Select Case Language.ToLowerCase
        Case "b4x", "b4a", "b4i", "b4j", "b4r", "basic", "vb", "vba"
            Return True
    End Select
    Return False
End Sub

Private Sub IsBlockCommentLanguage(Language As String) As Boolean
    Select Case Language.ToLowerCase
        Case "javascript", "js", "typescript", "ts", "java", "kotlin", "kt", "c", "cpp", "csharp", "cs", "go", "rust", "swift", "dart", "php", "css", "sql"
            Return True
    End Select
    Return False
End Sub

Private Sub ClassifyWord(Value As String, Line As String, StartIndex As Int, NextIndex As Int, Language As String) As String
    Dim lower As String = Value.ToLowerCase
    If IsB4XLanguage(Language) Then
        If IsB4XOperatorWord(lower) Then Return "operator"
        If IsB4XKeyword(lower) Then Return "keyword"
        If IsB4XType(lower) Then Return "type"
        Dim previous As String = GetPreviousWord(Line, StartIndex).ToLowerCase
        If previous = "type" Then
            ' Type declarations introduce a file-local name that can be reused later.
            mKnownTypes.Put(lower, True)
            Return "type"
        End If
        If previous = "as" Or previous = "new" Then Return "type"
        If mKnownTypes.ContainsKey(lower) Then Return "type"
        If IsB4XConstant(lower) Then Return "constant"
    Else
        If IsKeyword(lower, Language) Then Return "keyword"
        If IsConstant(lower) Then Return "constant"
    End If

    Dim p As Int = NextIndex
    Do While p < Line.Length And (Line.SubString2(p, p + 1) = " " Or Line.SubString2(p, p + 1) = Chr(9))
        p = p + 1
    Loop
    If p < Line.Length And Line.SubString2(p, p + 1) = "(" Then Return "function"
    If IsB4XLanguage(Language) = False And Value.Length > 0 Then
        Dim iFirst As Int = Asc(Value)
        If iFirst >= 65 And iFirst <= 90 Then Return "type"
    End If
    Return "plain"
End Sub

Private Sub GetPreviousWord(Line As String, StartIndex As Int) As String
    Dim p As Int = StartIndex - 1
    Dim ch As String
    Do While p >= 0
        ch = Line.SubString2(p, p + 1)
        If ch <> " " And ch <> Chr(9) Then Exit
        p = p - 1
    Loop
    Dim finish As Int = p + 1
    Do While p >= 0
        ch = Line.SubString2(p, p + 1)
        If IsIdentifierPart(ch) = False Then Exit
        p = p - 1
    Loop
    Return Line.SubString2(p + 1, finish)
End Sub

Private Sub IsB4XKeyword(Value As String) As Boolean
    Dim words As String = " array as catch continue dim do each else elseif end exit for if in loop next private public raiseevent return select sleep step sub then to try type until wait while "
    Return words.Contains(" " & Value & " ")
End Sub

Private Sub IsB4XOperatorWord(Value As String) As Boolean
    Return Value = "and" Or Value = "or" Or Value = "xor" Or Value = "not" Or Value = "mod" Or Value = "is"
End Sub

Private Sub IsB4XType(Value As String) As Boolean
    Dim words As String = " boolean byte char double float int long object short string list map uint ulong "
    Return words.Contains(" " & Value & " ")
End Sub

Private Sub IsKeyword(Value As String, Language As String) As Boolean
    Dim common As String = " if else for while do switch case break continue return throw try catch finally new class extends implements interface enum import package public private protected static final void null true false this super const let var function async await yield typeof instanceof in of export default from as get set lambda fun val object companion override suspend data sealed when lateinit internal abstract open inline reified operator infix where vararg delegate by init constructor throws transient volatile synchronized native assert namespace using virtual ref out params readonly dynamic echo print include require trait use foreach endforeach endif endfor endwhile endclass endfunction "
    Dim python As String = " def class return if elif else for while break continue pass lambda yield with as import from try except finally raise global nonlocal and or not is in async await self none true false "
    Dim sql As String = " select from where join inner left right outer on as insert into values update set delete create alter drop table index primary key foreign references null not and or like between group by order having limit offset distinct count sum avg min max case when then else end union all exists "
    Dim json As String = " true false null "
    Select Case Language
        Case "python", "py"
            Return python.Contains(" " & Value & " ")
        Case "sql"
            Return sql.Contains(" " & Value & " ")
        Case "json"
            Return json.Contains(" " & Value & " ")
        Case "xml", "html", "css", "yaml", "yml"
            Return False
        Case Else
            Return common.Contains(" " & Value & " ")
    End Select
End Sub

Private Sub IsB4XConstant(Value As String) As Boolean
    Return Value = "true" Or Value = "false" Or Value = "null" Or Value = "me" Or Value = "ce" Or Value = "cpi" Or Value = "crlf" Or Value = "quote" Or Value = "tab"
End Sub

Private Sub IsConstant(Value As String) As Boolean
    Return Value = "true" Or Value = "false" Or Value = "null" Or Value = "undefined" Or Value = "none"
End Sub

Private Sub IsNumberStart(Line As String, Position As Int) As Boolean
    Dim ch As String = Line.SubString2(Position, Position + 1)
    If IsDigit(ch) Then Return True
    If ch = "." And Position + 1 < Line.Length Then
        Return IsDigit(Line.SubString2(Position + 1, Position + 2))
    End If
    Return False
End Sub

Private Sub ReadNumberEnd(Line As String, StartIndex As Int, Language As String) As Int
    Dim i As Int = StartIndex
    If i + 1 < Line.Length And Line.SubString2(i, i + 2).ToLowerCase = "0x" Then
        i = i + 2
        Do While i < Line.Length And IsHexDigit(Line.SubString2(i, i + 1))
            i = i + 1
        Loop
        Return i
    End If

    If Line.SubString2(i, i + 1) = "." Then i = i + 1
    Do While i < Line.Length And IsDigit(Line.SubString2(i, i + 1))
        i = i + 1
    Loop
    If i < Line.Length And Line.SubString2(i, i + 1) = "." Then
        If i + 1 < Line.Length And IsDigit(Line.SubString2(i + 1, i + 2)) Then
            i = i + 1
            Do While i < Line.Length And IsDigit(Line.SubString2(i, i + 1))
                i = i + 1
            Loop
        End If
    End If
    If i < Line.Length And (Line.SubString2(i, i + 1) = "e" Or Line.SubString2(i, i + 1) = "E") Then
        Dim exponentStart As Int = i
        i = i + 1
        If i < Line.Length And (Line.SubString2(i, i + 1) = "+" Or Line.SubString2(i, i + 1) = "-") Then i = i + 1
        Dim digitStart As Int = i
        Do While i < Line.Length And IsDigit(Line.SubString2(i, i + 1))
            i = i + 1
        Loop
        If i = digitStart Then i = exponentStart
    End If
    Return i
End Sub

Private Sub IsHexDigit(sValue As String) As Boolean
    If sValue.Length = 0 Then Return False
    Dim iCode As Int = Asc(sValue)
    Return (iCode >= 48 And iCode <= 57) Or (iCode >= 97 And iCode <= 102) Or (iCode >= 65 And iCode <= 70)
End Sub

Private Sub GetOperatorAt(Line As String, Position As Int) As String
    Dim rest As String = Line.SubString(Position)
    If rest.StartsWith(">>>") Then Return ">>>"
    If rest.StartsWith("===") Then Return "==="
    If rest.StartsWith("!==") Then Return "!=="
    If rest.StartsWith("**=") Then Return "**="
    If rest.StartsWith(">>=") Then Return ">>="
    If rest.StartsWith("<<=") Then Return "<<="
    If rest.StartsWith("=>") Then Return "=>"
    If rest.StartsWith("->") Then Return "->"
    If rest.StartsWith("==") Then Return "=="
    If rest.StartsWith("!=") Then Return "!="
    If rest.StartsWith("<>") Then Return "<>"
    If rest.StartsWith(">=") Then Return ">="
    If rest.StartsWith("<=") Then Return "<="
    If rest.StartsWith("&&") Then Return "&&"
    If rest.StartsWith("||") Then Return "||"
    If rest.StartsWith("??") Then Return "??"
    If rest.StartsWith("?.") Then Return "?."
    If rest.StartsWith("++") Then Return "++"
    If rest.StartsWith("--") Then Return "--"
    If rest.StartsWith("+=") Then Return "+="
    If rest.StartsWith("-=") Then Return "-="
    If rest.StartsWith("*=") Then Return "*="
    If rest.StartsWith("/=") Then Return "/="
    If rest.StartsWith("%=") Then Return "%="
    If rest.StartsWith("&=") Then Return "&="
    If rest.StartsWith("|=") Then Return "|="
    If rest.StartsWith("^=") Then Return "^="
    If rest.StartsWith("<<") Then Return "<<"
    If rest.StartsWith(">>") Then Return ">>"
    If rest.StartsWith("**") Then Return "**"
    If rest.StartsWith(":=") Then Return ":="
    If "+-*/%=!<>&|^~".Contains(Line.SubString2(Position, Position + 1)) Then
        Return Line.SubString2(Position, Position + 1)
    End If
    Return ""
End Sub

Private Sub IsDigit(sValue As String) As Boolean
    If sValue.Length = 0 Then Return False
    Dim iCode As Int = Asc(sValue)
    Return iCode >= 48 And iCode <= 57
End Sub

Private Sub IsIdentifierStart(sValue As String) As Boolean
    If sValue.Length = 0 Then Return False
    Dim iCode As Int = Asc(sValue)
    Return (iCode >= 97 And iCode <= 122) Or (iCode >= 65 And iCode <= 90) Or sValue = "_" Or sValue = "$"
End Sub

Private Sub IsIdentifierPart(Value As String) As Boolean
    Return IsIdentifierStart(Value) Or IsDigit(Value)
End Sub

Private Sub AddToken(Target As List, Value As String, Kind As String)
    If Value.Length = 0 Then Return
    Dim token As Map
    token.Initialize
    token.Put("Text", Value)
    token.Put("Kind", Kind)
    Target.Add(token)
End Sub

#Region Formatting
Public Sub FormatCode(sSource As String, sLanguage As String) As String
    If sSource = Null Then Return ""
    Dim sClean As String = DedentSource(sSource)
    If sClean.Trim.Length = 0 Then Return sClean
    Dim sLang As String = sLanguage.Trim.ToLowerCase
    Select Case sLang
        Case "json"
            Return FormatJson(sClean)
        Case "b4x", "b4a", "b4i", "b4j", "b4r", "basic", "vb", "vba"
            Return FormatB4X(sClean, sLang)
        Case "javascript", "js", "typescript", "ts", "java", "kotlin", "kt", "c", "cpp", "csharp", "cs", "go", "rust", "swift", "dart", "php", "css", "scss"
            Return FormatBraceLanguage(sClean, sLang)
        Case "xml", "html", "svg"
            Return FormatMarkup(sClean)
        Case "sql"
            Return FormatSql(sClean)
        Case Else
            Return sClean
    End Select
End Sub

Public Sub DedentSource(sSource As String) As String
    Dim sNorm As String = sSource.Replace(Chr(13) & Chr(10), Chr(10)).Replace(Chr(13), Chr(10)).Replace(CRLF, Chr(10))
    Dim sLines() As String = SplitLines(sNorm)
    Dim iMinIndent As Int = -1
    Dim i As Int
    For i = 0 To sLines.Length - 1
        sLines(i) = ExpandLeadingTabs(TrimRight(sLines(i)))
        If sLines(i).Trim.Length > 0 Then
            Dim iLead As Int = CountLeadingSpaces(sLines(i))
            If iMinIndent = -1 Or iLead < iMinIndent Then
                iMinIndent = iLead
            End If
        End If
    Next
    If iMinIndent <= 0 Then
        Return JoinLines(sLines)
    End If
    For i = 0 To sLines.Length - 1
        If sLines(i).Trim.Length = 0 Then
            sLines(i) = ""
        Else If sLines(i).Length >= iMinIndent Then
            sLines(i) = sLines(i).SubString(iMinIndent)
        End If
    Next
    Return JoinLines(sLines)
End Sub

Private Sub FormatJson(sSource As String) As String
    Dim lstLines As List = Tokenize(sSource, "json")
    Dim lstFlat As List
    lstFlat.Initialize
    For Each lstRow As List In lstLines
        For Each mTok As Map In lstRow
            Dim sVal As String = mTok.Get("Text")
            If sVal.Trim.Length > 0 Then
                lstFlat.Add(mTok)
            End If
        Next
    Next
    If lstFlat.Size = 0 Then Return sSource

    Dim sbOut As StringBuilder
    sbOut.Initialize
    Dim iIndent As Int = 0
    Dim i As Int = 0
    Do While i < lstFlat.Size
        Dim mTok As Map = lstFlat.Get(i)
        Dim sText As String = mTok.Get("Text")
        If sText = "{" Or sText = "[" Then
            Dim sClose As String = IIf(sText = "{", "}", "]")
            If i + 1 < lstFlat.Size Then
                Dim mNext As Map = lstFlat.Get(i + 1)
                If mNext.Get("Text") = sClose Then
                    sbOut.Append(sText).Append(sClose)
                    i = i + 2
                    Continue
                End If
            End If
            sbOut.Append(sText).Append(Chr(10))
            iIndent = iIndent + 1
            sbOut.Append(IndentSpaces(iIndent))
        Else If sText = "}" Or sText = "]" Then
            iIndent = Max(0, iIndent - 1)
            sbOut.Append(Chr(10)).Append(IndentSpaces(iIndent)).Append(sText)
        Else If sText = "," Then
            sbOut.Append(",").Append(Chr(10)).Append(IndentSpaces(iIndent))
        Else If sText = ":" Then
            sbOut.Append(": ")
        Else
            sbOut.Append(sText)
        End If
        i = i + 1
    Loop
    Return sbOut.ToString
End Sub

Private Sub FormatB4X(sSource As String, sLanguage As String) As String
    Reset
    Dim sLines() As String = SplitLines(sSource)
    Dim lstOut As List
    lstOut.Initialize
    Dim iIndent As Int = 0
    Dim bInSmart As Boolean = False
    Dim bPrevContinued As Boolean = False

    For Each sLine As String In sLines
        Dim sExpanded As String = ExpandLeadingTabs(TrimRight(sLine))
        Dim lstTokens As List = TokenizeLine(sExpanded, sLanguage)
        If bInSmart Then
            lstOut.Add(sExpanded)
            bInSmart = mSmartString
            Continue
        End If
        Dim sTrimmed As String = sExpanded.Trim
        If sTrimmed.Length = 0 Then
            lstOut.Add("")
            bPrevContinued = False
            bInSmart = mSmartString
            Continue
        End If

        Dim lstWords As List = ExtractB4XLineWords(lstTokens)
        Dim sW1 As String = ""
        Dim sW2 As String = ""
        Dim sLast As String = ""
        If lstWords.Size >= 1 Then sW1 = lstWords.Get(0)
        If lstWords.Size >= 2 Then sW2 = lstWords.Get(1)
        If lstWords.Size >= 1 Then sLast = lstWords.Get(lstWords.Size - 1)

        If bPrevContinued Then
            lstOut.Add(IndentSpaces(iIndent + 1) & sTrimmed)
            bPrevContinued = (sLast = "_")
            bInSmart = mSmartString
            Continue
        End If

        Dim iLineIndent As Int = iIndent
        Dim bMidBlock As Boolean = False
        If sW1 = "end" Then
            If sW2 = "select" Then
                iIndent = Max(0, iIndent - 2)
            Else
                iIndent = Max(0, iIndent - 1)
            End If
            iLineIndent = iIndent
        Else If sW1 = "next" Or sW1 = "loop" Or sW1 = "wend" Or sW1 = "#end" Then
            iIndent = Max(0, iIndent - 1)
            iLineIndent = iIndent
        Else If sW1 = "else" Or sW1 = "elseif" Or sW1 = "catch" Or sW1 = "case" Or sW1 = "#else" Or sW1 = "#elseif" Then
            iLineIndent = Max(0, iIndent - 1)
            bMidBlock = True
        End If

        lstOut.Add(IndentSpaces(iLineIndent) & sTrimmed)

        If bMidBlock = False Then
            If sW1 = "select" Then
                iIndent = iIndent + 2
            Else If sW1 = "sub" Or sW1 = "type" Or sW1 = "for" Or sW1 = "do" Or sW1 = "while" Or sW1 = "try" Or sW1 = "#region" Or sW1 = "#if" Then
                iIndent = iIndent + 1
            Else If sW1 = "if" And sLast = "then" Then
                iIndent = iIndent + 1
            End If
        End If

        bPrevContinued = (sLast = "_")
        bInSmart = mSmartString
    Next

    Dim sResult(lstOut.Size) As String
    For i = 0 To lstOut.Size - 1
        sResult(i) = lstOut.Get(i)
    Next
    Return JoinLines(sResult)
End Sub

Private Sub ExtractB4XLineWords(lstTokens As List) As List
    Dim lstOut As List
    lstOut.Initialize
    For Each mTok As Map In lstTokens
        Dim sKind As String = mTok.Get("Kind")
        If sKind = "comment" Then Exit
        Dim sText As String = mTok.Get("Text")
        Dim sTrim As String = sText.Trim
        If sTrim.Length = 0 Then Continue
        If sKind = "keyword" And sTrim.StartsWith("#") Then
            Dim sLowerDir As String = sTrim.ToLowerCase
            If sLowerDir.StartsWith("#end") Then
                lstOut.Add("#end")
            Else If sLowerDir.StartsWith("#elseif") Or sLowerDir.StartsWith("#else if") Then
                lstOut.Add("#elseif")
            Else If sLowerDir.StartsWith("#else") Then
                lstOut.Add("#else")
            Else If sLowerDir.StartsWith("#if") Then
                lstOut.Add("#if")
            Else If sLowerDir.StartsWith("#region") Then
                lstOut.Add("#region")
            Else
                lstOut.Add(sLowerDir)
            End If
            Exit
        End If
        lstOut.Add(sTrim.ToLowerCase)
    Next
    Return lstOut
End Sub

Private Sub FormatBraceLanguage(sSource As String, sLanguage As String) As String
    Dim lstTokenLines As List = Tokenize(sSource, sLanguage)
    Dim lstOut As List
    lstOut.Initialize
    Dim sbLine As StringBuilder
    sbLine.Initialize
    Dim iIndent As Int = 0
    Dim iParenDepth As Int = 0

    For Each lstRow As List In lstTokenLines
        If lstRow.Size = 0 Then
            FlushBraceLine(sbLine, lstOut, iIndent)
            lstOut.Add("")
            Continue
        End If
        Dim iCount As Int = lstRow.Size
        Dim i As Int = 0
        Do While i < iCount
            Dim mTok As Map = lstRow.Get(i)
            Dim sText As String = mTok.Get("Text")
            Dim sKind As String = mTok.Get("Kind")

            If sText.Trim.Length = 0 Then
                If sbLine.Length > 0 And sbLine.ToString.EndsWith(" ") = False Then
                    sbLine.Append(" ")
                End If
                i = i + 1
                Continue
            End If

            If sKind = "comment" Then
                If sbLine.Length > 0 And sbLine.ToString.EndsWith(" ") = False Then
                    sbLine.Append(" ")
                End If
                sbLine.Append(sText)
                FlushBraceLine(sbLine, lstOut, iIndent)
                i = i + 1
                Continue
            End If

            If sKind = "string" Then
                sbLine.Append(sText)
                i = i + 1
                Continue
            End If

            If sText = "(" Then
                iParenDepth = iParenDepth + 1
                sbLine.Append(sText)
            Else If sText = ")" Then
                iParenDepth = Max(0, iParenDepth - 1)
                sbLine.Append(sText)
            Else If sText = "{" Then
                Dim iNextIdx As Int = FindNextNonSpaceToken(lstRow, i + 1)
                If iNextIdx <> -1 Then
                    Dim mNext As Map = lstRow.Get(iNextIdx)
                    If mNext.Get("Text") = "}" Then
                        If sbLine.Length > 0 And sbLine.ToString.EndsWith(" ") = False Then
                            sbLine.Append(" ")
                        End If
                        sbLine.Append("{}")
                        i = iNextIdx + 1
                        Continue
                    End If
                End If
                If sbLine.Length > 0 And sbLine.ToString.EndsWith(" ") = False Then
                    sbLine.Append(" ")
                End If
                sbLine.Append("{")
                FlushBraceLine(sbLine, lstOut, iIndent)
                iIndent = iIndent + 1
            Else If sText = "}" Then
                FlushBraceLine(sbLine, lstOut, iIndent)
                iIndent = Max(0, iIndent - 1)
                sbLine.Append("}")
                Dim iAfterClose As Int = FindNextNonSpaceToken(lstRow, i + 1)
                If iAfterClose <> -1 Then
                    Dim mAfter As Map = lstRow.Get(iAfterClose)
                    Dim sAfterText As String = mAfter.Get("Text")
                    If sAfterText = "else" Or sAfterText = "catch" Or sAfterText = "finally" Or sAfterText = "while" Or sAfterText = ";" Or sAfterText = "," Or sAfterText = ")" Then
                        If sAfterText = "else" Or sAfterText = "catch" Or sAfterText = "finally" Or sAfterText = "while" Then
                            sbLine.Append(" ")
                        End If
                    Else
                        FlushBraceLine(sbLine, lstOut, iIndent)
                    End If
                Else
                    FlushBraceLine(sbLine, lstOut, iIndent)
                End If
            Else If sText = ";" Then
                sbLine.Append(";")
                If iParenDepth = 0 Then
                    Dim iAfterSemi As Int = FindNextNonSpaceToken(lstRow, i + 1)
                    If iAfterSemi <> -1 Then
                        Dim mComment As Map = lstRow.Get(iAfterSemi)
                        If mComment.Get("Kind") = "comment" Then
                            sbLine.Append(" ")
                        Else
                            FlushBraceLine(sbLine, lstOut, iIndent)
                        End If
                    Else
                        FlushBraceLine(sbLine, lstOut, iIndent)
                    End If
                Else
                    sbLine.Append(" ")
                End If
            Else
                sbLine.Append(sText)
            End If
            i = i + 1
        Loop
        FlushBraceLine(sbLine, lstOut, iIndent)
    Next

    Dim sResult(lstOut.Size) As String
    For j = 0 To lstOut.Size - 1
        sResult(j) = lstOut.Get(j)
    Next
    Return JoinLines(sResult)
End Sub

Private Sub FindNextNonSpaceToken(lstRow As List, iStartIndex As Int) As Int
    For i = iStartIndex To lstRow.Size - 1
        Dim mTok As Map = lstRow.Get(i)
        Dim sText As String = mTok.Get("Text")
        If sText.Trim.Length > 0 Then Return i
    Next
    Return -1
End Sub

Private Sub FlushBraceLine(sbLine As StringBuilder, lstOut As List, iIndent As Int)
    Dim sContent As String = TrimRight(sbLine.ToString).Trim
    sbLine.Initialize
    If sContent.Length > 0 Then
        lstOut.Add(IndentSpaces(iIndent) & sContent)
    End If
End Sub

Private Sub FormatMarkup(sSource As String) As String
    Dim sSplitTags As String = SplitAdjacentMarkupTags(sSource)
    Dim sLines() As String = SplitLines(sSplitTags)
    Dim lstOut As List
    lstOut.Initialize
    Dim iIndent As Int = 0
    Dim bInComment As Boolean = False

    For Each sLine As String In sLines
        Dim sTrim As String = TrimRight(sLine).Trim
        If sTrim.Length = 0 Then
            lstOut.Add("")
            Continue
        End If
        If bInComment Then
            lstOut.Add(IndentSpaces(iIndent) & sTrim)
            If sTrim.Contains("-->") Then bInComment = False
            Continue
        End If
        If sTrim.StartsWith("<!--") Then
            lstOut.Add(IndentSpaces(iIndent) & sTrim)
            If sTrim.Contains("-->") = False Then bInComment = True
            Continue
        End If

        If sTrim.StartsWith("</") Then
            iIndent = Max(0, iIndent - 1)
            lstOut.Add(IndentSpaces(iIndent) & sTrim)
            Continue
        End If

        lstOut.Add(IndentSpaces(iIndent) & sTrim)
        If sTrim.StartsWith("<") And sTrim.StartsWith("<!") = False And sTrim.StartsWith("<?") = False Then
            If sTrim.EndsWith("/>") = False And sTrim.Contains("</") = False And IsHtmlVoidTag(sTrim) = False Then
                iIndent = iIndent + 1
            End If
        End If
    Next

    Dim sResult(lstOut.Size) As String
    For i = 0 To lstOut.Size - 1
        sResult(i) = lstOut.Get(i)
    Next
    Return JoinLines(sResult)
End Sub

Private Sub SplitAdjacentMarkupTags(sSource As String) As String
    Dim sbOut As StringBuilder
    sbOut.Initialize
    Dim bInQuote As Boolean = False
    Dim sQuote As String = ""
    Dim bInComment As Boolean = False
    Dim i As Int = 0
    Do While i < sSource.Length
        If bInComment Then
            If i + 2 < sSource.Length And sSource.SubString2(i, i + 3) = "-->" Then
                sbOut.Append("-->")
                i = i + 3
                bInComment = False
            Else
                sbOut.Append(sSource.SubString2(i, i + 1))
                i = i + 1
            End If
            Continue
        End If
        Dim sCh As String = sSource.SubString2(i, i + 1)
        If bInQuote Then
            sbOut.Append(sCh)
            If sCh = sQuote Then bInQuote = False
            i = i + 1
            Continue
        End If
        If sCh = Chr(34) Or sCh = "'" Then
            bInQuote = True
            sQuote = sCh
            sbOut.Append(sCh)
            i = i + 1
            Continue
        End If
        If i + 3 < sSource.Length And sSource.SubString2(i, i + 4) = "<!--" Then
            bInComment = True
            sbOut.Append("<!--")
            i = i + 4
            Continue
        End If
        sbOut.Append(sCh)
        If sCh = ">" Then
            Dim j As Int = i + 1
            Do While j < sSource.Length And (sSource.SubString2(j, j + 1) = " " Or sSource.SubString2(j, j + 1) = Chr(9))
                j = j + 1
            Loop
            If j < sSource.Length And sSource.SubString2(j, j + 1) = "<" Then
                sbOut.Append(Chr(10))
                i = j
                Continue
            End If
        End If
        i = i + 1
    Loop
    Return sbOut.ToString
End Sub

Private Sub IsHtmlVoidTag(sTagLine As String) As Boolean
    Dim iEnd As Int = 1
    Do While iEnd < sTagLine.Length
        Dim sCh As String = sTagLine.SubString2(iEnd, iEnd + 1)
        If sCh = " " Or sCh = ">" Or sCh = "/" Then Exit
        iEnd = iEnd + 1
    Loop
    Dim sName As String = sTagLine.SubString2(1, iEnd).ToLowerCase
    Dim sVoid As String = " area base br col embed hr img input link meta param source track wbr "
    Return sVoid.Contains(" " & sName & " ")
End Sub

Private Sub FormatSql(sSource As String) As String
    Dim lstLines As List = Tokenize(sSource, "sql")
    Dim lstOut As List
    lstOut.Initialize
    Dim sbLine As StringBuilder
    sbLine.Initialize
    Dim sClauses As String = " select from where join inner left right outer on group order having limit offset union values set "
    Dim sSubClauses As String = " and or "

    For Each lstRow As List In lstLines
        If lstRow.Size = 0 Then
            FlushSqlLine(sbLine, lstOut, 0)
            lstOut.Add("")
            Continue
        End If
        Dim iIndent As Int = 0
        Dim sPrevWord As String = ""
        Dim i As Int = 0
        Do While i < lstRow.Size
            Dim mTok As Map = lstRow.Get(i)
            Dim sText As String = mTok.Get("Text")
            Dim sKind As String = mTok.Get("Kind")
            If sText.Trim.Length = 0 Then
                If sbLine.Length > 0 And sbLine.ToString.EndsWith(" ") = False Then
                    sbLine.Append(" ")
                End If
                i = i + 1
                Continue
            End If
            Dim sLower As String = sText.ToLowerCase
            Dim bIsJoinedJoin As Boolean = (sLower = "join") And (sPrevWord = "inner" Or sPrevWord = "left" Or sPrevWord = "right" Or sPrevWord = "outer")
            If sKind = "keyword" And sClauses.Contains(" " & sLower & " ") And bIsJoinedJoin = False Then
                If sbLine.Length > 0 Then
                    FlushSqlLine(sbLine, lstOut, iIndent)
                End If
                iIndent = 0
                sbLine.Append(sText)
            Else If sKind = "operator" And sSubClauses.Contains(" " & sLower & " ") And sbLine.Length > 40 Then
                FlushSqlLine(sbLine, lstOut, iIndent)
                iIndent = 1
                sbLine.Append(sText)
            Else
                sbLine.Append(sText)
            End If
            sPrevWord = sLower
            i = i + 1
        Loop
        FlushSqlLine(sbLine, lstOut, iIndent)
    Next

    Dim sResult(lstOut.Size) As String
    For j = 0 To lstOut.Size - 1
        sResult(j) = lstOut.Get(j)
    Next
    Return JoinLines(sResult)
End Sub

Private Sub FlushSqlLine(sbLine As StringBuilder, lstOut As List, iIndent As Int)
    Dim sContent As String = TrimRight(sbLine.ToString).Trim
    sbLine.Initialize
    If sContent.Length > 0 Then
        lstOut.Add(IndentSpaces(iIndent) & sContent)
    End If
End Sub

Private Sub ExpandLeadingTabs(sLine As String) As String
    Dim i As Int = 0
    Dim sbLead As StringBuilder
    sbLead.Initialize
    Do While i < sLine.Length
        Dim sCh As String = sLine.SubString2(i, i + 1)
        If sCh = " " Then
            sbLead.Append(" ")
        Else If sCh = Chr(9) Then
            sbLead.Append("    ")
        Else
            Exit
        End If
        i = i + 1
    Loop
    Return sbLead.ToString & sLine.SubString(i)
End Sub

Private Sub CountLeadingSpaces(sLine As String) As Int
    Dim i As Int = 0
    Do While i < sLine.Length And sLine.SubString2(i, i + 1) = " "
        i = i + 1
    Loop
    Return i
End Sub

Private Sub TrimRight(sLine As String) As String
    Dim i As Int = sLine.Length - 1
    Do While i >= 0
        Dim sCh As String = sLine.SubString2(i, i + 1)
        If sCh <> " " And sCh <> Chr(9) Then Exit
        i = i - 1
    Loop
    Return sLine.SubString2(0, i + 1)
End Sub

Private Sub IndentSpaces(iLevel As Int) As String
    If iLevel <= 0 Then Return ""
    Dim sbSpaces As StringBuilder
    sbSpaces.Initialize
    For i = 1 To iLevel
        sbSpaces.Append("    ")
    Next
    Return sbSpaces.ToString
End Sub

Private Sub JoinLines(sLines() As String) As String
    Dim sbOut As StringBuilder
    sbOut.Initialize
    For i = 0 To sLines.Length - 1
        If i > 0 Then sbOut.Append(Chr(10))
        sbOut.Append(sLines(i))
    Next
    Return sbOut.ToString
End Sub
#End Region
