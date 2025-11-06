(*El área de recursos humanos de un ministerio administra el personal del mismo
distribuido en 10 direcciones generales.
Entre otras funciones, recibe periódicamente un archivo detalle de cada una de las
direcciones conteniendo información de las licencias solicitadas por el personal.

Cada archivo detalle contiene información que indica: código de empleado, la fecha y
la cantidad de días de licencia solicitadas.

El archivo maestro tiene información de cada empleado: código de empleado, nombre y apellido, fecha de nacimiento,
dirección, cantidad de hijos, teléfono, cantidad de días que le corresponden de
vacaciones en ese periodo. 

Tanto el maestro como los detalles están ordenados por
código de empleado. 

Escriba el programa principal con la declaración de tipos
necesaria y realice un proceso que reciba los detalles y actualice el archivo maestro
con la información proveniente de los archivos detalles. 

Se debe actualizar la cantidad de días que le restan de vacaciones. 

Si el empleado tiene menos días de los que
solicita deberá informarse en un archivo de texto indicando: código de empleado,
nombre y apellido, cantidad de días que tiene y cantidad de días que solicita.*)

program Ejercicio1;
const
    valorA = 9999;
type
    empleado = record
        codEmp:integer;
        nombApe:String[40];
        fechaNac:longInt;
        dir:string;
        cantH:integer;
        telefono:longInt;
        cantD:integer;
    end;
    emp_det = record
        codEmpl:integer;
        fecha:longInt;
        cantDSol:integer;
    end;
    maestro = file of empleado;
    fdetalle = file of emp_det;
    arregloEmpsD = array[1..10] of emp_det;
    arregloDetalle = array[1..10] of fdetalle;

procedure Leer(var det: fdetalle; var regDet: emp_det);
begin
    if not EOF(det) then
        read(det, regDet)
    else
        regDet.codEmpl := valorA;
end;

procedure minimo(var det: arregloDetalle; var empD: arregloEmpsD; var min: emp_det);
var
    i, posMin: integer;
begin
    min := empD[1];
    posMin := 1;
    for i := 2 to 10 do
    begin
        if (empD[i].codEmpl < min.codEmpl) then
        begin
            min := empD[i];
            posMin := i;
        end;
    end;
    Leer(det[posMin], empD[posMin]);
end;

procedure Actualizar(var M: maestro; var det: arregloDetalle;var txt: text);
    var
        empD:arregloEmpsD;
        min:emp_det;
        regM: empleado;
        i,cont: integer;
    begin
        for i:= 1 to 10 do begin
            reset(det[i]);
            Leer(det[i],empD[i]);
        end;
        reset(M);
        minimo(det,empD,min);
        while (min.codEmpl <> valorA) do begin
            read(M,regM);
            while (regM.codEmp <> min.codEmpl) do
                read(M,regM);
            cont:= 0;
            while (regM.codEmp = min.codEmpl) do begin
                cont:= cont + min.cantDSol;
                minimo(det,empD,min);
            end;
            if(cont<=regM.cantD) then begin
                regM.cantD := regM.cantD - cont;
                seek(M,filepos(M)-1);
                write(M, regM);
            end
            else begin
                writeln(txt,'Codigo: ', regM.codEmp);
                writeln(txt,'Nombre y apellido: ', regM.nombApe);
                writeln(txt,'Dias que tiene: ', regM.cantD, 'Dias solicitados: ', cont);
            end;
        end;
        close(M);
        for i:= 1 to 10 do
            close(det[i]);
    end;

var
    M:maestro;
    det:arregloDetalle;
    nombreDet:string;
    i:integer;
    txt:text;
begin
    assign(txt,'VIVOS');
    rewrite(txt);
    for i:= 1 to 10 do begin
        writeln('Escriba un nombre para el archivo: ');
        readln(nombreDet);
        assign(det[i], nombreDet);
    end;
    assign(M,'maestro');
    Actualizar(M, det,txt);
    close(txt);
end.