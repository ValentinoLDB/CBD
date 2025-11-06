program Bajas;

type
    st20 = string[20];
    persona = record
        ape: st20;
        nom: st20;
        fecNac: longint;
    end;
    archivo = file of persona;

procedure BajaFisica(var a: archivo; apellido, nombre: st20);
var
    posBorrar: integer;
    rp, aux: persona;
begin
    reset(a);
    rp.ape := 'zzz';
    rp.nom := 'zzz';
    while (not eof(a)) and ((rp.ape <> apellido) or (rp.nom <> nombre)) do
        read(a, rp);
    if (rp.ape = apellido) and (rp.nom = nombre) then
    begin
        posBorrar := filepos(a) - 1;
        seek(a, filesize(a) - 1);
        read(a, aux);
        seek(a, posBorrar);
        write(a, aux);
        seek(a, filesize(a) - 1);
        truncate(a);
    end;
    close(a);
end;

procedure BajaLogica(var a: archivo; apellido, nombre: st20);
var
    posBorrar: integer;
    rp: persona;
begin
    reset(a);
    rp.ape := 'zzz';
    rp.nom := 'zzz';
    while (not eof(a)) and ((rp.ape <> apellido) or (rp.nom <> nombre)) do
        read(a, rp);
    if (rp.ape = apellido) and (rp.nom = nombre) then
    begin
        posBorrar := filepos(a) - 1;
        rp.ape := '@';
        seek(a, posBorrar);
        write(a, rp);
    end;
    close(a);
end;

begin
end.