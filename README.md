# ZX Spectrum 8-bit

Repositorio para desarrollos de 8 bits. El primer proyecto es un programa en
ensamblador Z80 para ZX Spectrum 48K que anima un bloque de 8x8 píxeles con
rebote horizontal.

## Código fuente

- `src/main.asm`: inicialización de pantalla y bucle de animación.

## Compilación

Se necesita [sjasmplus](https://github.com/z00m128/sjasmplus). Desde la raíz
del proyecto, crea la carpeta `build` y ejecuta:

```powershell
sjasmplus src/main.asm
```

El snapshot se genera como `build/juego.sna`. Puede abrirse con un emulador
compatible con ZX Spectrum 48K, como ZEsarUX.
