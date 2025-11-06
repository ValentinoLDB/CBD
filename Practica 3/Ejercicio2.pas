(*Se dispone de un archivo que contiene información de autos en alquiler de una rentadora. Se
sabe que el archivo utiliza la técnica de lista invertida para aprovechamiento de espacio. Es
decir las bajas se realizan apilando registros borrados y las altas reutilizando registros
borrados. El registro en la posición 0 del archivo se usa como cabecera de la pila de registros
borrados.
Type
tVehiculo= Record
codigoVehiculo:integer;
patente: String;
#motor:String;
cantidadPuertas: integer;
precio:real;
descripcion:String
end;
tArchivo = File of tVehiculo;
Nota: El valor ‘0’ en el campo descripción significa que no existen registros borrados, y ‘N’
indica que el próximo registro a reutilizar es el N, siendo éste un número relativo de registro
válido.
Se solicita implementar los siguientes módulos:
{Abre el archivo y agrega un vehículo para alquiler, el mismo se recibe como parámetro y
debe utilizar la política descripta anteriormente para recuperación de espacio}
Procedure agregar (var arch: tArchivo; vehiculo: tVehiculo);
var
Begin
End;
{Abre el archivo y elimina el vehículo que posea el código recibido como parámetro
manteniendo la política descripta anteriormente}
Procedure eliminar (var arch: tArchivo; codigoVehiculo: integer);
var
Begin
End;
*)

program Ejercicio2;
Type
    tVehiculo= Record
        codigoVehiculo: integer;
        patente: String;
        motor: String;
        cantidadPuertas: integer;
        precio: real;
        descripcion: String;
    end;
    tArchivo = File of tVehiculo;

Procedure agregar (var arch: tArchivo; vehiculo: tVehiculo);
var
    cab:tVehiculo;
    posSig,cod:integer;
Begin
    reset(arch);
    read(arch,cab);
    Val(cab.descripcion,posSig,cod);
    if(posSig<>0) then begin
        seek(arch,posSig);
        read(arch,cab);
        seek(arch,0);
        write(arch,cab);
        seek(arch,posSig);
    end
    else
        seek(arch,filesize(arch));
    write(arch,vehiculo);
    close(arch);
End;

Procedure eliminar (var arch: tArchivo; codigoVehiculo: integer);
var
    reg,cab:tVehiculo;
    posSig:integer;
    posSigStr:string[5];
Begin
    reset(arch);
    read(arch,cab);//leo la cabecera
    while((not eof(arch)) and (reg.codigoVehiculo<>codigoVehiculo)) do
        read(arch,reg);
    if(reg.codigoVehiculo = codigoVehiculo) then begin
        posSig:=filepos(arch)-1;//posicion donde estaba
        seek(arch,posSig);//me posiciono
        write(arch,cab);//escribo la cabezera aqui
        Str(posSig,posSigStr);//la posicion la paso a string para poder ponerla en descripcion
        seek(arch,0);//me posiciono en la cabezera
        reg.descripcion:=posSigStr;//pongo el valor en el registro que elimine
        write(arch,reg);//escribo este registro con la proxima posicion a eliminar
    end
    else
        writeln('No se encontro el codigo de vehiculo: ',codigoVehiculo);
    close(arch);
End;

begin
end.