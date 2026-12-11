%% script_demo_Templates_closestPoint
% Demo: find the point on a path closest to a given point, one segment at
% a time, and say how far along the path it is.
%
% How to run: first run script_demo_Templates from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_Templates_closestPoint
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
% - First write of the script (W014), in the style of
%   % script_demo_Templates_findHalfway
%
% 2026_12_08 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Point labels moved outside each corner of the path, so "P4" no longer
%   % sits on the path line (fcn_INTERNAL_labelPoints)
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
goalText = sprintf('%s: find the point on a path closest to a given point', demoLabel);

demoFigure = fcn_INTERNAL_openDemoFigure('script_demo_Templates_closestPoint', goalText);
demoAxes = axes(demoFigure);
hold(demoAxes,'on');
grid(demoAxes,'on');
axis(demoAxes,'equal');
xlim(demoAxes,[-1 9]);
ylim(demoAxes,[-1 8]);
xlabel(demoAxes,'x');
ylabel(demoAxes,'y');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{'Goal: find where a path comes nearest to a point Q, and how far along the path that is'}, secondsPerStep);

%% Setup: the path and the point Q
pathXY = [0 0; 4 0; 6 3; 2 6];
queryXY = [3 3];
numSegments = size(pathXY,1) - 1;
plot(demoAxes, pathXY(:,1), pathXY(:,2), 'b-o', 'LineWidth', 1.5, 'MarkerFaceColor', 'b', ...
	'DisplayName', 'The path, from P1 to P4');
fcn_INTERNAL_labelPoints(demoAxes, pathXY);
plot(demoAxes, queryXY(1), queryXY(2), 'ks', 'MarkerSize', 10, 'MarkerFaceColor', 'y', ...
	'DisplayName', 'The point Q');
text(demoAxes, queryXY(1)-0.3, queryXY(2), 'Q', 'HorizontalAlignment', 'right');
legend(demoAxes, 'Location', 'northeast');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Setup: a path of %.0f segments, and the point Q = (%.0f, %.0f)', numSegments, queryXY(1), queryXY(2))}, secondsPerStep);

%% Step 1: the closest point on each segment, one at a time
% On a segment from A to B, the closest point to Q is A + f*(B - A), where
% f is Q's projection onto the segment, kept between 0 (at A) and 1 (at B).
closestXY = zeros(numSegments,2);
closestFraction = zeros(numSegments,1);
closestDistance = zeros(numSegments,1);
distanceLabels = gobjects(numSegments,1);
for ith_segment = 1:numSegments
	startXY = pathXY(ith_segment,:);
	segmentVector = pathXY(ith_segment+1,:) - startXY;
	closestFraction(ith_segment) = min(max(dot(queryXY - startXY, segmentVector)/dot(segmentVector, segmentVector), 0), 1);
	closestXY(ith_segment,:) = startXY + closestFraction(ith_segment)*segmentVector;
	closestDistance(ith_segment) = norm(queryXY - closestXY(ith_segment,:));
	gapLine = plot(demoAxes, [queryXY(1) closestXY(ith_segment,1)], [queryXY(2) closestXY(ith_segment,2)], ...
		':', 'Color', [0.4 0.4 0.4], 'LineWidth', 1.5, 'DisplayName', 'From Q to each segment''s closest point');
	if ith_segment > 1
		set(gapLine, 'HandleVisibility', 'off'); % one legend entry for all of them
	end
	plot(demoAxes, closestXY(ith_segment,1), closestXY(ith_segment,2), 'o', 'Color', [0.4 0.4 0.4], ...
		'MarkerFaceColor', 'w', 'HandleVisibility', 'off');
	middleXY = (queryXY + closestXY(ith_segment,:))/2;
	distanceLabels(ith_segment) = text(demoAxes, middleXY(1), middleXY(2), sprintf('%.2f', closestDistance(ith_segment)), ...
		'BackgroundColor', 'w', 'EdgeColor', [0.4 0.4 0.4], 'HorizontalAlignment', 'center');
	fcn_INTERNAL_narrate(demoAxes, goalText, ...
		{sprintf('Step 1: on segment P%.0f to P%.0f, the closest point to Q is %.2f away', ...
		ith_segment, ith_segment+1, closestDistance(ith_segment))}, secondsPerStep);
end

%% Step 2: the nearest of those
[nearestDistance, nearestSegment] = min(closestDistance);
nearestXY = closestXY(nearestSegment,:);
plot(demoAxes, [queryXY(1) nearestXY(1)], [queryXY(2) nearestXY(2)], 'r-', 'LineWidth', 2.5, ...
	'DisplayName', sprintf('Nearest: %.2f away', nearestDistance));
plot(demoAxes, nearestXY(1), nearestXY(2), 'p', 'MarkerSize', 18, 'MarkerFaceColor', 'r', ...
	'MarkerEdgeColor', 'k', 'DisplayName', sprintf('Closest point on the path (%.2f, %.2f)', nearestXY(1), nearestXY(2)));
uistack(distanceLabels, 'top'); % keep the distances readable above the new lines
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 2: the nearest of the %.0f is on segment P%.0f to P%.0f, %.2f from Q', ...
	numSegments, nearestSegment, nearestSegment+1, nearestDistance)}, secondsPerStep);

%% Step 3: how far along the path that point is
[~, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY);
segmentLengths = diff(cumulativeDistance);
stationOfNearest = cumulativeDistance(nearestSegment) + closestFraction(nearestSegment)*segmentLengths(nearestSegment);
alongXY = [pathXY(1:nearestSegment,:); nearestXY];
plot(demoAxes, alongXY(:,1), alongXY(:,2), 'g-', 'LineWidth', 4, ...
	'DisplayName', sprintf('Along the path to it: s = %.2f', stationOfNearest));
uistack(distanceLabels, 'top');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 3: it is s = %.2f along the path: P%.0f is at s = %.2f, plus %.2f of that segment''s %.2f', ...
	stationOfNearest, nearestSegment, cumulativeDistance(nearestSegment), closestFraction(nearestSegment), ...
	segmentLengths(nearestSegment))}, secondsPerStep);

%% Summary, then wait for the user
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Summary: the path comes nearest to Q at (%.2f, %.2f), %.2f away, s = %.2f along the path.', ...
	nearestXY(1), nearestXY(2), nearestDistance, stationOfNearest); ...
	'Notice: the nearest point need not be one of the path''s own points: here it is inside a segment.'; ...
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
