{Se cuenta con un archivo de artículos deportivos a la venta. De cada artículo se almacena: nro de
artículo, descripción, color, talle, stock disponible y precio del producto. Se reciben por teclado los
nros de artículos a eliminar, ya que no se fabricarán más. Se deberá realizar la baja lógica de los
artículos correspondientes. Además, se requiere listar en un archivo de texto todos los artículos
eliminados, para ello debe almacenar toda la información del artículo eliminado en el archivo de
texto. (No debe recorrer nuevamente el archivo maestro, deberá hacerlo en simultáneo).
Escriba el programa principal con la declaración de tipos necesaria y realice un proceso que
reciba el archivo maestro y actualice el archivo maestro a partir de los códigos de artículos a
borrar. El archivo maestro se encuentra ordenado por el código de artículo.
6. Modificar el programa del ejercicio anterior (ejercicio 5) agregándole opciones para:
a. Efectivizar las bajas compactando el archivo. Para esto debe copiar el archivo sin
los registros borrados lógicamente, eliminar el archivo viejo y renombrar el nuevo
con el nombre original.
}

program Ejercicio5y6;
const
    fin=99999;
    numA=999999;
type
    articulo = record
        nro: integer;
        descripcion: string[60];
        color: string[10];
        talle: integer;
        stock: integer;
        precio: real;
    end;
    articulos= file of articulo;
procedure leer(var a:articulo;var dato:articulo);
begin
    if not eof(a) then
        read(a,dato)
    else
        dato.nro:=numA;
end;

procedure BajasLogicas(var a: articulos;var txt:text);
var
    nroX: integer;
    reg: articulo;
begin
    reset(a);
    rewrite(txt);
    writeln('Escriba el nro de articulo a eliminar');
    readln(nroX);
    while(nroX<>fin) do begin
        leer(a,reg);
        while((reg.nro<>numA) and (reg.nro<nroX)) do
            leer(a,reg);
        if(reg.nro=nroX) then begin
            writeln(txt,reg.nro,reg.descripcion);
            writeln(txt,reg.color);
            writeln(txt,reg.talle,reg.stock,reg.precio);
            reg.nro:= (-1) * reg.nro;
            seek(a,filepos(a)-1);
            write(a,reg);
        end
        else
            writeln('No se encontro el nro de articulo');
        seek(a,0);
        writeln('Escriba el nro de articulo a eliminar');
        readln(nroX);
    end;
    close(txt);
    close(a);
end;
procedure compactar(var a:articulos;var aNew:articulos);
var
    reg:articulo;
begin
    reset(a);
    rewrite(aNew);
    leer(a,reg);
    while((reg.nro<>numA)) do begin
        if(not(reg.nro<0)) then
            write(aNew,reg);
        leer(a,reg);
    end;
    close(a);
    close(aNew);
end;
var
    txt:text;
    a,aNew:articulos;
    o:byte;
    nombTXT,nombBIN:string[50];
begin
    writeln('ingrese el nombre del archivo binario: ');
    readln(nombBIN);
    assign(a,nombBIN);
    writeln('1 para dar de baja articulos');
    writeln('2 para compactar el archivo');
    writeln('3 para salir');
    repeat
        writeln('opcion: ');
        readln(o);
        case o of
            1:begin
                writeln('ingrese la locacion del archivo de texto');
                readln(nombTXT);
                assign(txt,nombTXT);
                BajasLogicas(a,txt);
            end;
            2:begin
                assign(aNew,'blabla');
                compactar(a,aNew);
                erase(a);
                rename(aNew,nombBIN);
            end;
        end;

    until o = 3;
    

end.
