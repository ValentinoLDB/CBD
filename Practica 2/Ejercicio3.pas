(*Una zapatería cuenta con 20 locales de ventas. Cada local de ventas envía un listado
con los calzados vendidos indicando: código de calzado, número y cantidad vendida
del mismo.
El archivo maestro almacena la información de cada uno de los calzados que se
venden, para ello se registra el código de calzado, número, descripción, precio unitario,
color, el stock de cada producto y el stock mínimo.
Escriba el programa principal con la declaración de tipos necesaria y realice un
proceso que reciba los 20 detalles y actualice el archivo maestro con la información
proveniente de los archivos detalle. Tanto el maestro como los detalles se encuentran
ordenados por el código de calzado y el número.
Además, se deberá informar qué calzados no tuvieron ventas y cuáles quedaron por
debajo del stock mínimo. Los calzados sin ventas se informan por pantalla, mientras
que los calzados que quedaron por debajo del stock mínimo se deben informar en un
archivo de texto llamado calzadosinstock.txt.
Nota: tenga en cuenta que no se realizan ventas si no se posee stock.
*)

program Ejercicio3;

const
    N=20;
    numA=99999;
type
    calzado= record
        cod:string[4];
        numero:integer;
        descripcion:string[40];
        pu:real;
        color:string;
        stock:integer;
        stockMin:integer;
    end;
    calzadoVend= record
        cod:string[4];
        numero:integer;
        cantVend:integer;
    end;
    maestro = file of calzado;
    detalle = file of calzadoVend;
    vectorDetalle = array[1..N] of detalle;
    vectorRD = array[1..N] of calzadoVend;

procedure leer(var det:detalle;var regDet:calzadoVend);
begin
    if not eof(det) then
        read(det,regDet)
    else
        regDet.cod:=numA;
end;

procedure minimo(var det:vectorDetalle;var regsDet:vectorRD;var min:calzadoVend);
var
    posMin,i:integer;
begin
    posMin:=1;
    min:=regsDet[posMin];
    for i:= 2 to N do begin
        if((regsDet[i].cod<min.cod) or ((regsDet[i].cod=min.cod) and (regsDet[i].numero<min.numero))) then begin
            posMin:=i;
            min:=regsDet[i];
        end;
    end;
    leer(det[posMin],regsDet[posMin]);
end;

procedure actualizarMaestro(var mae:maestro; var det:vectorDetalle; var txt:text);
var
    regsDet: vectorRD;
    min: calzadoVend;
    regM: calzado;
    Ventas, i: integer;
begin
    for i := 1 to N do
        leer(det[i], regsDet[i]);
    minimo(det, regsDet, min);
    while (min.cod <> numA) do
    begin
        read(mae, regM);
        while (regM.cod < min.cod) or ((regM.cod = min.cod) and (regM.numero < min.numero)) do
        begin
            writeln('El calzado con codigo: ', regM.cod, ' y numero: ', regM.numero, ' no tuvo ventas');
            read(mae, regM);
        end;
        Ventas := 0;
        while (regM.cod = min.cod) and (regM.numero = min.numero) do
        begin
            Ventas := Ventas + min.cantVend;
            minimo(det, regsDet, min);
        end;
        regM.stock := regM.stock - Ventas;
        if regM.stock < regM.stockMin then
            writeln(txt, regM.numero, ' ', regM.cod);
        seek(mae, filepos(mae)-1);
        write(mae, regM);
    end;
end;


var
    mae:maestro;
    det:vectorDetalle;
    txt:text;
    i:integer;
begin
    assign(txt,'calzadosinstock.txt');
    rewrite(txt);
    assign(mae,'Maestro');
    reset(mae);
    for i:= 1 to N do begin
        assign(det[i],'Detalle'+ i);
        reset(det[i]);
    end;

    actualizarMaestro(mae,det,txt);

    for i:=1 to N do begin
        close(det[i]);
    end;
    close(mae);
    close(txt);
end.