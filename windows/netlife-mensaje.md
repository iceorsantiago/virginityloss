# Mensaje para Netlife

Completa los datos entre corchetes **solo al enviarlo**. No los guardes aquí: este repositorio es público.

**Antes de enviarlo:** en la misma laptop, Debian funciona bien; solo falla Windows. Eso apunta más al controlador Realtek de Windows que al router. Prueba primero un controlador más nuevo de Lenovo, y escribe a Netlife si el problema sigue o si falla también en otros equipos.

## Mensaje para chat o correo

> Buenas, soy [NOMBRE], titular o usuario del contrato [NÚMERO DE CONTRATO].
>
> Tengo un problema con el Wi-Fi del router que me instalaron. Mi laptop se conecta a la red de 5 GHz con 99 % de señal y recibe una dirección IP, pero aparece "Sin Internet". Por cable, el mismo router funciona bien.
>
> Ya hice estas pruebas:
>
> - Conectado por Wi-Fi 6 (802.11ax), el router 192.168.100.1 no responde al ping: 100 % de pérdida. Tampoco cargan las páginas web.
> - Reiniciar el adaptador Wi-Fi de la laptop no lo solucionó.
> - Al forzar la laptop a usar Wi-Fi 5 (802.11ac), el router responde a todos los pings y el internet funciona.
> - En la misma laptop, la red funciona bien con Linux. El problema aparece con Windows 11.
>
> Por eso creo que no es un problema de la fibra, del DNS ni de la contraseña, sino de compatibilidad entre el Wi-Fi 6/7 del router y algunos equipos. Antes tuve un problema parecido con otra laptop.
>
> Les pido por favor:
>
> 1. Revisar si hay una actualización de firmware para el router e instalarla.
> 2. Si el problema continúa, desactivar 802.11be (Wi-Fi 7) y MLO en la red de 5 GHz.
> 3. Si aún continúa, configurar la red de 5 GHz en modo 802.11a/n/ac.
> 4. Si nada de esto funciona, cambiar el router por otro modelo.
>
> Por favor, mantengan el mismo nombre de red y la misma contraseña, y avísenme antes de reiniciar el router. ¿Me pueden dar un número de ticket para hacer seguimiento?
>
> Gracias.

## Versión corta para llamada

> Mi laptop se conecta al Wi-Fi de 5 GHz y recibe IP, pero no puede hacer ping al router 192.168.100.1. Por cable sí funciona. Si fuerzo Wi-Fi 5 en la laptop, el Wi-Fi también funciona; con Wi-Fi 6, no. Necesito que actualicen el firmware del router o que desactiven 802.11be y, si hace falta, 802.11ax en la red de 5 GHz. ¿Me da un número de ticket, por favor?

## Si te responden con lo básico

- **"Reinicie el router":** acepta. Después pon la laptop otra vez en Wi-Fi 6 y repite la prueba antes de decir si se arregló.
- **"Es su laptop":** "Puede influir, pero por cable funciona y por Wi-Fi 5 también. Necesito que revisen el firmware y el modo inalámbrico del router".
- **"Su internet está bien desde aquí":** "Sí, la fibra funciona. El problema está entre el Wi-Fi 6 del router y la laptop".

## Datos que pueden pedirte

- Modelo del router: [está en la etiqueta del equipo]
- Laptop: Windows 11, tarjeta Realtek RTL8852BE Wi-Fi 6, controlador 6001.15.123.357
- Red: 5 GHz, canal 36, WPA2-Personal
- Fecha de la prueba: 17 de diciembre de 2026
