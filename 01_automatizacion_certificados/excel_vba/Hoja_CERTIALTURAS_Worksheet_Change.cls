VERSION 1.0 CLASS
BEGIN
  MultiUse = -1  'True
END
Attribute VB_Name = "Hoja1"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = True
' =========================================================================================
' EVENTO DE HOJA: Worksheet_Change
' UBICACIÓN: Módulo de objeto de la hoja del certificado (ej. "CERTIALTURAS")
'
' FUNCIÓN:
' Detecta de forma instantánea cuando el usuario modifica o digita un nuevo número de
' consecutivo en la celda P2, ejecutando la actualización automática de firmas dinámicas.
' =========================================================================================

Private Sub Worksheet_Change(ByVal Target As Range)
    ' Monitorear exclusivamente modificaciones en la celda P2 (Consecutivo)
    If Not Intersect(Target, Range("P2")) Is Nothing Then
        Application.EnableEvents = False
        On Error Resume Next
        
        ' Invocar la rutina de actualización de firmas en el módulo estándar
        Application.Run "ActualizarFirmasCertificado"
        
        On Error GoTo 0
        Application.EnableEvents = True
    End If
End Sub
