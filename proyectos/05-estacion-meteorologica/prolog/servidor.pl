:- module(servidor, [iniciar_servidor/1, cargar_situacion/1]).
:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_json)).
:- use_module(library(http/http_parameters)).
:- use_module(library(http/http_cors)).
:- use_module(base_conocimiento).
:- use_module(gemelo).
:- set_setting(http:cors, [*]).
:- http_handler(root(api/estado), handle_estado_zona, [methods([get, options])]).
:- http_handler(root(api/auditoria), handle_auditoria, [methods([get, options])]).
:- http_handler(root(api/hipotesis), handle_hipotesis, [methods([get, options])]).
:- http_handler(root(api/muestra), handle_post_muestra, [methods([post, options])]).
:- http_handler(root(api/situacion), handle_cargar_situacion, [methods([get, post, options])]).
iniciar_servidor(Puerto) :- cargar_situacion(1), http_server(http_dispatch, [port(Puerto)]), format("Gemelo digital escuchando en http://0.0.0.0:~w~n", [Puerto]).
handle_estado_zona(Request) :- member(method(options), Request), !, cors_enable(Request, [methods([get, post, options])]), format("~n").
handle_estado_zona(Request) :- cors_enable(Request, [methods([get, post, options])]), http_parameters(Request, [zona(Zona, [atom, default(canon)])]), (ahora(T) -> true ; T = 0), debe_emitir_aviso(Zona, Decision, Explicacion, EslabonFragil), que_falta_para_avisar(Zona, T, Faltantes), findall(json([estacion=E, sensor=S, motivo=MAtom]), (estacion(E, Zona, _), sensor_sospechoso(E, S, T, M), term_to_atom(M, MAtom)), Sospechosos), reply_json(json([zona = Zona, ahora = T, decision = Decision, explicacion = Explicacion, eslabon_fragil = EslabonFragil, requisitos_faltantes = Faltantes, sensores_sospechosos = Sospechosos])).
handle_auditoria(Request) :- member(method(options), Request), !, cors_enable(Request, [methods([get, post, options])]), format("~n").
handle_auditoria(Request) :- cors_enable(Request, [methods([get, post, options])]), http_parameters(Request, [zona(Zona, [atom, default(canon)]), instante(TPasado, [integer, default(80)])]), que_sabia_en(Zona, TPasado, Resumen), reply_json(json([zona = Zona, instante_consultado = TPasado, resumen = Resumen])).
handle_hipotesis(Request) :- member(method(options), Request), !, cors_enable(Request, [methods([get, post, options])]), format("~n").
handle_hipotesis(Request) :- cors_enable(Request, [methods([get, post, options])]), http_parameters(Request, [estacion(Est, [atom, default(secundaria)]), adelanto(Delta, [integer, default(20)]), instante(TConsulta, [integer, default(76)])]), hipotesis_regreso_anticipado(Est, Delta, TConsulta, Decision, Explicacion), reply_json(json([estacion = Est, adelanto_minutos = Delta, instante_evaluado = TConsulta, decision_hipotetica = Decision, explicacion = Explicacion])).
handle_post_muestra(Request) :- member(method(options), Request), !, cors_enable(Request, [methods([get, post, options])]), format("~n").
handle_post_muestra(Request) :- cors_enable(Request, [methods([get, post, options])]), http_read_json_dict(Request, Dict), atom_string(Est, Dict.estacion), atom_string(Sensor, Dict.sensor), Val is float(Dict.valor), TMed is integer(Dict.t_medicion), TLleg is integer(Dict.t_llegada), agregar_muestra(Est, Sensor, Val, TMed, TLleg), set_ahora(TLleg), reply_json_dict(_{status: "ok", ahora: TLleg}).
handle_cargar_situacion(Request) :- member(method(options), Request), !, cors_enable(Request, [methods([get, post, options])]), format("~n").
handle_cargar_situacion(Request) :- cors_enable(Request, [methods([get, post, options])]), http_parameters(Request, [id(Id, [integer, default(1)])]), cargar_situacion(Id), reply_json_dict(_{status: "ok", situacion_cargada: Id}).
cargar_situacion(1) :- limpiar_estado, set_ahora(100), set_temporada(otono_invierno), forall(member(T, [91, 93, 95, 97, 99]), (agregar_muestra(loma, humedad, 14.0, T, T), agregar_muestra(loma, viento, 45.0, T, T))), agregar_muestra(loma, viento, 75.0, 98, 98).
cargar_situacion(2) :- limpiar_estado, set_ahora(100), set_temporada(otono_invierno), agregar_muestra(loma, viento, 12.0, 92, 92), agregar_muestra(loma, viento, 15.0, 95, 95), agregar_muestra(loma, viento, 14.0, 98, 98).
cargar_situacion(3) :- limpiar_estado, set_ahora(100), set_temporada(otono_invierno), agregar_muestra(costa, viento, 0.0, 86, 86), agregar_muestra(costa, viento, 0.0, 92, 92), agregar_muestra(costa, viento, 0.0, 98, 98), agregar_muestra(costa, presion, 1012.0, 86, 86), agregar_muestra(costa, presion, 1015.0, 98, 98).
cargar_situacion(4) :- limpiar_estado, set_ahora(100), set_temporada(otono_invierno), agregar_muestra(secundaria, viento, 68.0, 65, 95), agregar_muestra(secundaria, viento, 80.0, 75, 95).
cargar_situacion(5) :- limpiar_estado, set_ahora(100), set_temporada(otono_invierno), forall(member(T, [91, 93, 95, 97, 99]), (agregar_muestra(secundaria, humedad, 12.0, T, T), agregar_muestra(loma, humedad, 45.0, T, T), agregar_muestra(loma, viento, 50.0, T, T))).
