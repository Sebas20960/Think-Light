# Raspberry Pi

| Archivo | Descripción |
|---|---|
| `conteo4.py` | Conteo con YOLO en varias cámaras (MJPEG, RTSP o archivos) |
| `conteo4_laptop.py` | `conteo4.py` más el envío de datos y video a la laptop |
| `motor_ncnn.py` | Inferencia de YOLO directamente con ncnn |
| `bytetrack_np.py` | ByteTrack en numpy |
| `rl_conteos.py` | Conteo por calle y servidor TCP para el semáforo |
| `cliente_nube.py` | Envío por WebSocket (datos, cajas y JPEG) |
| `descubrir.py` | Descubrimiento de la laptop en la red |
| `agente.py` | Control remoto de los servicios desde la laptop |
| `lanzar.py`, `opciones_pi.py` | Arranque de los programas con sus opciones |
| `instalar_rl.sh`, `modo.sh` | Instalación de los servicios y comando `semaforo` |
| `bench_pi.py` | Medición de rendimiento de YOLO en la Pi |
| `semaforo/` | Controlador, observador y política del semáforo (RL) |
| `modelo_5clases_ncnn_model/` | Modelo YOLO exportado a NCNN |

## Configuración

- `rl_zonas.json`: cámara de cada calle, clases que se cuentan y zona de conteo de cada
  cámara (polígono de los 60 m previos a la línea de parada).
- `semaforo/pi.json`: pines GPIO (numeración BCM), conexión con el conteo y ciclo de respaldo.
- `semaforo/config.json`: fases y tiempos del controlador. Debe corresponder a `modelo.npz`.
- `opciones_pi.json`: opciones de arranque; lo crea el instalador y lo modifica la laptop.

Pines por defecto:

| Calle | Rojo | Ámbar | Verde |
|---|---|---|---|
| Norte | 17 | 27 | 22 |
| Sur | 16 | 20 | 21 |
| Este | 23 | 24 | 25 |
| Oeste | 5 | 6 | 13 |

## Comandos

```
semaforo estado      estado de los servicios y opciones actuales
semaforo iniciar     inicia el conteo y el semáforo
semaforo detener     los detiene (el semáforo queda en rojo)
semaforo reiniciar   reinicia los servicios activos
semaforo logs        mensajes en vivo
semaforo pruebas     detiene todo, incluido el agente, para ejecutar a mano
semaforo auto        vuelve al funcionamiento normal
```

Ejecución manual (con los servicios detenidos):

```bash
python conteo4_laptop.py --pantalla
cd semaforo && python3 principal_pi.py --modo tiempo_real --mostrar
python3 semaforo/principal_pi.py --probar
python bench_pi.py --segundos 15
```
