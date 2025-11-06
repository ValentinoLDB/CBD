program ManejoArchivosVotos;

Type
    tRegistroVotos = Record
        codProv: integer;
        codLoc: integer;
        nroMesa: integer;
        desc: string[50];   // Debe tener longitud fija para usarse en archivos binarios
        cantVotos: integer;
        notas: string[100]; // Igual que desc
    End;

    tArchVotos = File of tRegistroVotos;

    Var
    opc: integer;
    nomArch, nomArch2: String;
    arch: tArchVotos;
    carga: Text; // archivo de texto, se usa como fuente o destino
    votos: tRegistroVotos;

    begin
    WriteLn('VOTOS');
    WriteLn('0. Terminar el Programa');
    WriteLn('1. Crear un archivo');
    WriteLn('2. Abrir un archivo existente');
    
    repeat
        Write('Ingrese el nro. de opcion: ');
        ReadLn(opc);

        if (opc = 1) or (opc = 2) then 
        begin
        WriteLn;
        Write('Nombre del archivo binario de votos: ');
        ReadLn(nomArch);
        Assign(arch, nomArch);

        Write('Nombre del archivo de texto: ');
        ReadLn(nomArch2);
        Assign(carga, nomArch2);
        end;

        case opc of
        1: begin
            Reset(carga);      // abrimos el archivo de texto para lectura
            Rewrite(arch);     // creamos el archivo binario
            while not eof(carga) do 
            begin
            // Leer los datos del archivo de texto
            ReadLn(carga, votos.codProv, votos.codLoc, votos.nroMesa, votos.cantVotos);
            ReadLn(carga, votos.desc);  // se asume una línea para desc
            ReadLn(carga, votos.notas); // y otra para notas

            Write(arch, votos);         // se guarda en archivo binario
            end;

            WriteLn('Archivo cargado. Oprima tecla de ingreso para continuar...');
            ReadLn;
            Close(arch); 
            Close(carga);
        end;

        2: begin
            Reset(arch);         // abrir archivo binario para lectura
            Rewrite(carga);      // crear archivo de texto para escritura
            WriteLn;

            while not eof(arch) do 
            begin
            Read(arch, votos);
            WriteLn(carga, votos.codProv, ' ', votos.codLoc, ' ', votos.nroMesa, ' ', votos.cantVotos);
            WriteLn(carga, votos.desc);
            WriteLn(carga, votos.notas);
            end;

            Close(arch); 
            Close(carga);
            WriteLn;
            Write('Oprima cualquier tecla para continuar...');
            ReadLn;
        end;
        end;

    until (opc = 0);
end.
