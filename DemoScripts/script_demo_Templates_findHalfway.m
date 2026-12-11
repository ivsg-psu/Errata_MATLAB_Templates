%% script_demo_Templates_findHalfway
% Demo: find the point halfway along a path, measured by distance along
% the path, in a few steps that each use fcn_Templates_calculatePathLength.
%
% How to run: first run script_demo_Templates from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_Templates_findHalfway
%
% It shows its work in one figure, whose title narrates each step; it
% prints nothing to the Command Window. The last step waits for a key
% press in the figure, or for the figure to be closed.
%
% This script was written on 2026_12_06 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v1.0 (2026-12-06)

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

% TO-DO:
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 2; % at least 2 s per step, so each step can be read

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_Templates_calculatePathLength','file')
	error('Run script_demo_Templates first, from the repo root: it puts this repo''s folders on the path.');
end

%% The goal, in the figure's title
% The menu sets demoMenuChoice just before it runs this script, so the
% figure carries the option's number.
if exist('demoMenuChoice','var')
	demoLabel = sprintf('Demo %s', demoMenuChoice);
	clear demoMenuChoice
else
	demoLabel = 'Demo';
end
goalText = sprintf('%s: find the point halfway along a path', demoLabel);

demoFigure = fcn_INTERNAL_openDemoFigure('script_demo_Templates_findHalfway', goalText);
demoAxes = axes(demoFigure);
hold(demoAxes,'on');
grid(demoAxes,'on');
axis(demoAxes,'equal');
xlim(demoAxes,[-1 9]);
ylim(demoAxes,[-1 8]);
xlabel(demoAxes,'x');
ylabel(demoAxes,'y');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{'Goal: find where a path is half done, measured by distance along the path'}, secondsPerStep);

%% Setup: the path
pathXY = [0 0; 5 0; 5 4; 1 7];
numPoints = size(pathXY,1);
plot(demoAxes, pathXY(:,1), pathXY(:,2), 'b-o', 'LineWidth', 1.5, 'MarkerFaceColor', 'b', ...
	'DisplayName', 'The path, from P1 to P4');
pointLabels = fcn_INTERNAL_labelPoints(demoAxes, pathXY);
legend(demoAxes, 'Location', 'northeast');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Setup: a path of %.0f points, P1 to P%.0f, with segments of different lengths', numPoints, numPoints)}, secondsPerStep);

%% Step 1: the distance along the path at each point
[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY);
for ith_point = 1:numPoints
	% The s value goes under the point's name, outside the path's corner
	set(pointLabels(ith_point), 'String', {sprintf('P%.0f', ith_point); sprintf('s = %.0f', cumulativeDistance(ith_point))});
end
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 1: the distance along the path, s, at each point; the whole path is %.1f long', totalLength)}, secondsPerStep);

%% Step 2: half the length, and the segment it falls in
halfDistance = totalLength/2;
segmentIndex = find(cumulativeDistance <= halfDistance, 1, 'last'); % the segment starts at this point
plot(demoAxes, pathXY(segmentIndex:segmentIndex+1,1), pathXY(segmentIndex:segmentIndex+1,2), ...
	'-', 'Color', [1 0.6 0], 'LineWidth', 6, 'DisplayName', sprintf('The segment where s = %.1f', halfDistance));
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 2: half of %.1f is %.1f; s passes %.1f between P%.0f (s = %.0f) and P%.0f (s = %.0f)', ...
	totalLength, halfDistance, halfDistance, segmentIndex, cumulativeDistance(segmentIndex), ...
	segmentIndex+1, cumulativeDistance(segmentIndex+1))}, secondsPerStep);

%% Step 3: go the rest of the way along that segment
segmentLength = cumulativeDistance(segmentIndex+1) - cumulativeDistance(segmentIndex);
distanceIntoSegment = halfDistance - cumulativeDistance(segmentIndex);
fractionOfSegment = distanceIntoSegment/segmentLength;
halfwayXY = pathXY(segmentIndex,:) + fractionOfSegment*(pathXY(segmentIndex+1,:) - pathXY(segmentIndex,:));
plot(demoAxes, halfwayXY(1), halfwayXY(2), 'p', 'MarkerSize', 18, 'MarkerFaceColor', 'r', 'MarkerEdgeColor', 'k', ...
	'DisplayName', sprintf('Halfway point (%.1f, %.1f)', halfwayXY(1), halfwayXY(2)));
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 3: go %.1f of the segment''s %.1f (a fraction %.2f) past P%.0f: the halfway point', ...
	distanceIntoSegment, segmentLength, fractionOfSegment, segmentIndex)}, secondsPerStep);

%% Step 4: check, by measuring each half
firstHalfXY = [pathXY(1:segmentIndex,:); halfwayXY];
secondHalfXY = [halfwayXY; pathXY(segmentIndex+1:end,:)];
firstHalfLength = fcn_Templates_calculatePathLength(firstHalfXY);
secondHalfLength = fcn_Templates_calculatePathLength(secondHalfXY);
plot(demoAxes, firstHalfXY(:,1), firstHalfXY(:,2), 'g-', 'LineWidth', 3, ...
	'DisplayName', sprintf('First half: %.1f long', firstHalfLength));
plot(demoAxes, secondHalfXY(:,1), secondHalfXY(:,2), 'm-', 'LineWidth', 3, ...
	'DisplayName', sprintf('Second half: %.1f long', secondHalfLength));
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 4: check: the path up to the point is %.1f long, the rest %.1f', firstHalfLength, secondHalfLength)}, secondsPerStep);

%% Summary, then wait for the user
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Summary: halfway along this %.1f-long path is (%.1f, %.1f), on the segment P%.0f to P%.0f.', ...
	totalLength, halfwayXY(1), halfwayXY(2), segmentIndex, segmentIndex+1); ...
	'Notice: halfway is by distance along the path, not the middle of the list of points.'; ...
	'Press any key or click in this figure to end the demo and close the figure.'}, 0);
fcn_INTERNAL_waitForUser(demoFigure);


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

%% fcn_INTERNAL_openDemoFigure
function demoFigure = fcn_INTERNAL_openDemoFigure(figureTag, figureName)
% One figure per demo: reuse this demo's figure if it is still open
demoFigure = findobj(groot, 'Type', 'figure', 'Tag', figureTag);
if isempty(demoFigure)
	demoFigure = figure('Tag', figureTag);
else
	demoFigure = demoFigure(1);
	clf(demoFigure);
	if strcmp(demoFigure.Visible, 'on')
		figure(demoFigure); % bring it to the front
	end
end
set(demoFigure, 'Name', figureName, 'NumberTitle', 'off');
end % Ends fcn_INTERNAL_openDemoFigure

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

%% fcn_INTERNAL_narrate
function fcn_INTERNAL_narrate(demoAxes, goalText, stepLines, secondsToShow)
% The title narrates: the goal on top, then this step's lines. Then a
% pause, so the step can be read before the next one changes the figure.
title(demoAxes, [{goalText}; stepLines(:)], 'Interpreter', 'none');
drawnow;
pause(secondsToShow);
end % Ends fcn_INTERNAL_narrate

%% fcn_INTERNAL_waitForUser
function fcn_INTERNAL_waitForUser(demoFigure)
% Keeps the result on screen until a key press in the figure, a click, or
% the figure is closed; a key press or click then closes the figure, so
% the demo ends cleanly. With no one to press a key (matlab -batch, or a
% hidden figure), waits 5 s instead and leaves the figure open, so a test
% can check it.
if batchStartupOptionUsed || strcmp(demoFigure.Visible, 'off')
	pause(5);
	return
end
set(groot, 'CurrentFigure', demoFigure); % waitforbuttonpress watches this figure
try
	waitforbuttonpress;
catch
	% The figure was closed: that also ends the demo
end
if ishghandle(demoFigure)
	close(demoFigure); % a key press or click ends the demo and closes its figure
end
end % Ends fcn_INTERNAL_waitForUser
