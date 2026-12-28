%% script_demo_Templates_closestPoint
% Demo: find the point on a path closest to a given point, one segment at
% a time, and say how far along the path it is.
%
% How to run: first run script_demo_Templates from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_Templates_closestPoint
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 3; script_demo_Templates_closestPoint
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
% IVSG template: demo script v2.2 (2026-12-28)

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
%
% 2026_12_16 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Demo script v2.0: the demo is a list of panels played by
%   % fcn_Templates_demoPanels (VertexSkeleton's request W026, Templates
%   % W034): results are computed first, then each panel redraws the
%   % scene from scratch up to its step; demoStartPanel opens it at a
%   % chosen panel. The helper functions openDemoFigure, narrate and
%   % waitForUser are gone; the distance labels are drawn last instead of
%   % being raised with uistack.
%
% 2026_12_22 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The narration's labels are the panel numbers ("Panel 3:"), as the
%   % figure counts them, where "Step 1" was on panel 3 (Templates D034)
%
% 2026_12_28 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Solid lines only, and a unit (m) on both axes and on every number (the
%   % kit's request W124; Templates W064, D043)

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
goalText = sprintf('%s: find the point on a path closest to a given point', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% The path and the point Q, in meters (this example's choice: the function
% takes any unit)
pathXY = [0 0; 4 0; 6 3; 2 6];
queryXY = [3 3];
numSegments = size(pathXY,1) - 1;

% The closest point on each segment. On a segment from A to B, the
% closest point to Q is A + f*(B - A), where f is Q's projection onto the
% segment, kept between 0 (at A) and 1 (at B).
closestXY = zeros(numSegments,2);
closestFraction = zeros(numSegments,1);
closestDistance = zeros(numSegments,1);
for ith_segment = 1:numSegments
	startXY = pathXY(ith_segment,:);
	segmentVector = pathXY(ith_segment+1,:) - startXY;
	closestFraction(ith_segment) = min(max(dot(queryXY - startXY, segmentVector)/dot(segmentVector, segmentVector), 0), 1);
	closestXY(ith_segment,:) = startXY + closestFraction(ith_segment)*segmentVector;
	closestDistance(ith_segment) = norm(queryXY - closestXY(ith_segment,:));
end

% The nearest of those
[nearestDistance, nearestSegment] = min(closestDistance);
nearestXY = closestXY(nearestSegment,:);

% How far along the path that point is
[~, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY);
segmentLengths = diff(cumulativeDistance);
stationOfNearest = cumulativeDistance(nearestSegment) + closestFraction(nearestSegment)*segmentLengths(nearestSegment);

% What the drawing function needs, in one structure
sceneData.PathXY = pathXY;
sceneData.QueryXY = queryXY;
sceneData.ClosestXY = closestXY;
sceneData.ClosestDistance = closestDistance;
sceneData.NearestSegment = nearestSegment;
sceneData.NearestDistance = nearestDistance;
sceneData.NearestXY = nearestXY;
sceneData.StationOfNearest = stationOfNearest;

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again. Panel 3
% has one step per segment.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): find where a path comes nearest to a point Q, and how far along the path that is'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): a path of %.0f segments, and the point Q = (%.0f m, %.0f m)',numSegments, queryXY(1), queryXY(2))}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({'Panel 3: the closest point to Q on each segment, one segment at a time'}, ...
	numSegments, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4: the nearest of the %.0f is on segment P%.0f to P%.0f, %.2f m from Q', ...
	numSegments, nearestSegment, nearestSegment+1, nearestDistance)}, 1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 5: it is s = %.2f m along the path: P%.0f is at s = %.2f m, plus a fraction %.2f of that segment''s %.2f m', ...
	stationOfNearest, nearestSegment, cumulativeDistance(nearestSegment), closestFraction(nearestSegment), ...
	segmentLengths(nearestSegment))}, 1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 6 (summary): the path comes nearest to Q at (%.2f m, %.2f m), %.2f m away, s = %.2f m along the path.', ...
	nearestXY(1), nearestXY(2), nearestDistance, stationOfNearest); ...
	'Notice: the nearest point need not be one of the path''s own points: here it is inside a segment.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(5))];

%% Play the panels
fcn_Templates_demoPanels(panels, Goal=goalText, FigureTag='script_demo_Templates_closestPoint', StartPanel=startPanel);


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
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex)
% Draws the scene up to a stage (1 the goal, 2 the path and Q, 3 each
% segment's closest point, 4 the nearest of them, 5 the distance along
% the path to it) into cleared axes. At stage 3, stepIndex says how many
% segments to show, and the step's line names the one just added.
stepLines = {};
pathXY = sceneData.PathXY;
queryXY = sceneData.QueryXY;
closestXY = sceneData.ClosestXY;
numSegments = size(pathXY,1) - 1;
grid(demoAxes,'on');
axis(demoAxes,'equal');
xlim(demoAxes,[-1 9]);
ylim(demoAxes,[-1 8]);
xlabel(demoAxes,'X [m]');
ylabel(demoAxes,'Y [m]');

% Stage 2: the path and the point Q
if stage >= 2
	plot(demoAxes, pathXY(:,1), pathXY(:,2), 'b-o', 'LineWidth', 1.5, 'MarkerFaceColor', 'b', ...
		'DisplayName', 'The path, from P1 to P4');
	fcn_INTERNAL_labelPoints(demoAxes, pathXY);
	plot(demoAxes, queryXY(1), queryXY(2), 'ks', 'MarkerSize', 10, 'MarkerFaceColor', 'y', ...
		'DisplayName', 'The point Q');
	text(demoAxes, queryXY(1)-0.3, queryXY(2), 'Q', 'HorizontalAlignment', 'right');
end

% Stage 3: from Q to each segment's closest point; at stage 3 itself, only
% the segments up to this step
numSegmentsShown = 0;
if stage >= 3
	if 3 == stage
		numSegmentsShown = stepIndex;
	else
		numSegmentsShown = numSegments;
	end
	for ith_segment = 1:numSegmentsShown
		gapLine = plot(demoAxes, [queryXY(1) closestXY(ith_segment,1)], [queryXY(2) closestXY(ith_segment,2)], ...
			'-', 'Color', [0.4 0.4 0.4], 'LineWidth', 1.5, 'DisplayName', 'From Q to each segment''s closest point');
		if ith_segment > 1
			set(gapLine, 'HandleVisibility', 'off'); % one legend entry for all of them
		end
		plot(demoAxes, closestXY(ith_segment,1), closestXY(ith_segment,2), 'o', 'Color', [0.4 0.4 0.4], ...
			'MarkerFaceColor', 'w', 'HandleVisibility', 'off');
	end
	if 3 == stage
		stepLines = {sprintf('On segment P%.0f to P%.0f, the closest point to Q is %.2f m away', ...
			stepIndex, stepIndex+1, sceneData.ClosestDistance(stepIndex))};
	end
end

% Stage 5 (drawn before the nearest point, so the star stays on top): the
% path from its start to the nearest point
if stage >= 5
	alongXY = [pathXY(1:sceneData.NearestSegment,:); sceneData.NearestXY];
	plot(demoAxes, alongXY(:,1), alongXY(:,2), 'g-', 'LineWidth', 4, ...
		'DisplayName', sprintf('Along the path to it: s = %.2f m', sceneData.StationOfNearest));
end

% Stage 4: the nearest of the closest points
if stage >= 4
	nearestXY = sceneData.NearestXY;
	plot(demoAxes, [queryXY(1) nearestXY(1)], [queryXY(2) nearestXY(2)], 'r-', 'LineWidth', 2.5, ...
		'DisplayName', sprintf('Nearest: %.2f m away', sceneData.NearestDistance));
	plot(demoAxes, nearestXY(1), nearestXY(2), 'p', 'MarkerSize', 18, 'MarkerFaceColor', 'r', ...
		'MarkerEdgeColor', 'k', 'DisplayName', sprintf('Closest point on the path (%.2f m, %.2f m)', nearestXY(1), nearestXY(2)));
end

% The distance labels last, so they stay readable above every line
for ith_segment = 1:numSegmentsShown
	middleXY = (queryXY + closestXY(ith_segment,:))/2;
	text(demoAxes, middleXY(1), middleXY(2), sprintf('%.2f m', sceneData.ClosestDistance(ith_segment)), ...
		'BackgroundColor', 'w', 'EdgeColor', [0.4 0.4 0.4], 'HorizontalAlignment', 'center');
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
