Option Explicit

Const ForReading = 1

Dim fso
Dim operation
Dim target
Dim entry
Dim folder
Dim textFile

Set fso = CreateObject("Scripting.FileSystemObject")

If WScript.Arguments.Count < 2 Then
    ShowUsage
End If

operation = LCase(WScript.Arguments(0))
target = WScript.Arguments(1)

Select Case operation
    Case "list"
        RequireArgumentCount 2
        If Not fso.FolderExists(target) Then
            Fail "Directory does not exist: " & target
        End If

        Set folder = fso.GetFolder(target)
        For Each entry In folder.SubFolders
            WScript.StdOut.WriteLine "DIR  " & entry.Name
        Next
        For Each entry In folder.Files
            WScript.StdOut.WriteLine "FILE " & entry.Name
        Next

    Case "read"
        RequireArgumentCount 2
        If Not fso.FileExists(target) Then
            Fail "File does not exist: " & target
        End If

        Set textFile = fso.OpenTextFile(target, ForReading, False, -1)
        WScript.StdOut.Write textFile.ReadAll
        textFile.Close

    Case "write"
        RequireArgumentCount 3
        If fso.FileExists(target) Or fso.FolderExists(target) Then
            Fail "Path already exists; write only creates new files: " & target
        End If

        On Error Resume Next
        Set textFile = fso.CreateTextFile(target, False, True)
        CheckError
        textFile.Write WScript.Arguments(2)
        CheckError
        textFile.Close
        CheckError
        On Error GoTo 0

    Case "mkdir"
        RequireArgumentCount 2
        If fso.FileExists(target) Or fso.FolderExists(target) Then
            Fail "Path already exists: " & target
        End If

        On Error Resume Next
        Set folder = fso.CreateFolder(target)
        CheckError
        On Error GoTo 0

    Case Else
        ShowUsage
End Select

Sub RequireArgumentCount(expected)
    If WScript.Arguments.Count <> expected Then
        ShowUsage
    End If
End Sub

Sub CheckError
    If Err.Number <> 0 Then
        Fail Err.Description
    End If
End Sub

Sub Fail(message)
    WScript.StdErr.WriteLine "Error: " & message
    WScript.Quit 1
End Sub

Sub ShowUsage
    WScript.StdErr.WriteLine "Usage: handler.vbs list <directory>"
    WScript.StdErr.WriteLine "       handler.vbs read <file>"
    WScript.StdErr.WriteLine "       handler.vbs write <new-file> <text>"
    WScript.StdErr.WriteLine "       handler.vbs mkdir <new-directory>"
    WScript.Quit 2
End Sub
