%% script_demo_Templates_measurePath
% Demo: measure the length of a path, then the same path closed into a
% loop, with fcn_Templates_calculatePathLength.
%
% How to run: first run script_demo_Templates from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_Templates_measurePath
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
goalText = sprintf('%s: measure a path, then close it into a loop', demoLabel);

demoFigure = fcn_INTERNAL_openDemoFigure('script_demo_Templates_measurePath', goalText);
demoAxes = axes(demoFigure);
hold(demoAxes,'on');
grid(demoAxes,'on');
axis(demoAxes,'equal');
xlim(demoAxes,[-2 6]);
ylim(demoAxes,[-1 10]);
xlabel(demoAxes,'x');
ylabel(demoAxes,'y');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{'Goal: find the length of a path, and the distance along it to each point'}, secondsPerStep);

%% Setup: the path's points
pathXY = [0 0; 3 4; 3 8; 0 8];
numPoints = size(pathXY,1);
plot(demoAxes, pathXY(:,1), pathXY(:,2), 'ko', 'MarkerFaceColor', 'k', ...
	'DisplayName', 'Path points, visited in order');
for ith_point = 1:numPoints
	text(demoAxes, pathXY(ith_point,1)+0.3, pathXY(ith_point,2), sprintf('P%.0f', ith_point));
end
legend(demoAxes, 'Location', 'southeast');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Setup: %.0f points, visited in order P1 to P%.0f (no units)', numPoints, numPoints)}, secondsPerStep);

%% Step 1: each segment's length
[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY);
segmentLengths = diff(cumulativeDistance);
for ith_segment = 1:numPoints-1
	segmentXY = pathXY(ith_segment:ith_segment+1,:);
	segmentLine = plot(demoAxes, segmentXY(:,1), segmentXY(:,2), 'b-', 'LineWidth', 2, ...
		'DisplayName', 'Segments of the path');
	if ith_segment > 1
		set(segmentLine, 'HandleVisibility', 'off'); % one legend entry for all segments
	end
	middleXY = mean(segmentXY,1);
	text(demoAxes, middleXY(1), middleXY(2), sprintf('%.0f', segmentLengths(ith_segment)), ...
		'BackgroundColor', 'w', 'EdgeColor', 'b', 'HorizontalAlignment', 'center');
	fcn_INTERNAL_narrate(demoAxes, goalText, ...
		{sprintf('Step 1: segment P%.0f to P%.0f is %.1f long (a straight line)', ...
		ith_segment, ith_segment+1, segmentLengths(ith_segment))}, secondsPerStep);
end

%% Step 2: the distance along the path at each point
plot(demoAxes, NaN, NaN, 'rs', 'DisplayName', 's: distance along the path');
for ith_point = 1:numPoints
	text(demoAxes, pathXY(ith_point,1)-0.3, pathXY(ith_point,2)+0.5, ...
		sprintf('s = %.0f', cumulativeDistance(ith_point)), 'Color', 'r', 'HorizontalAlignment', 'right');
end
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 2: adding the segments gives s at each point; the path is %.1f long', totalLength)}, secondsPerStep);

%% Step 3: the same path, closed into a loop
% IsClosed=true adds the segment from the last point back to the first.
totalLengthClosed = fcn_Templates_calculatePathLength(pathXY, IsClosed=true);
closingXY = pathXY([numPoints 1],:);
plot(demoAxes, closingXY(:,1), closingXY(:,2), 'b--', 'LineWidth', 2, ...
	'DisplayName', 'Closing segment (IsClosed=true)');
middleXY = mean(closingXY,1);
text(demoAxes, middleXY(1), middleXY(2), sprintf('%.0f', totalLengthClosed - totalLength), ...
	'BackgroundColor', 'w', 'EdgeColor', 'b', 'HorizontalAlignment', 'center');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 3: IsClosed=true adds the segment from P%.0f back to P1: the loop is %.1f long', ...
	numPoints, totalLengthClosed)}, secondsPerStep);

%% Summary, then wait for the user
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Summary: the open path is %.1f long, the closed loop %.1f.', totalLength, totalLengthClosed); ...
	'Notice: s at each point is the running sum of the segment lengths.'; ...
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
