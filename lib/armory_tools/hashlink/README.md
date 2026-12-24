# hashlink

HashLink JIT runtime, runs Kha's Kore-HL backend as bytecode. Everything is built from the HashLink sources in the Kha submodule (`Kha/Backends/Kore-HL/hl`), where the licenses are too.

- `Sources`, `extraParams.hxml`: Haxe library added to the project on Play.
- `bridge`: builds the binaries from the Kha submodule.
- `windows_x64`: built binaries, with one `kha.hdll` per graphics API.

## Building kha.hdll

Rebuild it when Kore or `Kha/Backends/Kore-HL/kinc-bridge` change. New natives also need a line in `bridge/prims.h`.

```bash
cd bridge
../../../../Kha/Kore/Tools/windows_x64/kmake.exe --dynlib --compile --noshaders -g direct3d11
```

Move the resulting `bridge/kha.dll` to `windows_x64/direct3d11/kha.hdll`. Do the same with `-g opengl` for `windows_x64/opengl`.

`recast.hdll` builds the same way, without `-g`, from `lib/haxerecast/hl`.

## Building HashLink

Rebuild it when `Kha/Backends/Kore-HL/hl` changes, starting with `libhl`:

```bash
../../../../Kha/Kore/Tools/windows_x64/kmake.exe --kfile libhl.js --to build/libhl --dynlib --compile --noshaders
```

Move `bridge/libhl.dll` and `bridge/build/libhl/x64/Release/libhl.lib` to `windows_x64`. Then build `fmt.js` and `ssl.js` the same way, renaming the results to `.hdll`, and `hl.js` without `--dynlib`.
