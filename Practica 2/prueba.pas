procedure Actualizar(var mae:insumos;var dets:vecVendidos);
var
begin
    reset(mae);assign(txt,'clientes.txt');rewrite(txt);
    for i:= 1 to N do begin
        reset(dets[i]);leer(dets[i],regs[i]);
    end;
    minimo(dets,regs,min);
    while(min.cod<>numA) do begin
        read(mae,reg);
        while(reg.cod<min.cod) do read(mae,reg);
        tot:=0;
        while(min.cod=reg.cod) do begin
            tot:=tot+min.cant;
            //logica para poner en el txt si necesita receta, esto lo hice no le des vueltas
            minimo(dets,regs,min);
        end;
        reg.stock:=reg.stock-tot;
        if(reg.stock<reg.stockMin) then
            writeln('reponer: ',reg.nombre,reg.descripcion,reg.stock,reg.stockMin);
        seek(mae,filepos(mae)-1);
        write(mae,reg);
    end;
    close(mae);close(txt);
    for i:=1 to N do
        close(dets[i]);
            
end;