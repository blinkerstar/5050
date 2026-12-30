# Auditoría y cambios — 5050

Fecha de auditoría: 2026-12-30

## Diagnóstico del PATCH proporcionado

Archivo examinado: `hs magic - antena.3105`.

El archivo utiliza el identificador `3105PATCH` y contiene un envelope Property List binario. Sus metadatos observados son:

- `schemaVersion`: 9
- `keyAADVersion`: 9
- `isPasswordProtected`: true
- `kdfIterations`: 250000
- `packageID`: `DE8F4B21-08F5-4133-A8A0-8D7673B03A74`
- `encryptedPayload`: 47,597 bytes

La aplicación original solo admitía los esquemas 1 y 2. Por ello, `PatchPackageCodec.parseEnvelope` devolvía `unsupportedVersion` antes de intentar descifrar el archivo. Esa es la causa directa del mensaje de versión incompatible.

La contraseña automática ya estaba configurada en `PatchProjectStore.swift` como `discord.gg/privatev1`; el flujo de importación intentaba usarla silenciosamente. El bloqueo ocurría antes, durante la validación de la versión.

## Verificaciones criptográficas ejecutadas sobre el PATCH real

Con la contraseña indicada se comprobó:

1. Derivación PBKDF2-HMAC-SHA256 con 250.000 iteraciones.
2. Descifrado AES-GCM de la clave de contenido usando AAD de esquema 9.
3. Coincidencia del SHA-256 de la clave con `keyFingerprint`.
4. Descifrado AES-GCM del payload usando AAD de esquema 9.
5. Coincidencia del identificador del proyecto con el identificador del envelope.
6. Coincidencia del SHA-256 de los datos de reemplazo con `replacementDigests`.
7. Rechazo de contraseña incorrecta.
8. Rechazo de un payload alterado.
9. Validación de identificador de bundle, rutas relativas y ausencia de destinos duplicados.

Contenido observado: nombre `hs magic + antena`, 6 directorios y 1 regla de reemplazo. El payload contiene campos adicionales (`author`, `isPrivate`, `settings`, `containerKind`, entre otros) que el modelo actual no representa; los campos obligatorios que sí consume el importador están presentes. No existe una clave `description` en el payload examinado, por lo que no se puede afirmar que haya una descripción independiente que conservar.

## Cambios realizados

- `PatchPackageCodec.swift`: ahora admite explícitamente los esquemas 1, 2 y 9. Se mantiene el esquema 2 para los paquetes nuevos que genera la aplicación. No se acepta indiscriminadamente cualquier versión intermedia o futura. Se conserva la autenticación AES-GCM, el fingerprint, PBKDF2, los límites de iteraciones y la validación de payload/digests.
- `PatchProjectStore.swift`, `PatchProjectsView.swift` y `PatchProjectLibrary.swift`: la importación y el desbloqueo de un PATCH bloqueado usan la contraseña automática. Se eliminó el diálogo de contraseña de importación, por lo que el usuario no tiene que escribirla; si la validación falla, la operación se rechaza.
- `ContentView.swift`: barra flotante inferior con solo dos categorías, `50/50` y `Configuración`, selección animada, cápsula oscura, borde claro e iconos/textos blancos. Usa `safeAreaInset` para reservar espacio y respetar el área segura inferior.
- `SettingsView.swift`: reorganización visual en tarjetas de información, compatibilidad y comunidad; conserva los destinos de Discord y TikTok y los datos existentes.
- `DesignSystem.swift`: paleta global monocromática y tokens semánticos en escala de grises.
- `App.swift`: apariencia oscura consistente para evitar superficies claras del sistema.
- `OnboardingView.swift`, `FileBrowserView.swift`, `FolderPatchSelectionView.swift`, `PatchProjectEditorView.swift`, `PatchProjectsView.swift` y `WallpaperLabView.swift`: estados y acentos de color convertidos a blanco/grises.
- `.github/workflows/build-ipa.yml`: runner `macos-15`, selección de Xcode disponible mediante `xcode-select -p`, comprobación de proyecto/esquema y detección del único `.app` del archive. El empaquetado ya no depende del nombre histórico `3105.app`.
- `ThreeOneOSFive.xcodeproj/xcshareddata/xcschemes/3105.xcscheme`: añadido porque el ZIP recibido no contenía un esquema compartido, aunque el workflow invocaba `-scheme 3105`.

## Archivos modificados y añadidos

Modificados:
- `.github/workflows/build-ipa.yml`
- `ThreeOneOSFive/App.swift`
- `ThreeOneOSFive/ContentView.swift`
- `ThreeOneOSFive/helpers/PatchPackageCodec.swift`
- `ThreeOneOSFive/helpers/PatchProjectLibrary.swift`
- `ThreeOneOSFive/helpers/PatchProjectStore.swift`
- `ThreeOneOSFive/views/DesignSystem.swift`
- `ThreeOneOSFive/views/FileBrowserView.swift`
- `ThreeOneOSFive/views/FolderPatchSelectionView.swift`
- `ThreeOneOSFive/views/OnboardingView.swift`
- `ThreeOneOSFive/views/PatchProjectEditorView.swift`
- `ThreeOneOSFive/views/PatchProjectsView.swift`
- `ThreeOneOSFive/views/SettingsView.swift`
- `ThreeOneOSFive/views/WallpaperLabView.swift`

Añadidos:
- `AUDIT_REPORT_5050.md`
- `ThreeOneOSFive.xcodeproj/xcshareddata/xcschemes/3105.xcscheme`

No se eliminó ningún archivo del ZIP original.

## Pruebas realizadas

| Prueba | Resultado |
|---|---|
| Lectura de ZIP y listado de archivos | Ejecutada |
| Inspección del envelope PATCH | Ejecutada |
| Descifrado con contraseña automática | Correcto |
| Fingerprint de clave | Correcto |
| Descifrado del payload | Correcto |
| Integridad SHA-256 del reemplazo | Correcta |
| Contraseña incorrecta | Rechazada |
| Payload alterado | Rechazado |
| Validación estructural de rutas y destinos | Correcta |
| Sintaxis de todos los archivos Swift (`swiftc -frontend -parse`) | Sin errores |
| Parseo de YAML del workflow | Correcto |
| Parseo XML del esquema Xcode | Correcto |
| Parseo de `Info.plist` | Correcto |
| Compilación Xcode / archive | No ejecutable en este entorno Linux |
| Generación e inspección de IPA | No ejecutable en este entorno Linux |
| Importación dentro de la app/simulador iOS | No ejecutable en este entorno Linux |
| Instalación real y activación/desactivación en dispositivo | Pendiente de prueba en iOS |

## Límites y pendientes

Las pruebas criptográficas y estructurales del PATCH sí se ejecutaron sobre el archivo real. No se afirma que el PATCH ya haya sido importado en una instancia de 5050: para demostrarlo hace falta compilar y ejecutar la app en Xcode/simulador o dispositivo iOS. Tampoco se generó una IPA en este entorno, porque no hay Xcode ni SDK de iOS disponibles.

El workflow actualizado está preparado para ejecutar esas comprobaciones en un runner macOS de GitHub Actions. El artefacto que genere será unsigned, igual que el flujo anterior; no equivale a una IPA firmada para distribución.

No se eliminaron archivos de la biblioteca del usuario ni se cambió el proceso de instalación/aplicación de reglas.
