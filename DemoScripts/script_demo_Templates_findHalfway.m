%% script_demo_Templates_findHalfway
% Demo: find the point halfway along a path, measured by distance along
% the path, in a few steps that each use fcn_Templates_calculatePathLength.
%
% How to run: first run script_demo_Templates from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_Templates_findHalfway
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 3; script_demo_Templates_findHalfway
%
% It shows its work as panels in one figure, played by
% fcn_Templates_demoPanels: the text at the top narrates each panel, and
% the buttons along the bottom go back and forward, pause, and change
% speed. It prints nothing to the Command Window. It ends when the reader
% presses Close (or q, or Escape) or closes the figure.
%
% This script was written on 2026_12_06 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.1 (2026-12-22)

% REVISION HISTORY:
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write of the script (W013): a simple demo with several steps,
%   % each shown in the figure, following the demo-script rules
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Point labels moved outside each corner of the path, so "P4" and
%   % "s = 9" no longer sit on the path line; the s values now go under
%   % each point's name (fcn_INTERNAL_labelPoints)
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - A key press or click at the end closes the figure, and the last line
%   % of the title says so (PlotRoad's request W019; under matlab -batch
%   % or a hidden figure, unchanged)
%
% 2026_12_16 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Demo script v2.0: the demo is a list of panels played by
%   % fcn_Templates_demoPanels (VertexSkeleton's request W026, Templates
%   % W034): results are computed first, then each panel redraws the
%   % scene from scratch up to its step; demoStartPanel opens it at a
%   % chosen panel. The helper functions openDemoFigure, narrate and
%   % waitForUser are gone.
%
% 2026_12_22 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The narration's labels are the panel numbers ("Panel 3:"), as the
%   % figure counts them, where "Step 1" was on panel 3 (Templates D034)
%
% 2026_12_28 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - A unit (m) on both axes and on every number (the kit's request W124;
%   % Templates W064)

% TO-DO:
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 2; % how long each step shows while playing

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_Templates_calculatePathLength','file') || ~exist('fcn_Templates_demoPanels','file')
	error('Run script_demo_Templates first, from the repo root: it puts this repo''s folders on the path.');
end

%% The goal, and the panel to start at
% The menu sets demoMenuChoice just before it runs this script, so the
% figure carries the option's number. A reader (or an explanation file)
% may set demoStartPanel to open the demo at that panel.
if exist('demoMenuChoice','var')
	demoLabel = sprintf('Demo %s', demoMenuChoice);
	clear demoMenuChoice
else
	demoLabel = 'Demo';
end
goalText = sprintf('%s: find the point halfway along a path', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% The path, in meters (this example's choice: the function takes any unit)
pathXY = [0 0; 5 0; 5 4; 1 7];
numPoints = size(pathXY,1);

% The distance along the path at each point
[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY);

% Half the length, and the segment it falls in (it starts at this point)
halfDistance = totalLength/2;
segmentIndex = find(cumulativeDistance <= halfDistance, 1, 'last');

% Go the rest of the way along that segment
segmentLength = cumulativeDistance(segmentIndex+1) - cumulativeDistance(segmentIndex);
distanceIntoSegment = halfDistance - cumulativeDistance(segmentIndex);
fractionOfSegment = distanceIntoSegment/segmentLength;
halfwayXY = pathXY(segmentIndex,:) + fractionOfSegment*(pathXY(segmentIndex+1,:) - pathXY(segmentIndex,:));

% Check, by measuring each half
firstHalfXY = [pathXY(1:segmentIndex,:); halfwayXY];
secondHalfXY = [halfwayXY; pathXY(segmentIndex+1:end,:)];
firstHalfLength = fcn_Templates_calculatePathLength(firstHalfXY);
secondHalfLength = fcn_Templates_calculatePathLength(secondHalfXY);

% What the drawing function needs, in one structure
sceneData.PathXY = pathXY;
sceneData.CumulativeDistance = cumulativeDistance;
sceneData.HalfDistance = halfDistance;
sceneData.SegmentIndex = segmentIndex;
sceneData.HalfwayXY = halfwayXY;
sceneData.FirstHalfXY = firstHalfXY;
sceneData.SecondHalfXY = secondHalfXY;
sceneData.FirstHalfLength = firstHalfLength;
sceneData.SecondHalfLength = secondHalfLength;

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): find where a path is half done, measured by distance along the path'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): a path of %.0f points, P1 to P%.0f, with segments of different lengths', numPoints, numPoints)}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 3: the distance along the path, s, at each point; the whole path is %.1f m long', totalLength)}, ...
	1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4: half of %.1f m is %.1f m; s passes %.1f m between P%.0f (s = %.0f m) and P%.0f (s = %.0f m)', ...
	totalLength, halfDistance, halfDistance, segmentIndex, cumulativeDistance(segmentIndex), ...
	segmentIndex+1, cumulativeDistance(segmentIndex+1))}, 1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 5: go %.1f m of the segment''s %.1f m (a fraction %.2f) past P%.0f: the halfway point', ...
	distanceIntoSegment, segmentLength, fractionOfSegment, segmentIndex)}, 1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 6: check: the path up to the point is %.1f m long, the rest %.1f m', firstHalfLength, secondHalfLength)}, ...
	1, secondsPerStep, drawStage(6)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 7 (summary): halfway along this path, %.1f m long, is (%.1f m, %.1f m), on the segment P%.0f to P%.0f.', ...
	totalLength, halfwayXY(1), halfwayXY(2), segmentIndex, segmentIndex+1); ...
	'Notice: halfway is by distance along the path, not the middle of the list of points.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(6))];

%% Play the panels
fcn_Templates_demoPanels(panels, Goal=goalText, FigureTag='script_demo_Templates_findHalfway', StartPanel=startPanel);


%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_makePanel
function panel = fcn_INTERNAL_makePanel(lines, numSteps, secondsPerStep, drawFunction)
% One panel, with the fields fcn_Templates_demoPanels reads
panel.Lines = lines;
panel.Nsteps = numSteps;
panel.Seconds = secondsPerStep;
panel.DrawFcn = drawFunction;
end % Ends fcn_INTERNAL_makePanel

%% fcn_INTERNAL_drawScene
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage)
% Draws the scene up to a stage (1 the goal, 2 the path, 3 the s values,
% 4 the segment holding half the length, 5 the halfway point, 6 the two
% halves) into cleared axes.
stepLines = {};
pathXY = sceneData.PathXY;
numPoints = size(pathXY,1);
segmentIndex = sceneData.SegmentIndex;
grid(demoAxes,'on');
axis(demoAxes,'equal');
xlim(demoAxes,[-2 8]);
ylim(demoAxes,[-2 8]);
xlabel(demoAxes,'x (m)');
ylabel(demoAxes,'y (m)');

% Stage 2: the path and its point names
if stage >= 2
	plot(demoAxes, pathXY(:,1), pathXY(:,2), 'b-o', 'LineWidth', 1.5, 'MarkerFaceColor', 'b', ...
		'DisplayName', 'The path, from P1 to P4');
	pointLabels = fcn_INTERNAL_labelPoints(demoAxes, pathXY);
end

% Stage 3: the s value goes under each point's name, outside the corner
if stage >= 3
	for ith_point = 1:numPoints
		set(pointLabels(ith_point), 'String', {sprintf('P%.0f', ith_point); sprintf('s = %.0f m', sceneData.CumulativeDistance(ith_point))});
	end
end

% Stage 4: the segment where s passes half the length
if stage >= 4
	plot(demoAxes, pathXY(segmentIndex:segmentIndex+1,1), pathXY(segmentIndex:segmentIndex+1,2), ...
		'-', 'Color', [1 0.6 0], 'LineWidth', 6, 'DisplayName', sprintf('The segment where s = %.1f m', sceneData.HalfDistance));
end

% Stage 6 (drawn before the star, so the star stays on top): the two halves
if stage >= 6
	plot(demoAxes, sceneData.FirstHalfXY(:,1), sceneData.FirstHalfXY(:,2), 'g-', 'LineWidth', 3, ...
		'DisplayName', sprintf('First half: %.1f m long', sceneData.FirstHalfLength));
	plot(demoAxes, sceneData.SecondHalfXY(:,1), sceneData.SecondHalfXY(:,2), 'm-', 'LineWidth', 3, ...
		'DisplayName', sprintf('Second half: %.1f m long', sceneData.SecondHalfLength));
end

% Stage 5: the halfway point
if stage >= 5
	plot(demoAxes, sceneData.HalfwayXY(1), sceneData.HalfwayXY(2), 'p', 'MarkerSize', 18, 'MarkerFaceColor', 'r', 'MarkerEdgeColor', 'k', ...
		'DisplayName', sprintf('Halfway point (%.1f m, %.1f m)', sceneData.HalfwayXY(1), sceneData.HalfwayXY(2)));
end

if stage >= 2
	legend(demoAxes); % fcn_Templates_demoPanels places it under the plot, centered (Sean, T003, Q057 A)
end
end % Ends fcn_INTERNAL_drawScene

%% fcn_INTERNAL_labelPoints
function pointLabels = fcn_INTERNAL_labelPoints(demoAxes, pathXY)
% Names each point P1, P2, ... and places the name outside the corner the
% path makes there, so the name never sits on the path line. At an end
% point, "outside" is straight away from the one segment; at a corner, it
% is away from both segments (the outside of the bend).
numPoints = size(pathXY,1);
pointLabels = gobjects(numPoints,1);
labelGap = 0.25; % distance from the point to the label's nearest corner
for ith_point = 1:numPoints
	awayDirection = [0 0];
	if ith_point > 1
		towardPrevious = pathXY(ith_point-1,:) - pathXY(ith_point,:);
		awayDirection = awayDirection - towardPrevious/norm(towardPrevious);
	end
	if ith_point < numPoints
		towardNext = pathXY(ith_point+1,:) - pathXY(ith_point,:);
		awayDirection = awayDirection - towardNext/norm(towardNext);
	end
	if norm(awayDirection) < 1e-6
		% A straight-through point: go to the side of the path instead
		awayDirection = [-towardNext(2) towardNext(1)];
	end
	awayDirection = awayDirection/norm(awayDirection);

	% Anchor the label by its corner nearest the point, so the text grows
	% away from the path
	if awayDirection(1) > 0.3
		horizontalAlignment = 'left';
	elseif awayDirection(1) < -0.3
		horizontalAlignment = 'right';
	else
		horizontalAlignment = 'center';
	end
	if awayDirection(2) > 0.3
		verticalAlignment = 'bottom';
	elseif awayDirection(2) < -0.3
		verticalAlignment = 'top';
	else
		verticalAlignment = 'middle';
	end
	labelXY = pathXY(ith_point,:) + labelGap*awayDirection;
	pointLabels(ith_point) = text(demoAxes, labelXY(1), labelXY(2), sprintf('P%.0f', ith_point), ...
		'HorizontalAlignment', horizontalAlignment, 'VerticalAlignment', verticalAlignment);
end
end % Ends fcn_INTERNAL_labelPoints
