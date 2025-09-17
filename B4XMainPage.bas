B4A=true
Group=Default Group
ModulesStructureVersion=1
Type=Class
Version=9.85
@EndOfDesignText@
#Region Shared Files
#CustomBuildAction: folders ready, %WINDIR%\System32\Robocopy.exe,"..\..\Shared Files" "..\Files"
'Ctrl + click to sync files: ide://run?file=%WINDIR%\System32\Robocopy.exe&args=..\..\Shared+Files&args=..\Files&FilesSync=True
#End Region

'Ctrl + click to export as zip: ide://run?File=%B4X%\Zipper.jar&Args=%PROJECT_NAME%.zip

Sub Class_Globals
	Private Root As B4XView
	Private xui As XUI
	
	'https://www.b4x.com/android/forum/threads/sqlcipher-version-4-10-0.168668/
	'==========remember to add ADDITIONAL JARS to main page===============
'	#AdditionalJar: sqlite-2.4.0.aar
'	#AdditionalJar: sqlcipher-android-4.10.0.aar
	'=================================================================
	
	Dim sql As SQLCipherB4A
	Dim DBName As String = "cipher.db"
	Dim DBPassword As String = "123456"
End Sub

Public Sub Initialize
	B4XPages.GetManager.LogEvents = True
End Sub

'This event will be called once, before the page becomes visible.
Private Sub B4XPage_Created (Root1 As B4XView)
	Root = Root1
	Root.LoadLayout("MainPage")
	
	If File.Exists(xui.DefaultFolder,DBName) = False Then
		File.Copy(File.DirAssets,DBName,xui.DefaultFolder,DBName)
		Log("DB Copied")
	Else
		Log("DB Exist")
	End If
	
	Sleep(1000)
	
	If sql.IsInitialized = False Then
		sql.Initialize(xui.DefaultFolder,DBName,True,DBPassword)

		Log("DB Started")
	Else
		Log("DB Running")
	End If
End Sub

'You can see the list of page related events in the B4XPagesManager object. The event name is B4XPage.

Private Sub Button1_Click
	Dim res As ResultSet
	res = sql.ExecQuery("Select * from tblCipher")
	
	
	Do While res.NextRow
		Log(res.GetString("name"))
	Loop
	

End Sub