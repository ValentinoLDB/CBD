(*Realizar un programa, con la declaración de tipos correspondientes que permita
crear un archivo de registros no ordenados con información de especies de flores
originarias de América. La información será suministrada mediante teclado. De
cada especie se registra: número de especie, altura máxima, nombre científico,
nombre vulgar, color y altura máxima que alcanza. La carga del archivo debe
finalizar cuando se reciba como nombre científico: ’zzz’.
Además se deberá contar con opciones del programa que posibiliten:
a) Reportar en pantalla la cantidad total de especies y la especie de menor y de
mayor altura a alcanzar.
b) Listar todo el contenido del archivo de a una especie por línea.
c) Modificar el nombre científico de la especie flores cargada como: Victoria
amazonia a: Victoria amazónica.
d) Añadir una o más especies al final del archivo con sus datos obtenidos por
teclado. La carga finaliza al recibir especie “zzz”.
e) Listar todo el contenido del archivo, en un archivo de texto llamado “flores.txt”.
El archivo de texto se tiene que poder reutilizar.
f) ¿Qué cambiaría en la escritura del archivo de texto si no fuera necesario
utilizarlo?
pondria WriteLn(archTxt, flor.num, ' ', flor.altMax, ' ', flor.nombCient, ' ', flor.nombrVulg, ' ', flor.color);
envez de
WriteLn(archTxt, flor.num, ' ', flor.altMax, ' ', flor.nombCient, ' ');
WriteLn(archTxt, flor.nombrVulg, ' ');
WriteLn(archTxt, flor.color);
*)

program Ejercicio5;
    const
        FIN = 'zzz';
    type
        tespecie = record
            num: Integer;
            altMax: Integer;
            nombCient: String;
            nombrVulg: String;
            color: String;
        end;
        especies = file of tespecie;
    var
        floresAmerica: especies;
        nombArch: String;
        flor: tespecie;
        opcion: Integer; // Declaración de la variable "opcion"
    procedure imprimirReporte(var floresAmerica: especies);
        var
            flor: tespecie;
            min, max, cont: Integer;
        begin
            min := 32767;
            max := -1;
            cont := 0;
            Reset(floresAmerica);
            while (not Eof(floresAmerica)) do begin
                Read(floresAmerica, flor);
                cont := cont + 1;
                if (flor.altMax > max) then
                    max := flor.altMax;
                if (flor.altMax < min) then
                    min := flor.altMax;
            end;
            WriteLn('Cantidad total de especies: ', cont);
            WriteLn('Especie de menor altura: ', min);
            WriteLn('Especie de mayor altura: ', max);
        end;
    procedure listarContenido(var floresAmerica: especies);
        var
            flor: tespecie;
        begin
            Reset(floresAmerica);
            WriteLn('Numero de especie, Altura maxima, Nombre cientifico, Nombre vulgar, Color');
            WriteLn('--------------------------------------------------');
            while (not Eof(floresAmerica)) do begin
                Read(floresAmerica, flor);
                WriteLn(flor.num, ' ', flor.altMax, ' ', flor.nombCient, ' ', flor.nombrVulg, ' ', flor.color);
            end;
        end;
    procedure buscarYModificar(var floresAmerica: especies; nombreViejo, nombreNuevo: String);
        var
            flor: tespecie;
            encontrado: Boolean;
        begin
            Reset(floresAmerica);
            encontrado := False;
            while (not Eof(floresAmerica)) and (not encontrado) do begin
                Read(floresAmerica, flor);
                if (flor.nombCient = nombreViejo) then begin
                    flor.nombCient := nombreNuevo;
                    Seek(floresAmerica, FilePos(floresAmerica) - 1); // Mover el puntero para sobrescribir
                    Write(floresAmerica, flor);
                    encontrado := True;
                end;
            end;
            if not encontrado then
                WriteLn('No se encontró la especie con nombre científico: ', nombreViejo);
        end;
    procedure anadirEspeciesAlFinal(var floresAmerica: especies);
        var
            flor: tespecie;
        begin
            // Mover el puntero al final del archivo para añadir nuevas especies
            Seek(floresAmerica, FileSize(floresAmerica));

            WriteLn('Ingrese el nombre científico (o "', FIN, '" para finalizar): ');
            ReadLn(flor.nombCient);
            while flor.nombCient <> FIN do begin
                Write('Ingrese el número de especie: ');
                ReadLn(flor.num);
                Write('Ingrese la altura máxima: ');
                ReadLn(flor.altMax);
                Write('Ingrese el nombre vulgar: ');
                ReadLn(flor.nombrVulg);
                Write('Ingrese el color: ');
                ReadLn(flor.color);

                // Escribir la nueva especie al final del archivo
                Write(floresAmerica, flor);

                WriteLn('Ingrese el nombre científico (o "', FIN, '" para finalizar): ');
                ReadLn(flor.nombCient);
            end;

            WriteLn('Especies añadidas exitosamente.');
        end;
    procedure listarEnTxt(var floresAmerica: especies; nombArch: String);
        var
            flor: tespecie;
            archTxt: Text;
        begin
            Assign(archTxt, nombArch);
            Rewrite(archTxt);
            Reset(floresAmerica);
            while (not Eof(floresAmerica)) do begin
                Read(floresAmerica, flor);
                WriteLn(archTxt, flor.num, ' ', flor.altMax, ' ', flor.nombCient, ' ');
                WriteLn(archTxt, flor.nombrVulg, ' ');
                WriteLn(archTxt, flor.color);
            end;
            Close(archTxt);
        end;

    begin
        Write('Ingrese el nombre del archivo: ');
        Readln(nombArch);
        Assign(floresAmerica, nombArch);
        Rewrite(floresAmerica);

        WriteLn('Ingrese el nombre cientifico: ');
        ReadLn(flor.nombCient);
        while (flor.nombCient <> FIN) do begin
            Write('Ingrese el numero de especie: ');
            ReadLn(flor.num);
            Write('Ingrese la altura maxima: ');
            ReadLn(flor.altMax);
            Write('Ingrese el nombre vulgar: ');
            ReadLn(flor.nombrVulg);
            Write('Ingrese el color: ');
            ReadLn(flor.color);
            Write(floresAmerica, flor);
            WriteLn('Ingrese el nombre cientifico: ');
            ReadLn(flor.nombCient);
        end;

        WriteLn('Menu de opciones: ');
        WriteLn('1) Reportar en pantalla la cantidad total de especies y la especie de menor y de mayor altura a alcanzar.');
        WriteLn('2) Listar todo el contenido del archivo de a una especie por línea.');
        WriteLn('3) Modificar el nombre científico de la especie flores cargada como: Victoria amazonia a: Victoria amazónica.');
        WriteLn('4) Añadir una o más especies al final del archivo con sus datos obtenidos por teclado. La carga finaliza al recibir especie “zzz”.');
        WriteLn('5) Listar todo el contenido del archivo, en un archivo de texto llamado “flores.txt”. El archivo de texto se tiene que poder reutilizar.');
        WriteLn('0) Salir.');
        repeat
            Write('Ingrese la opcion deseada: ');
            ReadLn(opcion);
            case opcion of
                1: begin
                    imprimirReporte(floresAmerica);
                end;
                2: begin
                    listarContenido(floresAmerica);
                end;
                3: begin
                    buscarYModificar(floresAmerica, 'Victoria amazonia', 'Victoria amazónica');
                end;
                4: begin
                    anadirEspeciesAlFinal(floresAmerica);
                end;
                5: begin
                    listarEnTxt(floresAmerica, 'flores.txt');
                end;
            end;
        until (opcion = 0); // Salir del menú
        Close(floresAmerica);
    end.