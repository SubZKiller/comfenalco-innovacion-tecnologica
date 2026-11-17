# Guía de Administración y Gestión de Firmas

## Automatización de Certificados - Comfenalco Tolima

Esta guía documenta los procedimientos para el personal administrativo y soporte TI del **Instituto Técnico Augusto E. Medina** para operar, mantener y agregar futuras firmas o áreas académicas sin requerir conocimientos de programación.

---

## 1. Cómo Agregar Nuevos Entrenadores y Firmas a Futuro

Cuando ingrese un nuevo instructor a la sede:
1. Abra la hoja de cálculo y diríjase a la pestaña **`Firmas`**.
2. En la columna **`A`** (debajo de la fila 9, por ejemplo en `A10`), escriba el nombre completo del nuevo entrenador en mayúsculas (exactamente como aparece registrado en la base de datos `BD 2024`).
3. En la celda adyacente de la columna **`B`** (`B10`), inserte la imagen de su firma:
   * **En Google Sheets:** Vaya a `Insertar` > `Imagen` > `Insertar imagen en la celda`.
   * **En Excel Desktop:** Guarde la imagen de la firma en formato PNG con fondo transparente e insértela en la celda.
4. Las fórmulas de la plantilla leen dinámicamente hasta la fila 100 (`Firmas!$A$2:$A$100`), por lo que el nuevo entrenador se vinculará automáticamente.

---

## 2. Cómo Actualizar la Firma del Director Institucional

En caso de cambio en la Dirección del Instituto:
1. Vaya a la pestaña **`Firmas`**.
2. Modifique los campos del cuadro directivo:
   * Celda **`E2`**: Nombre del nuevo Director (por defecto FREDY CASTRO PRADO).
   * Celda **`E3`**: Cargo oficial (ej. *Director I.E.T.D.H.*).
   * Celda **`E4`**: Inserte la imagen de la nueva firma del Director.
3. El certificado en `CERTIALTURAS` (`H34:M37`) tomará automáticamente estos valores sin tocar el código.

---

## 3. Replicabilidad en Otras Áreas Académicas (Inglés, Sistemas, etc.)

El código fue diseñado bajo arquitectura modular con 4 constantes maestras al inicio del módulo VBA (`Modulo_Excel_Outlook_VBA.bas`):

```vba
Public Const HOJA_CERTIFICADO    As String = "CERTIALTURAS"           ' 1. Nombre de la hoja de plantilla
Public Const HOJA_FIRMAS         As String = "Firmas"                 ' 2. Nombre de la hoja de firmas
Public Const RANGO_IMPRESION_PDF As String = "$A$1:$N$46"             ' 3. Rango de celdas del certificado
Public Const PREFIJO_PDF         As String = "Certificado_Alturas_"   ' 4. Prefijo del archivo PDF
```

Para implementar la macro en otra área (por ejemplo, Certificados de Inglés):
1. Copie el módulo `.bas` en el nuevo libro de cálculo.
2. Modifique únicamente las constantes:
   * Cambie `HOJA_CERTIFICADO = "CertIngles"`.
   * Cambie `PREFIJO_PDF = "Certificado_Ingles_"`.
3. Guarde el libro habilitado para macros (`.xlsm`) y asigne el botón interactivo.
