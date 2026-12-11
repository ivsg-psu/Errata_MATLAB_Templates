%% script_demo_Templates_smoothSignal
% Demo: smooth a noisy signal with a moving average, and measure how much
% closer to the true signal it gets.
%
% How to run: first run script_demo_Templates from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_Templates_smoothSignal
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
windowSize = 7;     % points averaged in each window (odd, so it is centered)
noiseSize = 0.3;    % standard deviation of the noise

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
goalText = sprintf('%s: smooth a noisy signal with a moving average', demoLabel);

demoFigure = fcn_INTERNAL_openDemoFigure('script_demo_Templates_smoothSignal', goalText);
demoAxes = axes(demoFigure);
hold(demoAxes,'on');
grid(demoAxes,'on');
xlim(demoAxes,[0 10]);
ylim(demoAxes,[-2 2]);
xlabel(demoAxes,'time (s)');
ylabel(demoAxes,'signal');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{'Goal: recover a signal from noisy measurements by averaging neighboring points'}, secondsPerStep);

%% Setup: the true signal
timeValues = (0:0.1:10)';
trueSignal = sin(timeValues);
plot(demoAxes, timeValues, trueSignal, '--', 'Color', [0.5 0.5 0.5], 'LineWidth', 2, ...
	'DisplayName', 'True signal, sin(t)');
legend(demoAxes, 'Location', 'southwest');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Setup: the true signal is sin(t), sampled every 0.1 s (%.0f samples)', numel(timeValues))}, secondsPerStep);

%% Step 1: noisy measurements
% A random stream of its own, so every run shows the same noise and the
% user's own random numbers are left alone.
noiseStream = RandStream('mt19937ar', 'Seed', 1);
measuredSignal = trueSignal + noiseSize*randn(noiseStream, size(trueSignal));
plot(demoAxes, timeValues, measuredSignal, '.', 'Color', [0.2 0.4 0.8], 'MarkerSize', 12, ...
	'DisplayName', 'Measured: true + noise');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 1: each measurement is the true value plus random noise (standard deviation %.1f)', noiseSize)}, secondsPerStep);

%% Step 2: one window, and its average
centerIndex = 21; % t = 2 s
halfWindow = (windowSize-1)/2;
windowIndices = centerIndex-halfWindow:centerIndex+halfWindow;
windowAverage = mean(measuredSignal(windowIndices));
windowPatch = patch(demoAxes, timeValues(windowIndices([1 end end 1])), [-2 -2 2 2], [1 0.8 0.4], ...
	'FaceAlpha', 0.3, 'EdgeColor', 'none', 'DisplayName', sprintf('One window of %.0f points', windowSize));
plot(demoAxes, timeValues(centerIndex), windowAverage, 'p', 'MarkerSize', 16, 'MarkerFaceColor', 'r', ...
	'MarkerEdgeColor', 'k', 'DisplayName', 'The window''s average');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 2: the %.0f points around t = %.1f s average to %.2f (true value %.2f)', ...
	windowSize, timeValues(centerIndex), windowAverage, trueSignal(centerIndex))}, secondsPerStep);

%% Step 3: slide the window along: the moving average
smoothedSignal = movmean(measuredSignal, windowSize);
delete(windowPatch);
plot(demoAxes, timeValues, smoothedSignal, '-', 'Color', [0.8 0.2 0.1], 'LineWidth', 2.5, ...
	'DisplayName', sprintf('Moving average, %.0f points', windowSize));
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{'Step 3: the same average, centered on every point in turn, gives the smoothed signal'}, secondsPerStep);

%% Step 4: how much closer to the true signal
measuredError = sqrt(mean((measuredSignal - trueSignal).^2));
smoothedError = sqrt(mean((smoothedSignal - trueSignal).^2));
text(demoAxes, 0.98, 0.97, {sprintf('RMS error, measured: %.2f', measuredError); ...
	sprintf('RMS error, smoothed: %.2f', smoothedError)}, 'Units', 'normalized', ...
	'HorizontalAlignment', 'right', 'VerticalAlignment', 'top', 'BackgroundColor', 'w', 'EdgeColor', 'k');
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Step 4: the error from the true signal drops from %.2f to %.2f', measuredError, smoothedError)}, secondsPerStep);

%% Summary, then wait for the user
fcn_INTERNAL_narrate(demoAxes, goalText, ...
	{sprintf('Summary: a %.0f-point moving average cut the error about %.0f times.', ...
	windowSize, measuredError/smoothedError); ...
	'Notice: a wider window smooths more, but also flattens the peaks of the true signal.'; ...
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
