Imports System
Imports System.IO

Module Program
    Sub Main(args As String())
        Try
            Using reader As New StreamReader("ids_data.txt")
                
                Dim text As String = reader.ReadToEnd()
                
                Dim ids = From line In text.Split(new String() {Environment.NewLine}, StringSplitOptions.RemoveEmptyEntries)
                           Let num = Convert.toInt32(line)
                           Group By num
                               Into occurenceNumber = Count()
                           Order By occurenceNumber Ascending
                           Take 3
                           Select num
                        
                Dim product = ids.Aggregate(1, Function(current, id) current*id)

                Console.WriteLine($"The product is: {product}")
            End Using
        Catch e As IOException
            Console.WriteLine($"Read Failed: {e}")
        End Try
    End Sub
End Module
