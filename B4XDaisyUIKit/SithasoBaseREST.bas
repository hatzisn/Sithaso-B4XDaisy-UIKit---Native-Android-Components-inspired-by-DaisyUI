B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Class
Version=10.2
@EndOfDesignText@
' SithasoBaseREST
' Cross-platform B4X (B4A, B4J, B4i) unified REST client replacing BANano SDUIMySQLREST
' and SDUIMySQLRESTNative, built on SithasoB4XFetch.b4xlib and targeting PHP-CRUD-API v2
' plus SecureQueryController, AuthController (JWT), FormDataController, StoredProcedureController,
' and upload.php / uploadoptions.php.
'
' Dependencies:
'   B4A: SithasoB4XFetch, OkHttpUtils2, StringUtils, JSON
'   B4J: SithasoB4XFetch, jOkHttpUtils2, jStringUtils, Json
'   B4i: SithasoB4XFetch, iHttpUtils2, iStringUtils, iJSON
'
' Async contract:
'   All HTTP methods return ResumableSub and must be awaited with:
'     Wait For (db.METHOD_NAME(...)) Complete (Result As ...)
'
' Typical use:
'   Dim db As SithasoBaseREST
'   db.Initialize(Me, "contacts", "https://api.example.com", "contacts")
'   db.SetSQLiteConnectionApiKey("", apiKey)
'   db.SetPage(1, 30)
'   Wait For (db.SELECT_ALL) Complete (rows As List)
'   Do While db.NextRow
'       Log(db.GetString("fullname"))
'   Loop
'
' An instance is scoped to one table (TableName). Selects fill result; the
' cursor methods (NextRow, MoveFirst, GetString, and related getters) read from
' Record, which always points at the current row.

Private Sub Class_Globals
	' Database column type identifiers used by the schema and DDL builder.
	Public Const DB_BOOL As String = "BOOL"
	Public Const DB_INT As String = "INT"
	Public Const DB_REAL As String = "REAL"
	Public Const DB_FLOAT As String = "FLOAT"
	Public Const DB_INTEGER As String = "INTEGER"
	Public Const DB_TEXT As String = "TEXT"
	Public Const DB_LONGTEXT As String = "LONGTEXT"
	Public Const DB_DOUBLE As String = "DOUBLE"
	Public Const DB_NUMBER As String = "NUMBER"
	Public Const DB_DATE As String = "DATE"
	Public Const DB_FILE As String = "FILE"
	Public Const DB_BLOB As String = "BLOB"
	Public Const DB_STRING As String = "STRING"
	Public Const DB_RELATION As String = "RELATION"
	Public Const DB_JSON As String = "JSON"

	' php-crud-api filter operator codes used by ADD_WHERE and the query builders.
	Public Const OPERATOR_CONTAINS As String = "cs"
	Public Const OPERATOR_NOT_CONTAINS As String = "ncs"
	Public Const OPERATOR_STARTSWITH As String = "sw"
	Public Const OPERATOR_NOT_STARTSWITH As String = "nsw"
	Public Const OPERATOR_ENDS_WITH As String = "ew"
	Public Const OPERATOR_NOT_ENDS_WITH As String = "new"
	Public Const OPERATOR_EQ As String = "eq"
	Public Const OPERATOR_NEQ As String = "neq"
	Public Const OPERATOR_LT As String = "lt"
	Public Const OPERATOR_NLT As String = "nlt"
	Public Const OPERATOR_LTE As String = "le"
	Public Const OPERATOR_NOT_LTE As String = "nle"
	Public Const OPERATOR_GTE As String = "ge"
	Public Const OPERATOR_NGTE As String = "nge"
	Public Const OPERATOR_GT As String = "gt"
	Public Const OPERATOR_NGT As String = "ngt"
	Public Const OPERATOR_BETWEEN As String = "bt"
	Public Const OPERATOR_NBETWEEN As String = "nbt"
	Public Const OPERATOR_IN As String = "in"
	Public Const OPERATOR_NOT_IN As String = "nin"
	Public Const OPERATOR_ISNULL As String = "is"
	Public Const OPERATOR_NOT_ISNULL As String = "nis"
	Public Const OPERATOR_LIKE As String = "cs"

	' Internal query, join, schema, and request state.
	Private mCallBack As Object
	Private mEvent As String
	Private su As StringUtils

	Private whereItems As List
	Private orderByL As List
	Private flds As List
	Private joinL As List
	Private idxNames As Map
	Private uniqueIdxNames As Map

	' SDUIPocketBase compatibility state.
	Private mHeaders As Map
	Private mOwnFilters As List
	Private mFileFields As Map
	Private mFormFields As Map
	Private mFormFiles As List
	Private mBatch As List
	Private mBatchActive As Boolean
	Private mExpand As List
	Private mGroupBy As List

	Private lastPosition As Int
	Private baseURL As String
	Private sApiKey As String
	Private sSize As String
	Private sPage As String
	Private escapeCharStart As String
	Private escapeCharEnd As String
	Private mUseBaseURL As Boolean

	Private sHost As String
	Private sUser As String
	Private sPassword As String
	Private sDbName As String
	Private sDriver As String
	Private sPort As String

	' Public table scope and record cursor state.
	Public TableName As String
	Public Tag As Object
	Public Schema As Map
	Public PrimaryKey As String
	Public AutoIncrement As String
	Public DisplayField As String
	Public Singular As String
	Public Plural As String
	Public DisplayValue As String

	Public RowCount As Int
	Public Record As Map
	Public result As List

	' Authentication state from the JWT or legacy dbAuth flows.
	Public IsAuthenticated As Boolean
	Public BearerToken As String
	Public AuthRecord As Map
	Public JournalMode As String

	' SDUIPocketBase compatibility state.
	Type SithasoAuthProfile(id As String, name As String, verified As Boolean, email As String, token As String, avatar As String, UserName As String, size As Int, idnumber As String)
	Public UserProfile As SithasoAuthProfile
	Public UserRecord As Map
	Public UserToken As String
	Public UserModel As Map
	Public UserValid As Boolean
	Public UsersCollectionName As String
	Public Upgrade As Boolean
	Public skipTotal As Boolean
	Public batchSize As Int
	Public GetFiles As Boolean
	Public CountRecords As Boolean
	Public LastAffectedID As String
	Public Operations As List
	Public ListRule As String
	Public ViewRule As String
	Public CreateRule As String
	Public UpdateRule As String
	Public DeleteRule As String

	' Request configuration shared by every call on this instance.
	Public ShowLog As Boolean
	Public UseApiKey As Boolean
	Public APIKey As String
	Public ApiFile As String
	Public ApiPath As String
	Public MatchSchema As Boolean
	Public LowerCaseFields As Boolean
	Public NoCORS As Boolean
	Public Redirect As String
	Public NoCache As Boolean
	Public ReferrerPolicy As String
	Public Mode As String
	Public TimeoutMs As Int
	Public UseMethodOverride As Boolean
	Public GetUrls As Boolean

	' Result of the last request.
	Public Success As Boolean
	Public LastStatus As String
	Public ErrorMessage As String
	Public LastResponseBody As String
	Public AffectedRows As Int
End Sub

' Normalizes Null, null, and undefined to an empty string.
Private Sub SafeStr(Obj As Object) As String
	If Obj = Null Then Return ""
	Dim s As String = "" & Obj
	If s.EqualsIgnoreCase("null") Or s.EqualsIgnoreCase("undefined") Then Return ""
	Return s
End Sub

' Initializes a table-scoped client and resets connection, schema, and cursor state.
Public Sub Initialize(Module As Object, EventName As String, Url As String, sTableName As String) As SithasoBaseREST
	InitCommon(Module, EventName, Url, sTableName)
	Return Me
End Sub

' Initializes from a shared SithasoBaseConnection (PocketBase's InitializeOnConnection shape).
Public Sub InitializeOnConnection(Module As Object, Connection As Object, EventName As String, Url As String, sTableName As String) As SithasoBaseREST
	InitCommon(Module, EventName, Url, sTableName)
	ApplyConnection(Connection)
	Return Me
End Sub

' Copies a shared connection's URL, API key, headers, and timeout into this instance.
Private Sub ApplyConnection(Connection As Object)
	If Connection <> Null And Connection Is SithasoBaseConnection Then
		Dim c As SithasoBaseConnection = Connection
		If SafeStr(c.BaseURL).Trim <> "" Then
			baseURL = NormalizeBaseUrl(c.BaseURL)
			mUseBaseURL = baseURL.ToLowerCase.EndsWith(".php")
		End If
		If SafeStr(c.ApiKey).Trim <> "" Then
			APIKey = SafeStr(c.ApiKey).Trim
			sApiKey = APIKey
			UseApiKey = True
		End If
		If SafeStr(c.ApiPath).Trim <> "" Then ApiPath = c.ApiPath
		If SafeStr(c.ApiFile).Trim <> "" Then ApiFile = c.ApiFile
		If c.TimeoutMs > 0 Then TimeoutMs = c.TimeoutMs
		If c.Headers <> Null And c.Headers.IsInitialized Then
			For Each k As String In c.Headers.Keys
				mHeaders.Put(k, c.Headers.Get(k))
			Next
		End If
	End If
	' SithasoBase serves the API at /php/api.php unless the caller passed a full api.php URL.
	If baseURL.ToLowerCase.EndsWith(".php") = False Then
		ApiPath = "php"
		ApiFile = "api"
	End If
End Sub

' Initializes the client and sets the API key in one call. Initialize must run first.
Public Sub InitializeApiKey(Module As Object, EventName As String, Url As String, sTableName As String, xApiKey As String)
	If whereItems = Null Then
		Log("SithasoBaseREST ERROR: Call Initialize(Module, EventName, Url, sTableName) before InitializeApiKey in B4X.")
		Return
	End If
	InitCommon(Module, EventName, Url, sTableName)
	SetDBApiKey(xApiKey)
End Sub

' Resets all instance state. Initialization paths share this so re-initialization is safe.
Private Sub InitCommon(Module As Object, EventName As String, Url As String, sTableName As String)
	mCallBack = Module
	mEvent = SafeStr(EventName)
	TableName = SafeStr(sTableName).Trim

	whereItems.Initialize
	orderByL.Initialize
	flds.Initialize
	joinL.Initialize
	idxNames.Initialize
	uniqueIdxNames.Initialize
	Schema.Initialize
	Record.Initialize
	result.Initialize
	AuthRecord.Initialize

	mHeaders.Initialize
	mOwnFilters.Initialize
	mFileFields.Initialize
	mFormFields.Initialize
	mFormFiles.Initialize
	mBatch.Initialize
	mExpand.Initialize
	mGroupBy.Initialize
	Operations = whereItems
	skipTotal = True
	batchSize = 50
	GetFiles = False
	CountRecords = False
	LastAffectedID = ""
	UsersCollectionName = "users"
	Upgrade = False
	UserRecord.Initialize
	UserToken = ""
	UserModel.Initialize
	UserValid = False
	UserProfile.id = ""
	UserProfile.name = ""
	UserProfile.verified = False
	UserProfile.email = ""
	UserProfile.token = ""
	UserProfile.avatar = ""
	UserProfile.UserName = ""
	UserProfile.size = 0
	UserProfile.idnumber = ""
	ListRule = ""
	ViewRule = ""
	CreateRule = ""
	UpdateRule = ""
	DeleteRule = ""

	lastPosition = -1
	RowCount = 0
	PrimaryKey = "id"
	AutoIncrement = ""
	DisplayField = ""
	Singular = ""
	Plural = ""
	DisplayValue = ""

	baseURL = NormalizeBaseUrl(Url)
	sApiKey = ""
	APIKey = ""
	UseApiKey = False
	ApiFile = "api"
	ApiPath = "assets"
	sSize = ""
	sPage = ""
	escapeCharStart = "`"
	escapeCharEnd = "`"
	MatchSchema = True
	LowerCaseFields = True

	mUseBaseURL = baseURL.ToLowerCase.EndsWith(".php")

	sHost = ""
	sUser = ""
	sPassword = ""
	sDbName = ""
	sDriver = ""
	sPort = ""

	IsAuthenticated = False
	BearerToken = ""
	ShowLog = False
	NoCORS = False
	Redirect = ""
	NoCache = True
	ReferrerPolicy = ""
	Mode = ""
	TimeoutMs = 30000
	UseMethodOverride = False

	ClearStatus
	SchemaAddText1(PrimaryKey)
End Sub

' Trims trailing slashes so endpoint resolution does not produce double slashes.
Private Sub NormalizeBaseUrl(Url As String) As String
	Dim clean As String = SafeStr(Url).Trim
	Do While clean.EndsWith("/") And clean.Length > 1
		clean = clean.SubString2(0, clean.Length - 1)
	Loop
	Return clean
End Sub

' Clears the last request status and error fields.
Private Sub ClearStatus
	Success = False
	LastStatus = ""
	ErrorMessage = ""
	LastResponseBody = ""
	AffectedRows = 0
End Sub

' ---------------------------------------------------------------------------
' Connection & Request Configuration
' ---------------------------------------------------------------------------

' Routes requests to a MySQL server through the X-Host, X-User, and X-Driver headers.
Public Sub SetMySQLConnection(xHost As String, xUser As String, xPassword As String, xDbName As String, xPort As String)
	sHost = SafeStr(xHost)
	sUser = SafeStr(xUser)
	sPassword = SafeStr(xPassword)
	sDbName = SafeStr(xDbName)
	sDriver = "mysql"
	sPort = SafeStr(xPort)
	If sPort = "" Then sPort = "3306"
	If ShowLog Then Log($"SithasoBaseREST.${TableName}.SetMySQLConnection(${sHost}:${sPort}/${sDbName})"$)
End Sub

' Routes requests to MySQL and sets the API key.
Public Sub SetMySQLConnectionApiKey(xHost As String, xUser As String, xPassword As String, xDbName As String, xPort As String, xApiKey As String)
	SetMySQLConnection(xHost, xUser, xPassword, xDbName, xPort)
	SetDBApiKey(xApiKey)
End Sub

' Routes requests to a SQLite database path through the X-Driver and X-Host headers.
Public Sub SetSQLiteConnection(sPath As String)
	sHost = SafeStr(sPath)
	sUser = ""
	sPassword = ""
	sDbName = ""
	sDriver = "sqlite"
	sPort = "3306"
	UseApiKey = False
	sApiKey = ""
	APIKey = ""
	NoCORS = False
	Redirect = "follow"
	NoCache = True
	If ShowLog Then Log($"SithasoBaseREST.${TableName}.SetSQLiteConnection(${sHost})"$)
End Sub

' Routes requests to SQLite and sets the API key.
Public Sub SetSQLiteConnectionApiKey(sPath As String, xApiKey As String)
	SetSQLiteConnection(sPath)
	SetDBApiKey(xApiKey)
End Sub

' Stores the API key and enables API-key authentication when the key is not empty.
Private Sub SetDBApiKey(xApiKey As String)
	sApiKey = SafeStr(xApiKey).Trim
	APIKey = sApiKey
	UseApiKey = (sApiKey <> "")
	If ShowLog Then Log($"SithasoBaseREST.${TableName}.SetDBApiKey(UseApiKey=${UseApiKey})"$)
End Sub

' Sets the X-API-Key value and enables API-key authentication.
Public Sub setApiKey(Value As String)
	SetDBApiKey(Value)
End Sub

' Returns the configured API key.
Public Sub getApiKey As String
	Return EffectiveApiKey
End Sub

' Returns the API key from either the public APIKey field or the setApiKey path.
Private Sub EffectiveApiKey As String
	Dim key As String = SafeStr(APIKey).Trim
	If key <> "" Then Return key
	Return SafeStr(sApiKey).Trim
End Sub

' PocketBase-compatible no-cache toggle.
Public Sub setNoCache(b As Boolean)
	NoCache = b
	If b Then
		mHeaders.Put("Cache-Control", "no-store")
	Else
		mHeaders.Put("Cache-Control", "no-cache")
	End If
End Sub

' PocketBase-compatible no-cache getter.
Public Sub getNoCache As Boolean
	Return NoCache
End Sub

' Adds a header to every request on this instance.
Public Sub AddHeader(prop As String, value As String)
	Dim clean As String = SafeStr(prop).Trim
	If clean = "" Then Return
	mHeaders.Put(clean, SafeStr(value))
End Sub

' Removes all instance headers.
Public Sub ClearHeaders
	mHeaders.Initialize
End Sub

' Changes the table/collection scope.
Public Sub setTableName(s As String)
	TableName = SafeStr(s).Trim
End Sub

' Stores a raw PocketBase-style filter fragment for later translation.
Public Sub AddFilter(fltr As String)
	Dim clean As String = SafeStr(fltr).Trim
	If clean <> "" Then mOwnFilters.Add(clean)
End Sub

' No-op: B4X HttpJob has no request cancellation.
Public Sub CancelAllRequests As ResumableSub
	If ShowLog Then Log($"SithasoBaseREST.${TableName}.CancelAllRequests"$)
	Sleep(0)
	Return True
End Sub

' No-op: B4X HttpJob has no request cancellation.
Public Sub CancelRequest(reqKey As String) As ResumableSub
	If ShowLog Then Log($"SithasoBaseREST.${TableName}.CancelRequest(${reqKey})"$)
	Sleep(0)
	Return True
End Sub

' No-op: B4X HttpJob has no auto-cancellation.
Public Sub SetAutoCancellation(b As Boolean) As ResumableSub
	If ShowLog Then Log($"SithasoBaseREST.${TableName}.SetAutoCancellation(${b})"$)
	Sleep(0)
	Return True
End Sub

' Delegates the PocketBase dot-path writer to SithasoB4XFetch.
Public Sub PutRecursive(Data As Map, Path As String, Value As Object)
	Dim f As SithasoB4XFetch
	f.Initialize("")
	f.PutRecursive(Data, Path, Value)
End Sub

' Delegates the PocketBase dot-path reader to SithasoB4XFetch.
Public Sub GetRecursive(Data As Map, Path As String) As Object
	Dim f As SithasoB4XFetch
	f.Initialize("")
	Return f.GetRecursive(Data, Path)
End Sub

' PocketBase-compatible generic send. Supports method, headers, body/data options.
Public Sub SEND(EndPoint As String, Options As Map) As ResumableSub
	Dim empty As Map
	empty.Initialize
	Dim fetch As SithasoB4XFetch = NewFetch(EndPoint)
	Dim method As String = "POST"
	Dim headers As Map = Null
	Dim body As Object = Null
	If Options <> Null And Options.IsInitialized Then
		If Options.ContainsKey("method") Then method = SafeStr(Options.Get("method")).ToUpperCase
		If Options.ContainsKey("headers") And Options.Get("headers") Is Map Then headers = Options.Get("headers")
		If Options.ContainsKey("body") Then body = Options.Get("body")
		If body = Null And Options.ContainsKey("data") Then body = Options.Get("data")
	End If
	If headers <> Null Then
		For Each k As String In headers.Keys
			fetch.AddHeader(k, SafeStr(headers.Get(k)))
		Next
	End If
	Dim isJson As Boolean = False
	If body Is Map Then
		fetch.SetData(body)
		isJson = True
	Else If body Is List Then
		fetch.SetDataList(body)
		isJson = True
	Else If body <> Null Then
		fetch.Body = SafeStr(body)
	End If
	Wait For (ExecuteFetch(fetch, method, isJson)) Complete (resFetch As SithasoB4XFetch)
	If resFetch <> Null Then
		Dim m As Map = resFetch.GetResponseMap
		If m <> Null And m.IsInitialized Then Return m
	End If
	Return empty
End Sub

' Treats the base URL as the full API root instead of appending /assets/api.php.
Public Sub setUseBaseURL(Value As Boolean)
	mUseBaseURL = Value
End Sub

' Returns whether the base URL is used verbatim.
Public Sub getUseBaseURL As Boolean
	Return mUseBaseURL
End Sub

' Sets the JWT used in the Authorization header and marks the client authenticated.
Public Sub SetBearerToken(Token As String)
	BearerToken = SafeStr(Token).Trim
	IsAuthenticated = (BearerToken <> "")
End Sub

' Sets a row limit for the next select when paging is not used.
Public Sub SetLimit(LimitStr As String)
	sSize = SafeStr(LimitStr).Trim
End Sub

' Sets the page number and page size for the next select. Use SetPage(1, 30) for the first 30 rows.
Public Sub SetPage(PageNum As Int, PageSize As Int)
	If PageNum > 0 And PageSize > 0 Then
		sPage = PageNum & "," & PageSize
	Else If PageNum > 0 Then
		sPage = "" & PageNum
	Else
		sPage = ""
	End If
End Sub

' Clears the page and size values used by selects.
Public Sub ClearPage
	sPage = ""
End Sub

' Quotes a column or table name with the dialect escape characters.
Public Sub EscapeField(FldName As String) As String
	Return escapeCharStart & SafeStr(FldName) & escapeCharEnd
End Sub

' Returns an initialized List for fluent payload construction.
Public Sub NewList As List
	Dim lst As List
	lst.Initialize
	Return lst
End Sub

' Builds the Map shape expected by FormsCreate for one file field.
Public Sub NewFormFile(FieldName As String, Dir As String, FileName As String, ContentType As String) As Map
	Return CreateMap("fieldname": FieldName, "dir": Dir, "filename": FileName, "contenttype": ContentType)
End Sub

' ---------------------------------------------------------------------------
' Form file materialization (camera / gallery / web URL sources)
' ---------------------------------------------------------------------------
' A MultipartFileData (and NewFormFile) needs a concrete Dir + FileName.
' Phone/camera/web images usually arrive as bytes, a stream, or a remote URL,
' so they must be persisted to a temp file first. Each helper below writes the
' data to a temp file and returns the same Map shape that FormsCreate and
' SithasoB4XFetch.AddFormFile expect.
'
' Call ReleaseFormFile / ReleaseFormFiles after the request completes.

' Materializes raw bytes (e.g. camera PictureTaken Data() As Byte or a decoded image).
' Pass FileName with its extension so the Content-Type can be auto-detected.
Public Sub NewFormFileFromBytes(FieldName As String, Data() As Byte, FileName As String, ContentType As String) As Map
	Dim fname As String = UploadLeafName(FileName)
	Dim dir As String = UploadTempDir
	Dim out As OutputStream = File.OpenOutput(dir, fname, False)
	If Data <> Null And Data.Length > 0 Then out.WriteBytes(Data, 0, Data.Length)
	out.Close
	Return NewFormFile(FieldName, dir, fname, ContentType)
End Sub

' Copies an InputStream (e.g. a ContentChooser result) into a temp file.
Public Sub NewFormFileFromStream(FieldName As String, Input As InputStream, FileName As String, ContentType As String) As Map
	Dim fname As String = UploadLeafName(FileName)
	Dim dir As String = UploadTempDir
	Dim out As OutputStream = File.OpenOutput(dir, fname, False)
	If Input <> Null Then File.Copy2(Input, out)
	out.Close
	Return NewFormFile(FieldName, dir, fname, ContentType)
End Sub

' Downloads a web image/file into a temp file, then returns the form-file Map.
' Returns Null when the download fails, so the caller can decide how to proceed.
Public Sub NewFormFileFromUrl(FieldName As String, Url As String, FileName As String, ContentType As String) As ResumableSub
	Dim src As String = SafeStr(Url).Trim
	If src = "" Then Return Null

	Dim fname As String = SafeStr(FileName).Trim
	If fname = "" Then fname = UploadLeafName(FileNameFromUrl(src))
	Dim dir As String = UploadTempDir

	Dim j As HttpJob
	j.Initialize("", Me)
	j.Download(src)
	Wait For (j) JobDone(j As HttpJob)

	If Not(j.Success) Then
		If ShowLog Then Log($"SithasoBaseREST download failed: ${SafeStr(j.ErrorMessage)}"$)
		j.Release
		Return Null
	End If

	Dim out As OutputStream = File.OpenOutput(dir, fname, False)
	File.Copy2(j.GetInputStream, out)
	out.Close
	j.Release
	Return NewFormFile(FieldName, dir, fname, ContentType)
End Sub

' Deletes the temp file backing a form-file Map once it is no longer needed.
Public Sub ReleaseFormFile(FormFile As Map)
	If FormFile = Null Or FormFile.IsInitialized = False Then Return
	Dim dir As String = SafeStr(FormFile.GetDefault("dir", ""))
	Dim fname As String = SafeStr(FormFile.GetDefault("filename", ""))
	If dir = "" Or fname = "" Then Return
	Try
		If File.Exists(dir, fname) Then File.Delete(dir, fname)
	Catch
		If ShowLog Then Log("SithasoBaseREST ReleaseFormFile: " & LastException.Message)
	End Try
End Sub

' Deletes the temp files for every form-file Map in a List.
Public Sub ReleaseFormFiles(Files As List)
	If Files = Null Or Files.IsInitialized = False Then Return
	For Each f As Object In Files
		If f Is Map Then ReleaseFormFile(f)
	Next
End Sub

' Returns a writable temp directory for materialized upload files on each platform.
Private Sub UploadTempDir As String
	#If B4A
	Return File.DirInternal
	#Else If B4I
	Return File.DirDocuments
	#Else
	Return File.DirTemp
	#End If
End Sub

' Reduces a path to its file name and supplies a default when empty.
Private Sub UploadLeafName(FileName As String) As String
	Dim leaf As String = SafeStr(FileName).Trim
	Dim slash As Int = leaf.LastIndexOf("/")
	If slash >= 0 Then leaf = leaf.SubString(slash + 1)
	Dim backslash As Int = leaf.LastIndexOf("\")
	If backslash >= 0 Then leaf = leaf.SubString(backslash + 1)
	If leaf.Trim = "" Then Return "upload.bin"
	Return leaf
End Sub

' Derives a file name from a URL path, ignoring query and fragment parts.
Private Sub FileNameFromUrl(Url As String) As String
	Dim u As String = SafeStr(Url).Trim
	Dim q As Int = u.IndexOf("?")
	If q >= 0 Then u = u.SubString2(0, q)
	Dim hash As Int = u.IndexOf("#")
	If hash >= 0 Then u = u.SubString2(0, hash)
	Dim slash As Int = u.LastIndexOf("/")
	If slash >= 0 Then u = u.SubString(slash + 1)
	If u.Trim = "" Then Return "upload.bin"
	Return u
End Sub

' ---------------------------------------------------------------------------
' Schema Definition
' ---------------------------------------------------------------------------

' Clears the schema and index definitions.
Public Sub SchemaClear As SithasoBaseREST
	Schema.Clear
	idxNames.Clear
	uniqueIdxNames.Clear
	Return Me
End Sub

' Declares a non-unique or unique index for CREATE_TABLE.
Public Sub SchemaAddIndex(IdxName As String, bUnique As Boolean)
	Dim clean As String = SafeStr(IdxName).Trim
	If clean = "" Then Return
	If bUnique Then
		uniqueIdxNames.Put(clean, clean)
	Else
		idxNames.Put(clean, clean)
	End If
End Sub

' Declares several non-unique indexes.
Public Sub SchemaAddIndexes(IdxList As List)
	If IdxList = Null Or IdxList.IsInitialized = False Then Return
	For Each k As String In IdxList
		SchemaAddIndex(k, False)
	Next
End Sub

' Declares several unique indexes.
Public Sub SchemaAddUniqueIndexes(IdxList As List)
	If IdxList = Null Or IdxList.IsInitialized = False Then Return
	For Each k As String In IdxList
		SchemaAddIndex(k, True)
	Next
End Sub

' Declares several fields with one schema type.
Private Sub SchemaAddTypedList(FieldsList As List, DbType As String) As SithasoBaseREST
	If FieldsList <> Null And FieldsList.IsInitialized Then
		For Each fld As String In FieldsList
			SchemaAddTyped(fld, DbType)
		Next
	End If
	Return Me
End Sub

' Declares one field with a schema type.
Private Sub SchemaAddTyped(FldName As String, DbType As String) As SithasoBaseREST
	Dim clean As String = SafeStr(FldName).Trim
	If clean <> "" Then Schema.Put(clean, DbType)
	Return Me
End Sub

' Declares fields as BOOL.
Public Sub SchemaAddBoolean(FieldsList As List) As SithasoBaseREST
	Return SchemaAddTypedList(FieldsList, DB_BOOL)
End Sub

' Declares one field as BOOL.
Public Sub SchemaAddBoolean1(FldName As String) As SithasoBaseREST
	Return SchemaAddTyped(FldName, DB_BOOL)
End Sub

' Declares fields as INT.
Public Sub SchemaAddInt(FieldsList As List) As SithasoBaseREST
	Return SchemaAddTypedList(FieldsList, DB_INT)
End Sub

' Declares one field as INT.
Public Sub SchemaAddInt1(FldName As String) As SithasoBaseREST
	Return SchemaAddTyped(FldName, DB_INT)
End Sub

' Declares fields as DOUBLE.
Public Sub SchemaAddDouble(FieldsList As List) As SithasoBaseREST
	Return SchemaAddTypedList(FieldsList, DB_DOUBLE)
End Sub

' Declares one field as DOUBLE.
Public Sub SchemaAddDouble1(FldName As String) As SithasoBaseREST
	Return SchemaAddTyped(FldName, DB_DOUBLE)
End Sub

' Declares fields as FLOAT.
Public Sub SchemaAddFloat(FieldsList As List) As SithasoBaseREST
	Return SchemaAddTypedList(FieldsList, DB_FLOAT)
End Sub

' Declares one field as FLOAT.
Public Sub SchemaAddFloat1(FldName As String) As SithasoBaseREST
	Return SchemaAddTyped(FldName, DB_FLOAT)
End Sub

' Declares fields as NUMBER.
Public Sub SchemaAddNumber(FieldsList As List) As SithasoBaseREST
	Return SchemaAddTypedList(FieldsList, DB_NUMBER)
End Sub

' Declares one field as NUMBER.
Public Sub SchemaAddNumber1(FldName As String) As SithasoBaseREST
	Return SchemaAddTyped(FldName, DB_NUMBER)
End Sub

' Declares fields as TEXT.
Public Sub SchemaAddText(FieldsList As List) As SithasoBaseREST
	Return SchemaAddTypedList(FieldsList, DB_TEXT)
End Sub

' Declares one field as TEXT.
Public Sub SchemaAddText1(FldName As String) As SithasoBaseREST
	Return SchemaAddTyped(FldName, DB_TEXT)
End Sub

' Declares fields as LONGTEXT.
Public Sub SchemaAddLongText(FieldsList As List) As SithasoBaseREST
	Return SchemaAddTypedList(FieldsList, DB_LONGTEXT)
End Sub

' Declares one field as LONGTEXT.
Public Sub SchemaAddLongText1(FldName As String) As SithasoBaseREST
	Return SchemaAddTyped(FldName, DB_LONGTEXT)
End Sub

' Declares fields as BLOB.
Public Sub SchemaAddBlob(FieldsList As List) As SithasoBaseREST
	Return SchemaAddTypedList(FieldsList, DB_BLOB)
End Sub

' Declares one field as BLOB.
Public Sub SchemaAddBlob1(FldName As String) As SithasoBaseREST
	Return SchemaAddTyped(FldName, DB_BLOB)
End Sub

' Declares fields as FILE.
Public Sub SchemaAddFile(FieldsList As List) As SithasoBaseREST
	Return SchemaAddTypedList(FieldsList, DB_FILE)
End Sub

' Declares one field as FILE.
Public Sub SchemaAddFile1(FldName As String) As SithasoBaseREST
	Return SchemaAddTyped(FldName, DB_FILE)
End Sub

' Builds the schema from a GetDataModels entry for the current table.
Public Sub SetSchemaFromDataModel(Models As Map)
	SetSchemaFromDataModel1(TableName, Models)
End Sub

' Builds the schema from a GetDataModels entry for a named table.
Public Sub SetSchemaFromDataModel1(SourceTable As String, Models As Map)
	If Models = Null Or Models.IsInitialized = False Or Models.ContainsKey(SourceTable) = False Then
		ErrorMessage = $"SetSchemaFromDataModel.${SourceTable} data-model does NOT exist."$
		If ShowLog Then Log(ErrorMessage)
		Return
	End If
	Dim tm As Map = Models.Get(SourceTable)
	PrimaryKey = SafeStr(tm.GetDefault("pk", "id"))
	If PrimaryKey = "" Then PrimaryKey = "id"
	AutoIncrement = SafeStr(tm.GetDefault("ai", ""))
	If AutoIncrement = "" Then AutoIncrement = SafeStr(tm.GetDefault("auto", ""))
	Schema.Initialize
	Dim fldsx As Object = tm.Get("fields")
	If fldsx Is List Then
		Dim fieldsList As List = fldsx
		For Each fmObj As Object In fieldsList
			If fmObj Is Map Then
				Dim fm As Map = fmObj
				Dim fldType As String = SafeStr(fm.GetDefault("type", "")).ToUpperCase
				Dim fldName As String = SafeStr(fm.GetDefault("name", ""))
				Select fldType
					Case "LONGTEXT"
						SchemaAddLongText1(fldName)
					Case "TEXT", "STRING"
						SchemaAddText1(fldName)
					Case "BLOB"
						SchemaAddBlob1(fldName)
					Case "FILE"
						SchemaAddFile1(fldName)
					Case "INT", "INTEGER"
						SchemaAddInt1(fldName)
					Case "DOUBLE", "REAL", "FLOAT", "NUMBER"
						SchemaAddDouble1(fldName)
					Case "BOOL", "BOOLEAN"
						SchemaAddBoolean1(fldName)
					Case Else
						SchemaAddText1(fldName)
				End Select
			End If
		Next
	End If
	If AutoIncrement <> "" Then SchemaAddInt1(AutoIncrement)
End Sub

' Builds dialect-aware DDL (SQLite when sDriver = "sqlite", otherwise MySQL).
Public Sub CreateTable As String
	Dim isSqlite As Boolean = sDriver.EqualsIgnoreCase("sqlite")
	Dim sb As StringBuilder
	sb.Initialize
	sb.Append("(")
	Dim firstCol As Boolean = True
	For Each field As String In Schema.Keys
		Dim ftype As String = SafeStr(Schema.Get(field)).ToUpperCase
		Dim sqlType As String
		Select ftype
			Case DB_BOOL
				sqlType = "TINYINT(1)"
			Case DB_INT, DB_INTEGER
				sqlType = "INT"
			Case DB_NUMBER
				sqlType = "DECIMAL(18,6)"
			Case DB_REAL, DB_FLOAT, DB_DOUBLE
				sqlType = "DOUBLE"
			Case DB_LONGTEXT
				sqlType = "LONGTEXT"
			Case DB_DATE
				sqlType = "DATETIME"
			Case DB_FILE, DB_BLOB
				sqlType = "LONGBLOB"
			Case Else
				sqlType = "VARCHAR(255)"
		End Select
		If isSqlite And field = PrimaryKey And field = AutoIncrement Then
			sqlType = "INTEGER PRIMARY KEY AUTOINCREMENT"
		End If
		If firstCol = False Then sb.Append(", ")
		firstCol = False
		sb.Append(EscapeField(field)).Append(" ").Append(sqlType)
		If Not(isSqlite And field = PrimaryKey And field = AutoIncrement) Then
			If field = PrimaryKey Then
				sb.Append(" PRIMARY KEY")
				If field = AutoIncrement And Not(isSqlite) Then
					sb.Append(" AUTO_INCREMENT")
				End If
			End If
		End If
	Next
	If Not(isSqlite) Then
		For Each key As String In uniqueIdxNames.Keys
			sb.Append(", UNIQUE KEY ").Append(EscapeField(key))
			sb.Append(" (").Append(EscapeField(key)).Append(")")
		Next
		For Each key As String In idxNames.Keys
			sb.Append(", KEY ").Append(EscapeField(key))
			sb.Append(" (").Append(EscapeField(key)).Append(")")
		Next
	End If
	sb.Append(")")
	Return "CREATE TABLE IF NOT EXISTS " & EscapeField(TableName) & " " & sb.ToString
End Sub

' Alias of CreateTable.
Public Sub CREATE_TABLE_SQL As String
	Return CreateTable
End Sub

' ---------------------------------------------------------------------------
' Fluent Query Builders
' ---------------------------------------------------------------------------

' Clears all pending query-builder state (PocketBase-compatible).
Public Sub CLEAR_WHERE As SithasoBaseREST
	whereItems.Clear
	orderByL.Clear
	flds.Clear
	joinL.Clear
	mExpand.Clear
	mGroupBy.Clear
	mHeaders.Initialize
	mFileFields.Initialize
	sPage = ""
	sSize = ""
	skipTotal = True
	CountRecords = False
	Return Me
End Sub

' Clears only the WHERE entries (narrow convenience alias).
Public Sub CLEAR_FILTERS As SithasoBaseREST
	whereItems.Clear
	Return Me
End Sub

' Resets the full PocketBase-compatible state, including schema.
Public Sub Reset As SithasoBaseREST
	CLEAR_WHERE
	RowCount = 0
	lastPosition = -1
	Record.Initialize
	result.Initialize
	Tag = Null
	Schema.Initialize
	idxNames.Initialize
	uniqueIdxNames.Initialize
	PrimaryKey = "id"
	AutoIncrement = ""
	DisplayField = ""
	Singular = ""
	Plural = ""
	DisplayValue = ""
	IsAuthenticated = False
	SchemaAddText1("id")
	Return Me
End Sub

' Adds a field to the next select.
Public Sub ADD_FIELD(FldName As String) As SithasoBaseREST
	Dim clean As String = SafeStr(FldName).Trim
	If clean <> "" Then flds.Add(clean)
	Return Me
End Sub

' Adds several fields to the next select.
Public Sub ADD_FIELDS(FieldsList As List) As SithasoBaseREST
	If FieldsList = Null Or FieldsList.IsInitialized = False Then Return Me
	For Each fld As String In FieldsList
		ADD_FIELD(fld)
	Next
	Return Me
End Sub

' Adds a join expression to the next select.
Public Sub ADD_JOIN(JoinExpr As String) As SithasoBaseREST
	Dim clean As String = SafeStr(JoinExpr).Trim
	If clean <> "" Then joinL.Add(clean)
	Return Me
End Sub

' Maps SQL-style operator spellings to php-crud-api operator codes.
Private Sub NormalizeOperator(Operator As String) As String
	Dim opr As String = SafeStr(Operator).Trim
	Select opr.ToLowerCase
		Case ">"
			Return "gt"
		Case ">="
			Return "ge"
		Case "<"
			Return "lt"
		Case "<="
			Return "le"
		Case "="
			Return "eq"
		Case "<>", "!="
			Return "neq"
		Case "like"
			Return "cs"
		Case "between"
			Return "bt"
		Case "in"
			Return "in"
		Case "not in"
			Return "nin"
		Case "is null"
			Return "is"
		Case "is not null"
			Return "nis"
		Case "not like"
			Return "ncs"
	End Select
	Return opr
End Sub

' Adds a WHERE condition and normalizes common operator spellings.
Public Sub ADD_WHERE(FldName As String, Operator As String, Value As Object) As SithasoBaseREST
	Dim opr As String = NormalizeOperator(Operator)
	Dim entry As Map = CreateMap("field": FldName, "op": opr, "value": Value, "combine": "")
	whereItems.Add(entry)
	Return Me
End Sub

' Alias of ADD_WHERE.
Public Sub ADD_WHERE_STRING(FldName As String, Operator As String, Value As Object) As SithasoBaseREST
	Return ADD_WHERE(FldName, Operator, Value)
End Sub

' Adds a not-equal WHERE condition.
Public Sub whereNotEqual(FldName As String, FldValue As Object) As SithasoBaseREST
	Return ADD_WHERE(FldName, "<>", FldValue)
End Sub

' Marks the WHERE entry at Pos so it is combined with OR.
Public Sub WHERE_OR(Pos As Int) As SithasoBaseREST
	If Pos >= 0 And Pos < whereItems.Size Then
		Dim entry As Map = whereItems.Get(Pos)
		entry.Put("combine", "2")
	End If
	Return Me
End Sub

' Marks the WHERE entry at Pos so it is combined with AND.
Public Sub WHERE_AND(Pos As Int) As SithasoBaseREST
	If Pos >= 0 And Pos < whereItems.Size Then
		Dim entry As Map = whereItems.Get(Pos)
		entry.Put("combine", "")
	End If
	Return Me
End Sub

' Adds an ascending order-by field.
Public Sub ADD_ORDER_BY(FldName As String) As SithasoBaseREST
	Dim clean As String = SafeStr(FldName).Trim
	If clean <> "" Then orderByL.Add(clean)
	Return Me
End Sub

' Adds a descending order-by field.
Public Sub ADD_ORDER_BY_DESC(FldName As String) As SithasoBaseREST
	Dim clean As String = SafeStr(FldName).Trim
	If clean <> "" Then orderByL.Add(clean & ",desc")
	Return Me
End Sub

' Orders by the updated timestamp column.
Public Sub ADD_ORDER_BY_UPDATED_AT As SithasoBaseREST
	Return ADD_ORDER_BY("updated")
End Sub

' Orders by the created timestamp column.
Public Sub ADD_ORDER_BY_CREATED_AT As SithasoBaseREST
	Return ADD_ORDER_BY("created")
End Sub

' ---------------------------------------------------------------------------
' Record Manipulation, Type Coercion & Cursor
' ---------------------------------------------------------------------------

' Clears the query state and current record (PocketBase-compatible).
Public Sub PrepareRecord
	CLEAR_WHERE
	Record.Initialize
End Sub

' Clears and returns the current record Map.
Public Sub FirstRecord As Map
	Record.Initialize
	Return Record
End Sub

' Copies a source Map into the current record without schema filtering.
Public Sub RecordFromMap(SourceMap As Map)
	SetRecordAsIs(SourceMap)
End Sub

' Copies a source Map into the current record without schema coercion.
Public Sub SetRecordAsIs(SourceMap As Map)
	Record.Initialize
	If SourceMap <> Null And SourceMap.IsInitialized Then
		For Each k As String In SourceMap.Keys
			Record.Put(k, SourceMap.Get(k))
		Next
	End If
	DisplayValue = SafeStr(GetRecordValue(Record, DisplayField))
End Sub

' Copies a source Map into the current record, honoring MatchSchema.
' PocketBase-compatible: non-schema keys are removed from the source Map.
Public Sub SetRecord(SourceMap As Map)
	Record.Initialize
	If SourceMap <> Null And SourceMap.IsInitialized Then
		Dim removeKeys As List
		removeKeys.Initialize
		For Each k As String In SourceMap.Keys
			If MatchSchema And Schema.ContainsKey(k) = False Then
				removeKeys.Add(k)
				Continue
			End If
			Dim v As Object = SourceMap.GetDefault(k, "")
			Record.Put(k, ConvertValueForSchema(k, v))
		Next
		For Each k As String In removeKeys
			SourceMap.Remove(k)
		Next
	End If
	DisplayValue = SafeStr(GetRecordValue(Record, DisplayField))
End Sub

' Sets one record field, coercing it to the schema type.
Public Sub SetField(FldName As String, FldValue As Object) As SithasoBaseREST
	Dim clean As String = SafeStr(FldName)
	If clean = "" Then Return Me
	Record.Put(clean, ConvertValueForSchema(clean, FldValue))
	Return Me
End Sub

' Removes a field from the current record.
Public Sub RemoveField(FldName As String)
	Dim clean As String = SafeStr(FldName)
	If clean = "" Then Return
	If Record.ContainsKey(clean) Then Record.Remove(clean)
End Sub

' Coerces a value to the declared schema type for the current dialect.
Private Sub ConvertValueForSchema(FldName As String, ValObj As Object) As Object
	If Schema.ContainsKey(FldName) = False Then Return ValObj
	If ValObj = Null Then Return Null
	Dim dt As String = SafeStr(Schema.Get(FldName)).ToUpperCase
	Select dt
		Case DB_BOOL
			Return CBool(ValObj)
		Case DB_INT, DB_INTEGER
			Return CInt(ValObj)
		Case DB_REAL, DB_FLOAT, DB_DOUBLE, DB_NUMBER
			Return CDbl(ValObj)
		Case DB_TEXT, DB_LONGTEXT, DB_STRING
			Return CStr(ValObj)
	End Select
	Return ValObj
End Sub

' Reads a field from a row Map, honoring LowerCaseFields when the exact key is absent.
Private Sub GetRecordValue(RecMap As Map, FldName As String) As Object
	If RecMap = Null Or RecMap.IsInitialized = False Or FldName = "" Then Return Null
	If RecMap.ContainsKey(FldName) Then Return RecMap.Get(FldName)
	If LowerCaseFields Then
		Dim lowerName As String = FldName.ToLowerCase
		If RecMap.ContainsKey(lowerName) Then Return RecMap.Get(lowerName)
		For Each k As String In RecMap.Keys
			If k.EqualsIgnoreCase(FldName) Then Return RecMap.Get(k)
		Next
	End If
	Return Null
End Sub

' Reads a field from a row Map as text.
Private Sub GetRecordValueString(RecMap As Map, FldName As String) As String
	Return CStr(GetRecordValue(RecMap, FldName))
End Sub

' Advances the cursor to the next row and returns False at the end.
Public Sub NextRow As Boolean
	lastPosition = lastPosition + 1
	If lastPosition >= RowCount Then
		Return False
	End If
	setPosition(lastPosition)
	Return True
End Sub

' Moves the cursor to an absolute row index.
Public Sub setPosition(Pos As Int)
	If result.IsInitialized And Pos >= 0 And Pos < result.Size Then
		Dim item As Object = result.Get(Pos)
		If item Is Map Then
			Record = item
		Else
			Record.Initialize
		End If
		lastPosition = Pos
	Else
		lastPosition = -1
		Record.Initialize
	End If
End Sub

' Returns the current zero-based row index, or -1 before the first row.
Public Sub getPosition As Int
	Return lastPosition
End Sub

' Returns the row Map at an absolute index, or an empty Map.
Public Sub GetRecord(Pos As Int) As Map
	If result.IsInitialized And Pos >= 0 And Pos < result.Size Then
		Dim item As Object = result.Get(Pos)
		If item Is Map Then Return item
	End If
	Dim empty As Map
	empty.Initialize
	Return empty
End Sub

' Resets the cursor before the first row.
Public Sub MoveStart
	lastPosition = -1
	Record.Initialize
End Sub

' Moves to the first row.
Public Sub MoveFirst
	If RowCount > 0 Then
		setPosition(0)
	Else
		MoveStart
	End If
End Sub

' Moves to the last row.
Public Sub MoveLast
	If RowCount > 0 Then
		setPosition(RowCount - 1)
	Else
		MoveStart
	End If
End Sub

' Moves one row back when possible.
Public Sub MovePrevious
	If lastPosition > 0 Then setPosition(lastPosition - 1)
End Sub

' Moves one row forward when possible.
Public Sub MoveNext
	If lastPosition < RowCount - 1 Then setPosition(lastPosition + 1)
End Sub

' Returns a record field as Int.
Public Sub GetInt(FldName As String) As Int
	Return CInt(GetRecordValue(Record, FldName))
End Sub

' Returns a record field as Long.
Public Sub GetLong(FldName As String) As Long
	Return CLng(GetRecordValue(Record, FldName))
End Sub

' Returns a record field as String.
Public Sub GetString(FldName As String) As String
	Return CStr(GetRecordValue(Record, FldName))
End Sub

' Returns a record field as an image path, with a placeholder when empty.
Public Sub GetImage(FldName As String) As String
	Dim simage As String = GetString(FldName)
	If simage = "" Then Return "./assets/placeholderimg.jpg"
	Return simage
End Sub

' Returns a record field as Boolean.
Public Sub GetBoolean(FldName As String) As Boolean
	Return CBool(GetRecordValue(Record, FldName))
End Sub

' Returns a record field as Double.
Public Sub GetDouble(FldName As String) As Double
	Return CDbl(GetRecordValue(Record, FldName))
End Sub

' Restricts the next field list to the primary key.
Public Sub GetAffectedID
	flds.Clear
	flds.Add(PrimaryKey)
End Sub

' Returns the row count from the current result set or a count wrapper.
Public Sub GetRecordsCount As Int
	If RowCount > 0 And result.IsInitialized And result.Size > 0 Then
		Dim firstObj As Object = result.Get(0)
		If firstObj Is Map Then
			Dim firstMap As Map = firstObj
			If firstMap.ContainsKey("records") Then
				MoveFirst
				Return GetInt("records")
			End If
		End If
		Return RowCount
	End If
	Return 0
End Sub

' Returns a 15-character random id suitable for string primary keys.
Public Sub NextID As String
	Return guidAlphaApp(15)
End Sub

' Generates a random lowercase alphanumeric id.
Private Sub guidAlphaApp(Length As Int) As String
	Dim chars As String = "abcdefghijklmnopqrstuvwxyz0123456789"
	Dim sb As StringBuilder
	sb.Initialize
	For i = 1 To Length
		sb.Append(chars.CharAt(Rnd(0, chars.Length)))
	Next
	Return sb.ToString
End Sub

' Builds a key/value Map from a List of row Maps, optionally adding a blank choice.
Public Sub GetKeyValuesFromList(Source As List, bHasNothing As Boolean, KeyField As String, ValField As String) As Map
	Dim mx As Map
	mx.Initialize
	If bHasNothing Then mx.Put("", "-- Nothing Selected --")
	If Source = Null Or Source.IsInitialized = False Then Return mx
	For Each rowObj As Object In Source
		If rowObj Is Map Then
			Dim row As Map = rowObj
			Dim kVal As String = GetRecordValueString(row, KeyField)
			Dim vVal As String = GetRecordValueString(row, ValField)
			mx.Put(kVal, vVal)
		End If
	Next
	Return mx
End Sub

' ---------------------------------------------------------------------------
' Type Conversion & String Helpers (Pure B4X Cross-Platform)
' ---------------------------------------------------------------------------

Private Sub CStr(Obj As Object) As String
	Return SafeStr(Obj)
End Sub

Private Sub CBool(ValObj As Object) As Boolean
	If ValObj = Null Then Return False
	If ValObj Is Boolean Then Return ValObj
	Dim s As String = SafeStr(ValObj).Trim.ToLowerCase
	Return (s = "true" Or s = "1" Or s = "yes" Or s = "y" Or s = "on")
End Sub

' Extracts a numeric string so loosely typed values can be converted.
Private Sub CleanNumeric(ValObj As Object) As String
	Dim raw As String = SafeStr(ValObj).Trim
	If raw = "" Then Return "0"
	Dim sb As StringBuilder
	sb.Initialize
	Dim seenDot As Boolean = False
	For i = 0 To raw.Length - 1
		Dim ch As String = raw.SubString2(i, i + 1)
		If "0123456789".IndexOf(ch) >= 0 Then
			sb.Append(ch)
		Else If ch = "-" And sb.Length = 0 Then
			sb.Append(ch)
		Else If ch = "." And Not(seenDot) Then
			seenDot = True
			sb.Append(ch)
		End If
	Next
	Dim cleaned As String = sb.ToString
	If cleaned = "" Or cleaned = "-" Or cleaned = "." Or cleaned = "-." Then Return "0"
	Return cleaned
End Sub

Private Sub CInt(ValObj As Object) As Int
	If ValObj = Null Then Return 0
	If ValObj Is Int Then Return ValObj
	If ValObj Is Long Or ValObj Is Double Or ValObj Is Float Then
		Dim n As Int = ValObj
		Return n
	End If
	Try
		Dim d As Double = CleanNumeric(ValObj)
		Dim res As Int = d
		Return res
	Catch
		Return 0
	End Try
End Sub

Private Sub CLng(ValObj As Object) As Long
	If ValObj = Null Then Return 0
	If ValObj Is Long Then Return ValObj
	If ValObj Is Int Or ValObj Is Double Or ValObj Is Float Then
		Dim n As Long = ValObj
		Return n
	End If
	Try
		Dim l As Long = CleanNumeric(ValObj)
		Return l
	Catch
		Try
			Dim d As Double = CleanNumeric(ValObj)
			Dim res As Long = d
			Return res
		Catch
			Return 0
		End Try
	End Try
End Sub

Private Sub CDbl(ValObj As Object) As Double
	If ValObj = Null Then Return 0
	If ValObj Is Double Then Return ValObj
	If ValObj Is Int Or ValObj Is Long Or ValObj Is Float Then
		Dim d As Double = ValObj
		Return d
	End If
	Try
		Dim res As Double = CleanNumeric(ValObj)
		Return res
	Catch
		Return 0
	End Try
End Sub

' Formats a Double and parses it back to a Double.
Public Sub NumberFormat2Fix(Number As Double, MinimumIntegers As Int, MaximumFractions As Int, MinimumFractions As Int, GroupingUsed As Boolean) As Double
	Dim formatted As String = NumberFormat2(Number, MinimumIntegers, MaximumFractions, MinimumFractions, GroupingUsed)
	Return CDbl(formatted)
End Sub

' Joins List values with a delimiter, ignoring Null values.
Private Sub JoinList(Delimiter As String, Items As List) As String
	If Items = Null Or Items.IsInitialized = False Or Items.Size = 0 Then Return ""
	Dim sb As StringBuilder
	sb.Initialize
	For i = 0 To Items.Size - 1
		If i > 0 Then sb.Append(Delimiter)
		sb.Append(SafeStr(Items.Get(i)))
	Next
	Return sb.ToString
End Sub

' Removes a numeric suffix such as column.1 from a field name.
Private Sub CleanColumnName(ColName As String) As String
	Dim s As String = SafeStr(ColName).Trim
	Dim dotIdx As Int = s.LastIndexOf(".")
	If dotIdx > 0 And dotIdx < s.Length - 1 Then
		Dim suffix As String = s.SubString(dotIdx + 1)
		If IsNumber(suffix) Then Return s.SubString2(0, dotIdx)
	End If
	Return s
End Sub

' ---------------------------------------------------------------------------
' URL & Query Builder
' ---------------------------------------------------------------------------

' Builds the request path, appending /assets/api.php unless the base URL is used verbatim.
Private Sub ResolveEndpoint(RoutePath As String) As String
	If mUseBaseURL Then Return RoutePath
	Dim prefix As String = ApiPath.Trim
	If prefix = "" Then Return "/" & ApiFile & ".php" & RoutePath
	If prefix.StartsWith("/") = False Then prefix = "/" & prefix
	Do While prefix.EndsWith("/") And prefix.Length > 1
		prefix = prefix.SubString2(0, prefix.Length - 1)
	Loop
	Return prefix & "/" & ApiFile & ".php" & RoutePath
End Sub

' Resolves a standalone script such as upload.php, honoring an explicit override path.
Private Sub ResolveScriptEndpoint(ScriptName As String, OverridePath As String) As String
	Dim custom As String = SafeStr(OverridePath).Trim
	If custom <> "" Then Return custom
	If baseURL.ToLowerCase.EndsWith(".php") Then
		Dim slashIdx As Int = baseURL.LastIndexOf("/")
		If slashIdx >= 0 Then
			Return baseURL.SubString2(0, slashIdx + 1) & ScriptName
		End If
	End If
	If mUseBaseURL Or ApiPath.Trim = "" Then Return "/" & ScriptName
	Dim prefix As String = ApiPath.Trim
	If prefix.StartsWith("/") = False Then prefix = "/" & prefix
	Do While prefix.EndsWith("/") And prefix.Length > 1
		prefix = prefix.SubString2(0, prefix.Length - 1)
	Loop
	Return prefix & "/" & ScriptName
End Sub

' Builds php-crud-api filter segments from WHERE entries, using filter1 and filter2 for OR groups.
Public Sub BuildFilterQueryParts(Entries As List) As List
	Dim parts As List
	parts.Initialize
	If Entries = Null Or Entries.IsInitialized = False Or Entries.Size = 0 Then Return parts

	Dim count As Int = Entries.Size
	Dim orBranchIdx As Int = 0
	For i = 0 To count - 1
		Dim item As Map = Entries.Get(i)
		Dim col As String = CleanColumnName(item.GetDefault("field", ""))
		Dim opr As String = SafeStr(item.GetDefault("op", "eq"))
		Dim rawVal As String = SafeStr(item.GetDefault("value", ""))
		Dim combine As String = SafeStr(item.GetDefault("combine", ""))

		Dim isOrPart As Boolean = (combine = "2")
		If Not(isOrPart) And i < count - 1 Then
			Dim nextItem As Map = Entries.Get(i + 1)
			If SafeStr(nextItem.GetDefault("combine", "")) = "2" Then isOrPart = True
		End If

		Dim key As String = "filter"
		If isOrPart Then
			orBranchIdx = orBranchIdx + 1
			key = "filter" & orBranchIdx
		End If

		Dim expr As String = su.EncodeUrl(col, "UTF8") & "," & opr & "," & su.EncodeUrl(rawVal, "UTF8")
		parts.Add(key & "=" & expr)
	Next
	Return parts
End Sub

' Converts a WHERE Map and an optional operator List into internal filter entries.
Private Sub EntriesFromMapAndOps(WhereMap As Map, WhereOps As List) As List
	Dim entries As List
	entries.Initialize
	If WhereMap = Null Or WhereMap.IsInitialized = False Then Return entries
	Dim i As Int = 0
	For Each k As String In WhereMap.Keys
		Dim opr As String = "eq"
		If WhereOps <> Null And WhereOps.IsInitialized And i < WhereOps.Size Then
			opr = NormalizeOperator(WhereOps.Get(i))
		End If
		entries.Add(CreateMap("field": k, "op": opr, "value": WhereMap.Get(k), "combine": ""))
		i = i + 1
	Next
	Return entries
End Sub

' Builds include, filter, order, page or size, and join query parameters.
Public Sub BuildRecordsQueryString(Entries As List, Orders As List, Fields As List, Joins As List) As String
	Dim segments As List
	segments.Initialize

	If Fields <> Null And Fields.IsInitialized And Fields.Size > 0 Then
		Dim encodedFields As List
		encodedFields.Initialize
		For Each f As String In Fields
			Dim cleanF As String = SafeStr(f).Trim
			If cleanF <> "" Then encodedFields.Add(su.EncodeUrl(cleanF, "UTF8"))
		Next
		If encodedFields.Size > 0 Then
			segments.Add("include=" & JoinList(",", encodedFields))
		End If
	End If

	Dim filterParts As List = BuildFilterQueryParts(Entries)
	For Each fp As String In filterParts
		segments.Add(fp)
	Next

	If Orders <> Null And Orders.IsInitialized And Orders.Size > 0 Then
		For Each ord As String In Orders
			Dim cleanOrd As String = SafeStr(ord).Trim
			If cleanOrd.StartsWith("order=") Then cleanOrd = cleanOrd.SubString(6)
			If cleanOrd <> "" Then
				Dim lowOrd As String = cleanOrd.ToLowerCase
				If cleanOrd.Contains(",") = False Then
					If lowOrd.EndsWith(" desc") Then
						cleanOrd = cleanOrd.SubString2(0, cleanOrd.Length - 5).Trim & ",desc"
					Else If lowOrd.EndsWith(" asc") Then
						cleanOrd = cleanOrd.SubString2(0, cleanOrd.Length - 4).Trim & ",asc"
					End If
				End If
				segments.Add("order=" & su.EncodeUrl(cleanOrd, "UTF8"))
			End If
		Next
	End If

	If sPage <> "" Then
		segments.Add("page=" & sPage)
	Else If sSize <> "" Then
		segments.Add("size=" & su.EncodeUrl(sSize, "UTF8"))
	End If

	If Joins <> Null And Joins.IsInitialized And Joins.Size > 0 Then
		For Each jn As String In Joins
			Dim cleanJoin As String = SafeStr(jn).Trim
			If cleanJoin.StartsWith("join=") Then cleanJoin = cleanJoin.SubString(5)
			If cleanJoin <> "" Then
				segments.Add("join=" & su.EncodeUrl(cleanJoin, "UTF8"))
			End If
		Next
	End If

	Return JoinList("&", segments)
End Sub

' ---------------------------------------------------------------------------
' Unified HTTP Dispatch Engine
' ---------------------------------------------------------------------------

' Guards a request with the schema, API key, and base URL prerequisites.
Private Sub ValidateReady(RequireSchema As Boolean) As Boolean
	ClearStatus
	If RequireSchema And Schema.Size = 0 Then
		ErrorMessage = $"SithasoBaseREST.${TableName}: Schema not defined. Call SchemaAdd* first."$
		If ShowLog Then Log(ErrorMessage)
		Return False
	End If
	If UseApiKey And EffectiveApiKey = "" Then
		ErrorMessage = $"SithasoBaseREST.${TableName}: ApiKey is required when UseApiKey=True."$
		If ShowLog Then Log(ErrorMessage)
		Return False
	End If
	If baseURL = "" Then
		ErrorMessage = $"SithasoBaseREST.${TableName}: Base URL is empty."$
		If ShowLog Then Log(ErrorMessage)
		Return False
	End If
	Return True
End Sub

' Creates a configured SithasoB4XFetch for one request, including auth and connection headers.
Private Sub NewFetch(EndpointOrUrl As String) As SithasoB4XFetch
	Dim fetch As SithasoB4XFetch
	fetch.Initialize(baseURL)
	fetch.ShowLog = ShowLog
	If TimeoutMs > 0 Then fetch.SetTimeout(TimeoutMs)
	fetch.NoCache = NoCache
	fetch.NoCors = NoCORS
	If Redirect <> "" Then fetch.Redirect = Redirect
	If Mode <> "" Then fetch.Mode = Mode
	If ReferrerPolicy <> "" Then fetch.setReferrerPolicy(ReferrerPolicy)

	Dim key As String = EffectiveApiKey
	If key <> "" Then fetch.AddHeader("X-API-Key", key)
	If BearerToken <> "" Then fetch.SetAuthorizationBearerToken(BearerToken)
	If sHost <> "" Then fetch.AddHeader("X-Host", sHost)
	If sUser <> "" Then fetch.AddHeader("X-User", sUser)
	If sPassword <> "" Then fetch.AddHeader("X-Password", sPassword)
	If sDbName <> "" Then fetch.AddHeader("X-DBName", sDbName)
	If sDriver <> "" Then fetch.AddHeader("X-Driver", sDriver)
	If sPort <> "" Then fetch.AddHeader("X-Port", sPort)
	If mHeaders <> Null And mHeaders.IsInitialized Then
		For Each hk As String In mHeaders.Keys
			fetch.AddHeader(hk, SafeStr(mHeaders.Get(hk)))
		Next
	End If

	fetch.SetURL(EndpointOrUrl)
	Return fetch
End Sub

' Dispatches the request, applies method override, and stores the normalized status.
Private Sub ExecuteFetch(Fetch As SithasoB4XFetch, Method As String, SetJsonContentType As Boolean) As ResumableSub
	Dim effectiveMethod As String = Method.ToUpperCase
	If UseMethodOverride And (effectiveMethod = "PUT" Or effectiveMethod = "PATCH" Or effectiveMethod = "DELETE") Then
		Fetch.AddHeader("X-HTTP-Method-Override", effectiveMethod)
		effectiveMethod = "POST"
	End If
	If SetJsonContentType Then
		Fetch.SetContentTypeApplicationJSON
	End If

	Dim ok As Boolean = False
	Select effectiveMethod
		Case "GET"
			Wait For (Fetch.Get) Complete (resGet As Boolean)
			ok = resGet
		Case "POST"
			Wait For (Fetch.Post) Complete (resPost As Boolean)
			ok = resPost
		Case "PUT"
			Wait For (Fetch.Put) Complete (resPut As Boolean)
			ok = resPut
		Case "PATCH"
			Wait For (Fetch.Patch) Complete (resPatch As Boolean)
			ok = resPatch
		Case "DELETE"
			Wait For (Fetch.Delete) Complete (resDel As Boolean)
			ok = resDel
	End Select

	LastStatus = Fetch.Status
	LastResponseBody = Fetch.ResponseBody
	Success = ok And Fetch.Success
	If Not(Success) Then
		ErrorMessage = ExtractErrorMessage(Fetch)
		If ShowLog And ErrorMessage <> "" Then Log($"SithasoBaseREST ERROR (${LastStatus}): ${ErrorMessage}"$)
	Else
		ErrorMessage = ""
	End If
	Return Fetch
End Sub

' Extracts the most useful error text from a failed response.
Private Sub ExtractErrorMessage(Fetch As SithasoB4XFetch) As String
	Dim respMap As Map = Fetch.GetResponseMap
	If respMap <> Null And respMap.IsInitialized Then
		If respMap.ContainsKey("message") Then
			Dim msg As String = SafeStr(respMap.Get("message"))
			If msg <> "" Then Return msg
		End If
		If respMap.ContainsKey("error") Then
			Dim err As String = SafeStr(respMap.Get("error"))
			If err <> "" Then Return err
		End If
	End If
	If Fetch.ErrorMessage <> "" Then Return Fetch.ErrorMessage
	If Fetch.ResponseBody <> "" Then Return Fetch.ResponseBody
	Return "HTTP request failed."
End Sub

' Copies a Map while omitting one key, used to drop auto-increment columns.
Private Sub BuildCloneWithoutKeys(Source As Map, ExcludedKey As String) As Map
	Dim copy As Map
	copy.Initialize
	If Source = Null Or Source.IsInitialized = False Then Return copy
	For Each k As String In Source.Keys
		If ExcludedKey <> "" And k = ExcludedKey Then Continue
		copy.Put(k, Source.Get(k))
	Next
	Return copy
End Sub

' ---------------------------------------------------------------------------
' Connectivity, Introspection & Raw SQL (/status/ping, /query, /tables, /columns)
' ---------------------------------------------------------------------------

' Tests connectivity through /status/ping and, for SQLite, verifies or sets WAL mode.
Public Sub DATABASE_EXISTS As ResumableSub
	If ValidateReady(False) = False Then
		Sleep(0)
		Return False
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint("/status/ping"))
	Wait For (ExecuteFetch(fetch, "GET", True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim m As Map = resFetch.GetResponseMap
		If m <> Null And m.IsInitialized And m.ContainsKey("db") Then
			' For SQLite, the connection test also verifies/sets WAL mode (best effort).
			If sDriver.EqualsIgnoreCase("sqlite") Then
				Dim pingStatus As String = LastStatus
				Dim pingBody As String = LastResponseBody
				Wait For (EnsureSQLiteWAL) Complete (jm As String)
				' Keep the successful ping status even if the WAL check could not run.
				Success = True
				LastStatus = pingStatus
				LastResponseBody = pingBody
			End If
			Return True
		End If
	End If
	Return False
End Sub

' SQLite only: reads PRAGMA journal_mode through GET /wal and switches the database
' to WAL when it is not already WAL. The resulting mode is stored in JournalMode.
' Best effort: a failure here does not change the connection-test result.
Public Sub EnsureSQLiteWAL As ResumableSub
	JournalMode = ""
	If ValidateReady(False) = False Then
		Sleep(0)
		Return ""
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint("/wal"))
	Wait For (ExecuteFetch(fetch, "GET", True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim m As Map = resFetch.GetResponseMap
		If m <> Null And m.IsInitialized Then
			JournalMode = SafeStr(m.GetDefault("journal_mode", "")).ToLowerCase
		End If
	End If
	Return JournalMode
End Sub

' Executes raw SQL through /query and stores returned rows or affected-row counts.
Public Sub EXEC_RAW(Query As String, Params As List) As ResumableSub
	Dim empty As Map
	empty.Initialize
	If ValidateReady(False) = False Then
		Sleep(0)
		Return empty
	End If
	Dim cleanQuery As String = SafeStr(Query).Trim
	If cleanQuery = "" Then
		ErrorMessage = "Query cannot be empty."
		Sleep(0)
		Return empty
	End If
	If ShowLog Then Log($"SithasoBaseREST.${TableName}.EXEC_RAW: ${cleanQuery}"$)
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint("/query"))
	fetch.AddData("query", cleanQuery)
	If Params <> Null And Params.IsInitialized And Params.Size > 0 Then
		fetch.AddDataList("params", Params)
	End If
	Wait For (ExecuteFetch(fetch, "POST", True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized Then
			If resp.ContainsKey("records") And resp.Get("records") Is List Then
				result = resp.Get("records")
				lastPosition = -1
				RowCount = result.Size
			End If
			If resp.ContainsKey("affected_rows") Then
				AffectedRows = CInt(resp.Get("affected_rows"))
			End If
			Return resp
		End If
	End If
	Return empty
End Sub

' Executes parameterized SQL and returns the rows.
Public Sub SELECT_RAW2(Query As String, Params As List) As ResumableSub
	result.Initialize
	lastPosition = -1
	RowCount = 0
	Wait For (EXEC_RAW(Query, Params)) Complete (resp As Map)
	If Success And resp.ContainsKey("records") And resp.Get("records") Is List Then
		result = resp.Get("records")
		RowCount = result.Size
	End If
	Return result
End Sub

' Executes SQL without parameters and returns the rows.
Public Sub SELECT_RAW(Query As String) As ResumableSub
	Wait For (SELECT_RAW2(Query, Null)) Complete (rows As List)
	Return rows
End Sub

' Creates the table for the current schema and, on SQLite, its indexes.
Public Sub CREATE_TABLE As ResumableSub
	If ValidateReady(True) = False Then
		Sleep(0)
		Return False
	End If
	Dim ddl As String = CreateTable
	Wait For (EXEC_RAW(ddl, Null)) Complete (resp As Map)
	If Not(Success) Then Return False
	If sDriver.EqualsIgnoreCase("sqlite") Then
		For Each key As String In uniqueIdxNames.Keys
			Dim idxSql As String = "CREATE UNIQUE INDEX IF NOT EXISTS " & EscapeField("uidx_" & TableName & "_" & key) & _
				" ON " & EscapeField(TableName) & " (" & EscapeField(key) & ")"
			Wait For (EXEC_RAW(idxSql, Null)) Complete (rU As Map)
		Next
		For Each key As String In idxNames.Keys
			Dim idxSql2 As String = "CREATE INDEX IF NOT EXISTS " & EscapeField("idx_" & TableName & "_" & key) & _
				" ON " & EscapeField(TableName) & " (" & EscapeField(key) & ")"
			Wait For (EXEC_RAW(idxSql2, Null)) Complete (rI As Map)
		Next
	End If
	Return True
End Sub

' Drops a table if it exists.
Public Sub DELETE_TABLE(sTableName As String) As ResumableSub
	If ValidateReady(False) = False Then
		Sleep(0)
		Return False
	End If
	Dim qry As String = "DROP TABLE IF EXISTS " & EscapeField(sTableName)
	Wait For (EXEC_RAW(qry, Null)) Complete (resp As Map)
	Return Success
End Sub

' Returns True when the table appears in the current database.
Public Sub TABLE_EXISTS(TblName As String) As ResumableSub
	Wait For (ShowTableNames(sDbName)) Complete (tbls As List)
	Return (tbls.IndexOf(TblName) <> -1)
End Sub

' Returns the database names reported by the server.
Public Sub ShowDatabases As ResumableSub
	Dim nl As List
	nl.Initialize
	Wait For (SELECT_RAW("SHOW DATABASES")) Complete (lst As List)
	For Each rec As Map In lst
		Dim dbName As String = GetRecordValueString(rec, "Database")
		If dbName <> "" Then nl.Add(dbName)
	Next
	Return nl
End Sub

' Returns table names using SQLite metadata, information_schema, or the columns API.
Public Sub ShowTableNames(Dbase As String) As ResumableSub
	Dim nl As List
	nl.Initialize
	Dim rows As List
	If sDriver.EqualsIgnoreCase("sqlite") Then
		Wait For (SELECT_RAW("SELECT name AS TABLE_NAME FROM sqlite_master WHERE type = 'table' AND name NOT LIKE 'sqlite_%' ORDER BY name")) Complete (rowsSqlite As List)
		rows = rowsSqlite
	Else If SafeStr(Dbase).Trim <> "" Then
		Wait For (SELECT_RAW2("SELECT TABLE_NAME FROM information_schema.tables WHERE table_schema = ?", Array(Dbase))) Complete (rowsMy As List)
		rows = rowsMy
		If Success = False Then
			Wait For (GetTables) Complete (apiTblsMy As List)
			Return apiTblsMy
		End If
	Else
		Wait For (GetTables) Complete (apiTbls As List)
		If Success Then Return apiTbls
		Wait For (SELECT_RAW("SHOW TABLES")) Complete (rowsShow As List)
		rows = rowsShow
	End If
	For Each rec As Map In rows
		If rec.ContainsKey("TABLE_NAME") Then
			nl.Add(CStr(rec.Get("TABLE_NAME")))
		Else
			For Each k As String In rec.Keys
				nl.Add(CStr(rec.Get(k)))
				Exit
			Next
		End If
	Next
	Return nl
End Sub

' Returns index metadata for the current table on MySQL.
Public Sub ShowIndexes(Dbase As String) As ResumableSub
	Wait For (SELECT_RAW2( _
		"SELECT COLUMN_NAME, INDEX_NAME, NON_UNIQUE FROM information_schema.statistics WHERE TABLE_SCHEMA = ? AND TABLE_NAME = ?", _
		Array(Dbase, TableName))) Complete (rows As List)
	Return rows
End Sub

' Returns foreign-key metadata for the current table on MySQL.
Public Sub ShowForeignKeys(Dbase As String) As ResumableSub
	Wait For (SELECT_RAW2( _
		"SELECT COLUMN_NAME, REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE WHERE TABLE_SCHEMA = ? AND TABLE_NAME = ? AND REFERENCED_TABLE_NAME IS NOT NULL", _
		Array(Dbase, TableName))) Complete (rows As List)
	Return rows
End Sub

' Returns table names from the /columns endpoint.
Public Sub GetTables As ResumableSub
	Dim empty As List
	empty.Initialize
	If ValidateReady(False) = False Then
		Sleep(0)
		Return empty
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint("/columns"))
	Wait For (ExecuteFetch(fetch, "GET", True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized And resp.ContainsKey("tables") And resp.Get("tables") Is List Then
			Dim tbls As List = resp.Get("tables")
			Dim out As List
			out.Initialize
			For Each tObj As Object In tbls
				If tObj Is Map Then
					Dim tMap As Map = tObj
					Dim tName As String = SafeStr(tMap.GetDefault("name", ""))
					If tName <> "" Then out.Add(tName)
				Else
					out.Add(CStr(tObj))
				End If
			Next
			Return out
		End If
		Return resFetch.ToList
	End If
	Return empty
End Sub

' Returns column metadata for a table from /columns.
Public Sub GetColumns(TargetTable As String) As ResumableSub
	Dim empty As Map
	empty.Initialize
	If ValidateReady(False) = False Then
		Sleep(0)
		Return empty
	End If
	Dim ep As String = "/columns"
	If SafeStr(TargetTable).Trim <> "" Then ep = ep & "/" & su.EncodeUrl(TargetTable.Trim, "UTF8")
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint(ep))
	Wait For (ExecuteFetch(fetch, "GET", True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized Then Return resp
	End If
	Return empty
End Sub

' Builds a table and field model map for all visible tables.
Public Sub GetDataModels As ResumableSub
	Dim models As Map
	models.Initialize
	Wait For (ShowTableNames(sDbName)) Complete (tblNames As List)
	Dim useColumnsFallback As Boolean = False
	For Each tbl As String In tblNames
		Dim tblm As Map = CreateMap("name": tbl, "pk": "", "auto": "")
		Dim xflds As List
		xflds.Initialize
		If sDriver.EqualsIgnoreCase("sqlite") Then
			Wait For (SELECT_RAW($"PRAGMA table_info(${EscapeField(tbl)})"$)) Complete (colDefSq As List)
			For Each col As Map In colDefSq
				Dim sField As String = SafeStr(col.GetDefault("name", ""))
				Dim sType As String = MapSqlTypeToModelType(SafeStr(col.GetDefault("type", "")))
				Dim bPrimary As Boolean = (CInt(col.GetDefault("pk", 0)) > 0)
				Dim bNull As Boolean = (CInt(col.GetDefault("notnull", 0)) = 0)
				Dim fldm As Map = CreateMap("name": sField, "pk": bPrimary, "type": sType, "default": SafeStr(col.GetDefault("dflt_value", "")), "isnull": bNull, "unique": False)
				xflds.Add(fldm)
				If bPrimary Then tblm.Put("pk", sField)
			Next
		Else
			If useColumnsFallback = False Then
				Wait For (SELECT_RAW($"DESCRIBE ${EscapeField(tbl)}"$)) Complete (colDefMy As List)
				If Success Then
					For Each col As Map In colDefMy
						Dim sField As String = SafeStr(GetRecordValue(col, "Field"))
						Dim sType As String = MapSqlTypeToModelType(SafeStr(GetRecordValue(col, "Type")))
						Dim bNull As Boolean = CBool(GetRecordValue(col, "Null"))
						Dim sKey As String = SafeStr(GetRecordValue(col, "Key"))
						Dim sExtra As String = SafeStr(GetRecordValue(col, "Extra")).ToLowerCase
						Dim bPrimary As Boolean = (sKey = "PRI")
						Dim bUnique As Boolean = (sKey = "UNI")
						Dim bAuto As Boolean = sExtra.Contains("auto_increment")
						Dim fldm As Map = CreateMap("name": sField, "pk": bPrimary, "type": sType, "default": SafeStr(GetRecordValue(col, "Default")), "isnull": bNull, "unique": bUnique)
						xflds.Add(fldm)
						If bPrimary Then tblm.Put("pk", sField)
						If bAuto Then tblm.Put("auto", sField)
					Next
				Else
					useColumnsFallback = True
				End If
			End If
			If useColumnsFallback Then
				Wait For (GetColumns(tbl)) Complete (colInfo As Map)
				If Success And colInfo.ContainsKey("columns") And colInfo.Get("columns") Is List Then
					Dim colsList As List = colInfo.Get("columns")
					For Each col As Map In colsList
						Dim sField As String = SafeStr(col.GetDefault("name", ""))
						Dim sType As String = MapSqlTypeToModelType(SafeStr(col.GetDefault("type", "")))
						Dim bPrimary As Boolean = CBool(col.GetDefault("pk", False))
						Dim bNull As Boolean = CBool(col.GetDefault("nullable", False))
						Dim sDefault As String = SafeStr(col.GetDefault("default", ""))
						Dim fldm As Map = CreateMap("name": sField, "pk": bPrimary, "type": sType, "default": sDefault, "isnull": bNull, "unique": False)
						xflds.Add(fldm)
						If bPrimary Then tblm.Put("pk", sField)
					Next
				End If
			End If
		End If
		tblm.Put("fields", xflds)
		models.Put(tbl, tblm)
	Next
	Return models
End Sub

' Maps a database column type to the model type names used by SetSchemaFromDataModel.
Private Sub MapSqlTypeToModelType(RawType As String) As String
	Dim clean As String = RawType.Trim.ToLowerCase
	Dim parenIdx As Int = clean.IndexOf("(")
	If parenIdx > 0 Then clean = clean.SubString2(0, parenIdx).Trim
	Select clean
		Case "tinyint", "smallint", "mediumint", "int", "integer", "bigint"
			Return "Int"
		Case "bool", "boolean"
			Return "Bool"
		Case "decimal", "numeric", "float", "double", "real"
			Return "Double"
		Case "mediumtext", "longtext", "enum", "set", "json"
			Return "LongText"
		Case "binary", "varbinary", "blob", "tinyblob", "mediumblob", "longblob"
			Return "Blob"
		Case Else
			Return "String"
	End Select
End Sub

' ---------------------------------------------------------------------------
' Core Records CRUD & Queries (/records/{table})
' ---------------------------------------------------------------------------

' Shared GET path for record selects. Stores rows in result and updates the cursor.
Private Sub ExecuteRecordsSelect(Entries As List, Orders As List, Fields As List, Joins As List) As ResumableSub
	result.Initialize
	lastPosition = -1
	RowCount = 0
	If ValidateReady(True) = False Then
		Sleep(0)
		Return result
	End If
	EnsureFileFields
	Dim qs As String = BuildRecordsQueryString(Entries, Orders, Fields, Joins)
	Dim route As String = $"/records/${su.EncodeUrl(TableName, "UTF8")}"$
	If qs <> "" Then route = route & "?" & qs
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint(route))
	Wait For (ExecuteFetch(fetch, "GET", False)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized And resp.ContainsKey("records") And resp.Get("records") Is List Then
			result = resp.Get("records")
		Else If resFetch.GetResponseValue Is List Then
			result = resFetch.ToList
		End If
	End If
	RowCount = result.Size
	For Each rowObj As Object In result
		If rowObj Is Map Then
			EnrichFileUrls(rowObj)
			If GetFiles Then
				Wait For (EnrichFileDataUrls(rowObj)) Complete (ignoredData As Boolean)
			End If
		End If
	Next
	Return result
End Sub

' Selects all rows using the current fields, order, joins, and paging.
Public Sub SELECT_ALL As ResumableSub
	Wait For (ExecuteRecordsSelect(Null, orderByL, flds, joinL)) Complete (rows As List)
	Return rows
End Sub

' Selects rows using the pending WHERE conditions.
' PocketBase-compatible: returns the list but does not change the cursor state.
Public Sub SELECT_WHERE As ResumableSub
	Dim savedResult As List = result
	Dim savedCount As Int = RowCount
	Dim savedPos As Int = lastPosition
	Wait For (ExecuteRecordsSelect(whereItems, orderByL, flds, joinL)) Complete (rows As List)
	result = savedResult
	RowCount = savedCount
	lastPosition = savedPos
	Return rows
End Sub

' Selects rows using the pending WHERE conditions and fills the cursor state.
Public Sub SELECT_WHERE1 As ResumableSub
	Wait For (ExecuteRecordsSelect(whereItems, orderByL, flds, joinL)) Complete (rows As List)
	Return rows
End Sub

' Selects rows matching an ad-hoc WHERE Map and operator List.
' PocketBase-compatible: does not change the cursor state.
Public Sub findWhere(WhereMap As Map, WhereOps As List) As ResumableSub
	Dim entries As List = EntriesFromMapAndOps(WhereMap, WhereOps)
	Dim savedResult As List = result
	Dim savedCount As Int = RowCount
	Dim savedPos As Int = lastPosition
	Wait For (ExecuteRecordsSelect(entries, orderByL, flds, joinL)) Complete (rows As List)
	result = savedResult
	RowCount = savedCount
	lastPosition = savedPos
	Return rows
End Sub

' Selects rows matching an ad-hoc WHERE Map with an explicit order list.
' PocketBase-compatible: does not change the cursor state.
Public Sub findWhereOrderBy(WhereMap As Map, WhereOps As List, OrderByList As List) As ResumableSub
	Dim entries As List = EntriesFromMapAndOps(WhereMap, WhereOps)
	Dim savedResult As List = result
	Dim savedCount As Int = RowCount
	Dim savedPos As Int = lastPosition
	Wait For (ExecuteRecordsSelect(entries, OrderByList, flds, joinL)) Complete (rows As List)
	result = savedResult
	RowCount = savedCount
	lastPosition = savedPos
	Return rows
End Sub

' Reads one record by primary key.
Public Sub READ(Id As String) As ResumableSub
	Record.Initialize
	If ValidateReady(True) = False Then
		Sleep(0)
		Return Record
	End If
	Dim cleanId As String = SafeStr(Id).Trim
	If cleanId = "" Then
		ErrorMessage = "READ requires a non-empty id."
		Sleep(0)
		Return Record
	End If
	Dim route As String = $"/records/${su.EncodeUrl(TableName, "UTF8")}/${su.EncodeUrl(cleanId, "UTF8")}"$
	Dim qs As String = BuildRecordsQueryString(Null, Null, flds, joinL)
	If qs <> "" Then route = route & "?" & qs
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint(route))
	Wait For (ExecuteFetch(fetch, "GET", False)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized Then
			Record = resp
			EnsureFileFields
			EnrichFileUrls(Record)
			If GetFiles Then
				Wait For (EnrichFileDataUrls(Record)) Complete (ignoredData As Boolean)
			End If
			DisplayValue = SafeStr(GetRecordValue(Record, DisplayField))
		End If
	End If
	Return Record
End Sub

' Reads the first record matching a field value.
Public Sub READ_BY(FldName As String, FldValue As Object) As ResumableSub
	CLEAR_WHERE
	ADD_WHERE(FldName, "=", FldValue)
	Wait For (SELECT_WHERE) Complete (res As List)
	Dim m As Map
	m.Initialize
	If res.Size > 0 Then
		m = res.Get(0)
		Record = m
		EnsureFileFields
		EnrichFileUrls(m)
		If GetFiles Then
			Wait For (EnrichFileDataUrls(m)) Complete (ignoredData As Boolean)
		End If
		DisplayValue = SafeStr(GetRecordValue(Record, DisplayField))
	End If
	Return m
End Sub

' Alias of READ_BY.
Public Sub READ_BY_STRING(FldName As String, FldValue As Object) As ResumableSub
	Wait For (READ_BY(FldName, FldValue)) Complete (m As Map)
	Return m
End Sub

' Returns the primary key of the first record matching a WHERE Map.
Public Sub READ_ID_WHERE(WhereMap As Map) As ResumableSub
	If ValidateReady(True) = False Then
		Sleep(0)
		Return ""
	End If
	Dim entries As List = EntriesFromMapAndOps(WhereMap, Null)
	Wait For (ExecuteRecordsSelect(entries, Null, Array(PrimaryKey), Null)) Complete (res As List)
	If res.Size = 0 Then Return ""
	Dim rec As Map = res.Get(0)
	Return GetRecordValueString(rec, PrimaryKey)
End Sub

' Returns the primary key of the first record matching a field value.
Public Sub READ_ID_BY_STRING(FldName As String, FldValue As String) As ResumableSub
	If ValidateReady(True) = False Then
		Sleep(0)
		Return ""
	End If
	Dim entries As List
	entries.Initialize
	entries.Add(CreateMap("field": FldName, "op": "eq", "value": FldValue, "combine": ""))
	Wait For (ExecuteRecordsSelect(entries, Null, Array(PrimaryKey), Null)) Complete (res As List)
	If res.Size = 0 Then Return ""
	Dim rec As Map = res.Get(0)
	Return GetRecordValueString(rec, PrimaryKey)
End Sub

' Alias of READ_ID_BY_STRING.
Public Sub READ_ID_BY(FldName As String, FldValue As String) As ResumableSub
	Wait For (READ_ID_BY_STRING(FldName, FldValue)) Complete (sid As String)
	Return sid
End Sub

' Alias of READ_ID_BY_STRING.
Public Sub GET_ID_BY_FIELD(FldName As String, FldValue As String) As ResumableSub
	Wait For (READ_ID_BY_STRING(FldName, FldValue)) Complete (sid As String)
	Return sid
End Sub

' Returns True when a primary-key value exists.
Public Sub ContainsKey(Id As String) As ResumableSub
	If ValidateReady(True) = False Then
		Sleep(0)
		Return False
	End If
	Dim entries As List
	entries.Initialize
	entries.Add(CreateMap("field": PrimaryKey, "op": "eq", "value": Id, "combine": ""))
	Wait For (ExecuteRecordsSelect(entries, Null, Array(PrimaryKey), Null)) Complete (res As List)
	Return (res.Size > 0)
End Sub

' Returns True when a field value exists.
Public Sub ContainsField(FldName As String, Value As String) As ResumableSub
	If ValidateReady(True) = False Then
		Sleep(0)
		Return False
	End If
	Dim entries As List
	entries.Initialize
	entries.Add(CreateMap("field": FldName, "op": "eq", "value": Value, "combine": ""))
	Wait For (ExecuteRecordsSelect(entries, Null, Array(FldName), Null)) Complete (res As List)
	Return (res.Size > 0)
End Sub

' Returns True when a field value exists.
Public Sub Exists(FldName As String, FldValue As Object) As ResumableSub
	Wait For (ContainsField(FldName, SafeStr(FldValue))) Complete (found As Boolean)
	Return found
End Sub

' Alias of Exists.
Public Sub ExistsByString(FldName As String, FldValue As Object) As ResumableSub
	Wait For (Exists(FldName, FldValue)) Complete (found As Boolean)
	Return found
End Sub

' Returns True when any record matches a WHERE Map.
Public Sub ExistsWhere(WhereMap As Map) As ResumableSub
	If ValidateReady(True) = False Then
		Sleep(0)
		Return False
	End If
	Dim entries As List = EntriesFromMapAndOps(WhereMap, Null)
	Wait For (ExecuteRecordsSelect(entries, Null, Array(PrimaryKey), Null)) Complete (res As List)
	Return (res.Size > 0)
End Sub

' Returns all primary-key values.
Public Sub ListKeys As ResumableSub
	Dim res As List
	res.Initialize
	If ValidateReady(True) = False Then
		Sleep(0)
		Return res
	End If
	Wait For (ExecuteRecordsSelect(Null, Null, Array(PrimaryKey), Null)) Complete (rows As List)
	For Each rec As Map In rows
		res.Add(GetRecordValueString(rec, PrimaryKey))
	Next
	Return res
End Sub

' Returns a key/value Map from two columns.
Public Sub GetKeyValues(bHasNothing As Boolean, KeyField As String, ValField As String) As ResumableSub
	If ValidateReady(True) = False Then
		Sleep(0)
		Return GetKeyValuesFromList(Null, bHasNothing, KeyField, ValField)
	End If
	Wait For (ExecuteRecordsSelect(Null, Array(ValField), Array(KeyField, ValField), Null)) Complete (rows As List)
	Return GetKeyValuesFromList(rows, bHasNothing, KeyField, ValField)
End Sub

' Returns the table row count.
Public Sub COUNT_ALL As ResumableSub
	Wait For (SELECT_RAW($"SELECT count(*) AS records FROM ${EscapeField(TableName)}"$)) Complete (rows As List)
	Return GetRecordsCount
End Sub

' Returns distinct values for the given fields.
Public Sub SelectDistinct(TblFields As List, OrderByList As List) As ResumableSub
	Wait For (SelectDistinctWhere(TblFields, Null, Null, OrderByList)) Complete (rows As List)
	Return rows
End Sub

' Returns distinct values filtered by a WHERE Map.
Public Sub SelectDistinctWhere(TblFields As List, TblWhere As Map, Operators As List, OrderByList As List) As ResumableSub
	Dim selFields As String = "*"
	If TblFields <> Null And TblFields.IsInitialized And TblFields.Size > 0 Then
		Dim firstF As String = SafeStr(TblFields.Get(0)).Trim
		If firstF <> "*" Then
			Dim escFields As List
			escFields.Initialize
			For Each f As String In TblFields
				escFields.Add(EscapeField(f))
			Next
			selFields = JoinList(", ", escFields)
		End If
	End If

	Dim sb As StringBuilder
	sb.Initialize
	sb.Append("SELECT DISTINCT ").Append(selFields).Append(" FROM ").Append(EscapeField(TableName))

	Dim params As List
	params.Initialize
	If TblWhere <> Null And TblWhere.IsInitialized And TblWhere.Size > 0 Then
		Dim whereClauses As List
		whereClauses.Initialize
		Dim i As Int = 0
		For Each k As String In TblWhere.Keys
			Dim opSql As String = "="
			If Operators <> Null And Operators.IsInitialized And i < Operators.Size Then
				Dim opRaw As String = SafeStr(Operators.Get(i)).Trim
				Select opRaw.ToLowerCase
					Case "=", "eq"
						opSql = "="
					Case "<>", "!=", "neq"
						opSql = "<>"
					Case ">", "gt"
						opSql = ">"
					Case ">=", "ge"
						opSql = ">="
					Case "<", "lt"
						opSql = "<"
					Case "<=", "le"
						opSql = "<="
					Case "like", "cs"
						opSql = "LIKE"
				End Select
			End If
			Dim v As Object = TblWhere.Get(k)
			If opSql = "LIKE" Then v = "%" & SafeStr(v) & "%"
			whereClauses.Add(EscapeField(CleanColumnName(k)) & " " & opSql & " ?")
			params.Add(v)
			i = i + 1
		Next
		If whereClauses.Size > 0 Then
			sb.Append(" WHERE ").Append(JoinList(" AND ", whereClauses))
		End If
	End If

	If OrderByList <> Null And OrderByList.IsInitialized And OrderByList.Size > 0 Then
		Dim ordCols As List
		ordCols.Initialize
		For Each o As String In OrderByList
			ordCols.Add(EscapeField(o))
		Next
		sb.Append(" ORDER BY ").Append(JoinList(", ", ordCols))
	End If

	Wait For (SELECT_RAW2(sb.ToString, params)) Complete (rows As List)
	Return rows
End Sub

' Inserts the current record and returns the new primary key.
Public Sub CREATE As ResumableSub
	If ValidateReady(True) = False Then
		Sleep(0)
		Return ""
	End If
	Dim payload As Map = BuildCloneWithoutKeys(Record, AutoIncrement)
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint($"/records/${su.EncodeUrl(TableName, "UTF8")}"$))
	fetch.SetData(payload)
	Wait For (ExecuteFetch(fetch, "POST", True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim createdId As String = resFetch.GetResponseScalarString
		If createdId = "" And resFetch.Response.ContainsKey(PrimaryKey) Then
			createdId = CStr(resFetch.Response.Get(PrimaryKey))
		End If
		Return createdId
	End If
	Return ""
End Sub

' Inserts a List of records in one request and returns the created ids.
Public Sub CREATE_BATCH(RecordsList As List) As ResumableSub
	Dim createdIds As List
	createdIds.Initialize
	If ValidateReady(True) = False Then
		Sleep(0)
		Return createdIds
	End If
	If RecordsList = Null Or RecordsList.IsInitialized = False Or RecordsList.Size = 0 Then
		Sleep(0)
		Return createdIds
	End If
	Dim batchPayload As List
	batchPayload.Initialize
	For Each itemObj As Object In RecordsList
		If itemObj Is Map Then
			Dim srcMap As Map = itemObj
			Dim clean As Map
			clean.Initialize
			For Each k As String In srcMap.Keys
				If k = AutoIncrement Then Continue
				If MatchSchema And Schema.ContainsKey(k) = False Then Continue
				clean.Put(k, ConvertValueForSchema(k, srcMap.Get(k)))
			Next
			batchPayload.Add(clean)
		End If
	Next
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint($"/records/${su.EncodeUrl(TableName, "UTF8")}"$))
	fetch.SetDataList(batchPayload)
	Wait For (ExecuteFetch(fetch, "POST", True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		For Each idObj As Object In resFetch.ToList
			createdIds.Add(CStr(idObj))
		Next
	End If
	Return createdIds
End Sub

' Updates the current record by primary key and returns the record id (PocketBase-compatible).
Public Sub UPDATE As ResumableSub
	If ValidateReady(True) = False Then
		Sleep(0)
		Return ""
	End If
	Dim pkValue As String = GetRecordValueString(Record, PrimaryKey).Trim
	If pkValue = "" Then
		ErrorMessage = $"SithasoBaseREST.${TableName}.UPDATE: Primary key '${PrimaryKey}' is missing from Record."$
		Sleep(0)
		Return ""
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint($"/records/${su.EncodeUrl(TableName, "UTF8")}/${su.EncodeUrl(pkValue, "UTF8")}"$))
	fetch.SetData(Record)
	Wait For (ExecuteFetch(fetch, "PUT", True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim cntStr As String = resFetch.GetResponseScalarString
		If cntStr <> "" Then AffectedRows = CInt(cntStr)
		LastAffectedID = pkValue
		Return pkValue
	End If
	Return ""
End Sub

' Queries matching IDs via current WHERE filters, then updates those records in batch.
Public Sub UPDATE_WHERE As ResumableSub
	If ValidateReady(True) = False Then
		Sleep(0)
		Return ""
	End If
	Dim payloadSnapshot As Map = BuildCloneWithoutKeys(Record, AutoIncrement)
	Dim origFields As List
	origFields.Initialize
	origFields.AddAll(flds)
	flds.Clear
	flds.Add(PrimaryKey)

	Wait For (ExecuteRecordsSelect(whereItems, Null, flds, Null)) Complete (matching As List)
	flds.Clear
	flds.AddAll(origFields)

	If Not(Success) Then Return ""
	If matching.Size = 0 Then
		AffectedRows = 0
		Return "0"
	End If

	Dim totalUpdated As Int = 0
	Dim chunkSize As Int = 50
	Dim idx As Int = 0
	Do While idx < matching.Size
		Dim idsChunk As List
		idsChunk.Initialize
		Dim payloadList As List
		payloadList.Initialize
		Dim limitIdx As Int = idx + chunkSize - 1
		If limitIdx >= matching.Size Then limitIdx = matching.Size - 1
		For j = idx To limitIdx
			Dim rowMap As Map = matching.Get(j)
			Dim rowId As String = GetRecordValueString(rowMap, PrimaryKey)
			If rowId <> "" Then
				idsChunk.Add(su.EncodeUrl(rowId, "UTF8"))
				payloadList.Add(payloadSnapshot)
			End If
		Next
		If idsChunk.Size = 1 Then
			Dim singleUrl As String = $"/records/${su.EncodeUrl(TableName, "UTF8")}/${idsChunk.Get(0)}"$
			Dim fSingle As SithasoB4XFetch = NewFetch(ResolveEndpoint(singleUrl))
			fSingle.SetData(payloadSnapshot)
			Wait For (ExecuteFetch(fSingle, "PUT", True)) Complete (rSingle As SithasoB4XFetch)
			If Not(Success) Then Return ""
			totalUpdated = totalUpdated + CInt(rSingle.GetResponseScalarString)
		Else If idsChunk.Size > 1 Then
			Dim multiUrl As String = $"/records/${su.EncodeUrl(TableName, "UTF8")}/${JoinList(",", idsChunk)}"$
			Dim fMulti As SithasoB4XFetch = NewFetch(ResolveEndpoint(multiUrl))
			fMulti.SetDataList(payloadList)
			Wait For (ExecuteFetch(fMulti, "PUT", True)) Complete (rMulti As SithasoB4XFetch)
			If Not(Success) Then Return ""
			For Each cObj As Object In rMulti.ToList
				totalUpdated = totalUpdated + CInt(cObj)
			Next
		End If
		idx = idx + chunkSize
	Loop
	AffectedRows = totalUpdated
	Return "" & totalUpdated
End Sub

' Updates each field in the current record with a separate request.
Public Sub UPDATE_PER_FIELD As ResumableSub
	If ValidateReady(True) = False Then
		Sleep(0)
		Return ""
	End If
	Dim pkValue As String = GetRecordValueString(Record, PrimaryKey).Trim
	If pkValue = "" Then
		ErrorMessage = $"SithasoBaseREST.${TableName}.UPDATE_PER_FIELD: Missing primary key."$
		Sleep(0)
		Return ""
	End If
	Dim snapshot As Map = BuildCloneWithoutKeys(Record, PrimaryKey)
	Dim ep As String = ResolveEndpoint($"/records/${su.EncodeUrl(TableName, "UTF8")}/${su.EncodeUrl(pkValue, "UTF8")}"$)
	For Each k As String In snapshot.Keys
		Dim fetch As SithasoB4XFetch = NewFetch(ep)
		fetch.AddData(k, snapshot.Get(k))
		Wait For (ExecuteFetch(fetch, "PUT", True)) Complete (resFetch As SithasoB4XFetch)
		If Not(Success) Then Return ""
	Next
	Return pkValue
End Sub

' Updates the record matching a field value.
Public Sub UPDATE_BY_STRING(FldName As String, FldValue As String) As ResumableSub
	Wait For (READ_ID_BY_STRING(FldName, FldValue)) Complete (sid As String)
	If sid = "" Then Return ""
	Record.Put(PrimaryKey, ConvertValueForSchema(PrimaryKey, sid))
	Wait For (UPDATE) Complete (res As String)
	Return res
End Sub

' Alias of UPDATE_BY_STRING.
Public Sub UPDATE_BY(FldName As String, FldValue As String) As ResumableSub
	Wait For (UPDATE_BY_STRING(FldName, FldValue)) Complete (res As String)
	Return res
End Sub

' Creates the record when its primary key is absent, otherwise updates it.
Public Sub CREATE_OR_UPDATE As ResumableSub
	If ValidateReady(True) = False Then
		Sleep(0)
		Return ""
	End If
	Dim key As String = GetRecordValueString(Record, PrimaryKey).Trim
	DisplayValue = SafeStr(GetRecordValue(Record, DisplayField))
	Dim existsFlag As Boolean = False
	If key <> "" Then
		Wait For (ContainsKey(key)) Complete (bThere As Boolean)
		existsFlag = bThere
	End If
	If existsFlag = False Then
		Wait For (CREATE) Complete (newId As String)
		Return newId
	Else
		Wait For (UPDATE) Complete (updRes As String)
		Return updRes
	End If
End Sub

' Creates the record when a field value is absent, otherwise updates the match.
Public Sub CREATE_OR_UPDATE_BY_FIELD(FldName As String) As ResumableSub
	If ValidateReady(True) = False Then
		Sleep(0)
		Return ""
	End If
	Dim keyVal As String = GetRecordValueString(Record, FldName).Trim
	DisplayValue = SafeStr(GetRecordValue(Record, DisplayField))
	Dim existingId As String = ""
	If keyVal <> "" Then
		Wait For (READ_ID_BY_STRING(FldName, keyVal)) Complete (sid As String)
		existingId = sid
	End If
	If existingId = "" Then
		Wait For (CREATE) Complete (newId As String)
		Return newId
	Else
		Record.Put(PrimaryKey, ConvertValueForSchema(PrimaryKey, existingId))
		Wait For (UPDATE) Complete (updRes As String)
		Return updRes
	End If
End Sub

' Creates the record when a field value is absent and returns the existing id otherwise.
Public Sub CREATE_IF_NOT_EXISTING_BY_FIELD(FldName As String) As ResumableSub
	If ValidateReady(True) = False Then
		Sleep(0)
		Return ""
	End If
	Dim keyVal As String = GetRecordValueString(Record, FldName).Trim
	DisplayValue = SafeStr(GetRecordValue(Record, DisplayField))
	Dim existingId As String = ""
	If keyVal <> "" Then
		Wait For (READ_ID_BY_STRING(FldName, keyVal)) Complete (sid As String)
		existingId = sid
	End If
	If existingId = "" Then
		Wait For (CREATE) Complete (newId As String)
		Return newId
	End If
	Return existingId
End Sub

' Deletes one record by primary key.
Public Sub DELETE(Id As String) As ResumableSub
	If ValidateReady(True) = False Then
		Sleep(0)
		Return False
	End If
	Dim cleanId As String = SafeStr(Id).Trim
	If cleanId = "" Then
		ErrorMessage = "DELETE requires a non-empty id."
		Sleep(0)
		Return False
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint($"/records/${su.EncodeUrl(TableName, "UTF8")}/${su.EncodeUrl(cleanId, "UTF8")}"$))
	Wait For (ExecuteFetch(fetch, "DELETE", False)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim cnt As Int = CInt(resFetch.GetResponseScalarString)
		AffectedRows = cnt
		Return True
	End If
	Return False
End Sub

' Deletes a List of ids in chunks.
Public Sub DELETE_MULTIPLE(Items As List) As ResumableSub
	If ValidateReady(True) = False Then
		Sleep(0)
		Return False
	End If
	If Items = Null Or Items.IsInitialized = False Or Items.Size = 0 Then
		Sleep(0)
		Return True
	End If
	Dim totalDeleted As Int = 0
	Dim chunkSize As Int = 50
	Dim idx As Int = 0
	Do While idx < Items.Size
		Dim encodedIds As List
		encodedIds.Initialize
		Dim limitIdx As Int = idx + chunkSize - 1
		If limitIdx >= Items.Size Then limitIdx = Items.Size - 1
		For j = idx To limitIdx
			Dim itemId As String = SafeStr(Items.Get(j)).Trim
			If itemId <> "" Then encodedIds.Add(su.EncodeUrl(itemId, "UTF8"))
		Next
		If encodedIds.Size > 0 Then
			Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint($"/records/${su.EncodeUrl(TableName, "UTF8")}/${JoinList(",", encodedIds)}"$))
			Wait For (ExecuteFetch(fetch, "DELETE", False)) Complete (resFetch As SithasoB4XFetch)
			If Not(Success) Then Return False
			If encodedIds.Size = 1 Then
				totalDeleted = totalDeleted + CInt(resFetch.GetResponseScalarString)
			Else
				For Each cObj As Object In resFetch.ToList
					totalDeleted = totalDeleted + CInt(cObj)
				Next
			End If
		End If
		idx = idx + chunkSize
	Loop
	AffectedRows = totalDeleted
	Return True
End Sub

' Deletes records matching a field value.
Public Sub DELETE_BY(FldName As String, FldValue As String) As ResumableSub
	CLEAR_WHERE
	ADD_FIELD(PrimaryKey)
	ADD_WHERE(FldName, "=", FldValue)
	Wait For (DELETE_WHERE) Complete (ok As Boolean)
	Return ok
End Sub

' Alias of DELETE_BY.
Public Sub DELETE_BY_STRING(FldName As String, FldValue As String) As ResumableSub
	Wait For (DELETE_BY(FldName, FldValue)) Complete (ok As Boolean)
	Return ok
End Sub

' Deletes records matching the pending WHERE conditions.
Public Sub DELETE_WHERE As ResumableSub
	Wait For (deleteWhereEntries(whereItems)) Complete (ok As Boolean)
	Return ok
End Sub

' Deletes records matching an ad-hoc WHERE Map.
Public Sub deleteWhere(PriKey As String, WhereMap As Map, WhereOps As List) As ResumableSub
	Dim entries As List = EntriesFromMapAndOps(WhereMap, WhereOps)
	Wait For (deleteWhereEntriesByKey(PriKey, entries)) Complete (ok As Boolean)
	Return ok
End Sub

' Deletes rows selected by the given filter entries using the primary key.
Private Sub deleteWhereEntries(Entries As List) As ResumableSub
	Wait For (deleteWhereEntriesByKey(PrimaryKey, Entries)) Complete (ok As Boolean)
	Return ok
End Sub

' Selects matching primary keys, then deletes them in a batch.
Private Sub deleteWhereEntriesByKey(KeyField As String, Entries As List) As ResumableSub
	Dim pk As String = KeyField
	If pk = "" Then pk = PrimaryKey
	Dim selFields As List
	selFields.Initialize
	selFields.Add(pk)
	Wait For (ExecuteRecordsSelect(Entries, Null, selFields, Null)) Complete (rows As List)
	If Not(Success) Then Return False
	If rows.Size = 0 Then Return True
	Dim ids As List
	ids.Initialize
	For Each row As Map In rows
		Dim sid As String = GetRecordValueString(row, pk)
		If sid <> "" Then ids.Add(sid)
	Next
	Wait For (DELETE_MULTIPLE(ids)) Complete (ok As Boolean)
	Return ok
End Sub

' Deletes every record in the table.
Public Sub DELETE_ALL As ResumableSub
	Wait For (ListKeys) Complete (keys As List)
	If Not(Success) Then Return False
	If keys.Size = 0 Then Return True
	Wait For (DELETE_MULTIPLE(keys)) Complete (ok As Boolean)
	Return ok
End Sub

' ---------------------------------------------------------------------------
' Legacy PHP-CRUD-API dbAuth Middleware (/register, /login, /logout, /password)
' ---------------------------------------------------------------------------

' Shared POST path for legacy dbAuth endpoints.
Private Sub ExecuteDbAuth(Endpoint As String, BodyMap As Map) As ResumableSub
	If ValidateReady(False) = False Then
		Sleep(0)
		Return False
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint(Endpoint))
	If BodyMap <> Null And BodyMap.IsInitialized And BodyMap.Size > 0 Then
		fetch.SetData(BodyMap)
	End If
	Wait For (ExecuteFetch(fetch, "POST", True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized And resp.ContainsKey("code") Then
			ErrorMessage = SafeStr(resp.Get("message"))
			Success = False
			Return False
		End If
		Return True
	End If
	Return False
End Sub

' Registers a user through the legacy dbAuth endpoint.
Public Sub USER_CREATE(Username As String, Password As String) As ResumableSub
	Wait For (ExecuteDbAuth("/register", CreateMap("username": Username, "password": Password))) Complete (ok As Boolean)
	Return ok
End Sub

' Logs in through the legacy dbAuth endpoint.
Public Sub USER_LOGIN(Username As String, Password As String) As ResumableSub
	Wait For (ExecuteDbAuth("/login", CreateMap("username": Username, "password": Password))) Complete (ok As Boolean)
	If ok Then IsAuthenticated = True
	Return ok
End Sub

' Changes a legacy user password.
Public Sub USER_CHANGE_PASSWORD(Username As String, Password As String, NewPassword As String) As ResumableSub
	Wait For (ExecuteDbAuth("/password", CreateMap("username": Username, "password": Password, "newPassword": NewPassword))) Complete (ok As Boolean)
	Return ok
End Sub

' Logs out the legacy user and clears auth state.
Public Sub USER_LOGOUT As ResumableSub
	Wait For (ExecuteDbAuth("/logout", Null)) Complete (ok As Boolean)
	If ok Then
		IsAuthenticated = False
		BearerToken = ""
		AuthRecord.Initialize
	End If
	Return ok
End Sub

' ---------------------------------------------------------------------------
' AuthController JWT + AuthJwtMiddleware (/api/admins/* & /api/users/*)
' ---------------------------------------------------------------------------

' Returns the AuthController route prefix for admin, default user, or custom auth collection.
Private Sub AuthPrefix(IsAdmin As Boolean) As String
	If IsAdmin Then Return "/admins"
	Dim customCol As String = SafeStr(UsersCollectionName).Trim
	If customCol <> "" And customCol.EqualsIgnoreCase("users") = False Then
		Return "/auth-records/" & su.EncodeUrl(customCol, "UTF8")
	End If
	Return "/users"
End Sub

' Shared AuthController call. Stores the JWT and auth record when requested.
Private Sub ExecuteAuthTokenAction(Method As String, Route As String, BodyMap As Map, StoreToken As Boolean) As ResumableSub
	Dim empty As Map
	empty.Initialize
	If ValidateReady(False) = False Then
		Sleep(0)
		Return empty
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint(Route))
	If BodyMap <> Null And BodyMap.IsInitialized And BodyMap.Size > 0 Then
		fetch.SetData(BodyMap)
	End If
	Wait For (ExecuteFetch(fetch, Method, (Method <> "GET" And Method <> "DELETE"))) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized Then
			If StoreToken And resp.ContainsKey("token") Then
				BearerToken = SafeStr(resp.Get("token"))
				IsAuthenticated = (BearerToken <> "")
			End If
			If resp.ContainsKey("record") And resp.Get("record") Is Map Then
				AuthRecord = resp.Get("record")
			Else If resp.ContainsKey("id") Then
				AuthRecord = resp
			End If
			Return resp
		End If
	End If
	Return empty
End Sub

' Logs in through AuthController and stores the JWT when requested.
Public Sub AuthLogin(IsAdmin As Boolean, Identity As String, Password As String) As ResumableSub
	Wait For (ExecuteAuthTokenAction("POST", AuthPrefix(IsAdmin) & "/auth-with-password", _
		CreateMap("identity": Identity, "password": Password), True)) Complete (resp As Map)
	Return resp
End Sub

' Logs in as an admin through AuthController.
Public Sub AuthAdminLogin(Identity As String, Password As String) As ResumableSub
	Wait For (AuthLogin(True, Identity, Password)) Complete (resp As Map)
	Return resp
End Sub

' Logs in as a regular user through AuthController.
Public Sub AuthUserLogin(Identity As String, Password As String) As ResumableSub
	Wait For (AuthLogin(False, Identity, Password)) Complete (resp As Map)
	Return resp
End Sub

' Creates an auth record and stores its token.
Public Sub AuthCreate(IsAdmin As Boolean, Email As String, Password As String, PasswordConfirm As String, ExtraFields As Map) As ResumableSub
	Dim payload As Map = BuildCloneWithoutKeys(ExtraFields, "")
	payload.Put("email", Email)
	payload.Put("password", Password)
	payload.Put("passwordConfirm", PasswordConfirm)
	Wait For (ExecuteAuthTokenAction("POST", AuthPrefix(IsAdmin), payload, True)) Complete (resp As Map)
	Return resp
End Sub

' Refreshes the current JWT.
Public Sub AuthRefresh(IsAdmin As Boolean) As ResumableSub
	Wait For (ExecuteAuthTokenAction("POST", AuthPrefix(IsAdmin) & "/auth-refresh", Null, True)) Complete (resp As Map)
	Return resp
End Sub

' Returns the authenticated record.
Public Sub AuthMe(IsAdmin As Boolean) As ResumableSub
	Wait For (ExecuteAuthTokenAction("GET", AuthPrefix(IsAdmin) & "/me", Null, False)) Complete (resp As Map)
	Return resp
End Sub

' Changes the authenticated record password.
Public Sub AuthChangePassword(IsAdmin As Boolean, Email As String, Password As String, PasswordConfirm As String) As ResumableSub
	Wait For (ExecuteAuthTokenAction("POST", AuthPrefix(IsAdmin) & "/change-password", _
		CreateMap("email": Email, "password": Password, "passwordConfirm": PasswordConfirm), True)) Complete (resp As Map)
	Return resp
End Sub

' Requests a password reset message.
Public Sub AuthRequestPasswordReset(IsAdmin As Boolean, Email As String) As ResumableSub
	Wait For (ExecuteAuthTokenAction("POST", AuthPrefix(IsAdmin) & "/request-password-reset", _
		CreateMap("email": Email), False)) Complete (resp As Map)
	Return Success
End Sub

' Confirms a password reset with a token.
Public Sub AuthConfirmPasswordReset(IsAdmin As Boolean, Token As String, Password As String, PasswordConfirm As String) As ResumableSub
	Wait For (ExecuteAuthTokenAction("POST", AuthPrefix(IsAdmin) & "/confirm-password-reset", _
		CreateMap("token": Token, "password": Password, "passwordConfirm": PasswordConfirm), False)) Complete (resp As Map)
	Return Success
End Sub

' Requests an email verification message.
Public Sub AuthRequestVerification(IsAdmin As Boolean, Email As String) As ResumableSub
	Wait For (ExecuteAuthTokenAction("POST", AuthPrefix(IsAdmin) & "/request-verification", _
		CreateMap("email": Email), False)) Complete (resp As Map)
	Return Success
End Sub

' Confirms email verification with a token.
Public Sub AuthConfirmVerification(IsAdmin As Boolean, Token As String) As ResumableSub
	Wait For (ExecuteAuthTokenAction("POST", AuthPrefix(IsAdmin) & "/confirm-verification", _
		CreateMap("token": Token), False)) Complete (resp As Map)
	Return Success
End Sub

' Requests an email address change.
Public Sub AuthRequestEmailChange(IsAdmin As Boolean, NewEmail As String) As ResumableSub
	Wait For (ExecuteAuthTokenAction("POST", AuthPrefix(IsAdmin) & "/request-email-change", _
		CreateMap("newEmail": NewEmail), False)) Complete (resp As Map)
	Return Success
End Sub

' Confirms an email change with a token.
Public Sub AuthConfirmEmailChange(IsAdmin As Boolean, Token As String, Password As String) As ResumableSub
	Wait For (ExecuteAuthTokenAction("POST", AuthPrefix(IsAdmin) & "/confirm-email-change", _
		CreateMap("token": Token, "password": Password), False)) Complete (resp As Map)
	Return Success
End Sub

' Lists auth records with optional paging.
Public Sub AuthListRecords(IsAdmin As Boolean, Page As Int, PerPage As Int) As ResumableSub
	Dim route As String = AuthPrefix(IsAdmin)
	If Page > 0 Or PerPage > 0 Then
		Dim qp As List
		qp.Initialize
		If Page > 0 Then qp.Add("page=" & Page)
		If PerPage > 0 Then qp.Add("perPage=" & PerPage)
		route = route & "?" & JoinList("&", qp)
	End If
	Wait For (ExecuteAuthTokenAction("GET", route, Null, False)) Complete (resp As Map)
	If Success And resp.ContainsKey("records") And resp.Get("records") Is List Then
		result = resp.Get("records")
		lastPosition = -1
		RowCount = result.Size
	End If
	Return resp
End Sub

' Reads one auth record by id.
Public Sub AuthReadRecord(IsAdmin As Boolean, Id As String) As ResumableSub
	Wait For (ExecuteAuthTokenAction("GET", AuthPrefix(IsAdmin) & "/" & su.EncodeUrl(Id, "UTF8"), Null, False)) Complete (resp As Map)
	Return resp
End Sub

' Updates one auth record by id.
Public Sub AuthUpdateRecord(IsAdmin As Boolean, Id As String, Fields As Map) As ResumableSub
	Wait For (ExecuteAuthTokenAction("PATCH", AuthPrefix(IsAdmin) & "/" & su.EncodeUrl(Id, "UTF8"), Fields, False)) Complete (resp As Map)
	Return resp
End Sub

' Deletes one auth record by id.
Public Sub AuthDeleteRecord(IsAdmin As Boolean, Id As String) As ResumableSub
	Wait For (ExecuteAuthTokenAction("DELETE", AuthPrefix(IsAdmin) & "/" & su.EncodeUrl(Id, "UTF8"), Null, False)) Complete (resp As Map)
	Return Success
End Sub

' Clears the stored JWT and auth record.
Public Sub AuthLogout
	BearerToken = ""
	IsAuthenticated = False
	AuthRecord.Initialize
End Sub

' ---------------------------------------------------------------------------
' FormDataController (/forms/*)
' ---------------------------------------------------------------------------

' Builds the getfiles, geturls, and filefields query string for FormDataController reads.
Private Sub BuildFormFilesQuery(IncludeFiles As Boolean, FileFields As String) As String
	Dim parts As List
	parts.Initialize
	If IncludeFiles Then parts.Add("getfiles=true")
	If GetUrls Then parts.Add("geturls=true")
	Dim ff As String = SafeStr(FileFields).Trim
	If ff <> "" Then parts.Add("filefields=" & su.EncodeUrl(ff, "UTF8"))
	Return JoinList("&", parts)
End Sub

' Lists records through FormDataController, optionally including file data.
Public Sub FormsList(IncludeFiles As Boolean, FileFields As String) As ResumableSub
	result.Initialize
	lastPosition = -1
	RowCount = 0
	If ValidateReady(False) = False Then
		Sleep(0)
		Return result
	End If
	Dim route As String = $"/forms/${su.EncodeUrl(TableName, "UTF8")}"$
	Dim qs As String = BuildFormFilesQuery(IncludeFiles, FileFields)
	If qs <> "" Then route = route & "?" & qs
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint(route))
	Wait For (ExecuteFetch(fetch, "GET", False)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized And resp.ContainsKey("records") And resp.Get("records") Is List Then
			result = resp.Get("records")
			RowCount = result.Size
		End If
	End If
	Return result
End Sub

' Reads one record through FormDataController, optionally including file data.
Public Sub FormsRead(Id As String, IncludeFiles As Boolean, FileFields As String) As ResumableSub
	Record.Initialize
	If ValidateReady(False) = False Then
		Sleep(0)
		Return Record
	End If
	Dim route As String = $"/forms/${su.EncodeUrl(TableName, "UTF8")}/${su.EncodeUrl(Id, "UTF8")}"$
	Dim qs As String = BuildFormFilesQuery(IncludeFiles, FileFields)
	If qs <> "" Then route = route & "?" & qs
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint(route))
	Wait For (ExecuteFetch(fetch, "GET", False)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized Then Record = resp
	End If
	Return Record
End Sub

' Returns base64 file data for the requested file fields.
Public Sub FormsGetFiles(Id As String, FileFields As String) As ResumableSub
	Dim empty As Map
	empty.Initialize
	If ValidateReady(False) = False Then
		Sleep(0)
		Return empty
	End If
	Dim route As String = $"/forms/${su.EncodeUrl(TableName, "UTF8")}/${su.EncodeUrl(Id, "UTF8")}/getfiles"$
	Dim qs As String = BuildFormFilesQuery(False, FileFields)
	If qs <> "" Then route = route & "?" & qs
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint(route))
	Wait For (ExecuteFetch(fetch, "GET", False)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized Then Return resp
	End If
	Return empty
End Sub

' Sends multipart/form-data to POST /forms/{table}. Fields and Files travel in ONE request,
' so the record fields and its file column are written together (mirrors PocketBase behavior).
' Files items are Maps built with NewFormFile, or any of the materialization helpers:
'   Dim img As Map = NewFormFileFromBytes("avatar", cameraData, "photo.jpg", "")
'   Dim imgs As List = NewList : imgs.Add(img)
'   Wait For (db.FormsCreate(CreateMap("name": "Jane"), imgs)) Complete (res As String)
'   db.ReleaseFormFiles(imgs) 'temp file cleanup
' Populates multipart form fields and files, appending [] when a file field appears multiple times.
Private Sub PopulateMultipartFetch(fetch As SithasoB4XFetch, Fields As Map, Files As List)
	fetch.NewFormData
	If Fields <> Null And Fields.IsInitialized Then
		For Each k As String In Fields.Keys
			fetch.AddFormData(k, Fields.Get(k))
		Next
	End If
	If Files <> Null And Files.IsInitialized Then
		Dim fieldCounts As Map
		fieldCounts.Initialize
		For Each fileObj As Object In Files
			If fileObj Is Map Then
				Dim fm As Map = fileObj
				Dim fn As String = SafeStr(fm.GetDefault("fieldname", "")).Trim
				If fn <> "" Then
					fieldCounts.Put(fn, CInt(fieldCounts.GetDefault(fn, 0)) + 1)
				End If
			End If
		Next
		For Each fileObj As Object In Files
			If fileObj Is Map Then
				Dim fm As Map = fileObj
				Dim fn As String = SafeStr(fm.GetDefault("fieldname", "")).Trim
				If fn <> "" And CInt(fieldCounts.GetDefault(fn, 0)) > 1 And fn.EndsWith("[]") = False And fn.EndsWith("-") = False Then
					fn = fn & "[]"
				End If
				fetch.AddFormFile(fn, _
					SafeStr(fm.GetDefault("dir", "")), _
					SafeStr(fm.GetDefault("filename", "")), _
					SafeStr(fm.GetDefault("contenttype", "")))
			End If
		Next
	End If
End Sub

' Extracts record id from either FormDataController's {"id": ...} Map or a scalar string.
Private Sub ExtractFormId(resFetch As SithasoB4XFetch) As String
	Dim m As Map = resFetch.GetResponseMap
	If m <> Null And m.IsInitialized And m.ContainsKey("id") Then
		Return SafeStr(m.Get("id"))
	End If
	Return resFetch.GetResponseScalarString
End Sub

' Extracts affected row count / marker from FormDataController JSON or a scalar string.
Private Sub ExtractFormAffected(resFetch As SithasoB4XFetch) As String
	Dim m As Map = resFetch.GetResponseMap
	If m <> Null And m.IsInitialized Then
		If m.ContainsKey("affected_rows") Then Return SafeStr(m.Get("affected_rows"))
		If m.ContainsKey("id") Then Return SafeStr(m.Get("id"))
	End If
	Return resFetch.GetResponseScalarString
End Sub

Public Sub FormsCreate(Fields As Map, Files As List) As ResumableSub
	If ValidateReady(False) = False Then
		Sleep(0)
		Return ""
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint($"/forms/${su.EncodeUrl(TableName, "UTF8")}"$))
	PopulateMultipartFetch(fetch, Fields, Files)
	Wait For (ExecuteFetch(fetch, "POST", False)) Complete (resFetch As SithasoB4XFetch)
	If Success Then Return ExtractFormId(resFetch)
	Return ""
End Sub

' Updates a record with JSON fields.
Public Sub FormsUpdate(Id As String, Fields As Map) As ResumableSub
	Wait For (FormsWriteJson("PUT", Id, Fields)) Complete (resStr As String)
	Return resStr
End Sub

' Patches a record with JSON fields.
Public Sub FormsPatch(Id As String, Fields As Map) As ResumableSub
	Wait For (FormsWriteJson("PATCH", Id, Fields)) Complete (resStr As String)
	Return resStr
End Sub

' Sends multipart/form-data to PUT /forms/{table}/{id}: fields + file(s) in one request.
' Requires a server that parses multipart bodies on PUT (or UseMethodOverride mode).
Public Sub FormsUpdateWithFiles(Id As String, Fields As Map, Files As List) As ResumableSub
	Wait For (FormsWriteMultipart("PUT", Id, Fields, Files)) Complete (res As String)
	Return res
End Sub

' Sends multipart/form-data to PATCH /forms/{table}/{id}: fields + file(s) in one request.
' Requires a server that parses multipart bodies on PATCH (or UseMethodOverride mode).
Public Sub FormsPatchWithFiles(Id As String, Fields As Map, Files As List) As ResumableSub
	Wait For (FormsWriteMultipart("PATCH", Id, Fields, Files)) Complete (res As String)
	Return res
End Sub

' Shared multipart writer for create and update calls with files.
Private Sub FormsWriteMultipart(Method As String, Id As String, Fields As Map, Files As List) As ResumableSub
	If ValidateReady(False) = False Then
		Sleep(0)
		Return ""
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint($"/forms/${su.EncodeUrl(TableName, "UTF8")}/${su.EncodeUrl(Id, "UTF8")}"$))
	PopulateMultipartFetch(fetch, Fields, Files)
	Dim sendMethod As String = Method.Trim.ToUpperCase
	If sendMethod = "PUT" Or sendMethod = "PATCH" Then
		fetch.AddHeader("X-HTTP-Method-Override", sendMethod)
		sendMethod = "POST"
	End If
	Wait For (ExecuteFetch(fetch, sendMethod, False)) Complete (resFetch As SithasoB4XFetch)
	If Success Then Return ExtractFormAffected(resFetch)
	Return ""
End Sub

' Shared JSON writer for FormDataController update and patch calls.
Private Sub FormsWriteJson(Method As String, Id As String, Fields As Map) As ResumableSub
	If ValidateReady(False) = False Then
		Sleep(0)
		Return ""
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint($"/forms/${su.EncodeUrl(TableName, "UTF8")}/${su.EncodeUrl(Id, "UTF8")}"$))
	If Fields <> Null And Fields.IsInitialized Then fetch.SetData(Fields)
	Wait For (ExecuteFetch(fetch, Method, True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then Return ExtractFormAffected(resFetch)
	Return ""
End Sub

' Deletes a record through FormDataController.
Public Sub FormsDelete(Id As String) As ResumableSub
	If ValidateReady(False) = False Then
		Sleep(0)
		Return False
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint($"/forms/${su.EncodeUrl(TableName, "UTF8")}/${su.EncodeUrl(Id, "UTF8")}"$))
	Wait For (ExecuteFetch(fetch, "DELETE", False)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		AffectedRows = CInt(ExtractFormAffected(resFetch))
		Return True
	End If
	Return False
End Sub

' ---------------------------------------------------------------------------
' StoredProcedureController (/sp, /sp/{name})
' ---------------------------------------------------------------------------

' Lists stored procedures.
Public Sub SPList As ResumableSub
	Dim empty As List
	empty.Initialize
	If ValidateReady(False) = False Then
		Sleep(0)
		Return empty
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint("/sp"))
	Wait For (ExecuteFetch(fetch, "GET", False)) Complete (resFetch As SithasoB4XFetch)
	If Success Then Return resFetch.ToList
	Return empty
End Sub

' Returns one stored procedure definition.
Public Sub SPRead(ProcName As String) As ResumableSub
	Dim empty As Map
	empty.Initialize
	If ValidateReady(False) = False Then
		Sleep(0)
		Return empty
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint($"/sp/${su.EncodeUrl(ProcName, "UTF8")}"$))
	Wait For (ExecuteFetch(fetch, "GET", False)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized Then Return resp
	End If
	Return empty
End Sub

' Creates a stored procedure from a template and options.
Public Sub SPCreate(ProcName As String, Template As String, SpTableName As String, Options As Map) As ResumableSub
	Dim empty As Map
	empty.Initialize
	If ValidateReady(False) = False Then
		Sleep(0)
		Return empty
	End If
	Dim payload As Map = BuildCloneWithoutKeys(Options, "")
	payload.Put("name", ProcName)
	payload.Put("template", Template)
	payload.Put("table", SpTableName)
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint("/sp"))
	fetch.SetData(payload)
	Wait For (ExecuteFetch(fetch, "POST", True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized Then Return resp
	End If
	Return empty
End Sub

' Executes POST /sp/{name} and normalizes the response to {records: List, output: Map}.
Public Sub SPCall(ProcName As String, Params As Map) As ResumableSub
	Dim normalized As Map = CreateMap("records": NewList, "output": CreateMap())
	If ValidateReady(False) = False Then
		Sleep(0)
		Return normalized
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint($"/sp/${su.EncodeUrl(ProcName, "UTF8")}"$))
	If Params <> Null And Params.IsInitialized Then fetch.SetData(Params)
	Wait For (ExecuteFetch(fetch, "POST", True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim rawVal As Object = resFetch.GetResponseValue
		If rawVal Is List Then
			result = resFetch.ToList
			RowCount = result.Size
			lastPosition = -1
			normalized.Put("records", result)
		Else If rawVal Is Map Then
			Dim resp As Map = rawVal
			If resp.ContainsKey("records") And resp.Get("records") Is List Then
				result = resp.Get("records")
				RowCount = result.Size
				lastPosition = -1
				normalized.Put("records", result)
			End If
			If resp.ContainsKey("output") And resp.Get("output") Is Map Then
				normalized.Put("output", resp.Get("output"))
			End If
		End If
	End If
	Return normalized
End Sub

' ---------------------------------------------------------------------------
' Standalone Upload Scripts (upload.php & uploadoptions.php)
' ---------------------------------------------------------------------------

' Uploads one file to upload.php.
Public Sub UploadFile(Dir As String, FileName As String, ContentType As String, ScriptPath As String) As ResumableSub
	Dim empty As Map
	empty.Initialize
	If ValidateReady(False) = False Then
		Sleep(0)
		Return empty
	End If
	Dim ep As String = ResolveScriptEndpoint("upload.php", ScriptPath)
	Dim fetch As SithasoB4XFetch = NewFetch(ep)
	fetch.NewFormData
	fetch.AddFormFile("upload", Dir, FileName, ContentType)
	Wait For (ExecuteFetch(fetch, "POST", False)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized Then Return resp
	End If
	Return empty
End Sub

' Uploads one file to uploadoptions.php with target and rename options.
Public Sub UploadFileOptions(Dir As String, FileName As String, ContentType As String, TargetDir As String, RenameIt As Boolean, NewName As String, ScriptPath As String) As ResumableSub
	Dim empty As Map
	empty.Initialize
	If ValidateReady(False) = False Then
		Sleep(0)
		Return empty
	End If
	Dim ep As String = ResolveScriptEndpoint("uploadoptions.php", ScriptPath)
	Dim fetch As SithasoB4XFetch = NewFetch(ep)
	fetch.NewFormData
	fetch.AddFormData("target", SafeStr(TargetDir))
	If RenameIt Then
		fetch.AddFormData("renameit", "y")
	Else
		fetch.AddFormData("renameit", "n")
	End If
	If SafeStr(NewName) <> "" Then fetch.AddFormData("myname", SafeStr(NewName))
	fetch.AddFormFile("upload", Dir, FileName, ContentType)
	Wait For (ExecuteFetch(fetch, "POST", False)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized Then Return resp
	End If
	Return empty
End Sub

' ===========================================================================
' SDUIPocketBase compatibility surface
' ===========================================================================

' Adds relation fields to the schema.
Public Sub SchemaAddRelation(FieldsList As List) As SithasoBaseREST
	Return SchemaAddTypedList(FieldsList, DB_RELATION)
End Sub

' Adds one relation field to the schema.
Public Sub SchemaAddRelation1(FldName As String) As SithasoBaseREST
	Return SchemaAddTyped(FldName, DB_RELATION)
End Sub

' Adds JSON fields to the schema.
Public Sub SchemaAddJson(FieldsList As List) As SithasoBaseREST
	Return SchemaAddTypedList(FieldsList, DB_JSON)
End Sub

' Adds one JSON field to the schema.
Public Sub SchemaAddJson1(FldName As String) As SithasoBaseREST
	Return SchemaAddTyped(FldName, DB_JSON)
End Sub

' Adds the field list from a data model to the current select.
Public Sub SetFieldsFromDataModel(Models As Map)
	SetFieldsFromDataModel1(TableName, Models)
End Sub

' Adds the field list for a named table from a data model to the current select.
Public Sub SetFieldsFromDataModel1(SourceTable As String, Models As Map)
	If Models = Null Or Models.IsInitialized = False Or Models.ContainsKey(SourceTable) = False Then Return
	Dim tm As Map = Models.Get(SourceTable)
	flds.Initialize
	Dim fieldsObj As Object = tm.Get("fields")
	If fieldsObj Is List Then
		Dim fieldList As List = fieldsObj
		For Each fmObj As Object In fieldList
			If fmObj Is Map Then
				Dim fm As Map = fmObj
				ADD_FIELD(SafeStr(fm.GetDefault("name", "")))
			End If
		Next
	End If
End Sub

' Builds the schema from a PocketBase field->type map (the GetDataModelsPB shape).
Public Sub SetSchemaFromFieldTypes(SourceTable As String, FieldTypes As Map)
	If FieldTypes = Null Or FieldTypes.IsInitialized = False Then Return
	PrimaryKey = "id"
	AutoIncrement = ""
	Schema.Initialize
	For Each k As String In FieldTypes.Keys
		Dim ftype As String = SafeStr(FieldTypes.Get(k)).ToLowerCase
		Select ftype
			Case "file"
				SchemaAddFile1(k)
			Case "number", "int", "integer"
				SchemaAddInt1(k)
			Case "bool", "boolean"
				SchemaAddBoolean1(k)
			Case "relation"
				SchemaAddRelation1(k)
			Case "json"
				SchemaAddJson1(k)
			Case Else
				SchemaAddText1(k)
		End Select
	Next
	If Schema.ContainsKey(PrimaryKey) = False Then SchemaAddText1(PrimaryKey)
End Sub

' Adds every field name from a PocketBase field->type map to the current select.
Public Sub SetFieldsFromFieldTypes(FieldTypes As Map)
	If FieldTypes = Null Or FieldTypes.IsInitialized = False Then Return
	flds.Initialize
	For Each k As String In FieldTypes.Keys
		ADD_FIELD(k)
	Next
End Sub

' Removes field names from the current select.
Public Sub RemoveFields(FieldsList As List)
	If FieldsList = Null Or FieldsList.IsInitialized = False Then Return
	For Each fld As String In FieldsList
		Dim pos As Int = flds.IndexOf(fld)
		If pos <> -1 Then flds.RemoveAt(pos)
	Next
End Sub

' Converts the current schema to a PocketBase-style field list.
Public Sub SchemaToPocketBase As List
	Dim out As List
	out.Initialize
	For Each k As String In Schema.Keys
		Dim v As String = SafeStr(Schema.Get(k)).ToUpperCase
		Dim pbType As String = "text"
		Select v
			Case DB_BOOL
				pbType = "bool"
			Case DB_INT, DB_INTEGER, DB_NUMBER, DB_REAL, DB_FLOAT, DB_DOUBLE
				pbType = "number"
			Case DB_FILE, DB_BLOB
				pbType = "file"
			Case DB_RELATION
				pbType = "relation"
			Case DB_JSON
				pbType = "json"
			Case DB_DATE
				pbType = "date"
		End Select
		out.Add(CreateMap("name": k, "type": pbType))
	Next
	Return out
End Sub

' Returns the PocketBase data-model shape: Map(table -> Map(field -> PB type)).
Public Sub GetDataModelsPB(e As String, p As String) As ResumableSub
	Dim models As Map
	models.Initialize
	If SafeStr(e).Trim <> "" Or SafeStr(p).Trim <> "" Then
		Wait For (AuthAdminLogin(SafeStr(e).Trim, SafeStr(p))) Complete (authResp As Map)
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint("/collections"))
	Wait For (ExecuteFetch(fetch, "GET", True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim raw As Object = resFetch.GetResponseValue
		Dim colls As List
		If raw Is List Then
			colls = raw
		Else If raw Is Map Then
			Dim rm As Map = raw
			If rm.ContainsKey("items") And rm.Get("items") Is List Then colls = rm.Get("items")
		End If
		If colls <> Null And colls.IsInitialized Then
			For Each colObj As Object In colls
				If colObj Is Map Then
					Dim col As Map = colObj
					Dim nm As String = SafeStr(col.GetDefault("name", ""))
					If nm = "" Then Continue
					Dim xf As Map
					xf.Initialize
					Dim schemaObj As Object = col.Get("schema")
					If schemaObj Is List Then
						Dim schemaList As List = schemaObj
						For Each fObj As Object In schemaList
							If fObj Is Map Then
								Dim f As Map = fObj
								xf.Put(SafeStr(f.GetDefault("name", "")), SafeStr(f.GetDefault("type", "")))
							End If
						Next
					End If
					xf.Put("id", "text")
					xf.Put("created", "text")
					xf.Put("updated", "text")
					models.Put(nm, xf)
				End If
			Next
		End If
	End If
	' Built-in auth collections are protected and may be filtered out of /collections.
	Wait For (AddCollectionModel(models, "users")) Complete (ignoredUsers As Boolean)
	Wait For (AddCollectionModel(models, "admins")) Complete (ignoredAdmins As Boolean)
	Return models
End Sub

' Adds one protected/built-in collection to the data-model map when it is missing.
Private Sub AddCollectionModel(Models As Map, CollectionName As String) As ResumableSub
	If Models = Null Or Models.IsInitialized = False Then Return True
	If Models.ContainsKey(CollectionName) Then Return True
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint("/collections/" & su.EncodeUrl(CollectionName, "UTF8")))
	Wait For (ExecuteFetch(fetch, "GET", True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim col As Map = resFetch.GetResponseMap
		If col <> Null And col.IsInitialized Then
			Dim xf As Map
			xf.Initialize
			Dim schemaObj As Object = col.Get("schema")
			If schemaObj Is List Then
				Dim schemaList As List = schemaObj
				For Each fObj As Object In schemaList
					If fObj Is Map Then
						Dim f As Map = fObj
						xf.Put(SafeStr(f.GetDefault("name", "")), SafeStr(f.GetDefault("type", "")))
					End If
				Next
			End If
			xf.Put("id", "text")
			xf.Put("created", "text")
			xf.Put("updated", "text")
			Models.Put(CollectionName, xf)
		End If
	End If
	Return True
End Sub

' PocketBase SELECT_ALL_FETCH alias. Fills result/RowCount.
Public Sub SELECT_ALL_FETCH As ResumableSub
	Wait For (SELECT_ALL) Complete (rows As List)
	Return rows
End Sub

' PocketBase SELECT_WHERE_FETCH alias. Does not change the cursor state.
Public Sub SELECT_WHERE_FETCH As ResumableSub
	Wait For (SELECT_WHERE) Complete (rows As List)
	Return rows
End Sub

' PocketBase SELECT_WHERE1_FETCH alias. Fills result/RowCount.
Public Sub SELECT_WHERE1_FETCH As ResumableSub
	Wait For (SELECT_WHERE1) Complete (rows As List)
	Return rows
End Sub

' PocketBase findWhereFetch alias.
Public Sub findWhereFetch(WhereMap As Map, WhereOps As List) As ResumableSub
	Wait For (findWhere(WhereMap, WhereOps)) Complete (rows As List)
	Return rows
End Sub

' PocketBase findWhereOrderByFetch alias.
Public Sub findWhereOrderByFetch(WhereMap As Map, WhereOps As List, OrderByList As List) As ResumableSub
	Wait For (findWhereOrderBy(WhereMap, WhereOps, OrderByList)) Complete (rows As List)
	Return rows
End Sub

' PocketBase CREATE_FETCH alias.
Public Sub CREATE_FETCH As ResumableSub
	Wait For (CREATE) Complete (createdId As String)
	Return createdId
End Sub

' PocketBase UPDATE_FETCH alias.
Public Sub UPDATE_FETCH As ResumableSub
	Wait For (UPDATE) Complete (updatedId As String)
	Return updatedId
End Sub

' PocketBase DELETE_FETCH alias.
Public Sub DELETE_FETCH(delID As String) As ResumableSub
	Wait For (DELETE(delID)) Complete (ok As Boolean)
	Return ok
End Sub

' PocketBase READ_FETCH alias.
Public Sub READ_FETCH(id As String) As ResumableSub
	Wait For (READ(id)) Complete (rec As Map)
	Return rec
End Sub

' PocketBase READ_BY_FETCH alias.
Public Sub READ_BY_FETCH(FldName As String, FldValue As Object) As ResumableSub
	Wait For (READ_BY(FldName, FldValue)) Complete (rec As Map)
	Return rec
End Sub

' PocketBase READ_BY_STRING_FETCH alias.
Public Sub READ_BY_STRING_FETCH(FldName As String, FldValue As Object) As ResumableSub
	Wait For (READ_BY_STRING(FldName, FldValue)) Complete (rec As Map)
	Return rec
End Sub

' Reads the first row matching a field, returning only the requested fields.
Public Sub READ_BY_STRING_FIELDS_FETCH(FldName As String, FldValue As Object, TheseFields As List) As ResumableSub
	Dim out As Map
	out.Initialize
	CLEAR_WHERE
	ADD_WHERE(FldName, "=", FldValue)
	If TheseFields <> Null And TheseFields.IsInitialized Then
		For Each f As String In TheseFields
			ADD_FIELD(f)
		Next
	End If
	Wait For (SELECT_WHERE) Complete (rows As List)
	If rows.Size > 0 Then
		out = rows.Get(0)
		Record = out
		EnsureFileFields
		EnrichFileUrls(out)
		If GetFiles Then
			Wait For (EnrichFileDataUrls(out)) Complete (ignoredData As Boolean)
		End If
		DisplayValue = SafeStr(GetRecordValue(Record, DisplayField))
	End If
	Return out
End Sub

' PocketBase READ_BY_FIELDS_FETCH alias.
Public Sub READ_BY_FIELDS_FETCH(FldName As String, FldValue As Object, TheseFields As List) As ResumableSub
	Wait For (READ_BY_STRING_FIELDS_FETCH(FldName, FldValue, TheseFields)) Complete (rec As Map)
	Return rec
End Sub

' PocketBase READ_FIELDS alias (read by primary key with a field list).
Public Sub READ_FIELDS(FldValue As Object, TheseFields As List) As ResumableSub
	Wait For (READ_BY_STRING_FIELDS_FETCH(PrimaryKey, FldValue, TheseFields)) Complete (rec As Map)
	Return rec
End Sub

' PocketBase READ_FIELDS_FETCH alias.
Public Sub READ_FIELDS_FETCH(FldValue As Object, TheseFields As List) As ResumableSub
	Wait For (READ_FIELDS(FldValue, TheseFields)) Complete (rec As Map)
	Return rec
End Sub

' PocketBase READ_BY_STRING_FIELDS alias.
Public Sub READ_BY_STRING_FIELDS(FldName As String, FldValue As Object, TheseFields As List) As ResumableSub
	Wait For (READ_BY_STRING_FIELDS_FETCH(FldName, FldValue, TheseFields)) Complete (rec As Map)
	Return rec
End Sub

' PocketBase READ_BY_STRING_FIELDS1 alias.
Public Sub READ_BY_STRING_FIELDS1(FldName As String, FldValue As Object) As ResumableSub
	Wait For (READ_BY_STRING(FldName, FldValue)) Complete (rec As Map)
	Return rec
End Sub

' PocketBase GET_ID_BY_FIELD_FETCH alias.
Public Sub GET_ID_BY_FIELD_FETCH(FldName As String, FldValue As String) As ResumableSub
	Wait For (GET_ID_BY_FIELD(FldName, FldValue)) Complete (sid As String)
	Return sid
End Sub

' PocketBase READ_ID_BY_FETCH alias.
Public Sub READ_ID_BY_FETCH(FldName As String, FldValue As String) As ResumableSub
	Wait For (READ_ID_BY_STRING(FldName, FldValue)) Complete (sid As String)
	Return sid
End Sub

' PocketBase READ_ID_BY_STRING_FETCH alias.
Public Sub READ_ID_BY_STRING_FETCH(FldName As String, FldValue As String) As ResumableSub
	Wait For (READ_ID_BY_STRING(FldName, FldValue)) Complete (sid As String)
	Return sid
End Sub

' PocketBase ContainsKeyFetch alias.
Public Sub ContainsKeyFetch(id As String) As ResumableSub
	Wait For (ContainsKey(id)) Complete (found As Boolean)
	Return found
End Sub

' PocketBase ContainsFieldFetch alias.
Public Sub ContainsFieldFetch(FldName As String, Value As String) As ResumableSub
	Wait For (ContainsField(FldName, Value)) Complete (found As Boolean)
	Return found
End Sub

' PocketBase ExistsFetch alias.
Public Sub ExistsFetch(FldName As String, FldValue As Object) As ResumableSub
	Wait For (Exists(FldName, FldValue)) Complete (found As Boolean)
	Return found
End Sub

' PocketBase ExistsByStringFetch alias.
Public Sub ExistsByStringFetch(FldName As String, FldValue As Object) As ResumableSub
	Wait For (ExistsByString(FldName, FldValue)) Complete (found As Boolean)
	Return found
End Sub

' PocketBase ExistsWhereFetch alias.
Public Sub ExistsWhereFetch(WhereMap As Map) As ResumableSub
	Wait For (ExistsWhere(WhereMap)) Complete (found As Boolean)
	Return found
End Sub

' PocketBase GetFirstListItem alias.
Public Sub GetFirstListItem(SourceTable As String) As ResumableSub
	Wait For (GetFirstListItemFetch(SourceTable)) Complete (rec As Map)
	Return rec
End Sub

' PocketBase GetFirstListItemFetch: first row matching the current WHERE entries.
Public Sub GetFirstListItemFetch(SourceTable As String) As ResumableSub
	Dim out As Map
	out.Initialize
	Wait For (SELECT_WHERE) Complete (rows As List)
	If rows.Size > 0 Then
		out = rows.Get(0)
		EnsureFileFields
		EnrichFileUrls(out)
		If GetFiles Then
			Wait For (EnrichFileDataUrls(out)) Complete (ignoredData As Boolean)
		End If
	End If
	Return out
End Sub

' PocketBase ADD_EXPAND. php-crud-api expresses expansion as a join.
Public Sub ADD_EXPAND(sexpand As String) As SithasoBaseREST
	Dim clean As String = SafeStr(sexpand).Trim
	If clean <> "" Then
		mExpand.Add(clean)
		joinL.Add(clean)
	End If
	Return Me
End Sub

' PocketBase ADD_OR_WHERE.
Public Sub ADD_OR_WHERE(FldName As String, Operator As String, Value As Object) As SithasoBaseREST
	ADD_WHERE(FldName, Operator, Value)
	If whereItems.Size > 0 Then WHERE_OR(whereItems.Size - 1)
	Return Me
End Sub

' PocketBase ADD_OR_WHERE_STRING.
Public Sub ADD_OR_WHERE_STRING(FldName As String, Operator As String, Value As Object) As SithasoBaseREST
	ADD_WHERE_STRING(FldName, Operator, Value)
	If whereItems.Size > 0 Then WHERE_OR(whereItems.Size - 1)
	Return Me
End Sub

' Returns the current field selection.
Public Sub getFields As List
	Return flds
End Sub

' Replaces the current field selection.
Public Sub setFields(tflds As List)
	flds.Initialize
	If tflds <> Null And tflds.IsInitialized Then
		For Each f As String In tflds
			ADD_FIELD(f)
		Next
	End If
End Sub

' PocketBase ADD_GROUP_BY.
Public Sub ADD_GROUP_BY(grpBys As List) As SithasoBaseREST
	If grpBys <> Null And grpBys.IsInitialized Then
		For Each g As String In grpBys
			mGroupBy.Add(g)
		Next
	End If
	Return Me
End Sub

' PocketBase orderBy.
Public Sub orderBy(fldNames As List) As SithasoBaseREST
	If fldNames <> Null And fldNames.IsInitialized Then
		For Each f As String In fldNames
			ADD_ORDER_BY(f)
		Next
	End If
	Return Me
End Sub

' PocketBase orderByDesc.
Public Sub orderByDesc(fldNames As List) As SithasoBaseREST
	If fldNames <> Null And fldNames.IsInitialized Then
		For Each f As String In fldNames
			ADD_ORDER_BY_DESC(f)
		Next
	End If
	Return Me
End Sub

' PocketBase groupBy.
Public Sub groupBy(fldNames As List) As SithasoBaseREST
	Return ADD_GROUP_BY(fldNames)
End Sub

' PocketBase selectFields.
Public Sub selectFields(fldNames As List) As SithasoBaseREST
	setFields(fldNames)
	Return Me
End Sub

' PocketBase whereEqual.
Public Sub whereEqual(fldName As String, fldValue As Object) As SithasoBaseREST
	Return ADD_WHERE(fldName, "=", fldValue)
End Sub

' PocketBase OrWhereEqual.
Public Sub OrWhereEqual(fldName As String, fldValue As Object) As SithasoBaseREST
	Return ADD_OR_WHERE(fldName, "=", fldValue)
End Sub

' PocketBase whereGreaterThan.
Public Sub whereGreaterThan(fldName As String, fldValue As Object) As SithasoBaseREST
	Return ADD_WHERE(fldName, ">", fldValue)
End Sub

' PocketBase OrWhereGreaterThan.
Public Sub OrWhereGreaterThan(fldName As String, fldValue As Object) As SithasoBaseREST
	Return ADD_OR_WHERE(fldName, ">", fldValue)
End Sub

' PocketBase whereGreaterThanEqualTo.
Public Sub whereGreaterThanEqualTo(fldName As String, fldValue As Object) As SithasoBaseREST
	Return ADD_WHERE(fldName, ">=", fldValue)
End Sub

' PocketBase OrWhereGreaterThanEqualTo.
Public Sub OrWhereGreaterThanEqualTo(fldName As String, fldValue As Object) As SithasoBaseREST
	Return ADD_OR_WHERE(fldName, ">=", fldValue)
End Sub

' PocketBase whereLike.
Public Sub whereLike(fldName As String, fldValue As Object) As SithasoBaseREST
	Return ADD_WHERE(fldName, "like", fldValue)
End Sub

' PocketBase OrWhereLike.
Public Sub OrWhereLike(fldName As String, fldValue As Object) As SithasoBaseREST
	Return ADD_OR_WHERE(fldName, "like", fldValue)
End Sub

' PocketBase whereNotLike.
Public Sub whereNotLike(fldName As String, fldValue As Object) As SithasoBaseREST
	Return ADD_WHERE(fldName, "not like", fldValue)
End Sub

' PocketBase OrWhereNotLike.
Public Sub OrWhereNotLike(fldName As String, fldValue As Object) As SithasoBaseREST
	Return ADD_OR_WHERE(fldName, "not like", fldValue)
End Sub

' PocketBase whereLessThanEqualTo.
Public Sub whereLessThanEqualTo(fldName As String, fldValue As Object) As SithasoBaseREST
	Return ADD_WHERE(fldName, "<=", fldValue)
End Sub

' PocketBase OrWhereLessThanEqualTo.
Public Sub OrWhereLessThanEqualTo(fldName As String, fldValue As Object) As SithasoBaseREST
	Return ADD_OR_WHERE(fldName, "<=", fldValue)
End Sub

' PocketBase whereLessThan.
Public Sub whereLessThan(fldName As String, fldValue As Object) As SithasoBaseREST
	Return ADD_WHERE(fldName, "<", fldValue)
End Sub

' PocketBase OrWhereLessThan.
Public Sub OrWhereLessThan(fldName As String, fldValue As Object) As SithasoBaseREST
	Return ADD_OR_WHERE(fldName, "<", fldValue)
End Sub

' PocketBase whereBetween: translated to an inclusive ge/le pair.
Public Sub whereBetween(fldName As String, fldStart As Object, fldEnd As Object) As SithasoBaseREST
	ADD_WHERE(fldName, ">=", fldStart)
	ADD_WHERE(fldName, "<=", fldEnd)
	Return Me
End Sub

' PocketBase OrWhereNotEqual.
Public Sub OrWhereNotEqual(fldName As String, fldValue As Object) As SithasoBaseREST
	Return ADD_OR_WHERE(fldName, "<>", fldValue)
End Sub

' Registers a file field and the field that will receive its URL.
Public Sub FILE_FIELD(fld As String, fldUrl As String) As SithasoBaseREST
	Dim clean As String = SafeStr(fld).Trim
	If clean <> "" Then mFileFields.Put(clean, SafeStr(fldUrl).Trim)
	Return Me
End Sub

' PocketBase ADD_FILE_FIELD alias.
Public Sub ADD_FILE_FIELD(fld As String, fldURL As String) As SithasoBaseREST
	Return FILE_FIELD(fld, fldURL)
End Sub

' Auto-registers schema file fields as FILE_FIELD(fld, fld & "url").
Private Sub EnsureFileFields
	If Schema = Null Or Schema.IsInitialized = False Then Return
	For Each fld As String In Schema.Keys
		If SafeStr(Schema.Get(fld)).ToUpperCase = DB_FILE Then
			If mFileFields.ContainsKey(fld) = False Then mFileFields.Put(fld, fld & "url")
		End If
	Next
End Sub

' Returns an absolute URL for an API route, respecting a full api.php base URL.
Private Sub AbsoluteUrl(RoutePath As String) As String
	Dim ep As String = ResolveEndpoint(RoutePath)
	If ep.ToLowerCase.StartsWith("http") Then Return ep
	Return NormalizeBaseUrl(baseURL) & ep
End Sub

' Builds the public URL for one stored file.
Public Sub BuildFileURL(id As String, fileName As String) As String
	Return AbsoluteUrl($"/files/${su.EncodeUrl(TableName, "UTF8")}/${su.EncodeUrl(id, "UTF8")}/${su.EncodeUrl(fileName, "UTF8")}"$)
End Sub

' Builds the public thumbnail URL for one stored file.
Public Sub BuildFileThumbNailURL(id As String, fileName As String, width As String, height As String) As String
	Return BuildFileURL(id, fileName) & "?thumb=" & SafeStr(width).Trim & "x" & SafeStr(height).Trim
End Sub

' Returns the first non-empty file name from a stored value (string or list).
Private Sub FirstFileName(Value As Object) As String
	If Value = Null Then Return ""
	If Value Is List Then
		Dim lst As List = Value
		For Each item As Object In lst
			Dim s As String = SafeStr(item).Trim
			If s <> "" Then Return s
		Next
		Return ""
	End If
	Return SafeStr(Value).Trim
End Sub

' Returns the first file URL from a record.
Public Sub getFileURL(rec As Map, filesFieldName As String) As String
	If rec = Null Or rec.IsInitialized = False Then Return ""
	Dim fileName As String = FirstFileName(GetRecordValue(rec, filesFieldName))
	If fileName = "" Then Return ""
	Return BuildFileURL(SafeStr(GetRecordValue(rec, PrimaryKey)), fileName)
End Sub

' Returns the file URL for a field on the current Record.
Public Sub GetURLLink(filesFieldName As String) As String
	Return getFileURL(Record, filesFieldName)
End Sub

' Returns the file URL for a field on a specific record and table.
Public Sub GetRecordURLLink(rec As Map, SourceTable As String, filesFieldName As String) As String
	Dim savedTable As String = TableName
	TableName = SafeStr(SourceTable).Trim
	Dim url As String = getFileURL(rec, filesFieldName)
	TableName = savedTable
	Return url
End Sub

' Adds <field>url entries to one row.
Private Sub EnrichFileUrls(row As Map)
	EnsureFileFields
	If row = Null Or row.IsInitialized = False Then Return
	Dim id As String = SafeStr(GetRecordValue(row, PrimaryKey))
	For Each fld As String In mFileFields.Keys
		Dim urlFld As String = SafeStr(mFileFields.Get(fld))
		If urlFld = "" Then Continue
		Dim fileName As String = FirstFileName(GetRecordValue(row, fld))
		If fileName = "" Then
			row.Put(urlFld, "")
			Continue
		End If
		row.Put(urlFld, BuildFileURL(id, fileName))
	Next
End Sub

' Adds base64 data URLs for every file field when GetFiles is True.
Private Sub EnrichFileDataUrls(row As Map) As ResumableSub
	If GetFiles = False Or row = Null Or row.IsInitialized = False Then
		Sleep(0)
		Return True
	End If
	EnsureFileFields
	Dim id As String = SafeStr(GetRecordValue(row, PrimaryKey))
	For Each fld As String In mFileFields.Keys
		Dim fileName As String = FirstFileName(GetRecordValue(row, fld))
		If fileName = "" Then Continue
		Dim url As String = BuildFileURL(id, fileName)
		Wait For (DownloadAsDataUrl(url, fileName)) Complete (dataUrl As String)
		If dataUrl <> "" Then row.Put(fld, dataUrl)
	Next
	Return True
End Sub

' Downloads a file and returns a base64 data URL (GetFiles mode).
Private Sub DownloadAsDataUrl(url As String, fileName As String) As ResumableSub
	Dim j As HttpJob
	j.Initialize("", Me)
	j.Download(url)
	Wait For (j) JobDone(j As HttpJob)
	Dim out As String = ""
	If j.Success Then
		Try
			Dim bytes As InputStream = j.GetInputStream
			Dim stream As OutputStream
			stream.InitializeToBytesArray(0)
			File.Copy2(bytes, stream)
			Dim raw() As Byte = stream.ToBytesArray
			Dim b64 As String = su.EncodeBase64(raw).Replace(CRLF, "").Replace(Chr(10), "").Replace(Chr(13), "")
			out = "data:" & GuessMime(fileName) & ";base64," & b64
		Catch
			out = ""
		End Try
	End If
	j.Release
	Return out
End Sub

' Guesses a MIME type from a file name.
Private Sub GuessMime(fileName As String) As String
	Dim n As String = SafeStr(fileName).ToLowerCase
	If n.EndsWith(".jpg") Or n.EndsWith(".jpeg") Then Return "image/jpeg"
	If n.EndsWith(".png") Then Return "image/png"
	If n.EndsWith(".gif") Then Return "image/gif"
	If n.EndsWith(".webp") Then Return "image/webp"
	If n.EndsWith(".pdf") Then Return "application/pdf"
	If n.EndsWith(".webm") Then Return "video/webm"
	If n.EndsWith(".mp4") Then Return "video/mp4"
	Return "application/octet-stream"
End Sub

' Adds <field>url entries to every row in result (legacy EstablishFileUrl).
Public Sub EstablishFileUrl(fileField As String, urlField As String)
	FILE_FIELD(fileField, urlField)
	For Each rowObj As Object In result
		If rowObj Is Map Then EnrichFileUrls(rowObj)
	Next
End Sub

' Adds the file URL to one record.
Public Sub EstablishFileUrl1(rec As Map, fileField As String, urlField As String)
	FILE_FIELD(fileField, urlField)
	EnrichFileUrls(rec)
End Sub

' Returns the download URL for a file field on the current record.
Public Sub GetDocumentURL(fileField As String) As String
	Return GetURLLink(fileField)
End Sub

' Adds the file URL for one record into the requested output field.
Public Sub getFileURLTo(rec As Map, fileField As String, urlField As String)
	FILE_FIELD(fileField, urlField)
	EnrichFileUrls(rec)
End Sub

' PocketBase PrepareForm: resets query state, record, and form buffers.
Public Sub PrepareForm
	CLEAR_WHERE
	Record.Initialize
	mFormFields.Initialize
	mFormFiles.Initialize
End Sub

' Sets all form fields from a Map, routing file Maps to the upload list.
Public Sub SetForm(m As Map)
	If m = Null Or m.IsInitialized = False Then Return
	For Each k As String In m.Keys
		SetFormField(k, m.Get(k))
	Next
End Sub

' True when a value is a materialized file Map (NewFormFile / NewFormFileFrom*).
Private Sub IsFileMap(v As Object) As Boolean
	If v Is Map Then
		Dim m As Map = v
		Return (m.ContainsKey("filename") And m.ContainsKey("dir"))
	End If
	Return False
End Sub

' Sets one form field. File Maps are routed to the multipart upload list.
Public Sub SetFormField(fldName As String, fldValue As Object) As SithasoBaseREST
	Dim clean As String = SafeStr(fldName).Trim
	If clean = "" Then Return Me
	If IsFileMap(fldValue) Then
		Dim fm As Map = fldValue
		If SafeStr(fm.GetDefault("fieldname", "")).Trim = "" Then fm.Put("fieldname", clean)
		mFormFiles.Add(fm)
	Else
		mFormFields.Put(clean, ConvertValueForSchema(clean, fldValue))
	End If
	Return Me
End Sub

' Sets one form file explicitly.
Public Sub SetFormFile(fldName As String, fldValue As Object) As SithasoBaseREST
	If IsFileMap(fldValue) Then
		Dim fm As Map = fldValue
		fm.Put("fieldname", SafeStr(fldName).Trim)
		mFormFiles.Add(fm)
	Else
		Log($"SithasoBaseREST.${TableName}.SetFormFile: expected a materialized file Map for '${fldName}'."$)
	End If
	Return Me
End Sub

' PocketBase CREATE_FORM: multipart create, returns the created record Map.
Public Sub CREATE_FORM As ResumableSub
	Dim empty As Map
	empty.Initialize
	If ValidateReady(False) = False Then
		Sleep(0)
		Return empty
	End If
	Wait For (FormsCreate(mFormFields, mFormFiles)) Complete (newId As String)
	If SafeStr(newId).Trim = "" Then Return empty
	LastAffectedID = newId
	Wait For (READ(newId)) Complete (rec As Map)
	Return rec
End Sub

' PocketBase CREATE_FORMDATA: like CREATE_FORM but registers the file field URL.
Public Sub CREATE_FORMDATA(fileField As String) As ResumableSub
	Dim fld As String = SafeStr(fileField).Trim
	If fld <> "" Then mFileFields.Put(fld, fld & "url")
	Wait For (CREATE_FORM) Complete (rec As Map)
	Return rec
End Sub

' PocketBase UPDATE_FORMDATA: multipart update, returns the record id.
Public Sub UPDATE_FORMDATA(sID As String) As ResumableSub
	Dim cleanId As String = SafeStr(sID).Trim
	If cleanId = "" Then
		Sleep(0)
		Return ""
	End If
	Wait For (FormsUpdateWithFiles(cleanId, mFormFields, mFormFiles)) Complete (res As String)
	If SafeStr(res).Trim <> "" Then LastAffectedID = cleanId
	Return cleanId
End Sub

' PocketBase UPDATE_FORM: multipart update, returns the updated record Map.
Public Sub UPDATE_FORM(sID As String) As ResumableSub
	Dim empty As Map
	empty.Initialize
	Dim cleanId As String = SafeStr(sID).Trim
	If cleanId = "" Then
		Sleep(0)
		Return empty
	End If
	Wait For (FormsUpdateWithFiles(cleanId, mFormFields, mFormFiles)) Complete (res As String)
	If SafeStr(res).Trim = "" Then Return empty
	LastAffectedID = cleanId
	Wait For (READ(cleanId)) Complete (rec As Map)
	Return rec
End Sub

' PocketBase UPDATE_FILE: multipart update of one file field, returns the id.
Public Sub UPDATE_FILE(sid As String, fileField As String, fileObj As Object) As ResumableSub
	Dim files As List
	files.Initialize
	If IsFileMap(fileObj) Then
		Dim fm As Map = fileObj
		fm.Put("fieldname", SafeStr(fileField).Trim)
		files.Add(fm)
	End If
	Dim fields As Map
	fields.Initialize
	Wait For (FormsUpdateWithFiles(sid, fields, files)) Complete (res As String)
	If SafeStr(res).Trim <> "" Then LastAffectedID = sid
	Return sid
End Sub

' Clears the PocketBase-compatible auth profile.
Private Sub ClearAuthProfile
	UserProfile.id = ""
	UserProfile.name = ""
	UserProfile.verified = False
	UserProfile.email = ""
	UserProfile.token = ""
	UserProfile.avatar = ""
	UserProfile.UserName = ""
	UserProfile.size = 0
	UserProfile.idnumber = ""
	UserRecord.Initialize
	UserToken = ""
	UserModel.Initialize
	UserValid = False
End Sub

' Raises the PocketBase-compatible AuthChange event.
Private Sub RaiseAuthChange
	If mCallBack <> Null And SafeStr(mEvent).Trim <> "" Then
		Dim subName As String = SafeStr(mEvent).Trim & "_AuthChange"
		If SubExists(mCallBack, subName) Then
			CallSubDelayed(mCallBack, subName)
		End If
	End If
End Sub

' Populates UserProfile/UserRecord/UserToken/UserModel from an auth response.
Private Sub ApplyAuthProfile(resp As Map)
	If resp = Null Or resp.IsInitialized = False Then
		ClearAuthProfile
		Return
	End If
	Dim rec As Map = AuthRecord
	If resp.ContainsKey("record") And resp.Get("record") Is Map Then rec = resp.Get("record")
	If resp.ContainsKey("admin") And resp.Get("admin") Is Map Then rec = resp.Get("admin")
	UserProfile.id = SafeStr(GetRecordValue(rec, "id"))
	UserProfile.email = SafeStr(GetRecordValue(rec, "email"))
	UserProfile.name = SafeStr(GetRecordValue(rec, "name"))
	Dim verifiedRaw As String = SafeStr(GetRecordValue(rec, "verified")).ToLowerCase
	UserProfile.verified = (verifiedRaw = "true" Or verifiedRaw = "1")
	UserProfile.avatar = SafeStr(GetRecordValue(rec, "avatar"))
	UserProfile.UserName = SafeStr(GetRecordValue(rec, "username"))
	If UserProfile.UserName = "" Then UserProfile.UserName = SafeStr(GetRecordValue(rec, "UserName"))
	UserProfile.idnumber = SafeStr(GetRecordValue(rec, "idnumber"))
	UserProfile.token = BearerToken
	UserProfile.size = 7
	UserRecord = rec
	UserModel = rec
	UserToken = BearerToken
	UserValid = (BearerToken <> "")
	RaiseAuthChange
End Sub

' PocketBase USER_AUTH_WITH_PASSWORD.
Public Sub USER_AUTH_WITH_PASSWORD(identity As String, password As String) As ResumableSub
	Wait For (AuthUserLogin(identity, password)) Complete (resp As Map)
	ApplyAuthProfile(resp)
	Return resp
End Sub

' PocketBase USER_AUTH_REFRESH.
Public Sub USER_AUTH_REFRESH As ResumableSub
	Wait For (AuthRefresh(False)) Complete (resp As Map)
	ApplyAuthProfile(resp)
	Return resp
End Sub

' PocketBase ADMIN_AUTH_WITH_PASSWORD.
Public Sub ADMIN_AUTH_WITH_PASSWORD(identity As String, password As String) As ResumableSub
	Wait For (AuthAdminLogin(identity, password)) Complete (resp As Map)
	ApplyAuthProfile(resp)
	Return resp
End Sub

' PocketBase ADMIN_AUTH_REFRESH.
Public Sub ADMIN_AUTH_REFRESH As ResumableSub
	Wait For (AuthRefresh(True)) Complete (resp As Map)
	ApplyAuthProfile(resp)
	Return resp
End Sub

' PocketBase USER_SIGNOUT.
Public Sub USER_SIGNOUT
	AuthLogout
	ClearAuthProfile
	RaiseAuthChange
End Sub

' PocketBase USER_TOKEN property.
Public Sub USER_TOKEN As String
	Return BearerToken
End Sub

' PocketBase USER_MODEL property (JSON string).
Public Sub USER_MODEL As String
	If UserModel = Null Or UserModel.IsInitialized = False Then Return ""
	Dim jg As JSONGenerator
	jg.Initialize(UserModel)
	Return jg.ToString
End Sub

' PocketBase USER_ISVALID property.
Public Sub USER_ISVALID As Boolean
	Return UserValid And BearerToken <> ""
End Sub

' PocketBase USER_REQUEST_VERIFICATION.
Public Sub USER_REQUEST_VERIFICATION(email As String) As ResumableSub
	Wait For (ExecuteAuthTokenAction("POST", AuthPrefix(False) & "/request-verification", _
		CreateMap("email": email), False)) Complete (resp As Map)
	Return resp
End Sub

' PocketBase USER_CONFIRM_VERIFICATION.
Public Sub USER_CONFIRM_VERIFICATION(token As String) As ResumableSub
	Wait For (ExecuteAuthTokenAction("POST", AuthPrefix(False) & "/confirm-verification", _
		CreateMap("token": token), False)) Complete (resp As Map)
	Return resp
End Sub

' PocketBase USER_REQUEST_PASSWORD_RESET.
Public Sub USER_REQUEST_PASSWORD_RESET(email As String) As ResumableSub
	Wait For (AuthRequestPasswordReset(False, email)) Complete (ok As Boolean)
	Return ok
End Sub

' PocketBase USER_CONFIRM_PASSWORD_RESET.
Public Sub USER_CONFIRM_PASSWORD_RESET(token As String, password As String, passwordConfirm As String) As ResumableSub
	Wait For (ExecuteAuthTokenAction("POST", AuthPrefix(False) & "/confirm-password-reset", _
		CreateMap("token": token, "password": password, "passwordConfirm": passwordConfirm), False)) Complete (resp As Map)
	Return resp
End Sub

' PocketBase USER_REQUEST_EMAIL_CHANGE.
Public Sub USER_REQUEST_EMAIL_CHANGE(newEmail As String) As ResumableSub
	Wait For (ExecuteAuthTokenAction("POST", AuthPrefix(False) & "/request-email-change", _
		CreateMap("newEmail": newEmail), False)) Complete (resp As Map)
	Return resp
End Sub

' PocketBase USER_CONFIRM_EMAIL_CHANGE.
Public Sub USER_CONFIRM_EMAIL_CHANGE(token As String, password As String) As ResumableSub
	Wait For (ExecuteAuthTokenAction("POST", AuthPrefix(False) & "/confirm-email-change", _
		CreateMap("token": token, "password": password), False)) Complete (resp As Map)
	Return resp
End Sub

' PocketBase ADMIN_REQUEST_PASSWORD_RESET.
Public Sub ADMIN_REQUEST_PASSWORD_RESET(email As String) As ResumableSub
	Wait For (AuthRequestPasswordReset(True, email)) Complete (ok As Boolean)
	Return ok
End Sub

' PocketBase ADMIN_CONFIRM_PASSWORD_RESET.
Public Sub ADMIN_CONFIRM_PASSWORD_RESET(token As String, password As String, passwordConfirm As String) As ResumableSub
	Wait For (ExecuteAuthTokenAction("POST", AuthPrefix(True) & "/confirm-password-reset", _
		CreateMap("token": token, "password": password, "passwordConfirm": passwordConfirm), False)) Complete (resp As Map)
	Return resp
End Sub

' PocketBase CREATE_USER: returns the created auth record Map.
Public Sub CREATE_USER(profile As Map) As ResumableSub
	Dim email As String = SafeStr(profile.GetDefault("email", ""))
	Dim pwd As String = SafeStr(profile.GetDefault("password", ""))
	Dim pwc As String = SafeStr(profile.GetDefault("passwordConfirm", pwd))
	Dim extra As Map = BuildCloneWithoutKeys(profile, "email")
	extra.Remove("password")
	extra.Remove("passwordConfirm")
	Wait For (AuthCreate(False, email, pwd, pwc, extra)) Complete (resp As Map)
	ApplyAuthProfile(resp)
	If resp.ContainsKey("record") And resp.Get("record") Is Map Then
		Dim recOut As Map = resp.Get("record")
		Return recOut
	End If
	Return resp
End Sub

' Shared multipart AuthController helper for CREATE_USER_FORM and UPDATE_USER_FORM.
Private Sub ExecuteAuthForm(Method As String, Route As String, StoreToken As Boolean) As ResumableSub
	Dim empty As Map
	empty.Initialize
	If ValidateReady(False) = False Then
		Sleep(0)
		Return empty
	End If
	Dim fieldsCopy As Map = BuildCloneWithoutKeys(mFormFields, "")
	If Method = "POST" And fieldsCopy.ContainsKey("password") And fieldsCopy.ContainsKey("passwordConfirm") = False Then
		fieldsCopy.Put("passwordConfirm", fieldsCopy.Get("password"))
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint(Route))
	PopulateMultipartFetch(fetch, fieldsCopy, mFormFiles)
	Dim sendMethod As String = Method.Trim.ToUpperCase
	If sendMethod = "PUT" Or sendMethod = "PATCH" Then
		fetch.AddHeader("X-HTTP-Method-Override", sendMethod)
		sendMethod = "POST"
	End If
	Wait For (ExecuteFetch(fetch, sendMethod, False)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized Then
			If StoreToken And resp.ContainsKey("token") Then
				BearerToken = SafeStr(resp.Get("token"))
				IsAuthenticated = (BearerToken <> "")
			End If
			If resp.ContainsKey("record") And resp.Get("record") Is Map Then
				AuthRecord = resp.Get("record")
			Else If resp.ContainsKey("id") Then
				AuthRecord = resp
			End If
			Return resp
		End If
	End If
	Return empty
End Sub

' PocketBase CREATE_USER_FORM.
Public Sub CREATE_USER_FORM As ResumableSub
	If mFormFiles <> Null And mFormFiles.IsInitialized And mFormFiles.Size > 0 Then
		Wait For (ExecuteAuthForm("POST", AuthPrefix(False), True)) Complete (resp As Map)
		ApplyAuthProfile(resp)
		If resp.ContainsKey("record") And resp.Get("record") Is Map Then
			Dim recOut As Map = resp.Get("record")
			Return recOut
		End If
		Return resp
	End If
	Dim profile As Map = BuildCloneWithoutKeys(mFormFields, "")
	Wait For (CREATE_USER(profile)) Complete (rec As Map)
	Return rec
End Sub

' PocketBase UPDATE_USER.
Public Sub UPDATE_USER(Id As String, profile As Map) As ResumableSub
	Wait For (AuthUpdateRecord(False, Id, profile)) Complete (resp As Map)
	Return resp
End Sub

' PocketBase UPDATE_USER_FORM.
Public Sub UPDATE_USER_FORM(Id As String) As ResumableSub
	If mFormFiles <> Null And mFormFiles.IsInitialized And mFormFiles.Size > 0 Then
		Wait For (ExecuteAuthForm("PATCH", AuthPrefix(False) & "/" & su.EncodeUrl(Id, "UTF8"), False)) Complete (resp As Map)
		ApplyAuthProfile(resp)
		If resp.ContainsKey("record") And resp.Get("record") Is Map Then
			Dim recOut As Map = resp.Get("record")
			Return recOut
		End If
		Return resp
	End If
	Wait For (AuthUpdateRecord(False, Id, mFormFields)) Complete (resp As Map)
	Return resp
End Sub

' PocketBase DELETE_USER.
Public Sub DELETE_USER(Id As String) As ResumableSub
	Wait For (AuthDeleteRecord(False, Id)) Complete (ok As Boolean)
	Return ok
End Sub

' PocketBase CREATE_ADMIN.
Public Sub CREATE_ADMIN(profile As Map) As ResumableSub
	Dim email As String = SafeStr(profile.GetDefault("email", ""))
	Dim pwd As String = SafeStr(profile.GetDefault("password", ""))
	Dim pwc As String = SafeStr(profile.GetDefault("passwordConfirm", pwd))
	Dim extra As Map = BuildCloneWithoutKeys(profile, "email")
	extra.Remove("password")
	extra.Remove("passwordConfirm")
	Wait For (AuthCreate(True, email, pwd, pwc, extra)) Complete (resp As Map)
	ApplyAuthProfile(resp)
	If resp.ContainsKey("record") And resp.Get("record") Is Map Then
		Dim recOut As Map = resp.Get("record")
		Return recOut
	End If
	Return resp
End Sub

' PocketBase UPDATE_ADMIN.
Public Sub UPDATE_ADMIN(Id As String, profile As Map) As ResumableSub
	Wait For (AuthUpdateRecord(True, Id, profile)) Complete (resp As Map)
	Return resp
End Sub

' PocketBase DELETE_ADMIN.
Public Sub DELETE_ADMIN(Id As String) As ResumableSub
	Wait For (AuthDeleteRecord(True, Id)) Complete (ok As Boolean)
	Return ok
End Sub

' PocketBase CHANGE_USER_PASSWORD.
Public Sub CHANGE_USER_PASSWORD(email As String, newPassword As String, passwordConfirm As String) As ResumableSub
	Wait For (AuthChangePassword(False, email, newPassword, passwordConfirm)) Complete (resp As Map)
	Return resp
End Sub

' PocketBase USER_AUTH_WITH_GOOGLE: unsupported by this backend.
Public Sub USER_AUTH_WITH_GOOGLE As SithasoAuthProfile
	ClearAuthProfile
	ErrorMessage = "Not supported by SithasoBase"
	If ShowLog Then Log(ErrorMessage)
	Return UserProfile
End Sub

' PocketBase USER_REVOKE_GOOGLE_TOKEN: no-op.
Public Sub USER_REVOKE_GOOGLE_TOKEN
	If ShowLog Then Log($"SithasoBaseREST.${TableName}.USER_REVOKE_GOOGLE_TOKEN: not supported by SithasoBase"$)
End Sub

' PocketBase SERVER_DATE_TIME: POST /servertime -> {servertime: "YYYY-MM-DD HH:mm"}.
Public Sub SERVER_DATE_TIME As ResumableSub
	Dim out As Map
	out.Initialize
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint("/servertime"))
	Wait For (ExecuteFetch(fetch, "POST", False)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized Then
			out = resp
		Else
			out.Put("servertime", resFetch.GetResponseScalarString)
		End If
	End If
	Return out
End Sub

' PocketBase SEND_EMAIL_REST: POST /sendemail.
Public Sub SEND_EMAIL_REST(toEmail As String, Subject As String, Message As String) As ResumableSub
	Dim out As Map
	out.Initialize
	Dim msg As String = SafeStr(Message).Replace("</br>", "<br/>").Replace(CRLF, "<br/>")
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint("/sendemail"))
	fetch.SetData(CreateMap("to": toEmail, "subject": Subject, "message": msg))
	Wait For (ExecuteFetch(fetch, "POST", True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized Then out = resp
	End If
	Return out
End Sub

' PocketBase GetViews: GET /views, returns a List of view definitions.
Public Sub GetViews(e As String, p As String) As ResumableSub
	Dim out As List
	out.Initialize
	If SafeStr(e).Trim <> "" Or SafeStr(p).Trim <> "" Then
		Wait For (AuthAdminLogin(SafeStr(e).Trim, SafeStr(p))) Complete (authResp As Map)
	End If
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint("/views"))
	Wait For (ExecuteFetch(fetch, "GET", True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim raw As Object = resFetch.GetResponseValue
		If raw Is List Then
			out = raw
		Else If raw Is Map Then
			Dim rm As Map = raw
			If rm.ContainsKey("items") And rm.Get("items") Is List Then out = rm.Get("items")
		End If
	End If
	Return out
End Sub

' PocketBase CREATE_VIEW: POST /views with {name, definition}.
Public Sub CREATE_VIEW(name As String, qry As String) As ResumableSub
	Dim out As Map
	out.Initialize
	Dim fetch As SithasoB4XFetch = NewFetch(ResolveEndpoint("/views"))
	fetch.SetData(CreateMap("name": name, "definition": qry))
	Wait For (ExecuteFetch(fetch, "POST", True)) Complete (resFetch As SithasoB4XFetch)
	If Success Then
		Dim resp As Map = resFetch.GetResponseMap
		If resp <> Null And resp.IsInitialized Then out = resp
	End If
	Return out
End Sub

' PocketBase SELECT_VIEW: reads the rows of a SQL view.
Public Sub SELECT_VIEW(viewName As String) As ResumableSub
	Dim savedTable As String = TableName
	TableName = SafeStr(viewName).Trim
	Wait For (ExecuteRecordsSelect(Null, orderByL, flds, joinL)) Complete (rows As List)
	TableName = savedTable
	Return rows
End Sub

' PocketBase CREATE_OR_UPDATE_FORM: create when the id is absent, update otherwise.
Public Sub CREATE_OR_UPDATE_FORM(sID As String) As ResumableSub
	Dim cleanId As String = SafeStr(sID).Trim
	If cleanId <> "" Then
		Wait For (ContainsKey(cleanId)) Complete (foundRecord As Boolean)
		If foundRecord Then
			Wait For (FormsUpdateWithFiles(cleanId, mFormFields, mFormFiles)) Complete (upd As String)
			If SafeStr(upd).Trim <> "" Then LastAffectedID = cleanId
			Return cleanId
		End If
	End If
	Wait For (FormsCreate(mFormFields, mFormFiles)) Complete (newId As String)
	If SafeStr(newId).Trim <> "" Then LastAffectedID = newId
	Return newId
End Sub
