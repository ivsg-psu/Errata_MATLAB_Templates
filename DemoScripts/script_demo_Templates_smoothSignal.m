%% script_demo_Templates_smoothSignal
% Demo: smooth a noisy signal with a moving average, and measure how much
% closer to the true signal it gets.
%
% How to run: first run script_demo_Templates from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_Templates_smoothSignal
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 5; script_demo_Templates_smoothSignal
%
% It shows its work as panels in one figure, played by
% fcn_Templates_demoPanels: the text at the top narrates each panel, and
% the buttons along the bottom go back and forward, pause, and change
% speed. One panel is an animation: the window slides along the signal,
% one frame per step. It prints nothing to the Command Window. It ends
% when the reader presses Close (or q, or Escape) or closes the figure.
%
% This script was written on 2026_12_06 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.1 (2026-12-22)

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
%
% 2026_12_16 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Demo script v2.0: the demo is a list of panels played by
%   % fcn_Templates_demoPanels (VertexSkeleton's request W026, Templates
%   % W034): results are computed first, then each panel redraws the
%   % scene from scratch up to its step; demoStartPanel opens it at a
%   % chosen panel. The helper functions openDemoFigure, narrate and
%   % waitForUser are gone.
% - Step 3 is now an animation, the template's example of a panel with
%   % many steps: the window slides along the signal and the moving
%   % average is drawn behind it, a quarter second per frame.
%
% 2026_12_22 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The narration's labels are the panel numbers ("Panel 3:"), as the
%   % figure counts them, where "Step 1" was on panel 3 (Templates D034)
%
% 2026_12_28 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Solid lines only (the true signal is a wide light gray line, no longer
%   % dashed), and a unit (V) on the signal's axis and on every number (the
%   % kit's request W124; Templates W064, D043)

% TO-DO:
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 2;    % how long each step shows while playing
secondsPerFrame = 0.25; % how long each frame of the sliding window shows
windowSize = 7;        % points averaged in each window (odd, so it is centered)
noiseSize = 0.3;       % standard deviation of the noise, in volts
frameStride = 5;       % the sliding window moves this many samples per frame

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
goalText = sprintf('%s: smooth a noisy signal with a moving average', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% The true signal, in volts (this example's choice: any unit works)
timeValues = (0:0.1:10)';
trueSignal = sin(timeValues);

% Noisy measurements. A random stream of its own, so every run shows the
% same noise and the user's own random numbers are left alone.
noiseStream = RandStream('mt19937ar', 'Seed', 1);
measuredSignal = trueSignal + noiseSize*randn(noiseStream, size(trueSignal));

% One window, and its average
centerIndex = 21; % t = 2 s
halfWindow = (windowSize-1)/2;
windowIndices = centerIndex-halfWindow:centerIndex+halfWindow;
windowAverage = mean(measuredSignal(windowIndices));

% The moving average: the same average, centered on every point in turn
smoothedSignal = movmean(measuredSignal, windowSize);

% How much closer to the true signal
measuredError = sqrt(mean((measuredSignal - trueSignal).^2));
smoothedError = sqrt(mean((smoothedSignal - trueSignal).^2));

% The frames of the sliding window: the sample at its center in each frame
frameCenters = [1:frameStride:numel(timeValues), numel(timeValues)];
frameCenters = unique(frameCenters);

% What the drawing function needs, in one structure
sceneData.TimeValues = timeValues;
sceneData.TrueSignal = trueSignal;
sceneData.MeasuredSignal = measuredSignal;
sceneData.WindowSize = windowSize;
sceneData.CenterIndex = centerIndex;
sceneData.WindowAverage = windowAverage;
sceneData.SmoothedSignal = smoothedSignal;
sceneData.MeasuredError = measuredError;
sceneData.SmoothedError = smoothedError;
sceneData.FrameCenters = frameCenters;

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again. Panel 5
% has one step per frame of the sliding window.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): recover a signal from noisy measurements by averaging neighboring points'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): the true signal is sin(t), in volts, sampled every 0.1 s (%.0f samples)', numel(timeValues))}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 3: each measurement is the true value plus random noise (standard deviation %.1f V)', noiseSize)}, ...
	1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4: the %.0f points around t = %.1f s average to %.2f V (true value %.2f V)', ...
	windowSize, timeValues(centerIndex), windowAverage, trueSignal(centerIndex))}, 1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({'Panel 5: the same average, centered on every point in turn, gives the smoothed signal'}, ...
	numel(frameCenters), secondsPerFrame, drawStage(5)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 6: the error from the true signal drops from %.2f V to %.2f V', measuredError, smoothedError)}, ...
	1, secondsPerStep, drawStage(6)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 7 (summary): a %.0f-point moving average cut the error about %.0f times.', ...
	windowSize, measuredError/smoothedError); ...
	'Notice: a wider window smooths more, but also flattens the peaks of the true signal.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(6))];

%% Play the panels
fcn_Templates_demoPanels(panels, Goal=goalText, FigureTag='script_demo_Templates_smoothSignal', StartPanel=startPanel);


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
% Draws the scene up to a stage (1 the goal, 2 the true signal, 3 the
% measurements, 4 one window and its average, 5 the window sliding along
% with the moving average behind it, 6 the error box) into cleared axes.
% At stage 5, stepIndex is the frame of the sliding window.
stepLines = {};
timeValues = sceneData.TimeValues;
halfWindow = (sceneData.WindowSize-1)/2;
grid(demoAxes,'on');
xlim(demoAxes,[0 10]);
ylim(demoAxes,[-2 2]);
xlabel(demoAxes,'time (s)');
ylabel(demoAxes,'signal (V)');

% Stage 2: the true signal
if stage >= 2
	% A wide, light line, so the moving average stays readable on top of it
	plot(demoAxes, timeValues, sceneData.TrueSignal, '-', 'Color', [0.7 0.7 0.7], 'LineWidth', 6, ...
		'DisplayName', 'True signal, sin(t)');
end

% Stage 3: the noisy measurements
if stage >= 3
	plot(demoAxes, timeValues, sceneData.MeasuredSignal, '.', 'Color', [0.2 0.4 0.8], 'MarkerSize', 12, ...
		'DisplayName', 'Measured: true + noise');
end

% Stage 4 only: one window, shaded, and its average
if 4 == stage
	windowIndices = sceneData.CenterIndex-halfWindow:sceneData.CenterIndex+halfWindow;
	patch(demoAxes, timeValues(windowIndices([1 end end 1])), [-2 -2 2 2], [1 0.8 0.4], ...
		'FaceAlpha', 0.3, 'EdgeColor', 'none', 'DisplayName', sprintf('One window of %.0f points', sceneData.WindowSize));
	plot(demoAxes, timeValues(sceneData.CenterIndex), sceneData.WindowAverage, 'p', 'MarkerSize', 16, 'MarkerFaceColor', 'r', ...
		'MarkerEdgeColor', 'k', 'DisplayName', 'The window''s average');
end

% Stage 5: the moving average, drawn up to the window's center while the
% window slides (stage 5 itself), then all of it
if stage >= 5
	if 5 == stage
		centerNow = sceneData.FrameCenters(stepIndex);
	else
		centerNow = numel(timeValues);
	end
	plot(demoAxes, timeValues(1:centerNow), sceneData.SmoothedSignal(1:centerNow), '-', 'Color', [0.8 0.2 0.1], 'LineWidth', 2.5, ...
		'DisplayName', sprintf('Moving average, %.0f points', sceneData.WindowSize));
	if 5 == stage
		% The window at this frame (cut off at either end of the signal)
		firstIndex = max(centerNow-halfWindow, 1);
		lastIndex = min(centerNow+halfWindow, numel(timeValues));
		patch(demoAxes, timeValues([firstIndex lastIndex lastIndex firstIndex]), [-2 -2 2 2], [1 0.8 0.4], ...
			'FaceAlpha', 0.3, 'EdgeColor', 'none', 'DisplayName', sprintf('The window of %.0f points', sceneData.WindowSize));
		stepLines = {sprintf('Window centered at t = %.1f s: average %.2f V', timeValues(centerNow), sceneData.SmoothedSignal(centerNow))};
	end
end

% Stage 6: how much closer to the true signal
if stage >= 6
	text(demoAxes, 0.98, 0.97, {sprintf('RMS error, measured: %.2f V', sceneData.MeasuredError); ...
		sprintf('RMS error, smoothed: %.2f V', sceneData.SmoothedError)}, 'Units', 'normalized', ...
		'HorizontalAlignment', 'right', 'VerticalAlignment', 'top', 'BackgroundColor', 'w', 'EdgeColor', 'k');
end

if stage >= 2
	legend(demoAxes); % fcn_Templates_demoPanels places it under the plot, centered (Sean, T003, Q057 A)
end
end % Ends fcn_INTERNAL_drawScene
