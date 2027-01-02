# c64-common

Shared KickAssembler library for my C64 projects: VIC/CIA/SID/KERNAL register names, IRQ and stable raster macros, pseudocommands, sine table generators.

## Usage

Add this folder as a library directory and import what you need:

```
java -jar KickAss.jar main.asm -libdir path/to/c64-common
```

```
#import "constants.asm"
#import "pseudocommands.asm"
```

With VS64, put the path in `project-config.json`: `"includes": ["../common"]`.
Every file has `#importonce`, so importing a file more than once is safe.

| File | Content |
|---|---|
| `constants.asm` | `VIC`, `CIA1`, `CIA2`, `SID`, `KERNAL` register names, IRQ vectors |
| `keyboard.asm` | `KEY`: PETSCII codes of the special keys, as `KERNAL.GETIN` returns them |
| `pseudocommands.asm` | `:wait`, `:inc16`, `:dec16`, `:add16`, `:mov16`, `:pusha`, `:popa`, `:ack` |
| `macros.asm` | IRQ setup, screen scrolling macros, `AssertSamePage()` |
| `raster.asm` | `StabilizeIrq()`: stable raster with a double IRQ, `StabilizeLightPen()`: with a light pen latch, no IRQ |
| `sine.asm` | `GenerateSine()`, `SineTab()`, `CosineTab()` |
| `bits.asm` | `RotateRight()`, `RotateLeft()`: rotate a byte while assembling |
| `side_border.asm` | `SideBorder()` |
| `sequence.asm` | `PtWaitTicks()`, `PtCall()`, `PtFrames()`: scripts that run once per frame and go on where they stopped |
| `sid.asm` | `DetectVersion()`: 6581 / 8580 detection |

Built with KickAssembler 5.25.

## Credits

- `constants.asm` started from a constants file found online; I no longer know the original source or author. If you recognise it, please open an issue so it can be credited properly.
- The KERNAL routine descriptions in `constants.asm` follow the list at https://sta.c64.org/cbm64krnfunc.html.
- `StabilizeIrq()` in `raster.asm` is based on the stable raster routine at https://codebase64.net/doku.php?id=base:stable_raster_routine.

## License

MIT, see `LICENSE`. The credits above apply to the parts they name.
