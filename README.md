# DPB QUS Benchmark

Repositorio de avance del DPB sobre la evaluación comparativa de ultrasonido cuantitativo (QUS) mediante simulaciones en MATLAB.

El proyecto reúne el desarrollo de una interfaz gráfica en MATLAB App Designer, pruebas de simulación, configuraciones y resultados seleccionados en formato `.mat`, además de notas y evidencias del progreso.

La primera etapa consiste en construir una simulación reproducible de un medio simplificado y organizar sus resultados para compararlos entre experimentos.

## Demo de App_v5 en MATLAB

[![Demo animada de S4 en App_v5](apps/demo/App_v5_MVP.webp)](apps/demo/App_v5_MVP.mp4)

[Ver la demo de App_v5 en MP4](apps/demo/App_v5_MVP.mp4) | [Descargar el video](https://raw.githubusercontent.com/miguel-isidro05/dpb-qus-benchmark/main/apps/demo/App_v5_MVP.mp4)

El MVP permite abrir un experimento, inspeccionar el medio acústico, cambiar las semillas y guardar una variante para el clúster. La demo recorre S4 del perfil S1–S8 Rx67 y vuelve a abrir la variante en MATLAB.

### Reproducir la demo

Descarga o clona el repositorio completo. En MATLAB R2025b, sitúate en la raíz del proyecto y ejecuta:

```matlab
addpath(fullfile(pwd, 'apps'))
app = App_v5;
```

1. Pulsa **Open Config** y abre el [perfil S1–S8 Rx67](apps/code/mi_m_paper_s1_s8_swift_rx67/mi_m_paper_s1_s8_swift_rx67_pipeline.m). También puedes cargarlo con doble clic en el explorador de la app.
2. Selecciona **Case 4** para inspeccionar S4. En **Properties**, el mapa **Ideal ACS** muestra la atenuación programada en dB/cm/MHz.
3. En la demo, **Semilla global** vale 101 y **Semilla base** vale 24702. La primera inicializa el generador aleatorio del caso. Para cada realización, el simulador suma a la semilla base su índice, empezando en 1.
4. Escribe **14** en **Worker**, elige un nombre nuevo para el experimento y pulsa **Save**. En la carpeta de salida, el archivo MATLAB contiene los casos, el JSON conserva la configuración y el lanzador Slurm incluye `#SBATCH --nodelist=worker14`. Con Worker vacío, Slurm selecciona el nodo.
5. Cierra la app, ejecuta de nuevo `app = App_v5;` y abre el nuevo archivo MATLAB. Selecciona **Case 9**, el décimo caso del perfil guardado, para comprobar las semillas 101 y 24702 y el worker 14.

La demostración se puede repetir localmente con MATLAB. Ejecutar la adquisición completa requiere k-Wave y un entorno de cómputo compatible.

### Versiones anteriores

Los archivos [v1](apps/App_v1.mlapp) y [v2](apps/App_v2.mlapp) abren desde esta copia. Para ejecutar v3 o v4, descarga la revisión completa que incluye sus clases MATLAB compatibles. En una sesión nueva, añade su carpeta `apps` al path y ejecuta `App_v3` o `App_v4`.

- [Descargar v3 con sus dependencias](https://github.com/miguel-isidro05/dpb-qus-benchmark/archive/cdac9de6cd67a11b950d8357cad8503c54136810.zip)
- [Descargar v4 con sus dependencias](https://github.com/miguel-isidro05/dpb-qus-benchmark/archive/3e7874cc97e1ecbe3cd7b2beba6742ba8c607583.zip)
- [Consultar la revisión de v5 anterior a la demo](https://github.com/miguel-isidro05/dpb-qus-benchmark/tree/d6f012b22742625c3fd7b2174674d113837181ae/apps)


## Posprocesamiento B-mode

El pipeline MATLAB está en `pipelines/bmode/mi_m_bmode_pipeline.m`. Acepta RF multicanal del clúster o scan lines ya beamformadas; exporta B-mode, RF, envolvente, espectros y comparación con referencia común. TGC está apagado por defecto.

Consultar [uso y contrato de entrada](docs/bmode-pipeline.md), [diseño y fuentes por etapa US](docs/bmode-design.md) y [verificación local](docs/bmode-verification.md).
