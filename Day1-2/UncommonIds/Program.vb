Imports System
Imports System.IO

Module Program
    Sub Main(args As String())
        Try
            Using reader As New StreamReader("ids_data.txt")
                
                Dim text As String = reader.ReadToEnd()
                
                Dim nums = From line In text.Split(new String() {Environment.NewLine}, StringSplitOptions.RemoveEmptyEntries)
                            Let num = Convert.toInt32(line)
                            Select num
                
                For Each num In nums
                    Console.WriteLine(num)
                Next
            End Using
        Catch e As IOException
            Console.WriteLine($"Read Failed: {e}")
        End Try
    End Sub
End Module
