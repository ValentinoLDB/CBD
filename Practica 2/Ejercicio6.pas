(*Un restaurante posee un archivo con información de los montos por servicios cobrados
por cada mozo durante la semana. De cada servicio se conoce: código de mozo, fecha
y monto del servicio. La información del archivo se encuentra ordenada por código de
mozo y cada mozo puede tener n servicios cobrados en diferentes fechas. No se
conoce la cantidad de mozos del restaurante.
Realice un procedimiento que reciba el archivo anterior y lo compacte. En
consecuencia, deberá generar un nuevo archivo en el cual, cada mozo aparezca una
única vez con el valor total cobrado por los servicios. El archivo debe recorrerse una
única vez*)

program Ejercicio6;
const
    numA = 9999;
type
    servicio = record
        cod: integer;
        fecha: string[10];
        monto: real;
    end;
    mozo = record
        cod: integer;
        monto: real;
    end;
    servicios = file of servicio;
    mozos = file of mozo;

procedure leer(var det : servicios; var reg : servicio);
begin
    if not eof(det) then
        read(det,reg)
    else
        reg.cod := numA;
end;

procedure compactar(var ser: servicios;var moz: mozos);
var
    regSer: servicio;
    regMoz: mozo;
    montoTot: real;
begin
    rewrite(moz);
    leer(ser,regSer);
    while(regSer.cod<>numA) do begin
        regMoz.cod:= regSer.cod;
        montoTot:= 0;
        while(regSer.cod = regMoz.cod) do begin
            montoTot:= montoTot + regSer.monto;
            leer(ser,regSer);
        end;
        regMoz.monto:= montoTot;
        write(moz,regMoz);
    end;
    close(moz);
end;


var
    ser:servicios;
    moz:mozos;
begin
    assign(ser,'blabla');
    assign(moz,'bleble');
    reset(ser);
    compactar(ser,moz);
    close(ser);
end.