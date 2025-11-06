program CrearBinarioDesdeTexto;

type
    tArchVotos = file of Integer;

var
    arch: tArchVotos;
    txt: Text;
    nombBin, nombTxt: string;
    num: Integer;

begin
    Write('Nombre del archivo de texto (ej: datos.txt): ');
    ReadLn(nombTxt);
    Assign(txt, nombTxt);
    Reset(txt);

    Write('Nombre del archivo binario a generar (ej: datos.dat): ');
    ReadLn(nombBin);
    Assign(arch, nombBin);
    Rewrite(arch);

    while not eof(txt) do begin
        ReadLn(txt, num);
        Write(arch, num);
    end;

    Close(txt);
    Close(arch);

    WriteLn('Archivo binario generado correctamente.');
end.
