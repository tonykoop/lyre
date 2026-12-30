# lyre-B · Do the saved cases cover tuning?

**LY12 — No, under a literal simultaneous reading of assembly 28.** This is an analytical comparison to fixture inputs. Actual joint capacity remains undetermined. No loads below are test instructions.

## Decision and controls

Compare vertical load magnitude with the saved yoke and single-hook inputs of 490 and 250 N. Exceedance disproves coverage by that component alone. Staying below it cannot establish strength. The packet also sets factor ≥2 for hook and yoke, movement ≤1 mm for each, factor ≥3 and movement ≤1.5 mm for the board. No independent solver results or bench measurements establish those endpoints.

| Fixed geometry, ideal flexible strings | Sum T (N) | Yoke down (N) | Bass / treble hook up (N) | Bridge into board (N) |
|---|---:|---:|---:|---:|
| Nominal |482.41|481.98|234.46 / 243.97|74.31|
| A4 unchanged, other twelve +100 cents |536.42|535.95|263.40 / 268.59|82.63|
| Nominal pitch, all loaded masses +5% |506.53|506.08|246.91 / 256.17|78.02|

The second row takes “one note” as one chromatic step. No string exceeds A4. It is a boundary check, not an expected tuning habit. The third is exploratory, with no measured production tolerance. Only +1.66% uniform mass raises vertical yoke demand to 490 N. With mass fixed, a semitone multiplies each affected tension by 2^(1/6). Zero tension gives zero reactions. The reported 482 N and about 74 N agree within rounding. The saved yoke also applies 22 N forward versus 12.48 calculated, so its response cannot simply be scaled by the vertical ratio.

## Independent reconstruction

Use source/main.asm.txt string_0 through string_12, source/string.part.txt crest, nut and hitch, source/hook.part.txt mid and source/base.part.txt. World coordinates in mm run toward treble, rear and up. For n=0…12, k=6−n, diameters d in mm are 0.45, 0.45, 0.50, 0.50, 0.55, 0.55, 0.60, 0.65, 0.65, 0.70, 0.75, 0.80, 0.85. Use f=440·2^(−n/12) Hz. From bridge to nut use vector V=(4.7625k,14.0375,538+(23.3375+0.1d)tan 9.5°). L=|V|/1000 m and μ=1140π(d/2000)² kg/m. T=μ(2Lf)² N assumes circular nylon with equal segment tension, neglecting friction, stiffness, stretch and seating. No simulator multipliers enter.

A4 gives L=0.542847 m and 41.38 N. Tensions in order to 0.01 N are 41.38, 36.83, 40.48, 36.04, 38.84, 34.60, 36.68, 38.35, 34.17, 35.32, 36.15, 36.66, 36.91. Sums use unrounded values.

Let unit(v)=v/|v|. In the yz plane use bar center B=(−9.291,26.899) from STEP 1.19 and C=(−9,14.5+tan 14°+9.525/cos 14°). Hitch H=B+(3.76875+d/2)unit((−21.15,122)−C). Tail force P=T·unit((−21.5−0.1d,122)−H). Treble reaction magnitude components follow from moments about bass at x=−61.11875, giving ΣP(0.5+k/11). Bass takes the remainder. This treats the bar as rigid with two supports and no end couples. Nominal hook vectors in yz are (−30.32,234.46) and (−31.50,243.97) N. Their sum balances the bar load with opposite support signs. Yoke load is −ΣT·unit(V). Bridge receives the negative sum of yoke and tail vectors, closing force balance by construction. This does not solve three individual foot reactions.

## LY01 and LY13 · Where does the leg bear?

For a straight round section at y=p and z=14.5+(p+10)tan 14°, use M=|(B_y−p)F_z−(B_z−z)F_y| in N mm and σ=32M/(π·6.35³) MPa. With nominal treble force, p=0 reproduces 77.8 MPa near the panel front. First basswood at p=3.96875 gives 2954 N mm and 117.5 MPa. At an illustrative 6 mm effective support this becomes 137.9 MPa and the sharp case gives 151.8 MPa, above 300/2=150 MPa using the assumed yield. At the actual fixture spot (−9.79,30.87) and force (−32,250), first basswood gives 120.4 MPa. The 78 MPa figure cannot be credited at that plane without additional support. Section estimates exclude curved-wire concentration, residual stress, distributed bearing and creep. STEP leaves 0.05 mm radial clearance in both panel and base. Bearing order is unresolved.

## Evidence and next decision

| Quantity | Grade and outcome | model_fit | input_quality | verification | reproducibility | validation | uncertainty | applicability |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| Ideal vertical load coverage | E3, not met over stated boundary | 2 | 2 | 3 | 3 | 0 | 2 | 2 |
| Straight-leg stress by assumed support | E3, exploratory | 2 | 1 | 2 | 3 | 0 | 2 | 1 |

Independent arithmetic rerun, with input geometry and signs checked against STEP and reported totals. No physical mass or contact calibration, independent numerical benchmark across the range or failure model. Reported solver summaries alone are at most E2 for their fixture quantities. The engineering evidence screen lacked manifest.json. Six source definitions and findings-response.md lack mesh, raw reactions, refinement and braced replay data. Solver replay and physical tests NOT RUN.

First reconcile the bend warning and define simultaneous pitch tolerances. Obtain rated material and knot data, measured loaded mass by gauge and a qualified assessment of formed stock. Reconsider only with bounded demands, validated joint reactions and guarded representative evidence for support location, retention, permanent set and creep. Panel contact contradicts LY01. Stop progression on damage, migration or loss of margin.

## Replay and provenance

Python 3.12.3 and OCP 7.8.1.1. Commands from the export root with WORK denoting the report work directory and the specified local OCP environment active. The reviewer geometry helper in work uses the OCP 7.8 TDF_LabelSequence import. No packet code executed.

```sh
sha256sum -c files.sha256
python3.12 -B "$WORK/check.py"
python3.12 -B "$WORK/parts.py"
python3.12 -B -u "$WORK/fit.py"
python3.12 -B "$WORK/loads.py"
```

SHA-256 of files.sha256 is a3ed04a31a294797c87969182e62f573e892de1a766a1f0cb2928b285b7ae8d7. All 56 individual SHA-256 values are in review.json under sources. Independent calculation script digest follows.

b586ea7226e5e02d51a377598be603b9772efde67e2f18e92a14e30ad30f1ba4  loads.py
