(* Realizar un programa que permita crear un archivo conteniendo información de 
nombres de materiales de construcción, el archivo no es ordenado. Efectúe la
declaración de tipos correspondiente y luego realice un programa que permita la
carga del archivo con datos ingresados por el usuario. El nombre del archivo debe
ser proporcionado por el usuario. La carga finaliza al procesar el nombre ‘cemento’
que debe incorporarse al archivo 
*)

program Ejercicio1;
type
    tMaterial =record
        nombre:String;
        end;
    tArchMaterial = file of tMaterial;
var
    material:tMaterial;
    arch:tArchMaterial;
    nomArch:String;
begin
    Write('Nombre del archivo: ');
    ReadLn(nomArch);
    Assign(arch, nomArch);
    Rewrite(arch);
    Write('Nombre del material: ');
    ReadLn(material.nombre);
    while (material.nombre <> 'cemento') do begin
        Write(arch, material);
        Write('Nombre del material: ');
        ReadLn(material.nombre);
    end;
    Write(arch, material);
    Close(arch);
end.
