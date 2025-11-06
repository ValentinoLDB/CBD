(*Se debe realizar un programa que permita la
creación de un archivo conteniendo razas vacunas o
la apertura de uno existente para ver su contenido en
pantalla o actualizarlo (altas, bajas o modificaciones
de registros).
Se detallarán los procedimientos que realizan altas y
bajas de razas.
Las bajas se realizan ‘apilando’ registros borrados y las
altas reutilizando registros borrados. El registro 0 se usa
como cabecera de la pila de registros borrados.
Si el registro cabecera tiene valor -1 implica que no
hay registros borrados, en cambio si tiene valor n, n un
número de registro válido del archivo, implica que el
próximo registro a reutilizar es el n.
*)

program AltasYBajas;

type
    tRaza = string[50];
    tArchRaza = file of tRaza;

procedure AltaRaza(var a: tArchRaza);
var
    r: tRaza;
    sLibre: string;
    nLibre, cod: integer;
begin
    reset(a);
    read(a, sLibre); // lee la cabecera
    val(sLibre, nLibre, cod); // convierte de string a integer
    if (nLibre = -1) then
        seek(a, filesize(a))
    else
    begin
        seek(a, nLibre);
        read(a, sLibre); // lee la posición a reutilizar
        seek(a, 0);
        write(a, sLibre); // actualiza la cabecera
        seek(a, nLibre);
    end;
    writeln('Raza Vacuna: ');
    readln(r); // lee la raza de teclado
    write(a, r); // guarda la raza
    close(a);
end;

procedure BajaRaza(var a: tArchRaza);
var
    r, rb, sLibre: tRaza;
    nLibre: integer;
begin
    reset(a);
    write('Nombre de la raza a dar de baja: ');
    readln(rb); // raza a eliminar
    read(a, sLibre); // lee la cabecera
    r := 'zzz';
    while (not eof(a)) and (r <> rb) do
        read(a, r); // busca
    if (r = rb) then
    begin
        nLibre := filepos(a) - 1;
        seek(a, nLibre);
        write(a, sLibre); // grabamos el contenido de la cabecera
        str(nLibre, sLibre); // convierte de integer a string
        seek(a, 0);
        write(a, sLibre); // se actualiza la cabecera
    end
    else
    begin
        writeln;
        writeln('No existe la raza.');
        write('Oprima Enter para continuar...');
        readln;
    end;
    close(a);
end;

begin
end.