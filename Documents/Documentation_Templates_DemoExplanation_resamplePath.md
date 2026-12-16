# Demo: resample a path to evenly spaced points

*Script `DemoScripts/script_demo_Templates_resamplePath.m`; it uses the distance along the path from `fcn_Templates_calculatePathLength`. Menu option 4 of `script_demo_Templates`.*

## How to run it

After `script_demo_Templates` has run once (it sets the path), type:
```
script_demo_Templates_resamplePath
```
To open it at a panel, for example panel 4:
```
demoStartPanel = 4; script_demo_Templates_resamplePath
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: points every 2 units along the path | Evenly spaced along the path, wherever the path's own points are |
| 2 of 6 | The setup: 4 points with segments of different lengths | The path's own points are unevenly spaced |
| 3 of 6 | s at each of the path's points | s = 0, 4, 7, 12: the path is 12 long |
| 4 of 6 | The new points (green), at s = 0, 2, 4, ..., 12 | x and y are each interpolated in s, between the path's own points |
| 5 of 6 | A check: the straight gaps between new points (red where shorter than 2) | Where the path turns a corner, the straight gap is shorter than 2 |
| 6 of 6 | The summary | Even spacing along the path is not even spacing in straight lines |

## The idea

The distance along the path, s, gives each of the path's points a position on one line. New points at any wanted s are found by interpolating x and y in s. Measuring the new points as a path shows that the straight gaps across a corner are shorter than the spacing along the path.

```
pathXY = [0 0; 4 0; 4 3; 8 6];
[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY);
wantedDistance = (0:2:totalLength)';
newXY = [interp1(cumulativeDistance, pathXY(:,1), wantedDistance), ...
         interp1(cumulativeDistance, pathXY(:,2), wantedDistance)];
```

## The last panel

![The last panel of the demo: the path's own points with s, the new points every 2 units along the path in green, and the shorter straight gaps across the corners in red](../Images/DemoExplanation_resamplePath_lastPanel.png)

## Try this

- Change `spacing` at the top of the script to 1: more points, and the red gaps get closer to 1.
- Use a spacing that does not divide the length (5): the last new point falls before the path's end.

## Where it is tested

`Functions/script_test_fcn_Templates_calculatePathLength.m` (the distances `s` this demo uses).
