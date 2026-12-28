# Demo: find the point on a path closest to a given point

*Script `DemoScripts/script_demo_Templates_closestPoint.m`; it uses `fcn_Templates_calculatePathLength` for the distance along the path. Menu option 6 of `script_demo_Templates`. Lengths are in meters: that unit belongs to this example; the function takes any unit.*

## How to run it

After `script_demo_Templates` has run once (it sets the path), type:
```
script_demo_Templates_closestPoint
```
To open it at a panel, for example panel 3:
```
demoStartPanel = 3; script_demo_Templates_closestPoint
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: where the path comes nearest to a point Q, and how far along the path that is | Nearest to the path, not just to its points |
| 2 of 6 | The setup: a path of 3 segments, and Q = (3 m, 3 m) (yellow) | |
| 3 of 6 (3 steps) | Each segment's closest point to Q, one per step, with its distance (thin gray lines) | 3.00 m, then 2.50 m, then 1.80 m |
| 4 of 6 | The nearest of the three (red, a star) | It lies inside segment P3 to P4, not at one of the path's points |
| 5 of 6 | How far along the path it is (green) | s = 10.01 m: P3 is at s = 7.61 m (segments of 4 m and 3.61 m), plus a fraction 0.48 of that segment's 5.00 m |
| 6 of 6 | The summary | The nearest point need not be one of the path's own points |

## The idea

On a segment from A to B, the point closest to Q is A + f*(B - A), where f is Q's projection onto the segment, kept between 0 (at A) and 1 (at B). Doing that on every segment and keeping the nearest gives the closest point on the path; its distance along the path is s at the segment's start plus f times the segment's length.

```
segmentVector = pathXY(k+1,:) - pathXY(k,:);
f = min(max(dot(queryXY - pathXY(k,:), segmentVector)/dot(segmentVector, segmentVector), 0), 1);
closestXY = pathXY(k,:) + f*segmentVector;
[~, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY);
```

## The last panel

![The last panel of the demo: the path, the point Q, thin gray lines to each segment's closest point with their distances, the nearest in red with a star, and the path up to it in green](../Images/DemoExplanation_closestPoint_lastPanel.png)

## Try this

- Move Q to `[7 1]`: the nearest point moves to another segment.
- Put Q on the path itself (`[2 0]`): the distance is 0, and s is the distance to Q along the path.

## Where it is tested

`Functions/script_test_fcn_Templates_calculatePathLength.m` (the distances `s` this demo uses).
