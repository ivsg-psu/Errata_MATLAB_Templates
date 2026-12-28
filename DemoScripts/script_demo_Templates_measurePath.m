%% script_demo_Templates_measurePath
% Demo: measure the length of a path, then the same path closed into a
% loop, with fcn_Templates_calculatePathLength.
%
% How to run: first run script_demo_Templates from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_Templates_measurePath
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 3; script_demo_Templates_measurePath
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
% - First write of the script, from the first two demo sections of
%   % script_demo_Templates (template v1.3)
%
% 2026_12_06b by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Made an exemplar of the demo-script rules (W012): one figure, titled
%   % with the menu option; its title narrates the goal, the setup, each
%   % step and a summary, at least 2 s per step; nothing printed to the
%   % Command Window; waits at the end for a key press or the figure's
%   % close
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
%   % scene from scratch up to its step, so the reader can step back and
%   % forward; demoStartPanel opens it at a chosen panel. The helper
%   % functions openDemoFigure, narrate and waitForUser are gone.
%
% 2026_12_22 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The narration's labels are the panel numbers ("Panel 3:"), as the
%   % figure counts them, where "Step 1" was on panel 3 (Templates D034)
%
% 2026_12_28 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Solid lines only (the closing segment is orange, no longer dashed), and
%   % a unit (m) on both axes and on every number (the kit's request W124;
%   % Templates W064, D043)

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
goalText = sprintf('%s: measure a path, then close it into a loop', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% The path, in meters (this example's choice: the function takes any unit)
pathXY = [0 0; 3 4; 3 8; 0 8];
numPoints = size(pathXY,1);
[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY);
segmentLengths = diff(cumulativeDistance);
% IsClosed=true adds the segment from the last point back to the first.
totalLengthClosed = fcn_Templates_calculatePathLength(pathXY, IsClosed=true);

% What the drawing function needs, in one structure
sceneData.PathXY = pathXY;
sceneData.CumulativeDistance = cumulativeDistance;
sceneData.SegmentLengths = segmentLengths;
sceneData.ClosingLength = totalLengthClosed - totalLength;

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): find the length of a path, and the distance along it to each point'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): %.0f points, visited in order P1 to P%.0f, in meters', numPoints, numPoints)}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({'Panel 3: each segment''s length, one segment at a time'}, ...
	numPoints-1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4: adding the segments gives s at each point; the path is %.1f m long', totalLength)}, ...
	1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 5: IsClosed=true adds the segment from P%.0f back to P1: the loop is %.1f m long', ...
	numPoints, totalLengthClosed)}, 1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 6 (summary): the open path is %.1f m long, the closed loop %.1f m.', totalLength, totalLengthClosed); ...
	'Notice: s at each point is the running sum of the segment lengths.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(5))];

%% Play the panels
fcn_Templates_demoPanels(panels, Goal=goalText, FigureTag='script_demo_Templates_measurePath', StartPanel=startPanel);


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
% Draws the scene up to a stage (1 the goal, 2 the setup, 3 the segments,
% 4 the s values, 5 the closing segment) into cleared axes. At stage 3,
% stepIndex says how many segments to show, and the step's line says
% which one was just added.
stepLines = {};
pathXY = sceneData.PathXY;
numPoints = size(pathXY,1);
grid(demoAxes,'on');
axis(demoAxes,'equal');
xlim(demoAxes,[-3 5]);
ylim(demoAxes,[-1 10]);
xlabel(demoAxes,'x (m)');
ylabel(demoAxes,'y (m)');

% Stage 2: the path's points
if stage >= 2
	plot(demoAxes, pathXY(:,1), pathXY(:,2), 'ko', 'MarkerFaceColor', 'k', ...
		'DisplayName', 'The path''s points, visited in order');
	fcn_INTERNAL_labelPoints(demoAxes, pathXY);
end

% Stage 3: each segment and its length; at stage 3 itself, only the
% segments up to this step
if stage >= 3
	if 3 == stage
		numSegmentsShown = stepIndex;
	else
		numSegmentsShown = numPoints-1;
	end
	for ith_segment = 1:numSegmentsShown
		segmentXY = pathXY(ith_segment:ith_segment+1,:);
		segmentLine = plot(demoAxes, segmentXY(:,1), segmentXY(:,2), 'b-', 'LineWidth', 2, ...
			'DisplayName', 'Segments of the path');
		if ith_segment > 1
			set(segmentLine, 'HandleVisibility', 'off'); % one legend entry for all segments
		end
		middleXY = mean(segmentXY,1);
		text(demoAxes, middleXY(1), middleXY(2), sprintf('%.0f m', sceneData.SegmentLengths(ith_segment)), ...
			'BackgroundColor', 'w', 'EdgeColor', 'b', 'HorizontalAlignment', 'center');
	end
	if 3 == stage
		stepLines = {sprintf('Segment P%.0f to P%.0f is %.1f m long (a straight line)', ...
			stepIndex, stepIndex+1, sceneData.SegmentLengths(stepIndex))};
	end
end

% Stage 4: the distance along the path, s, at each point
if stage >= 4
	plot(demoAxes, NaN, NaN, 'rs', 'DisplayName', 's: distance along the path');
	for ith_point = 1:numPoints
		text(demoAxes, pathXY(ith_point,1)-0.3, pathXY(ith_point,2)+0.8, ...
			sprintf('s = %.0f m', sceneData.CumulativeDistance(ith_point)), 'Color', 'r', 'HorizontalAlignment', 'right');
	end
end

% Stage 5: the closing segment, from the last point back to the first
if stage >= 5
	closingXY = pathXY([numPoints 1],:);
	closingColor = [0.85 0.55 0.0]; % orange, to tell it from the path's own segments
	plot(demoAxes, closingXY(:,1), closingXY(:,2), '-', 'Color', closingColor, 'LineWidth', 2, ...
		'DisplayName', 'Closing segment (IsClosed=true)');
	middleXY = mean(closingXY,1);
	text(demoAxes, middleXY(1), middleXY(2), sprintf('%.0f m', sceneData.ClosingLength), ...
		'BackgroundColor', 'w', 'EdgeColor', closingColor, 'HorizontalAlignment', 'center');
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
