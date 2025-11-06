(*Se cuenta con un archivo maestro donde figuran todos los
productos que maneja una zapatería. De cada producto se
almacena: código, descripción, precio y stock.
Diariamente se genera un archivo detalle con las ventas del
día, se almacena código de producto y cantidad vendida.
Al finalizar el día se debe actualizar el stock de los productos
vendidos en el archivo maestro.
Tanto el archivo maestro como el detalle se encuentran
ordenados por código de producto*)

program MaestroDetalle;
type
    str4 = string[4];
    producto = record
        cod: str4;
        descripcion: string[30];
        pu: real;
        stock: integer;
    end;
    venta_prod = record
        cod: str4;
        cant_vendida: integer;
    end;
    detalle = file of venta_prod;
    maestro = file of producto; 


var
    mae: maestro;
    regm: producto;
    det: detalle;
    regd: venta_prod;
    total: integer;
    aux: str4;

procedure leer(var archivo: detalle; var dato: venta_prod);
begin
    if not EOF(archivo) then
        read(archivo, dato)
    else
        dato.cod := valoralto;
end;

begin {programa principal}
    assign(mae, 'maestro');
    assign(det, 'detalle');
    reset(mae);
    reset(det);
    regm.cod := valoralto;
    leer(det, regd);
    while (regd.cod <> valoralto) do
    begin {Se procesan todos los registros del archivo detalle}
        aux := regd.cod;
        total := 0;
        while (aux = regd.cod) do
        begin {suma el total vendido para = producto}
            total := total + regd.cant_vendida;
            leer(det, regd);
        end;
        while (regm.cod <> aux) do
            read(mae, regm); {se busca el producto detalle en el maestro}
        regm.cant := regm.cant - total; {se modifica el stock del producto con la cantidad total vendida de ese producto}
        seek(mae, filepos(mae) - 1); {se reubica el puntero en el maestro}
        write(mae, regm); {se actualiza el maestro}
        if not EOF(mae) then
            read(mae, regm);
    end;
    close(det);
    close(mae);
end.
