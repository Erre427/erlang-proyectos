:- module(supuestos, [temporada_santa_ana/1, umbral_rafaga_santa_ana/2, umbral_viento_sostenido/1, umbral_humedad_critica/1, duracion_ventana/1, min_muestras_ventana/1, tiempo_cero_sospechoso/1, variacion_presion_activa/1, viento_vecina_activo/1, tolerancia_retraso_lote/1, instante_cambio_reloj/1, peso_red/2]).
temporada_santa_ana(otono_invierno).
umbral_rafaga_santa_ana(60, 100).
umbral_viento_sostenido(40).
umbral_humedad_critica(15).
duracion_ventana(10).
min_muestras_ventana(5).
tiempo_cero_sospechoso(15).
variacion_presion_activa(1.5).
viento_vecina_activo(20).
tolerancia_retraso_lote(30).
instante_cambio_reloj(65).
peso_red(oficial, 10).
peso_red(escolar, 4).
