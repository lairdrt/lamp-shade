# Full-size K5 prototype — V3 Organic support baseline
Date: 2026-12-10. Status: accepted slicing configuration, first physical full-size prototype pending validation. This is not an installation-qualified design.

## Authoritative project
The authoritative artifact is the Bambu Studio-generated upload `Lamp-Shade-K5-V3(3).3mf` (6,520,078 bytes). Preserve it unchanged as `prints/Lamp-Shade-K5-V3-Organic.3mf` when adding the binary to this repository. The exact uploaded archive has been backed up in the user's persistent ChatGPT Library as `Lamp-Shade-K5-V3-Organic.3mf`. The binary is not included in this documentation commit; the connector could not transfer the local binary directly.

- Archive SHA-256: `6b436b050d5e1d477e731973dfbdcdfcfe8b207414b16ab4200f755ffabdad42`
- Git blob SHA-1 of archive: `1a066b130d70e8a763de63a09632a85ae9282e3a`
- ZIP integrity check: passed.
- `Metadata/project_settings.config`: 638 keys, SHA-256 `e9be77deb6bfac253e2d2d1a329fc3f9aa51ce0dc71dbacf7a0a0fed4f1b78c9`.
- `3D/Objects/object_1.model`: SHA-256 `988333ec34324babd881f74d307f4c57dbb917a08cc9d8b0e28df8745d657fa8`, byte-for-byte identical to the preceding V3(2) project; metadata reports 495,360 triangles and no mesh fixes.
- Relative to V3(2), only two functional global configuration keys changed: `support_style`: `default` -> `tree_organic`; `support_threshold_angle`: `40` -> `30`. The preset-difference metadata was also updated. Geometry unchanged.

## Geometry and material
Project object name: Lamp-Shade-V022-Ring-1.5mm-Dome-K5.stl. Nominal design: OD 228 mm, height 75 mm, 1.5 mm dome transitioning to nominal 2 mm mounting ring, V0.22 reinforced ramp and accepted tab/indent geometry. Full project mesh was generated outside the repository while connector access was unavailable; exact correspondence with editable OpenSCAD has not been independently established. Repository `models/lamp-shade.scad` remains the accepted V0.22 2 mm dome source (blob `366b53d0fa82702ea0475c5265da39fc83267cc8`). Do not silently change that source or label it equivalent to this project mesh. Synchronize a separate source revision only after geometric verification.

Material: Kexcelled K5 PETG Diffuse White, 1.75 mm, Amazon ASIN B0DLKR7NGF. Bambu P1S, 0.4 mm nozzle, textured PEI, AMS physical slot A3; map project filament 1 to A3 in print confirmation. Project filament preset display name remains Bambu PETG Translucent @BBL X1C, but embedded vendor is Kexcelled and the temperatures and other overrides are material-specific. Do not replace the project filament with AMS defaults or change the printer preset solely because the inherited process display name is X1C.

## Verified embedded settings
Values below are read from the uploaded final archive (first active extruder value where arrays contain multiple entries). Full 638-key configuration is embedded in the authoritative 3MF; this table is a selected record, not a complete importable preset.

| UI area | Parameter | Value |
|---|---|---|
| Quality | Layer height / initial layer | 0.20 / 0.20 mm |
| Quality | Wall generator | Arachne |
| Quality | Seam position | Back |
| Quality | Smart scarf / angle | enabled / 155 degrees |
| Quality | Override filament scarf | enabled |
| Quality | Process scarf type | external (Contour in UI) |
| Quality | Scarf entire loop / inner wall joints | off / on |
| Quality | Scarf start / gap / length / steps | 10% / 0 / 10 mm / 10 |
| Quality | Filament scarf type | none (process override takes precedence) |
| Strength | Wall loops | 5 |
| Strength | Sparse infill | 100%, alignedrectilinear |
| Speed | Outer wall / inner wall / internal solid infill | 60 / 100 / 80 mm/s |
| Speed | Support / support interface | 80 / 40 mm/s |
| Support | Type / style | tree(auto) / tree_organic |
| Support | Threshold | 30 degrees |
| Support | Critical only / build plate only / remove small overhangs | all off |
| Support | Top / bottom Z gap | 0.24 / 0.24 mm |
| Support | Top / bottom interface layers | 3 / 2 |
| Support | Top / bottom interface spacing | 0.25 / 0.50 mm |
| Support | XY clearance | 0.75 mm |
| Support | Independent support layer height | off |
| Support | Branch diameter / distance / angle | 2 mm / 5 mm / 45 degrees |
| Others | Brim | outer only, 3 mm, 0.1 mm gap |
| Filament | Nozzle initial / other | 240 / 240 C |
| Filament | Textured PEI initial / other | 75 / 75 C |
| Filament | Flow ratio | 0.95 (starting estimate, not calibrated) |
| Filament | Max volumetric speed | 10 mm3/s (experimental) |
| Filament | Fan min / max / auxiliary | 20% / 30% / 0% |

Bottom interface layers and spacing are not exposed in the user's UI; retain their stored values. Do not confuse process support speed with support type. All filament values were reported correct by the user. Earlier externally generated 3MF imports silently reverted layer height, seam and several support parameters; the user's saved Bambu Studio V3 is authoritative. Future modifications must use this native project, compare accepted settings after opening, and preserve all unrelated entries.

## Slicer estimates (observed in Bambu Studio preview, not measured print results)
| Metric | V3 default trees, 40 degrees | Final V3 Organic, 30 degrees |
|---|---:|---:|
| Layers | 375 | 375 |
| Total time | 23h43m | 19h01m |
| Model filament | 144.66 g | 144.66 g |
| Support base | 173.87 g | 122.20 g |
| Support interface | 6.82 g | 6.81 g |
| Total filament | 325.35 g | 273.66 g |
| Support base time | 10h52m | 7h46m |
| Support interface time | 35m28s | 35m24s |
| Travel time | 3h51m | 2h12m |

20% reduction in estimated total time and approximately 29% less support material. Model consumption and geometry unchanged. Stop optimizing for this first full-size prototype.

## Validation gates and next steps
Print, inspect adhesion, crown, external finish, light uniformity, support removal, and reinforced ramp/nub retention. Confirm actual fixture clearance, operating temperature, creep and retention before permanent overhead installation. No filament family specification establishes safe luminaire use. Retain the earlier V0.22 code baseline and both V3 project backups. Add the exact 3MF binary and extracted settings to GitHub when direct binary transfer is available; do not reconstruct them from the selected values above.

To verify and extract the full configuration after obtaining the original file:
```bash
sha256sum prints/Lamp-Shade-K5-V3-Organic.3mf
unzip -p prints/Lamp-Shade-K5-V3-Organic.3mf Metadata/project_settings.config > prints/Lamp-Shade-K5-V3-Organic.project_settings.json
sha256sum prints/Lamp-Shade-K5-V3-Organic.project_settings.json
```
Compare with the recorded SHA-256 values above.
