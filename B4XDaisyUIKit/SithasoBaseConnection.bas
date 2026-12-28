B4J=true
Group=Default Group
ModulesStructureVersion=1
Type=Class
Version=10
@EndOfDesignText@
' Shared connection settings for SithasoBaseREST instances.
' Mirrors the shared PocketBase client used by SDUIPocketBase.InitializeOnConnection.
Private Sub Class_Globals
	Public BaseURL As String
	Public ApiKey As String
	Public Headers As Map
	Public TimeoutMs As Int
	Public UseApiKey As Boolean
	Public ApiPath As String
	Public ApiFile As String
End Sub

Public Sub Initialize(Url As String, Key As String)
	BaseURL = Url
	ApiKey = Key
	Headers.Initialize
	TimeoutMs = 30000
	UseApiKey = (SafeStr(ApiKey).Trim <> "")
	ApiPath = "php"
	ApiFile = "api"
End Sub

Public Sub AddHeader(Name As String, Value As String)
	If Headers = Null Then Headers.Initialize
	Headers.Put(Name, Value)
End Sub

Public Sub ClearHeaders
	If Headers = Null Then Headers.Initialize
	Headers.Clear
End Sub

Private Sub SafeStr(Obj As Object) As String
	If Obj = Null Then Return ""
	Return "" & Obj
End Sub
