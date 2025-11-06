(* 
Una cadena de restaurantes desea contabilizar las ventas de sus platos a fin de promocionar sus platos más vendidos. 
Para esto posee un archivo con la siguiente información: código de plato, nombre, costo, fecha de lanzamiento y cantidad vendida.

Semanalmente recibe de cada restaurante (existen 17 restaurantes) un archivo con la siguiente información: código de plato y cantidad vendida.

Escriba el programa principal con la declaración de tipos necesaria y realice un proceso que reciba los 17 detalles y actualice el archivo maestro con la información proveniente de los archivos detalles. Tanto el maestro como los detalles se encuentran ordenados por código de plato. 

NOTA: todos los códigos de plato de los archivos detalle seguro existen en el maestro.
*)

program EjercicioAdicional;

const
  ValorA = 9999;

type
  cadenaResto = record
    codigo: integer;
    nombre: string;
    costo: real;
    fecha: longint;
    cant_ven: integer;
  end;

  restoReg = record
    codigo: integer;
    cant_ven: integer;
  end;

  maestro = file of cadenaResto;
  fdetalle = file of restoReg;
  arregloResto = array[1..17] of restoReg;
  arregloDetalle = array[1..17] of fdetalle;

// Lee un registro del archivo detalle, o asigna ValorA si es EOF
procedure Leer(var det: fdetalle; var regDet: restoReg);
begin
  if not EOF(det) then
    read(det, regDet)
  else
    regDet.codigo := ValorA;
end;

// Busca el mínimo código entre los detalles abiertos
procedure minimo(var det: arregloDetalle; var res: arregloResto; var min: restoReg);
var
  i, posMin: integer;
begin
  min := res[1];
  posMin := 1;
  for i := 2 to 17 do
  begin
    if res[i].codigo < min.codigo then
    begin
      min := res[i];
      posMin := i;
    end;
  end;
  Leer(det[posMin], res[posMin]);
end;

// Actualiza el archivo maestro con los datos de los detalles
procedure Actualizar(var M: maestro; var det: arregloDetalle);
var
  res: arregloResto;
  min: restoReg;
  regM: cadenaResto;
  i: integer;
begin
  for i := 1 to 17 do
  begin
    reset(det[i]);
    Leer(det[i], res[i]);
  end;
  reset(M);
  minimo(det, res, min);
  while min.codigo <> ValorA do
  begin
    read(M, regM);
    while regM.codigo <> min.codigo do
      read(M, regM);
    while regM.codigo = min.codigo do
    begin
      regM.cant_ven := regM.cant_ven + min.cant_ven;
      minimo(det, res, min);
    end;
    seek(M, filepos(M) - 1);
    write(M, regM);
  end;
  close(M);
  for i := 1 to 17 do
    close(det[i]);
end;

// PROGRAMA PRINCIPAL
var
  M: maestro;
  det: arregloDetalle;
  nombreDet: string;
  i: integer;
begin
  for i := 1 to 17 do
  begin
    writeln('ESCRIBA UN NOMBRE PARA EL ARCHIVO: ');
    readln(nombreDet);
    assign(det[i], nombreDet);
  end;
  assign(M, 'maestro');
  Actualizar(M, det);
end.

