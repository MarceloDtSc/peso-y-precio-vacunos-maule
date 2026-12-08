# Peso y Precio

App para estimar el **peso** y el **valor** de un vacuno, pensada para pequeños productores de Chile. Funciona en el celular sin internet.

Nació en un campo cerca de Curicó (Maule), para saber cuánto pesa un animal y cuánto debería pagar un comprador antes de venderlo en feria o en el campo.

## Descargar la app

**Android:** descarga [PesoYPrecio-Vacunos-Maule.apk](https://github.com/MarceloDtSc/peso-y-precio-vacunos-maule/releases/latest/download/PesoYPrecio-Vacunos-Maule.apk) desde la sección [Releases](https://github.com/MarceloDtSc/peso-y-precio-vacunos-maule/releases), ábrela en el celular y permite instalar apps de esa fuente. Android 7 o más nuevo.

## Qué hace

- **Peso por foto**: se saca una foto de costado al animal, con un poste al lado marcado a 1 metro. Se arrastran los puntos (poste, largo paleta–anca, profundidad del pecho) y la app estima el contorno y el peso.
- **Peso con huincha**: con el contorno del pecho y el largo, más preciso (±5%). Sirve también para calibrar la foto.
- **Precio de feria**: precio por kilo vivo de las ferias del Maule (Tattersall Curicó, Agricultores Linares, Parral y San Javier), editable a mano.
- **Lo que te queda**: descuenta la comisión de la feria (3,6% por defecto: 3% más IVA) y el flete del camión.
- **Flete por distancia**: desde tu ubicación (GPS en la app) o tu comuna hasta la feria, a $1.000 por km (editable).
- **Oferta en el campo**: dice si una oferta es baja comparada con lo que te quedaría en la feria.
- **Lote**: suma varios animales, cada uno con su foto, categoría y peso, para ver el valor total del lote.
- **Tendencia de precios**: precio nacional y del Maule por categoría, semana a semana, con gráfico.
- **Guía**: tipos de animales (novillo, vaca, vaquilla, toro, ternero), edad por los dientes, gordo o engorda, comisión, flete y papeles (DIIO, FMA).

Es una estimación para negociar: no reemplaza la romana.

## Cómo se calcula el peso

```
contorno (cm) = profundidad del pecho (cm) × 2,7   (factor calibrable con huincha)
peso (kg)     = contorno² × largo / 10.838
```

## Estructura

```
web/index.html        La app completa: un solo archivo HTML, sin dependencias.
android/              App Android (WebView) que carga web/index.html sin internet.
  AndroidManifest.xml
  src/.../MainActivity.java   Cámara, galería, ubicación y botón Atrás.
  res/                Íconos.
  build.sh            Arma y firma la APK sin Android Studio.
datos/odepa-2026/     Precios y cabezas transadas por feria, 8 semanas (oct–dic 2026).
```

## Usarla

- **En el navegador**: abre `web/index.html`. Todo funciona menos el GPS, que los navegadores bloquean en archivos locales (se elige la comuna).
- **En Android**: arma la APK con `cd android && bash build.sh` (necesita Java, Node.js, curl, unzip y zip). Android 7 o más nuevo.

## Datos de precios

Los precios vienen del **Boletín semanal de precios de la Asociación Gremial de Ferias Ganaderas**, publicado por [Odepa](https://www.odepa.gob.cl/contenidos-rubro/boletines-del-rubro/boletin-semanal-de-precios-asoc-gremial-de-ferias-ganaderas) (Oficina de Estudios y Políticas Agrarias, Ministerio de Agricultura de Chile). Odepa permite reproducirlo total o parcialmente citando la fuente.

La tendencia usa el promedio general por kilo de cada categoría, ponderado por las cabezas transadas en todas las ferias del boletín (nacional) o en Curicó, Talca, Linares, Parral y San Javier (Maule). Los precios son sin IVA.

## Contribuir

Se agradecen mejoras: más ferias y regiones, calibraciones con huincha de distintas razas, traducciones o la actualización automática del boletín de Odepa. Abre un *issue* o un *pull request*.

## Licencia

MIT. Puedes usarla, copiarla y modificarla libremente; ver [LICENSE](LICENSE).
