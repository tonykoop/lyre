# Greek lyre with thigh saddle · lyre-B

**Evidence level L1**

One full-size export. STEP 1.n denotes assembly occurrence in world mm, x toward treble, y rearward, z up. Compared nominal B geometry, instructions, six test definitions and calculated service loads against all A criteria.

## Limits

No machine or jig assemblies, measured stock, qualified material data, native rebuild, solver replay or physical tests. Gaps refer to exported poses. No clearance for fabrication, loading, use or publication.

## Next test

Resolve the forming warning and load envelope with qualified review first. Independently check the padded inert mockup and dimensioned fixture layouts before committing stock.

## Changes since lyre-A

- LY01 · needs-test (blocker) → open (blocker). Previous evidence — Equilibrium gives about 234 and 244 N upward at the two hooks. At the first basswood support the treble leg sees about 2.98 N·m, or 281 MPa nominal bending on Ø4.7625 against the source’s 300 MPa yield. One semitone high across the set multiplies demand by 1.122. No hook test supplied. STEP shows 0.90 mm free bar travel to nearest hook surface and 0.40 mm spruce clearance on the left.
- LY02 · open (blocker) → open (blocker). Previous evidence — 13 STEP cones. Source Ø8.45 starts 4 mm above the crown. Over 45.275 mm at 1.432° half-angle the axial exit is Ø6.19, about Ø6.20 at the curved lip. A ¼ in through pilot is Ø6.35. A blind pilot could avoid this but lacks a stop. STEP gaps to 1.28 and 1.29 are 0.025 mm, consistent with display clearance.
- LY03 · open (blocker) → needs-test (blocker). Previous evidence — Mark is requested before arm trial. Source mouth x=±113, y=33.3375, z=276 mm is a virtual plane. STEP socket wall reaches z=287.17. With a full 266.7 mm blank above z=41.275, center entry shifts outward 1.96 mm and travel to CAD floor is about 95.8 mm. Ø35.025 bore ends at y=50.85, only 0.744 mm before the lamination seam. Matched nominal bit and rod give zero clearance versus 0.05 mm radial in both STEP pairs.
- LY04 · needs-test (blocker) → needs-test (blocker). Previous evidence — Ideal 13-string sum 481.28 N. Yoke resultant (−0.46,−12.41,−480.86) N versus (0,−22,−490). Half loads are plausible screens. A fixed foot suppresses rocking and a fixed front suppresses panel motion. The arm loads a fillet and bore. Neither proves glue or lower ledge contact. No solved results.
- LY05 · open (blocker) → needs-test (blocker). Previous evidence — The 101.6 mm radius runs along x with 14.075 mm crown across 103.188 mm assembled depth. Bare base spans only 95.25 mm. Flare begins at |x|=80 with R45 transition. A single transverse template cannot guide a straight blade through the changing ends. Optional CNC stands the frame on this relieved surface.
- LY06 · open (major) → needs-test (major). Previous evidence — STEP rotated about x by atan(74/95.25) measures 164 × 150.17 × 47.083 mm. The 47.625 mm blank leaves 0.542 mm normal before surfacing. Even 3.175 mm vertical waste needs 2.51 mm normal. Length leaves 1.10 mm total.
- LY07 · open (major) → needs-test (major). Previous evidence — Bone center depth 4.5−(4.55−0.6)=0.55 mm and nut depth 2.7−(2.9−0.6)=0.40 versus half gauges 0.225–0.425. STEP outer strings clear bone by 0.050/0.045 mm and share 0.013/0.022 mm³ with nut despite mesh summary. Flexible paths can settle.
- LY08 · needs-test (major) → needs-test (major). Previous evidence — A4 Ø0.45 at 542.206 mm needs 41.28 N or 259.5 MPa nominal. Simulator factors 0.8928–0.9263 give about 439 N if for_dynamics is unity. No loaded linear densities, creep or knot ratings.
- LY09 · needs-test (major) → needs-test (major). Previous evidence — Calculated +72.65 N into board versus three equal 37 N spots. The setup omits brace compliance and tangential load. STEP bridge and brace touch opposite faces at z=122 with zero common volume. Brace clears 1.2 by 14.98 mm.
- LY10 · open (major) → needs-test (major). Previous evidence — Plan omits eight bought fluted birch Ø9.525 × 38.1 pins, two waxed linen lashings and 13 nylon lengths. Walnut locking dowels are separate. Flexible names and source designations do not specify purchase cuts.
- LY11 · open (minor) → open (minor). Previous evidence — 19½ in is 495.30 mm while 63.5 + 428.45/cos(3.5°) gives 492.75 mm. Extra length may be turning waste.
- LY12 · New finding
- LY13 · New finding

## LY01 · Hook forming warning and support assumption remain unresolved

**BLOCKER · open** — 1.19–21, PDF p3, Hook 1 and assembly 10, 24–25

**Basis**  conflict

**Sources**  step/lyre-assembly.step, build-plan/build-plan.md, build-plan/templates.pdf, source/hook.part.txt, source/base.part.txt, source/tail_hook.test.txt, findings-response.md

**Evidence**  Ø6.35 legs clear base and spruce by 0.050 mm and bar by 0.030 mm on both sides. PDF warns of fracture and requests a different bend or temper while plan specifies half-hard stock on Ø12.7. Treble bending estimate rises from 78 MPa at spruce to 118 at basswood. Reported factor 2.18 assumes rigid restraint. No formed yield, retention or dwell data.

**Consequence**  Cracking, bearing damage or migration could release the bar.

**Revision**  Reconcile template and material specification with a qualified forming review. Establish actual bearing onset, limits and guarded joint evidence before load.

**Acceptance test**  Demonstrate agreed reserve for uneven tuning and overload, no permanent set, migration, crushing or panel contact in a guarded representative joint trial.

## LY02 · Smaller pilot works nominally but seating stop is ambiguous

**BLOCKER · open** — 1.24, 1.28–40, Yoke 3 and Peg 2

**Basis**  conflict

**Sources**  step/lyre-assembly.step, build-plan/build-plan.md, source/yoke.part.txt, source/peg.part.txt, step/pegs.step, source/string.part.txt, findings-response.md

**Evidence**  Seven 20° and six 68° cones. Ø8.45 minus 45.275/20 gives Ø6.186 exit, 0.117 mm radial cleanup over 15/64 in. First of each row has 0.025 mm gap. A 1/8 in stand-off is 3.175 mm with no named reference. If measured to fan start at 10.6 mm, 7.425 mm insertion buries the 6.6 mm eye center. Three thick turns alone span 2.93 mm axially before wire radius. Grip sweep bound from local STEP box gives radius ≤12.29 mm. Same-row axes are 31.75 apart. Adjacent fan centers at axial distances ≥31.2375 diverge by 48°, giving ≥29.95 mm including x offset. These conservative fan envelopes clear each other, excluding fingers, string and other hardware.

**Consequence**  A wrong stop can bury the eye or spoil friction fit.

**Revision**  Dimension a seated gauge line, eye and coil envelope. Verify purchased reamer range, cradle restraint and both loaded tapers including hand clearance.

**Acceptance test**  On scrap verify both axes, exit stock, taper transfer, eye and three-turn clearance after seating. Sweep neighboring grips and fingers through full turns and verify holding torque.

## LY03 · Socket dimensions improved, press travel and restraint unverified

**BLOCKER · needs-test** — 1.2–3, 1.22–23, Side 3

**Basis**  calculated

**Sources**  step/lyre-assembly.step, build-plan/build-plan.md, source/side.part.txt, source/arm.part.txt, source/base.part.txt, source/build_it.tab.txt

**Evidence**  Raw top z=292.10 gives 31.985 from inner edge, 29.369 from front and 79.93 axial travel versus 32.004, 29.464 and 80.01 mm printed. Both Ø34.925 sockets clear Ø34.825 arms by 0.05 radial. Rear web 51.594−50.800=0.794 mm to bonded seam. ±0.1° shifts each crossing about 0.64 mm from entry.

**Consequence**  A shifted tall assembly or table change can misalign the rods or lose restraint.

**Revision**  Document positive block retention, reach and registration across any stroke change. Require equipment review, mirrored sections and gauge results.

**Acceptance test**  Verify press and bit limits with manufacturer guidance. Dry sweep spindle, chuck and clamps, then section mirrored coupons and check two seated rods against a common yoke gauge at z=660.

## LY04 · Single-part fixtures still omit joint reactions and capacity

**BLOCKER · needs-test** — 1.22–27 and side joints, assembly 11–17

**Basis**  unverified

**Sources**  step/lyre-assembly.step, build-plan/build-plan.md, source/arm_pull.test.txt, source/frame_joint.test.txt, source/socket.test.txt, source/yoke_pull.test.txt, findings-response.md, source/arm.part.txt, source/yoke.part.txt

**Evidence**  Calculated yoke vector (−0.46,−12.48,−481.98) N versus (0,−22,−490). Prescribed bass support leaves (0,11.02,245.54) N required at treble plus moment. Reported 0.957/1 mm yoke and 3.08/4 mm arm. Both arm/yoke minimum gaps 0.05 mm. Socket front reportedly takes ~240/245 N. Removing it still fixes the foot. No reaction ledger or bond data.

**Consequence**  Seat closure, roll, pin bearing and peel can change load sharing.

**Revision**  Resolve seats and pin fits under load, export force and moment balance and check bonded joint limits on isolated specimens. Give cord no structural credit.

**Acceptance test**  Meet documented joint margins and displacement limits in for-analysis.md with reaction balance and validated bond and bearing data. Confirm with isolated joints before full loading.

## LY05 · Loose-block sequence improves control, setup remains unverified

**BLOCKER · needs-test** — 1.1, 1.4, 1.14, Base 3, Top 1–2 and assembly 7–9

**Basis**  measured

**Sources**  step/lyre-assembly.step, build-plan/build-plan.md, source/shell.part.txt, source/base.part.txt, source/pad.part.txt, source/top.part.txt

**Evidence**  STEP minimum z at x=0,80,100,115 is 2.22,2.22,7.50,19.24 mm. A straight central profile leaves flare waste. Centered 330.2 stock minus 252.32 finished leaves 38.94 per end before trim. Last 25.4 screw zone leaves 13.54 to finished extremity before cutter and hardware. Face-down hand blending replaces upright routing.

**Consequence**  Air travel alone misses cutting-depth hardware conflicts and actual seated fit.

**Revision**  Check full machine and hold-down envelopes, intermediate support and removal, then compare center, flare and panel sections and record owner fit.

**Acceptance test**  Verify setup against actual equipment limits and dry travel. Check scrap center and end profiles including panel edges, then use a padded inert mockup for seated rocking and wrist reach.

## LY12 · Tuning ceiling exceeds the saved load cases

**BLOCKER · open** — Assembly 28 and hook/yoke fixtures

**Basis**  calculated

**Sources**  step/lyre-assembly.step, build-plan/build-plan.md, findings-response.md, source/tail_hook.test.txt, source/yoke_pull.test.txt, source/string.part.txt, source/main.asm.txt

**Evidence**  With A4 fixed and the other twelve one semitone sharp, none exceeds A4. Ideal yoke vertical demand reaches 535.95 N versus 490 and treble hook 268.59 N versus 250. Even +5% linear mass at target gives 506.08 and 256.17 N. See engineering.md.

**Consequence**  Reported margins may not cover permitted departures. Actual failure is undetermined.

**Revision**  Define a qualified simultaneous pitch and mass envelope and check uneven, transient and sustained cases before loading.

**Acceptance test**  Show all allowed combinations inside verified joint, hook, string and displacement limits with tolerances and balanced reactions.

## LY13 · Slotted panel cannot locate the hook drill by itself

**BLOCKER · open** — Assembly 10, 1.1 and 1.15, both guide slots

**Basis**  conflict

**Sources**  step/lyre-assembly.step, build-plan/build-plan.md, build-plan/laser-soundboard.svg, source/soundboard.part.txt, source/base.part.txt, source/hook.part.txt

**Evidence**  SVG slots 6.45 × 7.65 mm match the panel design. A Ø6.35 tool inclined 14° projects 6.544 mm tall and shifts 0.990 through 3.969 mm. Only ~0.116 mm total height remains for positioning. CAD base bores Ø6.45 versus Ø6.35 instruction. Angle wedge has no defined center registration.

**Consequence**  Offset or fit error can force contact into thin spruce or change retention.

**Revision**  Define registered axes and tolerances from the front datum and reconcile intended push fit with the modeled clearance.

**Acceptance test**  Verify both axes, bore size, bearing and panel clearance in a representative stack through qualified service conditions.

## LY06 · Top now fits nominal stock, physical lands pending

**MAJOR · needs-test** — 1.4, 1.10–13, Top 1–3

**Basis**  measured

**Sources**  step/lyre-assembly.step, build-plan/build-plan.md, source/top.part.txt, step/top.step, source/main.asm.txt

**Evidence**  Rotate STEP +37.844° about x. Envelope 164 × 150.171 × 47.083 mm. Adding 0.794 per edge and 1.588 normal gives 165.59 × 151.76 × 48.67 inside 177.8 × 177.8 × 57.15. Four pin gaps 0.025 mm, no overlap. Source comment still says 1⅞ in.

**Consequence**  Old thickness or stock defects can consume carving and land margin.

**Revision**  Align source note, measure dressed stock and verify both end lands after shaping and drilling.

**Acceptance test**  Nest the rough envelope including allowances within measured stock and verify both end dowel lands.

## LY07 · Gauge-specific paths clear in CAD, bearing untested

**MAJOR · needs-test** — 1.43,49,55 against 1.18 and 1.25, assembly 26–27

**Basis**  measured

**Sources**  step/lyre-assembly.step, build-plan/build-plan.md, source/bone_strip.part.txt, source/nut_strip.part.txt, source/string.part.txt, source/base.part.txt

**Evidence**  A4, E♭4 and A3 show bone gaps 0.0297, 0.0296, 0.0294 mm and nut gaps 0.030 each, zero common volume. Path uses 0.4 gauge with cutter diameter enlarged 0.06. At the nominal crest, 0.4d+0.03 still falls below half gauge for all nine sizes.

**Consequence**  Clearance does not establish single bearing or free movement.

**Revision**  Record loaded witness marks, spacing, tuning return and edge condition at these three stations.

**Acceptance test**  Check both extremes and center under controlled load for single bearing, free tuning, stable spacing and no buzz or cutting.

## LY08 · Physical tensions documented, service limits missing

**MAJOR · needs-test** — 1.43–55, assembly 26–28 and simulation

**Basis**  calculated

**Sources**  step/lyre-assembly.step, build-plan/build-plan.md, source/string.part.txt, source/main.asm.txt, source/try_it.tab.txt, findings-response.md

**Evidence**  A4 at 542.85 mm and Ø0.45 requires 41.38 N or 260 MPa. The 13 sum to 482.41 N. Trial factors 0.8928–0.9263 are disclosed as calibration. Simulation still uses 82° versus current 80.5° nut construction. No knot or dwell measurements.

**Consequence**  Pitch matching cannot bound slip, creep or breaking.

**Revision**  Refresh simulation geometry separately. Obtain limits and measured loaded masses, knot and dwell results for all nine gauges before accepting a tuning range.

**Acceptance test**  Verify measured mass per loaded length and guarded tension versus pitch through dwell for every gauge, including knots and bends, within qualified limits.

## LY09 · Brace dependence identified, reactions still unknown

**MAJOR · needs-test** — 1.15–17, assembly 5 and 23

**Basis**  calculated

**Sources**  step/lyre-assembly.step, build-plan/build-plan.md, source/soundboard.test.txt, source/brace.part.txt, source/bridge.part.txt, findings-response.md, source/string.part.txt

**Evidence**  Bridge and brace touch opposite faces at z=122 without overlap. Both side gaps 14.98 mm. Ideal bridge load (+0.46,+74.31,+3.55) N. Saved case prescribes 3 × 37 N normal. Half-center reported factor 2.72 bare versus 3.65 braced, 0.44 mm braced. Neither distribution trial is supplied for replay.

**Consequence**  Load sharing, sliding, brace peel and creep could invalidate the deflection margin.

**Revision**  Export coupled reactions, contact states and brace bond sensitivity. Verify dwell and recovery on the braced specimen.

**Acceptance test**  Check reaction balance, no lift or sliding and ≤1.5 mm deflection at the declared load and dwell, then measure on a braced sample.

## LY10 · Purchase counts reconcile on paper, kit trial missing

**MAJOR · needs-test** — Buy and assembly 1–27

**Basis**  measured

**Sources**  step/lyre-assembly.step, build-plan/build-plan.md, source/main.asm.txt, source/frame_dowel.part.txt, source/lashing.part.txt, source/string.part.txt

**Evidence**  55 STEP leaves = 4 frame pieces from six boards, 8 frame pins, 6 pad/panels/brace/bridge/bone, 3 bar/hooks, 6 arms/yoke/nut/locks, 13 pegs, 2 lashings and 13 strings. List now covers eight birch pins, two walnut locks, two 8 ft cords and 13 plus nine spare 40 in lengths.

**Consequence**  Schematic turns exclude knot tails and waste.

**Revision**  Count the dry kit and document usable tails after a winding per gauge.

**Acceptance test**  Reconcile dry kit against all 55 occurrences including two laminated sides from four boards and one trial winding per gauge.

## LY11 · Foot datum supplied, seated height still differs

**MINOR · open** — 1.22–24, Arm 2 and assembly 11–13

**Basis**  calculated

**Sources**  step/lyre-assembly.step, build-plan/build-plan.md, source/arm.part.txt, source/side.part.txt, source/yoke.part.txt, source/build_it.tab.txt

**Evidence**  19.40 in gives 492.76 mm versus 492.75 nominal. Both CAD feet end 0.30 mm short of the floor by source depths 63.5 versus 63.8. Printed floor seating gives 292.10+(448.31−80.01)cos(3.5°)=659.71 mm versus seam mark 660.019.

**Consequence**  Two references can put the ledge below the intended crossing.

**Revision**  Specify one seated datum, glue allowance and tolerance. Record both crossing centers on the dry gauge.

**Acceptance test**  Confirm both crossing centers at z=660 after dry seating.

## Reviewed files

- build-plan/build-plan.md · SHA-256 `71025ce4c4042167bbcbe51cc55939543891b2d7a0e8394b15f85490b482dc9b`
- build-plan/laser-soundboard.svg · SHA-256 `3e8c0562260333ec179b84a15b27cb7b747bd9f619d462730db8fcdae5fecd11`
- build-plan/templates.pdf · SHA-256 `9b57488e4a3ffc317b29f443f76f27462538584da27f21a317104079c415bb3e`
- findings-response.md · SHA-256 `bf2b3aef8e23c5499fedb06c9d89c0b0c17dbd6a25b98e0ad42dcd68255c843e`
- source/arm.part.txt · SHA-256 `27776b653416657b93b907344916a058e4ed5bd66934f656c8929b611dd010af`
- source/arm_pull.test.txt · SHA-256 `1d9dffbc884a62935e5ab09c748ad2ec3340219473110b71c169d11ff92a307e`
- source/back.part.txt · SHA-256 `1d831007efc598a2ec7b49cad9048d312898d0b4e41db2c81f8d37d00f773b7c`
- source/base.part.txt · SHA-256 `f50de5efcd27426d60744dc5d678355abd94c91b0722965249c9ed0865b23d60`
- source/bone_strip.part.txt · SHA-256 `8c7f8eaa9df85e44da5884a2331248b492e29af6d2fe3601a7fcb79871a89771`
- source/brace.part.txt · SHA-256 `a532e62e89f2e4e94b98f84cb2b24cdbbe18ef618e7c5226094bd0d84bf099b6`
- source/bridge.part.txt · SHA-256 `0087d8f58562459a6051403400a90eed3b4cdd07d1f56ddd0de4be66ba5f210d`
- source/build_it.tab.txt · SHA-256 `8d5958727349293213097daed3e9f0c6c7284c8497927f2c0b9c5aa13e4d37f8`
- source/change.json · SHA-256 `8311fe30a0bb1b575d725f6f734467da818554766f3862cf89e840a4376cc6d3`
- source/design.json · SHA-256 `46941e18fbec49defdf1801875cb95825095c7c6656d7196c16133df60cadcbf`
- source/dowel.part.txt · SHA-256 `d763e55e7dec9f25a0530c78eadaa5a2fb75399352dffd01a3a82667ad3ed115`
- source/frame_dowel.part.txt · SHA-256 `45db507243bcfb42a57a7fa295c3af65850102016c22e52e0d702feeced0c402`
- source/frame_joint.test.txt · SHA-256 `e76947e97b6b0d8e6389f1e0f1b9616c55c97b3a6649d622c07794e540366edd`
- source/hook.part.txt · SHA-256 `7b28b3983f83eb635456dd022dbd6f9fbd99fb096f5aca3e82734cbc32405e0a`
- source/lashing.part.txt · SHA-256 `ba67be925bd44bcd18acc57c6ed19c3b566454c7f72a6e8b107591721437ac1c`
- source/main.asm.txt · SHA-256 `8384eb6aaca3f4ca641e295c31718875e80e7d1cdaae12065af88e45027c0a44`
- source/manifest.txt · SHA-256 `85605e0c2c274cce710bc39232fadc024c828d3bb10acbf3b5bd202423495f75`
- source/nut_strip.part.txt · SHA-256 `2b9f500995ebb88f0289a93c6252e9514fdfea54a05dd4776acaec3c1021c196`
- source/pad.part.txt · SHA-256 `dc19e8821a30aeb5d244d110ea4bae1181f499e64d72325d8b79a1b07a41786a`
- source/peg.part.txt · SHA-256 `5b15d515bffec9a79881a6b3e79ba084453a7d8bbd570e2566baf7fc79deec7c`
- source/shell.part.txt · SHA-256 `898d6386578f82136a750b2da2ead233f13cd7630db8d006b8738c345dd3c8a7`
- source/side.part.txt · SHA-256 `2cbc82277682b0d2d02ff44b8bfcf6c297bbfddd9b3aa9e5f1e6249b430ece2e`
- source/socket.test.txt · SHA-256 `6ea35ec0d727c48ad2c3a3308f8bda63b705832df4a1d360e7c3381ca7cbf127`
- source/soundboard.part.txt · SHA-256 `6d9549a3de06befd4afc6584b675a3e9f649ac5ce7a0fc0ca060e3fb6b4b99d1`
- source/soundboard.test.txt · SHA-256 `da9da835f44379b9a840cdae0c6ff65990e411bd379c85233627cb96307b19d2`
- source/string.part.txt · SHA-256 `f59b46486990b7580080bbbb5a83d76e42043a888b1a713b28d0701600370ba5`
- source/tail_bar.part.txt · SHA-256 `479b0809ab15812b7d919b12ec5234ae38778c5a672168f7355a2978c6c74ba0`
- source/tail_hook.test.txt · SHA-256 `711c459b9cd15fd30f2026b2b077ddaac2696c336514e5a009934b783464edd6`
- source/top.part.txt · SHA-256 `e623c1c6714a2188cc1bc19dd23aa6ff52e79992341dcd66bdd9dba8f836c547`
- source/try_it.tab.txt · SHA-256 `b7bf274e303f90be6320b2cf695d64ef39be8c6df27c833fcb1e2a4204762365`
- source/yoke.part.txt · SHA-256 `f8e52a21c07c185e6781ea45b73be7a72b7807dc3aab089d513d6735186991d4`
- source/yoke_pull.test.txt · SHA-256 `d1fff36c5909ae10066d075dc4fa2faf627884a76f69c1f1fe0ab02d19917851`
- step/back.step · SHA-256 `76e1636c3f4c55b1dc62c7838f9f9646d8c4b12d1fade800e57a820e5a9effce`
- step/base.step · SHA-256 `9fa7b7acf8212fa144d29e118cbb9353562e2f5a8ad1fe918c441f969c5d7f63`
- step/bass_arm.step · SHA-256 `e4afc41df894acc59ddb55f4c0c63a707ecf0d078b2c3b2b50c3d9a43921f013`
- step/bass_side.step · SHA-256 `3b42bc306d82995ac69bbc674998a898ef5317ed79343c134e65eef4d28f8442`
- step/bone.step · SHA-256 `380614dc3ea12a1350c1a8abc4c0fc3e097b7b81982e1764bf65be116356fe4b`
- step/brace.step · SHA-256 `87c4607d678d7ab20a5d3482f162716e5ed0e1dd77f0ab0fa684aeb8fa32b34e`
- step/bridge.step · SHA-256 `8cf7d559d2c6a17e689b5dd59f06dce710484b0955308e7d0555d25b647df81b`
- step/dowels.step · SHA-256 `b98df803931525720820f0dbf76406d479a1664022f65ce3dafddb06f2444dae`
- step/frame_dowels.step · SHA-256 `b8ed75d78583281c644b12a366170bf2048acc3d9f1cff023218e5d65546676c`
- step/hooks.step · SHA-256 `28881c16bd885c14947548b84514c9171f39e0079e84bfdbfe9025b3a7cc4712`
- step/lyre-assembly.step · SHA-256 `ae12a7976cb4cfaeeebb1c6b56f9872bdd83c951e13aa51c5300cb2331c71e73`
- step/nut.step · SHA-256 `5e480955467f08c5e98ac77f7f6b49d54f3cb8c91c81f444e3d1c19283f12262`
- step/pad.step · SHA-256 `8a894fad9b7fd32d0ee181de6eeb1e4d5d6939d9b47c98a3d30a1e2797ef15c2`
- step/pegs.step · SHA-256 `5fbb41a2a0f896315a18bab9437ecc02d19d0c891e5700a45fc3f1258281aaef`
- step/soundboard.step · SHA-256 `3eca60d05004e944c23301e2514b7eb85ca3b85e3e0d70455f56e6bf2b1cea4a`
- step/tail_bar.step · SHA-256 `2b2c688f84953c4262fb18bd76814dfe12a248fbb859217b1f4ed4b7c394c153`
- step/top.step · SHA-256 `8db61e862c93aaef2486b8d3c1324c08a410f2fe4af04b34f80e953562b7eddb`
- step/treble_arm.step · SHA-256 `89eeeda8657b43ab9f067f3e9445363ece1b35f64536ca2e755194349b23faac`
- step/treble_side.step · SHA-256 `d2714ad3064322c55b874816110e886e1feb43dfb37f32e5a7f0051ce55ee973`
- step/yoke.step · SHA-256 `d1bd37fe4e131867bfa4f76ace611655079599acd0fcf349b32f8586188326f5`
