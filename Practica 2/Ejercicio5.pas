(*La Dirección de Población Vulnerable del Ministerio de Salud y Desarrollo Social
solicita información a cada municipio indicando cantidad de niños y de adultos mayores
que están en situación de riesgo debido a la situación socioeconómica del país. Para
ello se recibe un archivo indicando: partido, localidad, barrio, cantidad de niños y
cantidad de adultos mayores.
Se sabe que el archivo se encuentra ordenado por partido y localidad. Se pide imprimir
por pantalla con el siguiente formato:
Partido:
Localidad 1:
Cantidad niños: ____ Cantidad adultos: ____
Total niños localidad 1:----------- Total adultos localidad 1:----------
Localidad 2:
Cantidad niños: ____ Cantidad adultos: ____
Total niños localidad 2:----------- Total adultos localidad 2:----------
TOTAL NIÑOS PARTIDO:----------- TOTAL ADULTOS PARTIDO:------------*)

program Ejercicio5;
const
    A='ZZZZZZ';
type
    str20=string[20];
    riesgo= record
        partido:str20;
        localidad:str20;
        barrio:str20;
        cantN:integer;
        cantM:integer;
    end;
    archivo = file of riesgo;

procedure leer(var arch:archivo;var reg:riesgo);
begin
    if (not eof(arch)) then
        read(arch,reg)
    else
        reg.partido:=A;
end;
var
    arch: archivo;
    reg: riesgo;
    partAct,locAct : str20;
    parCantN,parCantM,locCantN,locCantM,i:integer;
begin
    assign(arch,'informacionBLABLA');
    reset(arch);
    leer(arch,reg);
    while(reg.partido<>A) do begin
        writeln('Partido: ', reg.partido);
        parAct:=reg.partido;
        parCantN:=0;
        parCantM:=0;
        i:=1;
        while(reg.partido=parAct) do begin
            writeln('Localidad ',i);
            locAct:=reg.localidad;
            locCantN:=0;
            locCantM:=0;
            while((reg.partido = parAct) and (reg.localidad = locAct)) do begin
                writeln('Cantidad niños: ',reg.cantN,' Cantidad adultos: ',reg.cantM);
                locCantN:= locCantN + reg.cantN;
                locCantM:= locCantM + reg.cantM;
                leer(arch,reg); 
            end;
            writeln('Total niños localidad ',i,' : ',locCantN,' Total adultos localidad ',i, ' : ', locCantM);
            parCantN:= parCantN + locCantN;
            parCantM:= parCantM + locCantM;
            i:= i + 1;
        end;
        writeln('TOTAL NIÑOS PARTIDO: ',parCantN,' TOTAL ADULTOS PARTIDO: ',parCantM);
    end;
    close(arch);
end.