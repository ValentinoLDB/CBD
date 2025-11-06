program CrearTextoNumeros;

var
    txt: Text;
    i: Integer;

begin
    Assign(txt, 'votosBSAS.txt');
    Rewrite(txt);
    for i := 1 to 10 do
        WriteLn(txt, Random(5000)); // genera números aleatorios entre 0 y 4999
    Close(txt);
    WriteLn('Archivo votosBSAS.txt creado con 10 números aleatorios.');
end.
