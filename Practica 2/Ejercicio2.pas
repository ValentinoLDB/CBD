(*Se necesita contabilizar los CD vendidos por una discográfica. Para ello se dispone de
un archivo con la siguiente información: código de autor, nombre del autor, nombre
disco, género y la cantidad vendida de ese CD. Realizar un programa que muestre un
listado como el que se detalla a continuación. Dicho listado debe ser mostrado en
pantalla y además listado en un archivo de texto. En el archivo de texto se debe listar
nombre del disco, nombre del autor y cantidad vendida. El archivo origen está
ordenado por código de autor, género y nombre disco.
Autor: _____
Género: ----------
Nombre Disco: ---------- cantidad vendida: ------------
Nombre Disco: ---------- cantidad vendida: ------------
Total Género:
Género:----------
Nombre Disco: ---------- cantidad vendida: ------------
…….
Total Autor:
Total Discográfica:*)

program Ejercicio2;
const
    valorA = 9999;
type
    CD = record
        cod: string[20];
        nombreAutor: string[20];
        nombreDisco: string[20];
        genero: string[20];
        cantVent: integer;
    end;
    tarchivo = file of CD;
var
    arch: tarchivo;
    txt: text;
    totDisc,totAutor,totGen: integer;
    reg: CD;
    actAut,actGen:string[20];

procedure leer(var arch: tarchivo; var reg: CD);
    begin
        if not eof(arch) then
            read(arch,reg)
        else
            reg.nombreAutor:= valorA;
    end;
begin
    assign(arch,'discografica');
    assign(txt,'disco.txt');
    reset(arch);
    rewrite(txt);
    writeln('Discografica');
    totDisc:=0;
    leer(arch,reg);
    while(reg.nombreAutor<>valorA) do begin
        writeln('Autor: ',reg.nombreAutor);
        actAut:=reg.nombreAutor;
        totAutor:=0;
        while(reg.nombreAutor=actAut) do begin
            writeln('Genero: ',reg.genero);
            actGen:=reg.genero;
            totGen:=0;
            while((reg.genero=actGen) and (reg.nombreAutor=actAut)) do begin
                writeln('Nombre Disco: ',reg.nombreDisco,'cantidad vendida',reg.cantVent);
                totGen:=totGen + reg.cantVent;
                writeln(txt,reg.nombreDisco);
                writeln(txt,reg.nombreAutor);
                writeln(txt,reg.cantVent);
                leer(arch,reg);
            end;
            writeln('Total genero: ',totGen);
            totAutor:=totAutor + totGen;
        end;
        writeln('Total autor: ',totAutor);
        totDisc:=totDisc + totAutor;
    end;
    writeln('Total Discográfica: ',totDisc);
    close(arch);
    close(txt);
end.