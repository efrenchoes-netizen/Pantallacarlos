# GitHub Actions — compilar iOS gratis (preparado, no publicado)

Fecha: 2026-12-28. Nada conectado ni publicado: falta el sí de Carlos
para crear/subir el repo.

## Qué quedó listo
- `.github/workflows/ios-build.yml` — workflow en `macos-latest`:
  checkout, instala XcodeGen, genera el proyecto desde `project.yml`
  y compila con `xcodebuild` para simulador iOS sin firma
  (`CODE_SIGNING_ALLOWED=NO`). Sin secretos, sin cuenta Apple,
  permisos mínimos (`contents: read`).
- `project.yml` — especificación XcodeGen del target PantallaCarlos
  (iOS 17, SwiftUI + CarPlay). El `.xcodeproj` actual es un
  placeholder; el workflow lo regenera de verdad en el runner.
  El entitlement CarPlay no se incluye en la compilación porque
  Apple aún no lo concede.

## Costo
- Repo público: minutos macOS estándar gratis sin límite.
- Repo privado (plan Free): cuota mensual incluida; macOS consume
  multiplicador, alcanza para compilaciones cortas de prueba.

## Qué NO resuelve
- No firma para el iPhone de Carlos ni instala en el carro.
- No concede el entitlement CarPlay Video + Audio: eso exige
  Apple Developer Program ($99/año, no comprado) y aprobación
  de Apple. Pantalla RAV4 2019 sigue esperando ese permiso.

## Cuando Carlos dé el sí
1. Crear repo en su GitHub (público = gratis total; privado = cuota).
2. Subir esta carpeta `ios-pantallacarlos/` como raíz del repo
   (el workflow espera `project.yml` y `PantallaCarlos/` en la raíz).
3. Pestaña Actions → "iOS build" → Run workflow, o push que toque
   `PantallaCarlos/**`.
4. Revisar el log: si compila, siguiente paso es firma/entitlement.
