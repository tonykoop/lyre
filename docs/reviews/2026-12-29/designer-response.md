# Greek lyre, revision B: response to findings

Every finding was checked against the current model first. No part had changed since revision A was exported, as far as the saved files show. Nothing has been built or measured, and **no finding is closed here**: each needs a retest by someone other than the designer. "Pass" below means an estimated pass in a one-part computer test.

## One row for each finding

| ID | Verdict | What changed | Parts | Still open |
|---|---|---|---|---|
| LY01 | Agree | Your 281 MPa against 300 checks out. The earlier "factor of about 2" was wrong. The hook is now 6.35 mm (1/4 in) half-hard C65500, one curl round a 12.7 mm former that passes in front of the bar and over the top. The leg goes 57 mm in from the front (was 35). The spruce hole is close-fitting. New stress test at 250 N per hook: factor 2.18 against 2, 0.08 mm. Hand figure at the wood: 78 MPa. Peak bearing about 3.4 MPa (was 10.1) | hook, base, soundboard, tail_bar position, strings, tail_hook test, build steps | Guarded joint trial. Real yield after bending. Crushing over time. The test is one part, held rigidly |
| LY02 | Agree | Exit is 6.19 mm, so a 6.35 mm pilot was too big. Now a 15/64 in (5.95 mm) through pilot, 1:20 reamer and matching shaper, backed exit, and a two-angle cradle that grips the yoke's flats. Hole positions are listed from the middle. Turning all 13 pegs through a full turn found no overlap at the 13 positions tried for each | yoke, peg, build steps | Scrap test at both angles, holding torque, finger room. The owner has no reamer yet, so the cutting range must be checked when bought |
| LY03 | Agree, partly on the seam | Entry point and depth are now given on the raw block: 1.26 in from the inner edge, 1.16 in from the front, 3.15 in deep from the top, with the block 9 7/8 in tall. Fence, stop, 3.5° wedge and short-stroke method are described. Feet are turned 0.1 mm under the bore. The 0.74 mm web is not a free wall, because the rear layer is glued behind it. That layer is now full height while boring | side, arm, build steps, shopping list | Real press stroke, bit reach and clamp sweep. Sectioned mirrored coupons. Two seated rods against a yoke gauge at z=660 |
| LY04 | Agree | Agree that none of the setups proves a joint, and none is claimed to. String total 482 N against 490 used. The socket test sends about 240 N of its 245 N into the fixed front face, so it only screens the wall. The frame test, with no front support, covers the rest. All setups were rerun on the new shapes (table below). The cord is now described as giving no strength | tests, lashing step | Glue, housing, pin and peel capacity, yoke roll. Full joint model and isolated joint tests, left for the later analysis |
| LY05 | Partly | A straight cut at the center radius leaves waste at the flares and does not overshoot them. The rest is agreed. The channel is now cut by CNC in the loose block, flat top on the bed, with screws in 1 1/2 in of waste at each end. The option of standing the frame on its curved base is gone: the frame is clamped face down for hand blending | base, top, build steps | Bit, holder and clamp clearance on the real machine. Scrap end profiles. Thigh fit at 4 in radius is untried, so a padded foam mock-up is step one |
| LY06 | Agree | Blank is now 2 1/4 × 7 × 7 in, dressed (was 1 7/8 × 6 1/2 × 6 1/2). The part needs 47.1 mm of the 57.2 mm. Edges are band sawn, since the piece is too short for a table saw | top, shopping list, build steps | Check measured stock, and both dowel lands |
| LY07 | Agree | Each notch is now cut to its own string, 0.4 of the gauge deep, and slopes away from one bearing edge. Exact overlap check of the whole model passes, strings included. Filing is done slack, string by string. The bridge line is penciled on before the box is closed | bone, nut, string, base (gauge list), build steps | Single bearing, buzz, spacing and free tuning, by hand at both ends and the middle |
| LY08 | Agree | Default is plain nylon by gauge, tuned in three passes: 5 notes low, 2 notes low, then pitch, a day apart. Never above A4. Two wraps on the bar take load off the knot. The Try it factors (0.893 to 0.926) were found by trial, to bring the simulator's pitch to the note. They are not physical, so use the table of full tensions below | string, build steps | A4 runs at 260 MPa, about two thirds of the plain nylon strength assumed. Needs the maker's rated and knot strength, real mass per length, and a dwell test. If A4 fails, tune the whole set lower |
| LY09 | Agree | The saved test keeps 3 × 37 N with no brace: factor 3.6 against 3. **Extra trial with half of 111 N on the middle foot: 2.72 without the brace, a fail against 3. With the brace joined on: 3.65, 0.44 mm.** So the board relies on the brace bond. The bridge load is about 74 N, a little more than in revision A because the bar sits lower | soundboard, bridge step | Brace bond, tipping, sliding, and creep under load on a braced sample |
| LY10 | Partly | The page already listed the pins, cord and strings, but the exported list did not. Lengths are now given: 40 in for each string with a spare per gauge, and 8 ft of cord for each crossing. The walnut dowels are named under offcuts | string, lashing, shopping list | Reconcile a dry kit of 55 pieces, with a trial winding per gauge |
| LY11 | Agree | Rough length is 20 in. The foot is the datum. Finished 19.40 in, tip left 1/4 in long until the dry fit. Yoke middle is 17.65 in from the foot | arm, build steps | Both crossings at z=660 after dry seating |

## Test results

Wood strength is already cut for lasting pull: maple arm to 40%, yoke to 50%, frame side to 20%, socket wall to 5%, spruce to 40%.

| Test | Load | Factor | Target | Movement | Limit | Result |
|---|---|---|---|---|---|---|
| Tail hook | 250 N up, 32 N forward | 2.18 | 2 | 0.08 mm | 1 mm | Estimated pass |
| Bass arm | 245 N | 2.94 | 2 | 3.08 mm | 4 mm | Estimated pass |
| Yoke | 490 N | 2.45 | 2 | 0.957 mm | 1 mm | Estimated pass, only just on movement |
| Arm socket wall | 245 N | 3.6 | 2 | none set | none set | Estimated pass, screens the wall only |
| Frame side at the base | 245 N | 3.96 | 2 | none set | none set | Estimated pass |
| Soundboard, equal feet, no brace | 111 N | 3.58 | 3 | 0.67 mm | 1.5 mm | Estimated pass |
| Soundboard, half on middle foot, no brace (trial) | 111 N | 2.72 | 3 | 0.80 mm | 1.5 mm | **Fail** |
| Soundboard, half on middle foot, with brace (trial) | 111 N | 3.65 | 3 | 0.44 mm | 1.5 mm | Estimated pass |

## Physical tests to do, none done yet

1. **Pegs (LY02), before cutting maple.** Drill and ream both angles in a scrap rod. Chalk each taper. It should mark its full length, and hold a tuned string without slipping.
2. **Sockets (LY03, LY11).** Bore a left and a right coupon, saw them open, and measure angle, depth and rear web. Seat two rods and check them against one spacing board.
3. **Hook (LY01).** Set a bent hook in a basswood and spruce block. Behind a guard, hang 250 N (56 lb) for a day, then 1.25 times that briefly. Look for opening, cracks, crushing or creep out of the hole.
4. **Joints (LY04).** Glue one scrap foot joint and one yoke housing. Load each to twice its share behind a guard.
5. **Bridge and brace (LY09).** Load a braced sample at the middle foot with 56 N for a day. Movement should stay under 1.5 mm, with no gap at the brace.
6. **Strings (LY07, LY08).** Bring one A4 and one A3 to pitch on a test board with the real knots and notches. Leave them a day.
7. **Fit (LY05).** Padded foam body on the left thigh, seated, with the left hand reaching round.

## Owner's decisions

- Peg reamer: none yet, so the design specifies 1:20.
- Tail hooks: thicker bronze.
- Thigh radius: not tried yet. Keep 4 in for now.
- Channel and top: CNC router, then sand by hand.

## String tension used

Nylon at 1140 kg/m³, full physical tension, A4 = 440 Hz.

| Note | A4 | G#4 | G4 | F#4 | F4 | E4 | E♭4 | D4 | C#4 | C4 | B3 | B♭3 | A3 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Gauge, mm | 0.45 | 0.45 | 0.50 | 0.50 | 0.55 | 0.55 | 0.60 | 0.65 | 0.65 | 0.70 | 0.75 | 0.80 | 0.85 |
| Tension, N | 41.4 | 36.8 | 40.5 | 36.0 | 38.8 | 34.6 | 36.7 | 38.4 | 34.2 | 35.3 | 36.1 | 36.7 | 36.9 |
