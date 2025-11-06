(* Desarrollar un programa que permita la apertura de un archivo de números enteros
no ordenados. La información del archivo corresponde a la cantidad de votantes
de cada ciudad de la Provincia de Buenos Aires en una elección presidencial.
Recorriendo el archivo una única vez, informe por pantalla la cantidad mínima y
máxima de votantes. Además durante el recorrido, el programa deberá listar el
contenido del archivo en pantalla. El nombre del archivo a procesar debe ser
proporcionado por el usuario.*)

program Ejercicio2;
    type
        tArchVotos = file of Integer;
    var
        arch:tArchVotos;
        min, max, num:Integer;
        nombArch:String;
    begin
        min:=32767;
        max:=-1;
        Write('Ingrese el nombre del archivo a procesar');
        ReadLn(nombArch);
        Assign(arch,nombArch);
        Reset(arch);
        while (not Eof(arch)) do begin
            Read(arch,num);
            if(num>max) then
                max:=num;
            if(num<min) then
                min:=num;
            WriteLn(num);
        end;
        WriteLn('numero minimo de votos: ', min);
        WriteLn('numero maximo de votos: ', max);
        Close(arch);
end.