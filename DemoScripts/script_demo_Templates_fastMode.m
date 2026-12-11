%% script_demo_Templates_fastMode
% Demo: fast mode (FigNum=-1), which skips input checks and plotting,
% gives the same answer, and saves time when a function is called many
% times in a loop.
%
% How to run: first run script_demo_Templates from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_Templates_fastMode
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
% - First write of the script, from the fast-mode demo section of
%   % script_demo_Templates (template v1.3), with a timing comparison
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
numRepeats = 1000;  % calls timed each way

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
goalText = sprintf('%s: fast mode (FigNum=-1) gives the same answer, in less time', demoLabel);

demoFigure = fcn_INTERNAL_openDemoFigure('script_demo_Templates_fastMode', goalText);
demoAxes = axes(demoFigure);
hold(demoAxes,'on');
grid(demoAxes,'on');
xlim(demoAxes,[0.4 2.6]);
xticks(demoAxes,[1 2]);
xticklabels(demoAxes,{'Input checks on', 'Fast mode (FigNum=-1)'});
ylabel(demoAxes,'Time per call (microseconds)');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{'Goal: show that FigNum=-1 skips input checks and plotting, and what that saves'}, secondsPerStep);

%% Setup: one path, timed many times each way
pathXY = [0 0; 3 4; 3 8; 0 8];
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Setup: one %.0f-point path; each way is timed over %.0f calls', size(pathXY,1), numRepeats)}, secondsPerStep);

%% Step 1: the same answer both ways
totalLength = fcn_Templates_calculatePathLength(pathXY);
totalLengthFast = fcn_Templates_calculatePathLength(pathXY, FigNum=-1);
text(demoAxes, 0.02, 0.97, sprintf('Same answer both ways: %.1f', totalLengthFast), ...
	'Units', 'normalized', 'VerticalAlignment', 'top', 'HorizontalAlignment', 'left', ...
	'BackgroundColor', 'w', 'EdgeColor', 'k');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 1: checks on gives %.1f, fast mode gives %.1f: the same length', totalLength, totalLengthFast)}, secondsPerStep);

%% Step 2: time with input checks on
tic;
for ith_repeat = 1:numRepeats
	fcn_Templates_calculatePathLength(pathXY);
end
microsecondsChecked = toc/numRepeats*1e6;
bar(demoAxes, 1, microsecondsChecked, 0.5, 'FaceColor', [0.2 0.4 0.8], 'DisplayName', 'Input checks on');
text(demoAxes, 1, microsecondsChecked, sprintf('%.1f', microsecondsChecked), ...
	'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'center');
ylim(demoAxes, [0 1.3*microsecondsChecked]);
legend(demoAxes, 'Location', 'northeast');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 2: with input checks on, one call takes %.1f microseconds', microsecondsChecked)}, secondsPerStep);

%% Step 3: time in fast mode
tic;
for ith_repeat = 1:numRepeats
	fcn_Templates_calculatePathLength(pathXY, FigNum=-1);
end
microsecondsFast = toc/numRepeats*1e6;
bar(demoAxes, 2, microsecondsFast, 0.5, 'FaceColor', [0.2 0.7 0.3], 'DisplayName', 'Fast mode (FigNum=-1)');
text(demoAxes, 2, microsecondsFast, sprintf('%.1f', microsecondsFast), ...
	'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'center');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 3: in fast mode, one call takes %.1f microseconds', microsecondsFast)}, secondsPerStep);

%% Summary, then wait for the user
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Summary: fast mode was %.0f times faster here, with the same answer.', microsecondsChecked/microsecondsFast); ...
	'Notice: use FigNum=-1 inside loops, once the inputs are known to be good.'; ...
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
