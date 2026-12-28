# Demo: measure a path, then close it into a loop

*Script `DemoScripts/script_demo_Templates_measurePath.m`; it shows `fcn_Templates_calculatePathLength`. Menu option 1 of `script_demo_Templates`. Lengths are in meters: that unit belongs to this example; the function takes any unit.*

## How to run it

After `script_demo_Templates` has run once (it sets the path), type:
```
script_demo_Templates_measurePath
```
To open it at a panel, for example panel 3:
```
demoStartPanel = 3; script_demo_Templates_measurePath
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: the length of a path, and the distance along it to each point | An empty grid: nothing is measured yet |
| 2 of 6 | The setup: 4 points, P1 to P4, visited in order, in meters | The order of the points is the path: P1, P2, P3, P4 |
| 3 of 6 (3 steps) | Each segment, one per step, with its length | Each segment is a straight line, so its length is the distance between its two points: 5 m, 4 m, then 3 m |
| 4 of 6 | s, the distance along the path, at each point | s is the running sum of the segment lengths: 0 m, 5 m, 9 m, 12 m; the path is 12 m long |
| 5 of 6 | The closing segment, from P4 back to P1 (`IsClosed=true`; orange) | Closing adds one more segment, 8 m long: the loop is 20 m long |
| 6 of 6 | The summary | The open path is 12 m long, the closed loop 20 m |

## The idea

A path is a list of points visited in order. Its length is the sum of the straight-line distances between neighbouring points, and the distance along the path to each point (`s`, often called the station) is the running sum. Closing the path adds the segment from the last point back to the first.

```
pathXY = [0 0; 3 4; 3 8; 0 8];
[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY);
totalLengthClosed = fcn_Templates_calculatePathLength(pathXY, IsClosed=true);
```

## The last panel

![The last panel of the demo: the path P1 to P4 with each segment's length, s at each point, and the closing segment in orange](../Images/DemoExplanation_measurePath_lastPanel.png)

## Try this

- Add a fifth point to `pathXY` in the script (for example `[-2 4]`) and run it again: one more segment, and s grows by its length.
- Make two points the same: a segment of length 0, and s does not change there.

## Where it is tested

`Functions/script_test_fcn_Templates_calculatePathLength.m`.
