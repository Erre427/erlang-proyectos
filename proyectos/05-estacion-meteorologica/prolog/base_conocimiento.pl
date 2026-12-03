:- module(base_conocimiento, [zona/1, estacion/3, sensor_estacion/2, vecina/2, ahora/1, temporada/1, estado_estacion/3, muestra/5, aviso_emitido/3, set_ahora/1, set_temporada/1, agregar_muestra/5, limpiar_estado/0]).
:- dynamic ahora/1.
:- dynamic temporada/1.
:- dynamic estado_estacion/3.
:- dynamic muestra/5.
:- dynamic aviso_emitido/3.
zona(costa).
zona(canon).
estacion(costa, costa, oficial).
estacion(loma, canon, oficial).
estacion(secundaria, canon, escolar).
sensor_estacion(Est, Sensor) :- estacion(Est, _, _), member(Sensor, [viento, temperatura, humedad, presion, pluviometro]).
vecina(E1, E2) :- estacion(E1, Z, _), estacion(E2, Z, _), E1 \= E2.
vecina(costa, loma).
vecina(loma, costa).
set_ahora(T) :- retractall(ahora(_)), assertz(ahora(T)).
set_temporada(Temp) :- retractall(temporada(_)), assertz(temporada(Temp)).
agregar_muestra(Est, Sensor, Val, TMed, TLleg) :- assertz(muestra(Est, Sensor, Val, TMed, TLleg)).
limpiar_estado :- retractall(ahora(_)), retractall(temporada(_)), retractall(estado_estacion(_, _, _)), retractall(muestra(_, _, _, _, _)), retractall(aviso_emitido(_, _, _)).
