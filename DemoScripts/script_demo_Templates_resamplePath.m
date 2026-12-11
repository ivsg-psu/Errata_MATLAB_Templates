%% script_demo_Templates_resamplePath
% Demo: resample a path, so that its new points are evenly spaced along
% it, using the distance along the path from
% fcn_Templates_calculatePathLength.
%
% How to run: first run script_demo_Templates from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_Templates_resamplePath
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
spacing = 2;        % the even spacing wanted along the path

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
goalText = sprintf('%s: resample a path to evenly spaced points', demoLabel);

demoFigure = fcn_INTERNAL_openDemoFigure('script_demo_Templates_resamplePath', goalText);
demoAxes = axes(demoFigure);
hold(demoAxes,'on');
grid(demoAxes,'on');
axis(demoAxes,'equal');
xlim(demoAxes,[-1 11]);
ylim(demoAxes,[-2 8]);
xlabel(demoAxes,'x');
ylabel(demoAxes,'y');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Goal: replace the path''s points with points every %.0f units along it', spacing)}, secondsPerStep);

%% Setup: a path whose points are unevenly spaced
pathXY = [0 0; 4 0; 4 3; 8 6];
plot(demoAxes, pathXY(:,1), pathXY(:,2), 'b-o', 'LineWidth', 1.5, 'MarkerFaceColor', 'b', ...
	'DisplayName', 'The path''s own points');
legend(demoAxes, 'Location', 'northwest');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Setup: a path of %.0f points, with segments of different lengths', size(pathXY,1))}, secondsPerStep);

%% Step 1: the distance along the path at each of its points
[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY);
for ith_point = 1:size(pathXY,1)
	text(demoAxes, pathXY(ith_point,1)+0.3, pathXY(ith_point,2)-0.6, ...
		sprintf('s = %.0f', cumulativeDistance(ith_point)), 'Color', 'b');
end
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 1: s, the distance along the path, at each point (%s): %.1f in all', ...
	mat2str(cumulativeDistance'), totalLength)}, secondsPerStep);

%% Step 2: the distances wanted, and the new points there
% interp1 finds x and y at each wanted s, between the path's own points.
wantedDistance = (0:spacing:totalLength)';
newXY = [interp1(cumulativeDistance, pathXY(:,1), wantedDistance), ...
	interp1(cumulativeDistance, pathXY(:,2), wantedDistance)];
plot(demoAxes, newXY(:,1), newXY(:,2), 'o', 'MarkerSize', 9, 'MarkerFaceColor', [0.2 0.7 0.3], ...
	'MarkerEdgeColor', 'k', 'DisplayName', sprintf('New points, every %.0f along the path', spacing));
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 2: new points at s = %s, found by interpolating x and y in s', mat2str(wantedDistance'))}, secondsPerStep);

%% Step 3: check, by measuring the new path
[newTotalLength, newCumulativeDistance] = fcn_Templates_calculatePathLength(newXY);
straightGaps = diff(newCumulativeDistance);
for ith_gap = 1:numel(straightGaps)
	if abs(straightGaps(ith_gap) - spacing) > 1e-9
		middleXY = mean(newXY(ith_gap:ith_gap+1,:),1);
		plot(demoAxes, newXY(ith_gap:ith_gap+1,1), newXY(ith_gap:ith_gap+1,2), 'r-', 'LineWidth', 2.5, ...
			'HandleVisibility', 'off');
		text(demoAxes, middleXY(1)+0.35, middleXY(2), sprintf('%.2f', straightGaps(ith_gap)), ...
			'Color', 'r', 'HorizontalAlignment', 'left', 'BackgroundColor', 'w');
	end
end
plot(demoAxes, NaN, NaN, 'r-', 'LineWidth', 2.5, 'DisplayName', 'A straight gap shorter than the spacing');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 3: check: joined by straight lines, the new points make a path %.2f long, not %.1f', ...
	newTotalLength, totalLength)}, secondsPerStep);

%% Summary, then wait for the user
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Summary: %.0f new points, every %.0f units along the %.1f-long path.', ...
	size(newXY,1), spacing, totalLength); ...
	'Notice: the spacing is even along the path; where it turns a corner, the straight gap (red) is shorter.'; ...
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
