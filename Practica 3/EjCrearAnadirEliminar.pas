(*Se dispone de un archivo que contiene información de empleados de la facultad. Se sabe que el
archivo utiliza la técnica de lista invertida para aprovechamiento de espacio. Es decir las bajas se
realizan apilando registros borrados y las altas reutilizando registros borrados. El registro en la
posición 0 del archivo se usa como cabecera de la pila de registros borrados.
Type
persona= Record
DNI:integer;
nombre: String;
apellido:String;
sueldo: real;
end;
tArchivo = File of persona;
Nota: El valor 0 en el campo DNI significa que no existen registros borrados, y -N indica que el
próximo registro a reutilizar es el N, siendo éste un número relativo de registro válido.
Se solicita implementar los siguientes módulos:
{Crear el Archivo Maestro con un archivo de texto que se recibe como parámetro. Asumir que en el
programa principal sólo está hecho el assign de los archivos. Tenga en cuenta la restricción de
lectura de los campos en los archivos de texto}
Procedure crear(var arch: tArchivo; var info:TEXT);
{Abre el archivo y agrega una persona. La persona se recibe como parámetro y debe utilizar la
política descripta anteriormente para recuperación de espacio}
Procedure agregar (var arch: tArchivo; p: persona);
{Abre el archivo y elimina la persona que tiene el DNI que se recibe como parámetro manteniendo
la política descripta anteriormente. La persona puede no existir}
Procedure eliminar (var arch: tArchivo; DNI: integer);*)


program EjCrearAnadirEliminar;
type
    str30 = string[30];
    profesional = record
        dni: integer;
        sueldo: real;
        nombre: str30;
        apellido: str30;
    end;
    tArchivo = file of profesional;

procedure crear (var arch:tArchivo; var info: text );
var
    p: profesional;
begin
    reset (info);
    rewrite (arch);

    //NO ME TENGO QUE OLVIDAR DE CREAR LA CABECERA --> ahi me voy a ir fijando en lista invertida
    p.dni := 0;
    write (arch, p);
    while (not (eof (info))) do begin
        readln (info, p.dni, p.sueldo, p.nombre);
        readln (info, p.apellido,);
        write (arch, p);
    end;

    close (arch);
    close (info);
end;


procedure Agregar (var arch: tArchivo ; p: profesional);
var
    aux: profesional;
    cabecera: profesional;
begin

    reset(arch);
    read (arch, cabecera);
    if (cabecera <> 0) then begin
        seek (arch, -1 * cabecera.dni); 

    //si el dni esta negativo nos vamos a dar cuenta que el registro esta eliminado, lo marcamos

        read (arch, aux);
        seek (arch, 0);
        write (arch, aux);
        seek (arch, -cabecera.dni) // * (-1)
    end else begin
        seek (arch, filesize(arch));
    end;

    write (arch, p);
    close (arch);

end;


procedure eliminar (var arch: tArchivo ; dni: integer; var bajas: text);
var 
    p: persona;
    c: persona;
begin
    reset (arch);
    reset (bajas);
    p.dni := -1;
    read (arch, c); //leo la cabecera
    while (not (eof (arch)) and (p.dni <> dni)) do begin
        read (arch);
    end;

    if (p.dni = dni) then begin
        seek (arch, filepos(arch) - 1);
        write (arch, c); //spbreescribimos con el contenido de la cabecera
        c.dni:= (filepos(arch) - 1) * (-1); // a la cabecera le pongo el nombre para que p este limpio
        seek (arch, 0);
        write (arch, c); //pisamos la cabecera con el nuevo valor
        //escribir en el archivo de texto en el mismo orden con el qe leemos
        writeln (bajas, p.dni, p.sueldo, p.nombre);
        writeln (bajas, p.apellido);
    end else begin
        writeln ('no fue encontrado');
    end;

    close (arch);
    close (bajas);
end;

begin
end.