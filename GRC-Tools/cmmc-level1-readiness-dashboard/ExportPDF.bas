Attribute VB_Name = "ExportPDF"
Option Explicit

' Saves the "Executive Summary" tab as a 2-page PDF.
' File name: CMMC L1 Summary - <Client> - <yyyy-mm-dd>.pdf
Public Sub ExportExecutiveSummaryPDF()
    Dim ws As Worksheet
    Dim client As String, badChars As String, i As Integer
    Dim fname As Variant

    Set ws = ThisWorkbook.Worksheets("Executive Summary")

    client = Trim(CStr(ThisWorkbook.Worksheets("Start Here").Range("C6").Value))
    If client = "" Then client = "Client"
    badChars = "\/:*?""<>|"
    For i = 1 To Len(badChars)
        client = Replace(client, Mid(badChars, i, 1), "")
    Next i

    fname = Application.GetSaveAsFilename( _
        InitialFileName:="CMMC L1 Summary - " & client & " - " & Format(Date, "yyyy-mm-dd") & ".pdf", _
        FileFilter:="PDF Files (*.pdf), *.pdf", _
        Title:="Save Executive Summary as PDF")
    If VarType(fname) = vbBoolean Then Exit Sub   ' user pressed Cancel

    Application.Calculate
    ws.ExportAsFixedFormat Type:=xlTypePDF, Filename:=CStr(fname), _
        Quality:=xlQualityStandard, IncludeDocProperties:=False, _
        IgnorePrintAreas:=False, OpenAfterPublish:=True
End Sub