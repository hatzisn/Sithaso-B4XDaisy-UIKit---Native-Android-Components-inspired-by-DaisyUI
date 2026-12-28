B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Class
Version=10.2
@EndOfDesignText@
' SithasoB4XFetch
' Cross-platform B4X (B4A, B4J, B4i) counterpart to BANano SDUIFetch.
'
' Dependencies:
'   B4A: OkHttpUtils2, StringUtils, JSON
'   B4J: jOkHttpUtils2, jStringUtils, Json
'   B4i: iHttpUtils2, iStringUtils, iJSON
'
' IMPORTANT:
'   Use one instance per concurrently-running request.
'   A single instance is intended for sequential requests because Response,
'   Success, Status and related fields represent that instance's latest result.
'
' Typical use:
'   Dim http As SithasoB4XFetch
'   http.Initialize("https://api.example.com")
'   http.SetURL("/items")
'   http.AddHeader("X-API-Key", apiKey)
'   Wait For (http.Get) Complete (ok As Boolean)
'   If ok Then Log(http.GetResponseString)
'
' Request inputs (parameters, data, form fields, files) are cleared after each
' send, so the same instance can be reused for sequential requests without
' leaking state into the next one.

Private Sub Class_Globals
    ' Connection and request construction state.
    Private mBaseURL As String
    Private mOriginalBaseURL As String
    Private mURL As String
    Private mHeaders As Map
    Private mParameters As Map
    Private mData As Map
    Private mSchema As Map
    Private mFormData As Map
    Private mFormFiles As List
    Private mHasFormData As Boolean
    Private mContentType As String
    Private mTimeout As Int
    Private mNoCache As Boolean
    Private mRedirect As String

    ' Transport and response parsing state.
    Private su As StringUtils
    Private mResponseObject As Object
    Private mError As String

    ' Result of the most recent request. These fields are reset at the start of each send.
    Public Success As Boolean
    Public OK As Boolean
    Public Status As String
    Public StatusText As String
    Public Response As Map
    Public Body As String                 'Raw outgoing request body (optional)
    Public ResponseBody As String          'Unparsed response text
    Public ShowLog As Boolean
    Public PostDataAsSearchParams As Boolean
    Public GetHeadersFromFormData As Boolean
    Private mNoCors As Boolean
    Public Mode As String

    ' Field type declarations used to coerce values added through AddData and AddParameter.
    Public Const DB_BOOL As String = "BOOL"
    Public Const DB_INT As String = "INT"
    Public Const DB_STRING As String = "STRING"
    Public Const DB_DOUBLE As String = "DOUBLE"
End Sub

' Normalizes Null and the string literal null to an empty string.
Private Sub SafeStr(s As String) As String
    If s = Null Or s = "null" Then Return ""
    Return s
End Sub

' Initializes the client and resets all request and response state. Use one instance per concurrently running request.
Public Sub Initialize(URL As String)
    mOriginalBaseURL = SafeStr(URL).Trim
    mBaseURL = mOriginalBaseURL
    mURL = mOriginalBaseURL

    mHeaders.Initialize
    mParameters.Initialize
    mData.Initialize
    mSchema.Initialize
    mFormData.Initialize
    mFormFiles.Initialize

    Response.Initialize
    mResponseObject = Response
    Success = False
    OK = False
    Status = ""
    StatusText = ""
    Body = ""
    ResponseBody = ""
    mError = ""
    mContentType = ""
    mTimeout = 30000
    mNoCache = False
    mNoCors = False
    Mode = ""
    mRedirect = ""
    ShowLog = False
    PostDataAsSearchParams = False
    GetHeadersFromFormData = False
    mHasFormData = False
End Sub

' ---------------------------------------------------------------------------
' Configuration and compatibility methods
' ---------------------------------------------------------------------------

' Sets the base URL used to resolve relative request URLs.
Public Sub SetBaseURL(URL As String)
    mOriginalBaseURL = SafeStr(URL).Trim
    mBaseURL = mOriginalBaseURL
    mURL = mOriginalBaseURL
End Sub

' Sets the next request URL. Absolute URLs replace the base; relative paths are joined to it.
Public Sub SetURL(URL As String)
    URL = SafeStr(URL).Trim
    Dim lowerURL As String = URL.ToLowerCase
    If lowerURL.StartsWith("http://") Or lowerURL.StartsWith("https://") Then
        mURL = URL
    Else If mOriginalBaseURL = "" Or URL = "" Then
        If URL = "" Then
            mURL = mOriginalBaseURL
        Else
            mURL = URL
        End If
    Else If URL.StartsWith("?") Or URL.StartsWith("#") Then
        mURL = mOriginalBaseURL & URL
    Else
        Dim base As String = mOriginalBaseURL
        If base.EndsWith("/") And URL.StartsWith("/") Then
            URL = URL.SubString(1)
        Else If base.EndsWith("/") = False And URL.StartsWith("/") = False Then
            URL = "/" & URL
        End If
        mURL = base & URL
    End If
    If ShowLog Then Log("SithasoB4XFetch.SetURL: " & mURL)
End Sub

' Adds or replaces a request header. Content-Type is stored separately and applied as the body type.
Public Sub AddHeader(Name As String, Value As String)
    Name = SafeStr(Name)
    If Name = "" Then Return
    Value = SafeStr(Value)
    If Name.EqualsIgnoreCase("Content-Type") Then
        mContentType = Value
        Return
    End If
    Dim existingKey As String = ""
    For Each k As String In mHeaders.Keys
        If k.EqualsIgnoreCase(Name) Then
            existingKey = k
            Exit
        End If
    Next
    If existingKey <> "" And existingKey <> Name Then mHeaders.Remove(existingKey)
    mHeaders.Put(Name, Value)
End Sub

' Adds every entry of a Map as a request header.
Public Sub AddHeaders(Headers As Map)
    If Headers = Null Or Headers.IsInitialized = False Then Return
    For Each Key As String In Headers.Keys
        Dim v As Object = Headers.Get(Key)
        If v = Null Then
            AddHeader(Key, "")
        Else
            AddHeader(Key, "" & v)
        End If
    Next
End Sub

' Adds a query string parameter, coerced by the declared schema when present.
Public Sub AddParameter(Name As String, Value As Object)
    Name = SafeStr(Name)
    If Name = "" Then Return
    Dim v As Object = ConvertBySchema(Name, Value)
    mParameters.Put(Name, v)
End Sub

' Adds every entry of a Map as a query string parameter.
Public Sub AddParameters(Params As Map)
    If Params = Null Or Params.IsInitialized = False Then Return
    For Each Key As String In Params.Keys
        AddParameter(Key, Params.Get(Key))
    Next
End Sub

' Adds every entry of a Map to the JSON request body.
Public Sub SetData(Data As Map)
    If Data = Null Or Data.IsInitialized = False Then Return
    For Each Key As String In Data.Keys
        AddData(Key, Data.Get(Key))
    Next
End Sub

' Sends a JSON array as the request body.
Public Sub SetDataList(Items As List)
    If Items = Null Or Items.IsInitialized = False Then Return
    mData.Clear
    Dim generator As JSONGenerator
    generator.Initialize2(Items)
    Body = generator.ToString
    If mContentType = "" Then SetContentTypeApplicationJSON
End Sub

' Adds a body field. Dotted names create nested maps.
Public Sub AddData(Name As String, Value As Object)
    Name = SafeStr(Name)
    If Name = "" Then Return
    Dim v As Object = ConvertBySchema(Name, Value)
    PutRecursive(mData, Name, v)
End Sub

' Adds a body field whose value is a List.
Public Sub AddDataList(Name As String, Value As List)
    Name = SafeStr(Name)
    If Name = "" Then Return
    PutRecursive(mData, Name, Value)
End Sub

' Adds a body field whose value is a Map.
Public Sub AddDataMap(Name As String, Value As Map)
    Name = SafeStr(Name)
    If Name = "" Then Return
    PutRecursive(mData, Name, Value)
End Sub

' Sets an HTTP Basic Authorization header from a user name and password.
Public Sub SetBasicAuthorization(UserName As String, Password As String)
    UserName = SafeStr(UserName)
    Password = SafeStr(Password)
    Dim raw() As Byte = (UserName & ":" & Password).GetBytes("UTF8")
    Dim encoded As String = su.EncodeBase64(raw).Replace(CRLF, "").Replace(Chr(10), "").Replace(Chr(13), "")
    AddHeader("Authorization", "Basic " & encoded)
End Sub

' Sets a Bearer Authorization header.
Public Sub SetAuthorizationBearerToken(Token As String)
    Token = SafeStr(Token)
    AddHeader("Authorization", "Bearer " & Token)
End Sub

' Sets the Content-Type used for non-multipart request bodies.
Public Sub SetContentType(Value As String)
    mContentType = SafeStr(Value)
End Sub

' Sets the body Content-Type to application/json.
Public Sub SetContentTypeApplicationJSON
    SetContentType("application/json; charset=utf-8")
End Sub

' Sets the body Content-Type to application/x-www-form-urlencoded.
Public Sub SetContentTypeApplication_X_WWW_Form_URLEncoded
    SetContentType("application/x-www-form-urlencoded")
End Sub

' Sets the URL-encoded Content-Type with an explicit UTF-8 charset.
Public Sub SetContentTypeApplication_X_WWW_Form_URLEncodedUTF8
    SetContentType("application/x-www-form-urlencoded;charset=utf-8")
End Sub

' Sets the request timeout in milliseconds. Values of zero or less keep the current timeout.
Public Sub setTimeout(Milliseconds As Int)
    If Milliseconds > 0 Then mTimeout = Milliseconds
End Sub

' Returns the request timeout in milliseconds.
Public Sub getTimeout As Int
    Return mTimeout
End Sub

' Enables or disables no-cache request headers.
Public Sub setNoCache(Value As Boolean)
    mNoCache = Value
End Sub

' Returns whether no-cache headers are sent.
Public Sub getNoCache As Boolean
    Return mNoCache
End Sub

' Sets the redirect mode forwarded to the HTTP client.
Public Sub setRedirect(Value As String)
    mRedirect = Value
End Sub

' Returns the configured redirect mode.
Public Sub getRedirect As String
    Return mRedirect
End Sub

' Configures the client to follow redirects.
Public Sub RedirectFollow
    setRedirect("follow")
End Sub

' Browser-only concepts retained as compatibility shims.
' CORS is enforced by browsers; native clients do not use no-cors mode.
Public Sub setNoCors(Value As Boolean)
    mNoCors = Value
End Sub

' Compatibility shim. Returns the stored flag; native transports do not use it.
Public Sub getNoCors As Boolean
    Return mNoCors
End Sub

' Compatibility shim. Referrer policies are browser-only.
Public Sub setReferrerPolicy(Value As String)
    'Not applicable to the native HTTP client.
End Sub

' Compatibility shim. CORS headers belong to server responses, not client requests.
Public Sub SetAccessControlAllowOrigin(Value As String)
    'This is a server response header, not a client request header.
    'Intentionally does not add it to the outgoing request.
End Sub

' Compatibility shim. CORS headers belong to server responses, not client requests.
Public Sub SetAccessControlAllowCredentials(Value As Boolean)
    'Server-side CORS setting; not applicable to native request configuration.
End Sub

' Compatibility shim. CORS headers belong to server responses, not client requests.
Public Sub SetAccessControlAllowMethods(Value As String)
    'Server-side CORS setting; not applicable to native request configuration.
End Sub

' Compatibility shim. CORS headers belong to server responses, not client requests.
Public Sub SetAccessControlAllowHeaders(Value As String)
    'Server-side CORS setting; not applicable to native request configuration.
End Sub

' Adds an Origin request header.
Public Sub SetOrigin(Value As String)
    AddHeader("Origin", Value)
End Sub

' ---------------------------------------------------------------------------
' Form data
' ---------------------------------------------------------------------------

' Switches the next POST, PUT, or PATCH to multipart form data and clears pending fields and files.
Public Sub NewFormData
    mFormData.Initialize
    mFormFiles.Initialize
    mHasFormData = True
End Sub

' Adds a text field to the pending multipart body.
Public Sub AddFormData(FieldName As String, FieldValue As Object)
    FieldName = SafeStr(FieldName)
    If FieldName = "" Then Return
    If FieldValue = Null Then FieldValue = ""
    mFormData.Put(FieldName, FieldValue)
    mHasFormData = True
End Sub

'Adds a file attachment for multipart POST requests using OkHttpUtils2's MultipartFileData.
'Auto-resolves ContentType from the FileName extension when empty or Null.
Public Sub AddFormFile(FieldName As String, Dir As String, FileName As String, ContentType As String)
    FieldName = SafeStr(FieldName).Trim
    FileName = SafeStr(FileName)
    If FieldName = "" Or FileName.Trim = "" Then Return
    Dir = SafeStr(Dir)
    ContentType = SafeStr(ContentType).Trim
    If ContentType = "" Then ContentType = GetMimeTypeByFileName(FileName)
    Dim fd As MultipartFileData
    fd.Initialize
    fd.KeyName = FieldName
    fd.Dir = Dir
    fd.FileName = FileName
    fd.ContentType = ContentType
    mFormFiles.Add(fd)
    mHasFormData = True
End Sub

' Maps a file extension to a MIME type, falling back to application/octet-stream.
Private Sub GetMimeTypeByFileName(FileName As String) As String
    Dim dotIdx As Int = FileName.LastIndexOf(".")
    If dotIdx < 0 Or dotIdx >= FileName.Length - 1 Then Return "application/octet-stream"
    Dim ext As String = FileName.SubString(dotIdx + 1).ToLowerCase
    Dim mimeMap As Map = CreateMap( _
        "jpg": "image/jpeg", "jpeg": "image/jpeg", "png": "image/png", _
        "gif": "image/gif", "bmp": "image/bmp", "ico": "image/x-icon", _
        "svg": "image/svg+xml", "webp": "image/webp", _
        "mp4": "video/mp4", "webm": "video/webm", "mov": "video/quicktime", _
        "avi": "video/x-msvideo", "mkv": "video/x-matroska", "mpeg": "video/mpeg", "mpg": "video/mpeg", _
        "mp3": "audio/mpeg", "wav": "audio/wav", "ogg": "audio/ogg", _
        "m4a": "audio/mp4", "aac": "audio/aac", "flac": "audio/flac", _
        "pdf": "application/pdf", "json": "application/json", _
        "txt": "text/plain", "log": "text/plain", "csv": "text/csv", _
        "html": "text/html", "htm": "text/html", "xml": "application/xml", _
        "zip": "application/zip")
    Return mimeMap.GetDefault(ext, "application/octet-stream")
End Sub

' Generates a unique boundary for a multipart PUT or PATCH body.
Private Sub NewMultipartBoundary As String
    Return "----SithasoB4XFetchBoundary" & DateTime.Now & Rnd(100000, 999999)
End Sub

' Converts a form field value to text for a multipart section.
Private Sub MultipartTextValue(Value As Object) As String
    If Value = Null Then Return ""
    Return "" & Value
End Sub

'Builds a raw multipart/form-data body. Used for PUT/PATCH because OkHttpUtils2
'only provides PostMultipart. POST continues to use job.PostMultipart.
Private Sub BuildMultipartBody(Fields As Map, Files As List, Boundary As String) As Byte()
    Dim eol As String = Chr(13) & Chr(10)
    Dim stream As OutputStream
    stream.InitializeToBytesArray(0)
    Dim first As Boolean = True

    If Fields <> Null And Fields.IsInitialized Then
        For Each key As String In Fields.Keys
            If first = False Then stream.WriteBytes(Array As Byte(13, 10), 0, 2)
            first = False
            Dim section As String = _
$"--${Boundary}${eol}Content-Disposition: form-data; name="${key}"${eol}${eol}${MultipartTextValue(Fields.Get(key))}"$
            Dim sb() As Byte = section.GetBytes("UTF8")
            stream.WriteBytes(sb, 0, sb.Length)
        Next
    End If

    If Files <> Null And Files.IsInitialized Then
        For Each fd As MultipartFileData In Files
            If first = False Then stream.WriteBytes(Array As Byte(13, 10), 0, 2)
            first = False
            Dim ctype As String = SafeStr(fd.ContentType)
            If ctype = "" Then ctype = "application/octet-stream"
            Dim head As String = _
$"--${Boundary}${eol}Content-Disposition: form-data; name="${fd.KeyName}"; filename="${fd.FileName}"${eol}Content-Type: ${ctype}${eol}${eol}"$
            Dim hb() As Byte = head.GetBytes("UTF8")
            stream.WriteBytes(hb, 0, hb.Length)
            Dim in As InputStream = File.OpenInput(fd.Dir, fd.FileName)
            File.Copy2(in, stream)
        Next
    End If

    If first = False Then stream.WriteBytes(Array As Byte(13, 10), 0, 2)
    Dim tail As String = $"--${Boundary}--${eol}"$
    Dim tb() As Byte = tail.GetBytes("UTF8")
    stream.WriteBytes(tb, 0, tb.Length)
    Return stream.ToBytesArray
End Sub

' ---------------------------------------------------------------------------
' Schema helpers
' ---------------------------------------------------------------------------

' Clears the field type map used to coerce request values.
Public Sub SchemaClear
    mSchema.Clear
End Sub

' Declares fields as DOUBLE so posted values are sent as numbers.
Public Sub SchemaAddDouble(Fields As List)
    If Fields = Null Or Fields.IsInitialized = False Then Return
    For Each Field As String In Fields
        mSchema.Put(Field, DB_DOUBLE)
    Next
End Sub

' Declares fields as BOOL so posted values are normalized to True or False.
Public Sub SchemaAddBoolean(Fields As List)
    If Fields = Null Or Fields.IsInitialized = False Then Return
    For Each Field As String In Fields
        mSchema.Put(Field, DB_BOOL)
    Next
End Sub

' Declares fields as INT so posted values are sent as integers.
Public Sub SchemaAddIntegers(Fields As List)
    If Fields = Null Or Fields.IsInitialized = False Then Return
    For Each Field As String In Fields
        mSchema.Put(Field, DB_INT)
    Next
End Sub

' Declares fields as STRING so posted values are sent as text.
Public Sub SchemaAddString(Fields As List)
    If Fields = Null Or Fields.IsInitialized = False Then Return
    For Each Field As String In Fields
        mSchema.Put(Field, DB_STRING)
    Next
End Sub

' Coerces a value to its declared schema type before serialization.
Private Sub ConvertBySchema(Name As String, Value As Object) As Object
    If mSchema.ContainsKey(Name) = False Then Return Value
    Dim DataType As String = mSchema.Get(Name)
    If Value = Null Then Return Null
    Select DataType
        Case DB_BOOL
            If Value Is Boolean Then Return Value
            Dim s As String = ("" & Value).Trim.ToLowerCase
            Return (s = "true" Or s = "1" Or s = "yes" Or s = "y" Or s = "on")
        Case DB_INT
            If Value Is Int Then Return Value
            If Value Is Long Or Value Is Double Or Value Is Float Then
                Dim n As Int = Value
                Return n
            End If
            Return ParseIntValue(Value)
        Case DB_DOUBLE
            If Value Is Double Then Return Value
            If Value Is Int Or Value Is Long Or Value Is Float Then
                Dim d As Double = Value
                Return d
            End If
            Return ParseDoubleValue(Value)
        Case DB_STRING
            Dim strVal As String = "" & Value
            If strVal.EqualsIgnoreCase("null") Or strVal.EqualsIgnoreCase("undefined") Then Return ""
            Return strVal
    End Select
    Return Value
End Sub

' Strips non-numeric characters so loosely typed values can be parsed.
Private Sub ExtractNumericString(Value As Object) As String
    Dim raw As String = ("" & Value).Trim
    If raw = "" Then Return "0"
    Dim sb As StringBuilder
    sb.Initialize
    For i = 0 To raw.Length - 1
        Dim ch As String = raw.CharAt(i)
        If "0123456789.-".IndexOf(ch) <> -1 Then sb.Append(ch)
    Next
    Dim cleaned As String = sb.ToString
    If cleaned = "" Or cleaned = "-" Or cleaned = "." Or cleaned = "-." Then Return "0"
    Return cleaned
End Sub

' Parses an arbitrary value as Int, returning 0 when parsing fails.
Private Sub ParseIntValue(Value As Object) As Int
    Dim cleaned As String = ExtractNumericString(Value)
    Try
        Dim d As Double = cleaned
        Dim res As Int = d
        Return res
    Catch
        Return 0
    End Try
End Sub

' Parses an arbitrary value as Double, returning 0 when parsing fails.
Private Sub ParseDoubleValue(Value As Object) As Double
    Dim cleaned As String = ExtractNumericString(Value)
    Try
        Dim res As Double = cleaned
        Return res
    Catch
        Return 0
    End Try
End Sub

' ---------------------------------------------------------------------------
' Public HTTP methods. Each returns a ResumableSub.
' ---------------------------------------------------------------------------

' Sends a GET request. Await with Wait For; returns True when the request succeeds.
Public Sub Get As ResumableSub
    Wait For (ExecuteRequest("GET")) Complete (Result As Boolean)
    Return Result
End Sub

' Sends a POST request. Uses JSON unless form data was prepared. Returns True on success.
Public Sub Post As ResumableSub
    Wait For (ExecuteRequest("POST")) Complete (Result As Boolean)
    Return Result
End Sub

' Sends a PUT request. Uses multipart when form data was prepared. Returns True on success.
Public Sub Put As ResumableSub
    Wait For (ExecuteRequest("PUT")) Complete (Result As Boolean)
    Return Result
End Sub

' Sends a PATCH request. Uses multipart when form data was prepared. Returns True on success.
Public Sub Patch As ResumableSub
    Wait For (ExecuteRequest("PATCH")) Complete (Result As Boolean)
    Return Result
End Sub

' Sends a DELETE request. Await with Wait For; returns True when the request succeeds.
Public Sub Delete As ResumableSub
    Wait For (ExecuteRequest("DELETE")) Complete (Result As Boolean)
    Return Result
End Sub

' Single dispatch path for every verb: snapshots inputs, sends the request, and parses the response.
Private Sub ExecuteRequest(Method As String) As ResumableSub
    ResetResponseState

    Dim RequestURL As String = BuildFinalURL
    Dim UseFormData As Boolean = (mHasFormData And (Method = "POST" Or Method = "PUT" Or Method = "PATCH"))
    Dim HasPayload As Boolean = (Method = "POST" Or Method = "PUT" Or Method = "PATCH")
    Dim RequestBody As String = ""
    Dim EffectiveContentType As String = ""

    If HasPayload And Not(UseFormData) Then
        RequestBody = BuildRequestBody
        EffectiveContentType = mContentType
        If PostDataAsSearchParams And Body = "" And mData.Size > 0 And EffectiveContentType = "" Then
            EffectiveContentType = "application/x-www-form-urlencoded;charset=utf-8"
        End If
    End If

    Dim TimeoutSnapshot As Int = mTimeout
    Dim NoCacheSnapshot As Boolean = mNoCache
    Dim HeadersSnapshot As Map
    HeadersSnapshot.Initialize
    For Each HeaderName As String In mHeaders.Keys
        HeadersSnapshot.Put(HeaderName, mHeaders.Get(HeaderName))
    Next

    Dim FormDataSnapshot As Map
    FormDataSnapshot.Initialize
    Dim FormFilesSnapshot As List
    FormFilesSnapshot.Initialize
    If UseFormData Then
        For Each FieldKey As String In mFormData.Keys
            FormDataSnapshot.Put(FieldKey, mFormData.Get(FieldKey))
        Next
        For Each fd As MultipartFileData In mFormFiles
            FormFilesSnapshot.Add(fd)
        Next
    End If

    ' Clear per-request inputs after snapshotting so sequential reuse has no stale state.
    mParameters.Clear
    mData.Clear
    mFormData.Clear
    mFormFiles.Clear
    mHasFormData = False
    Body = ""

    If RequestURL.Trim = "" Then
        mError = "Empty request URL."
        StatusText = mError
        Sleep(0)
        Return False
    End If

    If ShowLog Then
        Log("SithasoB4XFetch " & Method & " " & RequestURL)
        If RequestBody <> "" Then Log("SithasoB4XFetch Body: " & RequestBody)
    End If

    Dim job As HttpJob
    job.Initialize("", Me)

    'Submit the request first. Then configure the generated request object,
    'which is the supported OkHttpUtils2 pattern.
    Try
        Select Method
            Case "GET"
                job.Download(RequestURL)
            Case "POST"
                If UseFormData Then
                    Dim FormFieldsArg As Map
                    If FormDataSnapshot.Size > 0 Then FormFieldsArg = FormDataSnapshot
                    Dim FormFilesArg As List
                    If FormFilesSnapshot.Size > 0 Then FormFilesArg = FormFilesSnapshot
                    job.PostMultipart(RequestURL, FormFieldsArg, FormFilesArg)
                Else
                    job.PostString(RequestURL, RequestBody)
                End If
            Case "PUT"
                If UseFormData Then
                    Dim PutBoundary As String = NewMultipartBoundary
                    job.PutBytes(RequestURL, BuildMultipartBody(FormDataSnapshot, FormFilesSnapshot, PutBoundary))
                    job.GetRequest.SetHeader("Content-Type", "multipart/form-data; boundary=" & PutBoundary)
                Else
                    job.PutString(RequestURL, RequestBody)
                End If
            Case "PATCH"
                If UseFormData Then
                    Dim PatchBoundary As String = NewMultipartBoundary
                    job.PatchBytes(RequestURL, BuildMultipartBody(FormDataSnapshot, FormFilesSnapshot, PatchBoundary))
                    job.GetRequest.SetHeader("Content-Type", "multipart/form-data; boundary=" & PatchBoundary)
                Else
                    job.PatchString(RequestURL, RequestBody)
                End If
            Case "DELETE"
                job.Delete(RequestURL)
        End Select

        job.GetRequest.Timeout = TimeoutSnapshot

        For Each HeaderName As String In HeadersSnapshot.Keys
            job.GetRequest.SetHeader(HeaderName, "" & HeadersSnapshot.Get(HeaderName))
        Next

        If NoCacheSnapshot Then
            job.GetRequest.SetHeader("Cache-Control", "no-cache, no-store, must-revalidate")
            job.GetRequest.SetHeader("Pragma", "no-cache")
        End If

        If HasPayload And Not(UseFormData) And EffectiveContentType <> "" Then
            job.GetRequest.SetContentType(EffectiveContentType)
        End If
    Catch
        mError = LastException.Message
        If mError = "" Then mError = "Failed to prepare HTTP request."
        StatusText = mError
        Sleep(0)
        Return False
    End Try

    Wait For (job) JobDone(job As HttpJob)

    Dim RequestSucceeded As Boolean = job.Success
    Dim RawResponse As String = ""
    Dim StatusCode As Int = -1

    Try
        If job.Response <> Null Then
            StatusCode = job.Response.StatusCode
        End If
    Catch
        StatusCode = -1
    End Try

    If RequestSucceeded Then
        Try
            RawResponse = job.GetString
        Catch
            RawResponse = ""
        End Try
        If StatusCode > 0 Then
            Status = "" & StatusCode
        Else
            Status = "200"
        End If
        Success = True
        OK = True
        StatusText = "OK"
        mError = ""
    Else
        Success = False
        OK = False
        Try
            If job.Response <> Null Then
                #If B4A Or B4J
                RawResponse = job.Response.ErrorResponse
                #Else If B4i
                RawResponse = job.Response.GetString
                #End If
            End If
        Catch
            RawResponse = ""
        End Try
        mError = job.ErrorMessage
        If StatusCode > 0 Then
            Status = "" & StatusCode
            If mError = "" Then mError = "HTTP " & StatusCode
            If RawResponse <> "" Then
                StatusText = "HTTP " & StatusCode
            Else
                StatusText = mError
            End If
        Else
            Status = ""
            If mError = "" Then mError = "Network request failed."
            StatusText = mError
        End If
    End If

    ResponseBody = RawResponse
    ParseResponse(RawResponse)

    If ShowLog Then
        Log("SithasoB4XFetch Success: " & Success)
        Log("SithasoB4XFetch Status: " & Status)
        If mError <> "" Then Log("SithasoB4XFetch Error: " & mError)
    End If

    job.Release
    Return Success
End Sub

' Clears the previous response before a new request is sent.
Private Sub ResetResponseState
    Success = False
    OK = False
    Status = ""
    StatusText = ""
    ResponseBody = ""
    mError = ""
    Response.Initialize
    mResponseObject = Response
End Sub

' Stores the response as a Map, List, or scalar. Non-JSON responses stay in ResponseBody.
Private Sub ParseResponse(Raw As String)
    If Raw = "" Then Return
    Try
        Dim first As String = Raw.Trim
        Do While first.StartsWith(Chr(65279))
            first = first.SubString(1).Trim
        Loop
        If first = "" Then Return
        If first.StartsWith("{") Then
            Dim parser As JSONParser
            parser.Initialize(first)
            Response = MakeMutableMap(parser.NextObject)
            mResponseObject = Response
        Else If first.StartsWith("[") Then
            Dim parser As JSONParser
            parser.Initialize(first)
            Dim items As List = MakeMutableList(parser.NextArray)
            mResponseObject = items
        Else
            Dim scalarParser As JSONParser
            scalarParser.Initialize("[" & first & "]")
            Dim scalarItems As List = scalarParser.NextArray
            If scalarItems.IsInitialized And scalarItems.Size > 0 Then
                mResponseObject = scalarItems.Get(0)
            End If
        End If
    Catch
        'Non-JSON response is retained in ResponseBody.
        If ShowLog Then Log("SithasoB4XFetch JSON parse: " & LastException.Message)
    End Try
End Sub

' B4i returns read-only maps from JSONParser. This copies them so callers can mutate them.
Private Sub MakeMutableMap(Source As Map) As Map
#If B4i
    If Source = Null Or Source.IsInitialized = False Then Return Source
    If Source.IsReadOnly = False Then Return Source
    Dim copy As Map
    copy.Initialize
    For Each key As String In Source.Keys
        copy.Put(key, Source.Get(key))
    Next
    Return copy
#Else
    Return Source
#End If
End Sub

' B4i returns read-only lists from JSONParser. This copies them so callers can mutate them.
Private Sub MakeMutableList(Source As List) As List
#If B4i
    If Source = Null Or Source.IsInitialized = False Then Return Source
    If Source.IsReadOnly = False Then Return Source
    Dim copy As List
    copy.Initialize
    copy.AddAll(Source)
    Return copy
#Else
    Return Source
#End If
End Sub

' ---------------------------------------------------------------------------
' Request serialization and URL handling
' ---------------------------------------------------------------------------

' Serializes the pending body as raw text, form-encoded text, or JSON.
Private Sub BuildRequestBody As String
    If Body <> "" Then Return Body

    If PostDataAsSearchParams Then
        If mData.Size = 0 Then Return ""
        Return BuildFormEncoded(mData)
    End If

    If mData.Size > 0 Then
        Dim generator As JSONGenerator
        generator.Initialize(mData)
        Return generator.ToString
    End If

    Return ""
End Sub

' Appends query parameters to the request URL while preserving any fragment.
Private Sub BuildFinalURL As String
    Dim URL As String = mURL
    If mParameters.Size = 0 Then Return URL

    Dim Query As String = URLQueryStringFromMap(mParameters)
    If Query = "" Then Return URL

    Dim Fragment As String = ""
    Dim HashIdx As Int = URL.IndexOf("#")
    If HashIdx >= 0 Then
        Fragment = URL.SubString(HashIdx)
        URL = URL.SubString2(0, HashIdx)
    End If

    If URL.Contains("?") Then
        If URL.EndsWith("?") Or URL.EndsWith("&") Then
            Return URL & Query & Fragment
        Else
            Return URL & "&" & Query & Fragment
        End If
    Else
        Return URL & "?" & Query & Fragment
    End If
End Sub

' Encodes a Map as a URL query string with UTF-8 percent encoding.
Public Sub URLQueryStringFromMap(Params As Map) As String
    If Params = Null Or Params.IsInitialized = False Or Params.Size = 0 Then Return ""
    Dim sb As StringBuilder
    sb.Initialize
    For Each Key As String In Params.Keys
        If sb.Length > 0 Then sb.Append("&")
        Dim vObj As Object = Params.Get(Key)
        Dim vStr As String = ""
        If vObj <> Null Then vStr = "" & vObj
        sb.Append(su.EncodeUrl("" & Key, "UTF8"))
        sb.Append("=")
        sb.Append(su.EncodeUrl(vStr, "UTF8"))
    Next
    Return sb.ToString
End Sub

' Encodes body fields as application/x-www-form-urlencoded.
Private Sub BuildFormEncoded(Params As Map) As String
    Return URLQueryStringFromMap(Params)
End Sub

' ---------------------------------------------------------------------------
' Recursive map helpers (dot notation)
' ---------------------------------------------------------------------------

' Writes a value into a nested Map using a dotted path.
Public Sub PutRecursive(Data As Map, Path As String, Value As Object)
    If Data = Null Or Data.IsInitialized = False Then Return
    Path = SafeStr(Path)
    If Path = "" Then Return
    Dim parts() As String = Regex.Split("\.", Path)
    If parts.Length = 0 Then Return
    Dim current As Map = Data
    For i = 0 To parts.Length - 2
        Dim key As String = parts(i)
        If key = "" Then Continue
        Dim childObject As Object
        If current.ContainsKey(key) Then childObject = current.Get(key)
        If childObject Is Map Then
            current = childObject
        Else
            Dim child As Map
            child.Initialize
            current.Put(key, child)
            current = child
        End If
    Next
    Dim leafKey As String = parts(parts.Length - 1)
    If leafKey <> "" Then current.Put(leafKey, Value)
End Sub

' Reads a value from a nested Map using a dotted path.
Public Sub GetRecursive(Data As Map, Path As String) As Object
    If Data = Null Or Data.IsInitialized = False Then Return Null
    Path = SafeStr(Path)
    If Path = "" Then Return Null
    Dim parts() As String = Regex.Split("\.", Path)
    Dim current As Object = Data
    For Each key As String In parts
        If key = "" Then Return Null
        If Not(current Is Map) Then Return Null
        Dim currentMap As Map = current
        If currentMap.ContainsKey(key) = False Then Return Null
        current = currentMap.Get(key)
    Next
    Return current
End Sub

' ---------------------------------------------------------------------------
' Response accessors
' ---------------------------------------------------------------------------

' Returns the last error message, or an empty string when the last request succeeded.
Public Sub ErrorMessage As String
    Return mError
End Sub

' Returns the unparsed response body.
Public Sub GetResponseString As String
    Return ResponseBody
End Sub

' Returns the parsed response when it is a Map, otherwise Null.
Public Sub GetResponseMap As Map
    If mResponseObject Is Map Then Return mResponseObject
    Return Null
End Sub

' Returns the parsed response as a Map, List, or scalar, depending on the JSON shape.
Public Sub GetResponseValue As Object
    Return mResponseObject
End Sub

' Returns a scalar response as text, or an empty string for objects and arrays.
Public Sub GetResponseScalarString As String
    If mResponseObject = Null Then Return ""
    If (mResponseObject Is Map) Or (mResponseObject Is List) Then Return ""
    If mResponseObject Is Boolean Then
        Dim b As Boolean = mResponseObject
        If b Then Return "true"
        Return "false"
    End If
    Return "" & mResponseObject
End Sub

' Returns the parsed response as a List, or an empty List when the response is not an array.
Public Sub ToList As List
    If mResponseObject Is List Then Return mResponseObject
    Dim empty As List
    empty.Initialize
    Return empty
End Sub

' Alias of ToList.
Public Sub ResponseList As List
    Return ToList
End Sub
