Attribute VB_Name = "Scassa_Module"
Sub Scassa()

Dim g As Path
Dim e As Element
Dim el As Element

Dim L As Layer
Dim drw As Drawing


' Dim eg As Element

Set drw = App.ActiveDrawing
If drw Is Nothing Then
    Exit Sub
End If

For Each L In drw.Layers

    If L.Name = "TESTO" Then
      
        
        
       For Each g In L.Geometries
       
       
   
         
           
          

           Set el = Nothing
           
           For Each e In g.Elements
              
              If e.IsArc Then
                ' Debug.Print "E' un arco"
              
              Else
               '  Debug.Print "E' un linea"
                 If el Is Nothing Then
                   Set el = e
                   
                 Else
                  Set el = GetLongerElem(el, e)
                  
                 End If
              End If
           Next e
           ' faccio una parallela alla linea più lunga
            
              CreaParallelaLinea el, 7.5
        
        
         Next g
     
    End If

Next L

End Sub



Function GetLongerElem(e1 As Element, e2 As Element) As Element
  
  If e1.Length > e2.Length Then
 Set GetLongerElem = e1
  Else
   Set GetLongerElem = e2
  
  End If
  
End Function



Sub CreaParallelaLinea(ByVal Elem As Element, ByVal Offset As Double)

    Dim L As Element
    Dim asola As Path
    



    Set L = Elem

    Dim x1 As Double, y1 As Double
    Dim x2 As Double, y2 As Double

    x1 = L.StartXL
    y1 = L.StartYL

    x2 = L.EndXL
    y2 = L.EndYL

    Dim vx As Double, vy As Double
    Dim lung As Double

    vx = x2 - x1
    vy = y2 - y1

    lung = Sqr(vx * vx + vy * vy)

    If lung = 0 Then Exit Sub

    ' Normale unitaria
    Dim nx As Double, ny As Double

    nx = -vy / lung
    ny = vx / lung

    ' Nuovi punti
    Dim x1n As Double, y1n As Double
    Dim x2n As Double, y2n As Double

    x1n = x1 + nx * Offset
    y1n = y1 + ny * Offset

    x2n = x2 + nx * Offset
    y2n = y2 + ny * Offset

    ' Crea la nuova linea
    Set asola = App.ActiveDrawing.Create2DLine(x1n, y1n, x2n, y2n)
    asola.Attribute("LegnoDime") = "asola14"
    

End Sub




