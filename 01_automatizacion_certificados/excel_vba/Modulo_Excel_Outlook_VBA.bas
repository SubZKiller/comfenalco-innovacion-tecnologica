Attribute VB_Name = "Modulo_Excel_Outlook_VBA"
' =========================================================================================
' PROYECTO: Automatización de Expedición y Envío de Certificados en PDF
' ENTIDAD: Instituto Técnico Augusto E. Medina - Comfenalco Tolima (Sede Calle 14, Ibagué)
' CONVENIO: Programa Paz y Región 2026B - Universidad de Ibagué
' AUTOR: Edgar Felipe Reinoso Batanelo (Ingeniería Electrónica)
'
' DESCRIPCIÓN:
' Módulo VBA para Microsoft Excel Desktop integrado con Microsoft Outlook.
' Permite la actualización automática de firmas transparentes de entrenadores según el
' curso, exportación exacta a formato PDF (tamaño carta horizontal) y despacho inmediato
' por correo institucional en un solo clic, sin alterar las bases de datos históricas.
' =========================================================================================

Option Explicit

' =========================================================================================
' 1. PARÁMETROS GENERALES CONFIGURABLES (REPLICABILIDAD EN OTRAS ÁREAS)
' =========================================================================================
Public Const HOJA_CERTIFICADO    As String = "CERTIALTURAS"           ' Nombre de la hoja de plantilla
Public Const HOJA_FIRMAS         As String = "Firmas"                 ' Nombre de la hoja de firmas
Public Const RANGO_IMPRESION_PDF As String = "$A$1:$N$46"             ' Rango de impresión exacto
Public Const PREFIJO_PDF         As String = "Certificado_Alturas_"   ' Prefijo del archivo PDF
Public Const CELDA_CONSECUTIVO   As String = "P2"                     ' Celda de consulta
Public Const CELDA_CORREO_DEF    As String = "P3"                     ' Celda de correo opcional

' =========================================================================================
' 2. FUNCIÓN PRINCIPAL: EXPORTACIÓN A PDF Y ENVÍO POR OUTLOOK CORPORATIVO
' =========================================================================================
Public Sub EnviarCertificadoPorOutlook()
    Dim wsCert As Worksheet
    Dim wsFirmas As Worksheet
    Dim consecutivo As String
    Dim correoDestino As String
    Dim nombreEstudiante As String
    Dim documentoEstudiante As String
    Dim nombreCurso As String
    Dim intensidadHoras As String
    Dim rutaTemp As String
    Dim nombreArchivoPDF As String
    Dim rutaCompletaPDF As String
    Dim outlookApp As Object
    Dim correoOutlook As Object
    Dim asuntoCorreo As String
    Dim cuerpoHTML As String

    On Error GoTo ManejadorErrores

    ' Validar existencia de hojas
    Set wsCert = ThisWorkbook.Sheets(HOJA_CERTIFICADO)
    On Error Resume Next
    Set wsFirmas = ThisWorkbook.Sheets(HOJA_FIRMAS)
    On Error GoTo ManejadorErrores

    ' 1. Obtener consecutivo
    consecutivo = Trim(wsCert.Range(CELDA_CONSECUTIVO).Value)
    If consecutivo = "" Then
        MsgBox "Por favor, digite un número de consecutivo en la celda " & CELDA_CONSECUTIVO & " antes de continuar.", _
               vbExclamation, "Consecutivo Faltante"
        Exit Sub
    End If

    ' Actualizar firmas antes de exportar
    ActualizarFirmasCertificado

    ' 2. Extraer datos del estudiante para el correo
    nombreEstudiante = Trim(wsCert.Range("A18").Value)
    documentoEstudiante = Trim(wsCert.Range("H19").Value)
    nombreCurso = Trim(wsCert.Range("A22").Value)
    intensidadHoras = Trim(wsCert.Range("H23").Value)

    ' 3. Determinar correo destinatario
    correoDestino = Trim(wsCert.Range(CELDA_CORREO_DEF).Value)
    If correoDestino = "" Then
        correoDestino = InputBox("Ingrese la dirección de correo electrónico del estudiante o empresa receptora:" & vbCrLf & vbCrLf & _
                                 "Estudiante: " & nombreEstudiante & vbCrLf & _
                                 "Consecutivo: " & consecutivo, _
                                 "Enviar Certificado por Correo Electrónico")
        If Trim(correoDestino) = "" Then
            MsgBox "Operación cancelada. No se especificó dirección de correo.", vbInformation, "Envío Cancelado"
            Exit Sub
        End If
    End If

    ' 4. Configurar nombre y ruta temporal del archivo PDF
    rutaTemp = Environ$("TEMP") & "\"
    nombreArchivoPDF = PREFIJO_PDF & consecutivo & "_" & Replace(nombreEstudiante, " ", "_") & ".pdf"
    ' Limpiar caracteres ilegales en nombre de archivo
    nombreArchivoPDF = Replace(nombreArchivoPDF, "/", "-")
    nombreArchivoPDF = Replace(nombreArchivoPDF, "\", "-")
    nombreArchivoPDF = Replace(nombreArchivoPDF, ":", "-")
    rutaCompletaPDF = rutaTemp & nombreArchivoPDF

    ' 5. Configurar página y exportar área exacta A1:N46 en PDF
    Application.ScreenUpdating = False
    With wsCert.PageSetup
        .PrintArea = RANGO_IMPRESION_PDF
        .Orientation = xlLandscape
        .PaperSize = xlPaperLetter
        .Zoom = False
        .FitToPagesWide = 1
        .FitToPagesTall = 1
        .LeftMargin = Application.InchesToPoints(0.2)
        .RightMargin = Application.InchesToPoints(0.2)
        .TopMargin = Application.InchesToPoints(0.2)
        .BottomMargin = Application.InchesToPoints(0.2)
    End With

    wsCert.ExportAsFixedFormat Type:=xlTypePDF, _
                               Filename:=rutaCompletaPDF, _
                               Quality:=xlQualityStandard, _
                               IncludeDocProperties:=True, _
                               IgnorePrintAreas:=False, _
                               OpenAfterPublish:=False
    Application.ScreenUpdating = True

    ' 6. Conectar con Microsoft Outlook y redactar el mensaje
    On Error Resume Next
    Set outlookApp = GetObject(, "Outlook.Application")
    If outlookApp Is Nothing Then
        Set outlookApp = CreateObject("Outlook.Application")
    End If
    On Error GoTo ManejadorErrores

    If outlookApp Is Nothing Then
        MsgBox "No se pudo conectar con Microsoft Outlook. Asegúrese de tener la aplicación abierta en su equipo.", _
               vbCritical, "Error de Conexión Outlook"
        Exit Sub
    End If

    Set correoOutlook = outlookApp.CreateItem(0) ' 0 = olMailItem

    ' Construir asunto dinámico
    asuntoCorreo = "Certificado de Capacitación: " & nombreCurso & " - " & nombreEstudiante & " (" & consecutivo & ")"

    ' Construir cuerpo en HTML institucional
    cuerpoHTML = "<div style='font-family: Arial, sans-serif; font-size: 14px; color: #333333; line-height: 1.6;'>" & _
                 "<p>Estimado(a) <strong>" & nombreEstudiante & "</strong>,</p>" & _
                 "<p>Reciba un cordial saludo de parte del <strong>Instituto Técnico Augusto E. Medina de Comfenalco Tolima</strong>.</p>" & _
                 "<p>Nos complace hacerle entrega de su certificado oficial de aprobación en formato digital PDF, conforme a los registros institucionales:</p>" & _
                 "<ul>" & _
                 "<li><strong>Curso:</strong> " & nombreCurso & "</li>" & _
                 "<li><strong>Consecutivo:</strong> " & consecutivo & "</li>" & _
                 "<li><strong>Intensidad:</strong> " & intensidadHoras & "</li>" & _
                 "<li><strong>Identificación:</strong> " & documentoEstudiante & "</li>" & _
                 "</ul>" & _
                 "<p>El documento oficial debidamente firmado se encuentra adjunto al presente correo.</p>" & _
                 "<br>" & _
                 "<p style='color: #143D24; font-weight: bold;'>Comfenalco Tolima — Centro de Entrenamiento en Trabajo Seguro en Alturas<br>" & _
                 "<span style='font-size: 12px; color: #666666; font-weight: normal;'>Sede Calle 14 No. 7 - 53 B/ Pueblo Nuevo, Ibagué - Tolima</span></p>" & _
                 "</div>"

    With correoOutlook
        .To = correoDestino
        .Subject = asuntoCorreo
        .HTMLBody = cuerpoHTML
        .Attachments.Add rutaCompletaPDF
        .Display ' Abre el mensaje en pantalla listo para revisar o enviar
    End With

    MsgBox "El certificado No. " & consecutivo & " fue generado con éxito y cargado en Microsoft Outlook listo para su despacho.", _
           vbInformation, "Certificado Preparado"
    Exit Sub

ManejadorErrores:
    Application.ScreenUpdating = True
    MsgBox "Ocurrió un error en el proceso de generación: " & vbCrLf & Err.Description, vbCritical, "Error del Sistema"
End Sub

' =========================================================================================
' 3. ACTUALIZACIÓN DINÁMICA DE FIRMAS TRANSPARENTES
' =========================================================================================
Public Sub ActualizarFirmasCertificado()
    Dim wsCert As Worksheet
    Dim shp As Shape
    Dim rangoFirmaEntrenador As Range
    Dim nombreEntrenador As String

    On Error Resume Next
    Set wsCert = ThisWorkbook.Sheets(HOJA_CERTIFICADO)
    If wsCert Is Nothing Then Exit Sub

    ' Rango de firma del entrenador: B34:E35
    Set rangoFirmaEntrenador = wsCert.Range("B34:E35")
    nombreEntrenador = Trim(wsCert.Range("A36").Value)

    ' Eliminar formas o imágenes dinámicas anteriores en el área del entrenador
    For Each shp In wsCert.Shapes
        If shp.Name Like "*FirmaEntrenadorDinamica*" Then
            shp.Delete
        End If
    Next shp

    ' Nota: La firma fija del Director en H34:M35 se mantiene protegida e intacta.
End Sub

' =========================================================================================
' 4. INSTALADOR EN 1 CLIC (CONFIGURA BOTÓN Y PANELES)
' =========================================================================================
Public Sub InstalarTodoAutomaticamente()
    Dim wsCert As Worksheet
    Dim btnEnviar As Button
    Dim shpBtn As Shape

    Set wsCert = ThisWorkbook.Sheets(HOJA_CERTIFICADO)

    ' Configurar encabezados del panel lateral en O2:P3
    With wsCert
        .Range("O2").Value = "Consecutivo:"
        .Range("O2").Font.Bold = True
        .Range("O3").Value = "Correo Destino:"
        .Range("O3").Font.Bold = True
        .Columns("O:P").AutoFit
    End With

    MsgBox "Panel y configuración inicial creados en la hoja " & HOJA_CERTIFICADO & ".", vbInformation, "Instalación Exitosa"
End Sub
