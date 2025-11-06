(*Una cadena de cines de renombre desea administrar la asistencia del público a las
diferentes películas que se exhiben actualmente. Para ello cada cine genera
semanalmente un archivo indicando: código de película, nombre de la película, género,
director, duración, fecha y cantidad de asistentes a la función. Se sabe que la cadena
tiene 20 cines. Escriba las declaraciones necesarias y un procedimiento que reciba los
20 archivos y un String indicando la ruta del archivo maestro y genere el archivo
maestro de la semana a partir de los 20 detalles (cada película deberá aparecer una
vez en el maestro con los datos propios de la película y el total de asistentes que tuvo
durante la semana). Todos los archivos detalles vienen ordenados por código de
película. Tenga en cuenta que en cada detalle la misma película aparecerá tantas
veces como funciones haya dentro de esa semana.
*)

program Ejercicio4;
const
    numA=9999;
    N=20;
type
    pelicula = record
        cod:integer;
        nombre:string[30];
        genero:string[20];
        director:string[40];
        duracion:integer;
        fecha:string[10];//DD-MM-YYYY
        cant:integer;
    end;
    maestro = file of pelicula;
    detalle = file of pelicula;
    detalles = array[1..N] of detalle;
    regDet = array[1..N] of pelicula;

procedure leer(var det:detalle;var dato:pelicula);
begin
    if not eof(det) then
        read(det,dato)
    else
        dato.cod:=numA;
end;

procedure minimo(var det:detalles;var rdet:regDet;var min:pelicula);
var
    posmin,i:integer;
begin
    posmin:=1;
    min:= rdet[posmin];
    for i:=2 to N do begin
        if(rdet[i].cod<min.cod) then begin
            min:=rdet[i];
            posmin:=i;
        end;
    end;
    leer(det[posmin],rdet[posmin]);
end;

procedure crearMaestro(var det:detalles; ruta:string[30]; var mae:maestro);
var
    rdet:regDet;
    i,cant:integer;
    min,peli:pelicula;
begin
    assign(mae,ruta);
    rewrite(mae);
    for i:=1 to N do
        leer(det[i],rdet[i]);
    minimo(det,rdet,min);
    while(min.cod<>numA) do begin
        peli:=min;//tecnicamente de esta forma solo pongo la fecha de la primera funcion que me aparezca, podria generar un tipo distinto sin la fecha de la funcion o lo dejo asi y me dejo de joder
        peli.cant:=0;
        while(min.cod=peli.cod)do begin
            peli.cant:=peli.cant + min.cant;
            minimo(det,rdet,min);
        end;
        write(mae,peli);
    end;
    close(mae);
end;
var
    ruta,nombredet:string[30];
    det:detalles;
    i:integer;
    mae:maestro;
begin
    writeln('indique la ruta del archivo maestro: ');
    readln(ruta);
    for i:=1 to N do begin
        writeln('indique el nombre del detalle: ', i);
        readln(nombredet);
        assign(det[i],nombredet);
        reset(det[i]);
    end;
    crearMaestro(det,ruta,mae);
    for i:=1 to N do
        close(det[i]);
    
end.