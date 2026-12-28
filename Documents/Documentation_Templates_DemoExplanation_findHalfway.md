# Demo: find the point halfway along a path

*Script `DemoScripts/script_demo_Templates_findHalfway.m`; it uses `fcn_Templates_calculatePathLength` at each step. Menu option 3 of `script_demo_Templates`. Lengths are in meters: that unit belongs to this example; the function takes any unit.*

## How to run it

After `script_demo_Templates` has run once (it sets the path), type:
```
script_demo_Templates_findHalfway
```
To open it at a panel, for example panel 4:
```
demoStartPanel = 4; script_demo_Templates_findHalfway
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 7 | The goal: where the path is half done, by distance along it | Halfway by distance, not by the number of points |
| 2 of 7 | The setup: 4 points, segments of different lengths | The segments are 5 m, 4 m and 5 m long |
| 3 of 7 | s at each point, under its name | s = 0 m, 5 m, 9 m, 14 m: the path is 14 m long |
| 4 of 7 | Half the length (7 m), and the segment where s passes 7 m (orange) | s passes 7 m between P2 (s = 5 m) and P3 (s = 9 m) |
| 5 of 7 | The halfway point (a red star), 2 m of that segment's 4 m past P2 | A point inside a segment: here (5.0 m, 2.0 m) |
| 6 of 7 | A check: the path up to the point, and the rest, measured (green, magenta) | Both halves are 7.0 m long |
| 7 of 7 | The summary | Halfway is by distance along the path, not the middle of the list of points |

## The idea

Measure the distance along the path to each point (s). Half the total length falls between two neighbouring points; the halfway point is on that segment, at the fraction of its length still to go. Checking means measuring each half with the same function.

```
pathXY = [0 0; 5 0; 5 4; 1 7];
[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY);
halfDistance = totalLength/2;
segmentIndex = find(cumulativeDistance <= halfDistance, 1, 'last');
fractionOfSegment = (halfDistance - cumulativeDistance(segmentIndex)) / ...
    (cumulativeDistance(segmentIndex+1) - cumulativeDistance(segmentIndex));
halfwayXY = pathXY(segmentIndex,:) + fractionOfSegment*(pathXY(segmentIndex+1,:) - pathXY(segmentIndex,:));
```

## The last panel

![The last panel of the demo: the path with s at each point, the segment holding half the length in orange, the two halves in green and magenta, and the halfway point as a red star](../Images/DemoExplanation_findHalfway_lastPanel.png)

## Try this

- Change the last point to `[5 9]`: the path gets longer, and the halfway point moves onto another segment.
- Find the point a quarter of the way along instead: replace `totalLength/2` with `totalLength/4`.

## Where it is tested

`Functions/script_test_fcn_Templates_calculatePathLength.m` (the distances `s` this demo uses).
