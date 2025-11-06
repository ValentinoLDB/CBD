(*Se deben contabilizar los hogares de bajos recursos
en el territorio nacional. Cada registro contiene información de
provincia, localidad, barrio y cantidad de hogares. La
totalización debe realizarse por localidad y provincia.*)

Program CorteDeControl;

const
    valorAlto = 1000000;

type
    RegistroHogares = record
        Codigo_prov: integer;
        Codigo_localidad: integer;
        Barrio: integer;
        Cantidad: integer;
    end;

    tArchivo = file of RegistroHogares;

var
    archivo: tArchivo;
    hogProvincia, hogLocalidad, codProvAct, codLocAct: integer;
    reg: RegistroHogares;

procedure leer(var archivo: tArchivo; var dato: RegistroHogares);
begin
    if not EOF(archivo) then
        read(archivo, dato)
    else
        dato.Codigo_prov := valorAlto;
end;

begin
    Assign(archivo, 'hogares.dat');
    Reset(archivo);
    WriteLn('Plan HELP 2020');
    WriteLn;
    leer(archivo, reg);
    while (reg.Codigo_prov <> valorAlto) do
    begin
        codProvAct := reg.Codigo_prov;
        hogProvincia := 0;
        WriteLn('Provincia ', codProvAct);
        while (reg.Codigo_prov = codProvAct) do
        begin
            codLocAct := reg.Codigo_localidad;
            hogLocalidad := 0;
            Write(' Localidad ', codLocAct);
            while (reg.Codigo_prov = codProvAct) and (reg.Codigo_localidad = codLocAct) do
            begin
                hogLocalidad := hogLocalidad + reg.Cantidad;
                leer(archivo, reg);
            end;
            hogProvincia := hogProvincia + hogLocalidad;
            WriteLn(' Hogares Plan Help localidad: ', hogLocalidad);
        end;
        WriteLn('Hogares Plan Help Pcia: ', hogProvincia);
    end;
    Close(archivo);
    WriteLn;
    Write('Oprima tecla de ingreso para finalizar...');
    ReadLn;
end.
