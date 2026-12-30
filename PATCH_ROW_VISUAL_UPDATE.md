# 5050 — actualización visual de las filas de PATCH

Se actualizó únicamente `ThreeOneOSFive/views/PatchProjectsView.swift`.

- Cada PATCH conserva y muestra su nombre original (nombre del proyecto o nombre del archivo).
- Debajo se muestra la etiqueta `avatar`.
- Las filas usan una superficie gris carbón/negra, esquinas amplias y borde sutil.
- El control de activación se dibuja como un switch monocromático de mayor tamaño, con animación.
- Se conserva el callback existente `onToggle`; los errores revierten el estado visual del switch.
- Los PATCH bloqueados continúan teniendo el control deshabilitado.

No se modificaron el formato del paquete, el descifrado, la contraseña, la validación, el almacenamiento ni el proceso de instalación.

Validación realizada en este entorno: revisión estática del cambio y comprobación de que el bloque Swift sustituido queda presente una sola vez. No se ejecutó Xcode ni un simulador iOS; por tanto, esta actualización visual no se declara compilada ni probada en dispositivo.
