(* Ej4: Crear un procedimiento que reciba como parámetro el archivo del punto 2, y
genere un archivo de texto con el contenido del mismo*)

(* Ej2: Desarrollar un programa que permita la apertura de un archivo de números enteros
no ordenados. La información del archivo corresponde a la cantidad de votantes
de cada ciudad de la Provincia de Buenos Aires en una elección presidencial.
Recorriendo el archivo una única vez, informe por pantalla la cantidad mínima y
máxima de votantes. Además durante el recorrido, el programa deberá listar el
contenido del archivo en pantalla. El nombre del archivo a procesar debe ser
proporcionado por el usuario.*)

program Ejercicio4;
    type
        tarchEnteros = file of Integer;
    var
        archEnteros: tarchEnteros;
        archTexto: Text;
        nombreArchEnteros, nombreArchTexto: String;
        num: Integer;
    Procedure BinarioATexto (var archEnteros: tarchEnteros);
        begin
            nombreArchTexto := Concat(nombreArchEnteros, '.txt');
            Assign(archTexto, nombreArchTexto);
            Rewrite(archTexto);
            while (not Eof(archEnteros)) do begin
                Read(archEnteros, num);
                //Writeln('num leido: ',num);
                Write(archTexto, num, ' ');
            end;
        end;
    begin
        Writeln('Ingrese el nombre del archivo a procesar');
        Readln(nombreArchEnteros);
        Assign(archEnteros, nombreArchEnteros);
        Reset(archEnteros);
        BinarioATexto(archEnteros);
        Close(archEnteros);
        Close(archTexto);
    end.