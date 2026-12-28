# PantallaCarlos iOS — CarPlay Video (clean-room)
Fecha: 2026-12-28. Proyecto Swift propio, inspirado solo en la idea de funciones de C Browser/CarTV. Sin mapas. Sin copiar código, marcas ni diseño propietario.

## Qué es
- App iPhone con navegador web (WKWebView), mosaicos grandes YouTube/web, barra URL/búsqueda, marcadores.
- Escena CarPlay: usa plantilla de lista CarPlay para elegir destino y, si Apple concede entitlements CarPlay Video + Audio, ventana de video CarPlay para mostrar el contenido web/video.
- Netflix: no se promete; DRM lo bloquea en navegador iOS/CarPlay. YouTube/web es el objetivo realista.

## Lo que falta y no se hizo sin sí de Carlos
1. Cuenta Apple Developer paga ($99/año) — NO comprada.
2. Solicitud de entitlements CarPlay (Video + Audio) a Apple — NO enviada. Borrador en `solicitud-entitlements-apple.md`.
3. Mac con Xcode para compilar/firmar — la gaming PC Windows no compila iOS.
4. Prueba en RAV4 2019 / CR-V 2018 solo tras entitlement aprobado e instalación TestFlight.

## Riesgo honesto
Apple puede negar el entitlement de navegador/video, rechazar la app o cerrar la ventana no documentada en cualquier iOS. Video oficial CarPlay es estacionado y en carros compatibles; uso en movimiento en NY es distracción sancionable. Uso estacionado o pasajero.

## Estructura
- `PantallaCarlos/` código Swift, Info.plist, entitlements.
- `PantallaCarlos.xcodeproj/project.pbxproj` proyecto Xcode mínimo.
- `solicitud-entitlements-apple.md` borrador listo para enviar con sí.
