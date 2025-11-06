(*Se cuenta con un archivo que almacena información sobre especies de plantas originarias de
Europa, de cada especie se almacena: código especie, nombre vulgar, nombre científico, altura
promedio, descripción y zona geográfica. El archivo no está ordenado por ningún criterio.
Realice un programa que elimine especies de plantas trepadoras. Para ello se recibe por
teclado los códigos de especies a eliminar.
a. Implemente una alternativa para borrar especies, que inicialmente marque los
registros a borrar y posteriormente compacte el archivo, creando un nuevo archivo
sin los registros eliminados.
b. Implemente otra alternativa donde para quitar los registros se deberá copiar el
último registro del archivo en la posición del registro a borrar y luego eliminar del
archivo el último registro de forma tal de evitar registros duplicados.
Nota: Las bajas deben finalizar al recibir el código 100000*)

program Ejercicio1;
const 
    fin = 100000;

type
    str30 = string[30];
    str60 = string[60];
    especie = record
        cod: integer;
        nombVul: str30;
        nombCien: str30;
        alt: real;
        desc: str60;
        zon: str30;
    end;
    especies = file of especie;

procedure bajasConNuevoArchivo(var a:especies;aNew:especies);
var
    codX:integer;
    reg:especie;
begin
    reset(a);
    writeln('Introduzca el codigo de la especie a eliminar: ');
    read(codX);
    while(codX<>fin) do begin
        while((not eof(a)) and (reg.cod <> codX)) do 
            read(a,reg);
        if(reg.cod = codX) then begin
            reg.cod:= -codX;
            seek(a,filepos(a)-1);
            write(a,reg);
        end
        else
            writeln('No se halló la especie con codigo: ',codX);
        seek(a,0);
        writeln('Introduzca el codigo de la especie a eliminar: ');
        read(codX);
    end;
    rewrite(aNew);
    while(not eof(a)) do begin
        read(a,reg);
        if(not (reg.cod<0)) then
            write(aNew,reg);    
    end;    
    close(aNew);
    close(a);
end;

procedure bajasConTruncamiento(var a:especies);
var
    posElim,codX:integer;
    reg:especie;
begin
    reset(a);
    writeln('Introduzca el codigo de la especie a eliminar: ');
    read(codX);
    while(codX<>fin) do begin
        while(not eof(a) and reg.cod <> codX) do
            read(a,reg);
        if(reg.cod=codX) then begin
            posElim:=filepos(a)-1;
            seek(a,filesize(a)-1);
            read(a,reg);
            seek(a,posElim);
            write(a,reg);
            seek(a,filesize(a)-1);
            truncate(a);
        end
        else
            writeln('No se halló la especie con codigo: ',codX);
        seek(a,0);
        writeln('Introduzca el codigo de la especie a eliminar: ');
        read(codX);
    end;
    close(a);
end;
var
    a, aNew: especies;
    o: byte;
begin
    assign(a,'blabla');
    assign(aNew,'bleble');
    writeln('Escriba 1 para realizar bajas con nuevo archivo');
    writeln('Escriba 2 para realizar bajas con truncamiento');
    writeln('Escriba 0 para salir');

    repeat
        write('Opcion: ');
        readln(o);
        case o of
            1: bajasConNuevoArchivo(a, aNew);
            2: bajasConTruncamiento(a);
        end;
    until o = 0;
end.