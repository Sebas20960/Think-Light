# Think Light

Semáforo inteligente para el cruce de la Av. Universitaria con Dulanto y La Mar (Lima).
Una Raspberry Pi 4 cuenta los vehículos de cuatro cámaras con YOLO y un agente de
aprendizaje por refuerzo decide qué calles tienen verde. Desde una laptop se ve el cruce,
las cámaras y el historial, y se controla la Pi.

```
raspberry/   código de la Raspberry Pi: conteo, semáforo y agente de control
laptop/      aplicación de escritorio y simulador de cámaras
```

## Funcionamiento

1. **Conteo** (`raspberry/conteo4_laptop.py`). YOLO11n de 5 clases (carro, moto, bus, pesado,
   especial) exportado a NCNN. Se analizan las 4 cámaras en paralelo con 3 redes de un hilo y
   cada vehículo se sigue con ByteTrack para no contarlo dos veces.
2. **Semáforo** (`raspberry/semaforo/principal_pi.py`). Recibe los conteos por TCP
   (127.0.0.1:5050) y cada pocos segundos el agente (DDQN) elige la fase. Un controlador
   aplica ámbar, verdes mínimos y un rojo máximo por calle. Si dejan de llegar conteos pasa
   a un ciclo fijo de 30 s / 30 s. Las luces se manejan por GPIO.
3. **Agente** (`raspberry/agente.py`). Servicio que permite iniciar, detener y configurar
   el conteo y el semáforo desde la laptop.
4. **Laptop** (`laptop/interfaz/app.py`). Recibe los datos y el video por WebSocket
   (puerto 8000) y los muestra. La Pi encuentra la laptop sola en la red mediante un
   anuncio UDP.

Para pruebas sin cámaras reales, `laptop/camfalsa4.py` transmite cuatro videos como
cámaras IP (puertos 8080 a 8083).

## Instalación

### Raspberry Pi (Raspberry Pi OS de 64 bits)

```bash
git clone https://github.com/Sebas20960/Think-Light.git
cd Think-Light/raspberry
python3 -m venv ~/venv
source ~/venv/bin/activate
pip install -r requirements.txt
bash instalar_rl.sh
```

`instalar_rl.sh` crea los servicios `conteo4-rl`, `semaforo-rl` y `agente-rl`. Al encender
la Pi solo arranca el agente; el sistema se inicia con el botón *Iniciar sistema* de la
laptop o con `semaforo iniciar`. Más detalles en [raspberry/README.md](raspberry/README.md).

### Laptop (Windows)

```bash
cd laptop/interfaz
pip install -r requirements.txt
python app.py
```

También se puede abrir con `iniciar_interfaz.bat`. Los videos de prueba no están en el
repositorio por su tamaño: se copian como `laptop/videos/prueba_1.mp4` a `prueba_4.mp4`.
Más detalles en [laptop/README.md](laptop/README.md).

La Pi y la laptop deben estar en la misma red y usar el mismo token (`LAPTOP_TOKEN` en
`conteo4_laptop.py` y `--token` en `app.py`; por defecto `cambia-esto`).

## Resultados

| Medición | Valor |
|---|---|
| mAP50 del modelo (prueba, calles de Perú) | 0,65 |
| Precisión (prueba, calles de Perú) | 0,87 |
| Análisis por segundo en la Pi 4 (4 cámaras) | 17,4 |
| Análisis por segundo por cámara | 4,4 |
| Temperatura de la CPU en uso continuo | 53-56 °C |

El entrenamiento del agente se hizo en SUMO y no forma parte de este repositorio;
`raspberry/semaforo/modelo.npz` contiene la red ya entrenada.
