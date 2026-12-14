# Laptop

## Aplicación (`interfaz/`)

Aplicación de escritorio en Python con PySide6.

- **Semáforo**: dibujo del cruce con la fase actual y los vehículos de cada calle.
- **Cámaras**: video de las cuatro cámaras con las detecciones.
- **Historial**: vehículos por hora, por calle y por tipo; exportable a CSV para Excel.
- **Raspberry**, **Sistema** y **Conexión** (modo avanzado): control de los servicios de la
  Pi, estado del enlace y de las cámaras, y configuración del receptor y del simulador.

```bash
python app.py                          # puerto 8000, token "cambia-esto"
python app.py --puerto 8000 --token TOKEN
python app.py --falso                  # datos sintéticos, sin Raspberry
python app.py --tema claro --avanzado
```

| Archivo | Descripción |
|---|---|
| `app.py` | Ventana principal y pestañas |
| `nucleo.py` | Receptor WebSocket, historial (SQLite), anuncio en la red y simulador |
| `semaforo_ui.py` | Componentes del semáforo (cruce, panel avanzado) |
| `tema.py` | Colores de los temas claro y oscuro |

En Windows hay que permitir a Python las conexiones entrantes en el firewall (red privada)
para que la Pi se pueda conectar al puerto 8000.

## Simulador de cámaras (`camfalsa4.py`)

Transmite videos como cámaras IP MJPEG, uno por puerto desde el 8080. Normalmente se
inicia desde la pestaña Conexión o con el botón *Iniciar sistema*.

```bash
python camfalsa4.py videos/prueba_1.mp4 videos/prueba_2.mp4 videos/prueba_3.mp4 videos/prueba_4.mp4
```

Los videos no están en el repositorio; se colocan en `videos/`.
