Program EjemploExpl1;

Type
    tRegistroVotos = Record
        codProv: integer;
        codLoc: integer;
        nroMesa: integer;
        desc: string;
        cantVotos: integer;
        notas: string;
    End;

    tArchVotos = File of tRegistroVotos;

Var
    opc: integer;
    nomArch, nomArch2: String;
    arch: tArchVotos;
    carga: Text; // Este archivo tiene los datos de los votos, se lee de él y genera el binario.
    votos: tRegistroVotos;

begin
    WriteLn('VOTOS');
    WriteLn('0. Terminar el Programa');
    WriteLn('1. Crear un archivo');
    WriteLn('2. Abrir un archivo existente');

    Repeat
        Write('Ingrese el nro. de opcion: ');
        ReadLn(opc);

        If (opc = 1) or (opc = 2) then begin
            WriteLn;
            Write('Nombre del archivo de votos: ');
            ReadLn(nomArch);
            Assign(arch, nomArch);
            Write('Nombre del archivo de texto: ');
            ReadLn(nomArch2);
            Assign(carga, nomArch2);
        end;

        Case opc of
            1: begin
                Reset(carga);
                Rewrite(arch);
                while (not eof(carga)) do begin
                    ReadLn(carga, votos.codProv, votos.codLoc, votos.nroMesa, votos.cantVotos, votos.desc);
                    ReadLn(carga, votos.notas);
                    Write(arch, votos);
                end;
                Write('Archivo cargado. Oprima tecla de ingreso para continuar...');
                ReadLn;
                Close(arch);
                Close(carga);
            end;

            2: begin
                Reset(arch);
                Rewrite(carga);
                WriteLn;
                While (not eof(arch)) do begin
                    Read(arch, votos);
                    WriteLn(carga, votos.codProv, votos.codLoc, votos.nroMesa, votos.cantVotos, votos.desc);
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

    WriteLn('Programa finalizado.');
end.