Program TwitterEficiente;
Uses
    sysutils;
    
const
    minrang=100;maxrang=700;
Type
    tweet = record
	    codigoUsuario: integer;
	    nombreUsuario: string;
	    mensaje: string;
	    esRetweet: boolean;
    end;

    listaTweets = ^nodoLista;
    nodoLista = record
        dato: tweet;
        sig: listaTweets;
    end;

    {Completar agregando aquí las estructuras de datos necesarias en el ejercicio}
    usuario=record
        cod: integer;
	nombreUsuario: string;
    end;




    arbolcontador=^nodoarbol;
    nodoarbol=record
            L:arbolcontador;
            R:arbolcontador;
            contador:integer;
            dato:usuario;
    end;

{agregarAdelante - Agrega nro adelante de l}
Procedure agregarAdelante(var l: listaTweets; t: tweet);
var
    aux: listaTweets;
begin
    new(aux);
    aux^.dato := t;
    aux^.sig := l;
    l:= aux;
end;



{crearLista - Genera una lista con tweets aleatorios}
procedure crearLista(var l: listaTweets);
var
    t: tweet;
    texto: string;
begin
    t.codigoUsuario := random(2000);
    while (t.codigoUsuario <> 0) do Begin
        texto:= Concat(IntToStr(t.codigoUsuario), '-mensaje-', IntToStr(random (200)));
        t.nombreUsuario := Concat('Usuario-',IntToStr(t.codigoUsuario));
        t.mensaje := texto;
        t.esRetweet := (random(2)=0);
        agregarAdelante(l, t);
        t.codigoUsuario := random(2000);
    end;
end;


{imprimir - Muestra en pantalla el tweet}
procedure imprimir(t: tweet);
begin
    with (t) do begin
        write('Tweet del usuario @', nombreUsuario, ' con codigo ',codigoUsuario, ': ', mensaje, ' RT:');
        if(esRetweet)then
            writeln(' Si')
        else
            writeln('No ');
    end;
end;


{imprimirLista - Muestra en pantalla la lista l}
procedure imprimirLista(l: listaTweets);
begin
    while (l <> nil) do begin
        imprimir(l^.dato);
        l:= l^.sig;
    end;
end;
{ssssssssssssssss}
procedure arbolquecuenta(var a:arbolcontador;t:tweet );
begin
    if(a=nil) then begin
                new(a);

		a^.l:=nil;
		a^.r:=nil;
                a^.contador:=0;
                a^.contador:=a^.contador+1;
                a^.dato.cod:=t.codigousuario;
                a^.dato.nombreUsuario:=t.nombreUsuario;


	end
	else begin
	if(a^.dato.cod<t.codigoUsuario) then begin
		arbolquecuenta(a^.r,t);
        end


        else
		if(a^.dato.cod>t.codigoUsuario) then begin
			arbolquecuenta(a^.l,t);
                end

        else
                if(a^.dato.cod=t.codigoUsuario) then begin
                    a^.contador:=a^.contador+1;
                end;

        end;
        end;
procedure recorrerlista(l:listatweets;var a:arbolcontador);
begin
    while(l<>nil)do begin
        arbolquecuenta(a,l^.dato);
        l:=l^.sig;
    end;

end;

procedure enorden(a:arbolcontador;var m:integer);


begin
    if(a<>nil)then begin
        enorden(a^.l,m);
    if(a^.dato.cod<=maxrang)and(a^.dato.cod>=minrang)then
        m:= m+1;

    enorden(a^.R,m);

    end;
end;

procedure usermast(a:arbolcontador;var max:integer;var userx:string);
begin
    if(a<>nil)then begin
        usermast(a^.l,max,userx);
        if(a^.contador>max)then begin
            max:=a^.contador;
            userx:=a^.dato.nombreusuario;
        end;
    usermast(a^.R,max,userx);
    end;
end;

var
    l: listaTweets; a:arbolcontador;max,m:integer;userx:string;
begin
    Randomize;
    a:=nil;
    l:= nil;
    m:=0;max:=-1;
    crearLista(l);
    writeln ('Lista generada: ');
    imprimirLista(l);
    {Completar el programa}
    recorrerlista(l,a);
    enorden(a,m);
    writeln('la cantidad de tweets en el rango 100-700 es: ',m);
    usermast(a,max,userx);
    writeln('el usuario con mas tweets es: ',userx);


    writeln('Fin del programa');
    readln;
end.