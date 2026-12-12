# Crux35 antenna mounts

3D-printable antenna mounts for the Happymodel Crux35 (3.5", 150 mm wheelbase).
Designed in SolidCraft; each part ships as `.stl` (print), `.step` (CAD) and `.sc` (parametric source).

CI rebuilds every `.sc` with `solidcraft-cli` 0.48.1 on Windows and fails if the committed `.step`/`.stl` differ from a fresh export.
After editing a design, regenerate its exports with `scripts/check-exports.sh --update` (Git Bash, same CLI version).

## VTX antenna mount (`vtx-antenna-mount/`)
Snaps onto the two rear standoffs (4 mm, 20 mm apart) between the frame plates.

- Holds a VTX antenna with a 4 mm plastic stem (27 mm long) and a 38 mm bare pigtail.
- Closed 3.6 mm coax tunnel for the bare pigtail behind the poles (wide enough for the U.FL/IPEX plug to pass), then a 4.15 mm stem socket (28 mm grip) with a stop.
- Tube angled 45° up, on the centerline, clear of the props.
- Flat bottom, 6 mm clear of the bottom plate so the XT30 connector fits underneath.
- Clip block 14 mm tall (6–20 mm above the bottom plate; assumes 22 mm between plates).

Install: feed the U.FL connector in from the rear of the tube, then push the clips onto the poles from behind.
Print: PETG or TPU, standing on the clip bottoms, no supports.

Key parameters: `clip_h`, `z0`, `ant_z`, `ant_ang`, `coax_free`, `coax_bore`, `stem_grip`, `fit`, `snap_gap`.

## ELRS T-antenna holder (`elrs-t-holder/`)
Replaces the stock top-plate ELRS holder (without its center tube).

- Screws onto the two rear standoffs on top of the top plate (M2, ~2 mm longer than stock).
- Two flat legs, in line with the screws, end in 1.8 mm loops that hold the T crossbar left–right.
- Rounded inside corners.

Print: TPU, flat, no supports.

Key parameters: `hole_sp`, `tab_sp`, `loop_y`, `loop_od`, `arm_d`.
