B4A=true
Group=Default Group\DaisyUIKit
ModulesStructureVersion=1
Type=StaticCode
Version=13.4
@EndOfDesignText@
#IgnoreWarnings:12,9

#Region App
' Shared app-related content will live here.
Sub Process_Globals
    Private SvgTextCache As Map
    Private SvgBitmapCache As Map
    ' ponytail: FIFO cap, upgrade to access-order LRU if cache churn measured high.
    ' Bounds bitmap/text memory across long sessions. 64 entries is generous for the
    ' current SVG path set; eviction is oldest-first (Map preserves insertion order).
    Private SVG_CACHE_CAP As Int = 64
	Public DebugLogs As Boolean = False
	Public DataModels As Map
End Sub

Private Sub EnsureSvgTextCache
    If SvgTextCache.IsInitialized = False Then SvgTextCache.Initialize
    If SvgBitmapCache.IsInitialized = False Then SvgBitmapCache.Initialize
End Sub

Public Sub ClearSvgTextCache
    EnsureSvgTextCache
    SvgTextCache.Clear
    SvgBitmapCache.Clear
End Sub

Public Sub GetCachedSvgBitmap(sKey As String) As B4XBitmap
    EnsureSvgTextCache
    If SvgBitmapCache.ContainsKey(sKey) Then
        Return SvgBitmapCache.Get(sKey)
    End If
    Dim nullBmp As B4XBitmap
    Return nullBmp
End Sub

Public Sub PutCachedSvgBitmap(sKey As String, bmpBmp As B4XBitmap)
    If sKey.Length = 0 Or bmpBmp.IsInitialized = False Then Return
    EnsureSvgTextCache
    SvgBitmapCache.Put(sKey, bmpBmp)
    EvictCache(SvgBitmapCache, SVG_CACHE_CAP)
End Sub

Public Sub GetCachedSvgText(sPath As String, sDefaultText As String) As String
    Dim key As String = NormalizeSvgCacheKey(sPath)
    If key.Length = 0 Then Return sDefaultText
    EnsureSvgTextCache
    If SvgTextCache.ContainsKey(key) Then
        Return SvgTextCache.Get(key)
    End If
    Dim raw As String = ReadSvgText(sPath)
    If raw.Length = 0 Then Return sDefaultText
    SvgTextCache.Put(key, raw)
    EvictCache(SvgTextCache, SVG_CACHE_CAP)
    Return raw
End Sub

' EvictCache: drops oldest entries (insertion order) until Map.Size <= Cap.
' FIFO, not true LRU. Sufficient to bound memory; revisit if a hot working set
' larger than Cap causes thrash.
Private Sub EvictCache1(mCache As Map, iCap As Int)
    Do While mCache.Size > iCap
        Dim keys As List = mCache.Keys
        mCache.Remove(keys.Get(0))
	Loop
End Sub

'https://www.b4x.com/android/forum/threads/b4x-b4a-b4xdaisyuikit-native-components-inspired-by-daisyui-tailwind.170352/post-1053652
Private Sub EvictCache(mCache As Map, iCap As Int)
	Do While mCache.Size > iCap
		Dim oldest As Object = Null
		For Each k As Object In mCache.Keys
			oldest = k
			Exit
		Next
		If oldest = Null Then Exit
		mCache.Remove(oldest)
	Loop
End Sub


Private Sub NormalizeSvgCacheKey(sPath As String) As String
    If sPath = Null Then Return ""
    Return sPath.Trim
End Sub

Private Sub ReadSvgText(sPath As String) As String
    If sPath = Null Then Return ""
    Dim p As String = sPath.Trim
    If p.Length = 0 Then Return ""

    Try
        Dim slash1 As Int = p.LastIndexOf("/")
        Dim slash2 As Int = p.LastIndexOf("\")
        Dim slash As Int = Max(slash1, slash2)
        Dim fn As String = p
        If slash >= 0 Then
            Dim dir As String = p.SubString2(0, slash)
            fn = p.SubString(slash + 1)
            If dir.Length > 0 And fn.Length > 0 And File.Exists(dir, fn) Then
                Return File.ReadString(dir, fn)
            End If
        End If
        If File.Exists(File.DirAssets, p) Then 
            Return File.ReadString(File.DirAssets, p)
        Else If File.Exists(File.DirAssets, fn) Then
            Return File.ReadString(File.DirAssets, fn)
        End If
    Catch
        If DebugLogs Then Log("B4XDaisyApp.ReadSvgText: " & LastException.Message)
    End Try
    Return ""
End Sub

Private Sub EnsureDataModels
    If DataModels.IsInitialized = False Then DataModels.Initialize
End Sub

Public Sub ClearDataModels
    EnsureDataModels
    DataModels.Clear
End Sub

Private Sub AddDataModelTypedFields(sTableName As String, lstFieldNames As List, sFieldType As String)
    EnsureDataModels
    If DataModels.ContainsKey(sTableName) = False Then Return
    Dim mTable As Map = DataModels.Get(sTableName)
    Dim lstFields As List = mTable.Get("fields")
    For Each sFld As String In lstFieldNames
        Dim mFld As Map = CreateMap("name": sFld, "type": sFieldType)
        lstFields.Add(mFld)
    Next
    DataModels.Put(sTableName, mTable)
End Sub

'Register a table schema in App.DataModels for SithasoPocketBase.SetSchemaFromDataModel.
Public Sub AddDataModel(sTableName As String, sPrimaryKey As String, bAutoIncrement As Boolean)
    EnsureDataModels
    Dim lstFields As List
    lstFields.Initialize
    Dim sAi As String = ""
    If bAutoIncrement Then sAi = sPrimaryKey
    Dim mTable As Map = CreateMap("name": sTableName, "pk": sPrimaryKey, "fields": lstFields, "ai": sAi)
    DataModels.Put(sTableName, mTable)
    If bAutoIncrement Then
        AddDataModelIntegers(sTableName, Array(sPrimaryKey))
    Else
        AddDataModelStrings(sTableName, Array(sPrimaryKey))
    End If
End Sub

Public Sub AddDataModelStrings(sTableName As String, lstFieldNames As List)
    AddDataModelTypedFields(sTableName, lstFieldNames, "TEXT")
End Sub

Public Sub AddDataModelLongTexts(sTableName As String, lstFieldNames As List)
    AddDataModelTypedFields(sTableName, lstFieldNames, "LONGTEXT")
End Sub

Public Sub AddDataModelIntegers(sTableName As String, lstFieldNames As List)
    AddDataModelTypedFields(sTableName, lstFieldNames, "INT")
End Sub

Public Sub AddDataModelDoubles(sTableName As String, lstFieldNames As List)
    AddDataModelTypedFields(sTableName, lstFieldNames, "DOUBLE")
End Sub

Public Sub AddDataModelBlobs(sTableName As String, lstFieldNames As List)
    AddDataModelTypedFields(sTableName, lstFieldNames, "BLOB")
End Sub

Public Sub AddDataModelBooleans(sTableName As String, lstFieldNames As List)
    AddDataModelTypedFields(sTableName, lstFieldNames, "BOOL")
End Sub

Public Sub AddDataModelFiles(sTableName As String, lstFieldNames As List)
    AddDataModelTypedFields(sTableName, lstFieldNames, "FILE")
End Sub

Public Sub AddDataModelDates(sTableName As String, lstFieldNames As List)
    AddDataModelTypedFields(sTableName, lstFieldNames, "DATE")
End Sub

'Register a collection schema returned by SithasoPocketBase.GetDataModels / GetDataModelOfTable.
Public Sub AddDataModelFromPocketBase(sTblName As String, mFields As Map)
    AddDataModel(sTblName, "id", False)
    If mFields.IsInitialized = False Then Return
    Dim lstStrings As List
    lstStrings.Initialize
    Dim lstIntegers As List
    lstIntegers.Initialize
    Dim lstBools As List
    lstBools.Initialize
    Dim lstFiles As List
    lstFiles.Initialize
    For Each sKey As String In mFields.Keys
        Dim sType As String = mFields.Get(sKey)
        Select Case sType
            Case "text", "editor", "email", "url", "date", "select", "relation", "json"
                lstStrings.Add(sKey)
            Case "number"
                lstIntegers.Add(sKey)
            Case "bool"
                lstBools.Add(sKey)
            Case "file"
                lstFiles.Add(sKey)
            Case Else
                lstStrings.Add(sKey)
        End Select
    Next
    If lstStrings.Size > 0 Then AddDataModelStrings(sTblName, lstStrings)
    If lstIntegers.Size > 0 Then AddDataModelIntegers(sTblName, lstIntegers)
    If lstBools.Size > 0 Then AddDataModelBooleans(sTblName, lstBools)
    If lstFiles.Size > 0 Then AddDataModelFiles(sTblName, lstFiles)
End Sub

'Create a shared SithasoPocketBase connection for use with InitializeOnConnection.
Public Sub OpenPocketBase(sUrl As String, bAutoCancellation As Boolean) As SithasoPocketBase
    Dim pbClient As SithasoPocketBase
    pbClient.Initialize(Null, "pb", sUrl, "")
    pbClient.SetAutoCancellation(bAutoCancellation)
    Return pbClient
End Sub

'Return the SERVER_DATE_TIME ResumableSub for callers to Wait For (static modules cannot use Wait For in B4A).
Public Sub PocketBase_DateTime(sUrl As String) As ResumableSub
    Dim pbClient As SithasoPocketBase
    pbClient.Initialize(Null, "pb", sUrl, "")
    Return pbClient.SERVER_DATE_TIME
End Sub
#End Region
