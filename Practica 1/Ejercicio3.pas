(*Realizar un programa que permita crear un archivo de texto. El archivo se debe
cargar con la información ingresada mediante teclado. La información a cargar
representa los tipos de dinosaurios que habitaron en Sudamérica. La carga finaliza
al procesar el nombre ‘zzz’ que no debe incorporarse al archivo.*)

//CORREGIR Y FINALIZAR

program Ejercicio3;
    var
        arch:Text;
        dino:String;
    begin
        Assign(arch, 'dinosaurios.txt');
        Rewrite(arch);
        WriteLn('Ingrese el tipo de dinosaurio: ');
        ReadLn(dino);
        while(dino <> 'zzz') do begin
            WriteLn(arch,dino);
            WriteLn('Ingrese el tipo de dinosaurio: ');
            ReadLn(dino);
        end;
    Close(arch);
end.