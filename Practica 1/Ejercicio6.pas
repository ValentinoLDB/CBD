(*6. Realizar un programa que permita:
a. Crear un archivo binario a partir de la información almacenada en un
archivo de texto. El nombre del archivo de texto es: “libros.txt”
b. Abrir el archivo binario y permitir la actualización del mismo. Se debe poder
agregar un libro y modificar uno existente. Las búsquedas se realizan por
ISBN.
NOTA: La información en el archivo de texto consiste en: ISBN (nro de 13 dígitos),
título del libro, género, editorial y año de edición. Cada libro se almacena en tres líneas
en el archivo de texto. La primera línea contendrá la información de ISBN y título del
libro, la segunda línea almacenará el año de edición y la editorial y en la tercera línea el
género del libro. (Analice otras posibles formas de representar la información en el txt)
*)

program Ejercicio6;

type
    tLibro = record
        ISBN: Int64;
        titulo: String[40];
        genero: String[20];
        editorial: String[20];
        anio: Integer;
    end;
    tArchLibros = file of tLibro;

// Procedimiento para crear el archivo binario
procedure CrearArchivoBinario(var archTexto: Text; var archiLibros: tArchLibros);
var
    libro:tLibro;
begin
    while not eof(archTexto) do begin
        ReadLn(archTexto, libro.ISBN, libro.titulo);
        ReadLn(archTexto, libro.anio, libro.editorial);
        ReadLn(archTexto, libro.genero);
        Write(archiLibros, libro);
    end;
    WriteLn('Archivo binario creado exitosamente.');
end;

procedure LeerLibro(var libro: tLibro);
begin
    WriteLn('Ingrese el ISBN del libro: ');
    ReadLn(libro.ISBN);
    WriteLn('Ingrese el título del libro: ');
    ReadLn(libro.titulo);
    WriteLn('Ingrese el año de edición: ');
    ReadLn(libro.anio);
    WriteLn('Ingrese la editorial: ');
    ReadLn(libro.editorial);
    WriteLn('Ingrese el género: ');
    ReadLn(libro.genero);
end;

procedure agregarLibro(var archiLibros: tArchLibros; libro: tLibro);
begin
    Seek(archiLibros, FileSize(archiLibros)); // Mover el puntero al final del archivo
    Write(archiLibros, libro); // Agregar el nuevo libro al final del archivo
    WriteLn('Libro agregado exitosamente.');
end;

procedure modificarLibro(var archiLibros: tArchLibros; libro: tLibro);
var
    encontrado: Boolean;
    i: Integer;
    tempLibro: tLibro;
begin
    encontrado := False;
    while not eof(archiLibros) and not encontrado do begin
        Read(archiLibros, tempLibro);
        if tempLibro.ISBN = libro.ISBN then begin
            encontrado := True;
            Seek(archiLibros, FilePos(archiLibros) - 1); // Mover el puntero para sobrescribir
            Write(archiLibros, libro); // Modificar el libro existente
        end;
    end;
    if encontrado then
        WriteLn('Libro modificado exitosamente.')
    else
        WriteLn('No se encontró el libro con ISBN: ', libro.ISBN);
end;

var
    archiLibros: tArchLibros;
    archTexto: Text;
    libro: tLibro;
    opcion: Integer;
begin
    // Abrir los archivos en el programa principal
    Assign(archTexto, 'libros.txt');
    Reset(archTexto);
    Assign(archiLibros, 'libros');
    Rewrite(archiLibros);

    // Llamar al procedimiento para crear el archivo binario
    CrearArchivoBinario(archTexto, archiLibros);

    Writeln('Archivo de texto leído y convertido a binario.');
    Close(archiLibros);
    Reset(archiLibros);

    repeat
        Writeln('Menu de opciones:');
        Writeln('1. Agregar un libro');
        Writeln('2. Modificar un libro existente');
        Writeln('3. Salir');
        Write('Ingrese su opción: ');
        ReadLn(opcion);

        case opcion of
            1: begin
                LeerLibro(libro);
                agregarLibro(archiLibros, libro);
            end;
            2: begin
                Write('Ingrese el ISBN del libro a modificar: ');
                ReadLn(libro.ISBN);
                WriteLn('Ingrese los nuevos datos');
                WriteLn('Título: '); ReadLn(libro.titulo);
                WriteLn('Año de edición: '); ReadLn(libro.anio);
                WriteLn('Editorial: '); ReadLn(libro.editorial);
                WriteLn('Género: '); ReadLn(libro.genero);
                modificarLibro(archiLibros, libro);
            end;
        end;
    until opcion = 3;

    WriteLn('Programa finalizado.');

    // Cerrar los archivos
    Close(archTexto);
    Close(archiLibros);
end.
