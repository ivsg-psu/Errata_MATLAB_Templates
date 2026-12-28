%% script_demo_Templates_slidingWindow
% Demo: a continuous animation that a reader can still jump into. A sine
% wave changes its amplitude and frequency at four moments; a window of a
% few seconds slides smoothly along it, and the moments of change are
% marked on the progress bar, so a click there jumps straight to them.
%
% This is the template's example of a demo that animates something
% continuously in time, where "steps" have no meaning of their own: the
% animation is one panel with one step per frame, and the frames worth
% jumping to are listed in the panel's Marks field (see
% fcn_Templates_demoPanels). Its FrameFcn field draws the moments between
% one frame and the next, so the window slides smoothly at every playing
% speed, and its AnimationControls field shows the zoom controls. The same
% pattern serves a simulation that plays in time with events along the way.
%
% How to run: first run script_demo_Templates from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_Templates_slidingWindow
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 2; script_demo_Templates_slidingWindow
%
% It shows its work as panels in one figure, played by
% fcn_Templates_demoPanels: the text at the top narrates each panel, and
% the buttons along the bottom go back and forward, pause, and change
% speed. It prints nothing to the Command Window. It ends when the reader
% presses Close (or q, or Escape) or closes the figure.
%
% This script was written on 2026_12_16 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.2 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_16 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write of the script: the template's example of a continuous
%   % animation with marked moments a click on the progress bar jumps to
%   % (Sean, 2026-12-16 12:38; Templates W041)
%
% 2026_12_22 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The narration's labels are the panel numbers ("Panel 2:"), as the
%   % figure counts them (Templates D034)
% - The window slides smoothly at every speed (FrameFcn), and the
%   % animation has zoom controls (AnimationControls); it now draws the
%   % whole signal, so zooming out shows more of it (Templates W043, W045)
% - No longer puts back the y axis colour: each step starts with a clean
%   % plot (Templates W044)
%
% 2026_12_28 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Solid lines only (the changes are thin and purple; the frequency is
%   % narrow, the amplitude wide), and a unit (V) on the signal, the
%   % amplitude and every number (the kit's request W124; Templates W064,
%   % D043)

% TO-DO:
%
% 2026_12_16 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 3;      % how long each still panel shows while playing
secondsPerFrame = 0.1;   % how long the animation takes from one step to the next
frameStepTime = 0.2;     % the window moves this many seconds of signal per step
windowWidth = 6;         % seconds of signal seen at once in the animation
sampleTime = 0.01;       % the signal's sample spacing, in seconds

% The signal: one segment between each pair of change times, each with its
% own amplitude and frequency. EDIT HERE to try other signals; keep the
% amplitudes under 2 so the fixed y axis still fits, and give each segment
% but the last a whole number of half-cycles (duration x frequency x 2 a
% whole number), so each change falls where the wave crosses zero.
changeTimes = [5 10 14 19];           % seconds; the signal runs 0 to 24 s
segmentAmplitudes = [1.0 1.6 0.7 1.4 0.9]; % volts (this example's choice)
segmentFrequencies = [0.5 0.9 0.75 1.3 0.4]; % Hz; half-cycles per segment: 5, 9, 6, 13
endTime = 24;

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
goalText = sprintf('%s: slide along a changing sine wave, and jump to its changes', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% The time of each sample, and which segment each sample falls in
timeValues = (0:sampleTime:endTime)';
segmentIndex = 1 + sum(timeValues >= changeTimes, 2);
frequencyValues = segmentFrequencies(segmentIndex)';

amplitudeValues = segmentAmplitudes(segmentIndex)';

% The signal. Its phase counts the cycles from the start: the cycles of
% every segment before this one, plus this segment's so far. So the wave
% runs on through each change with no jump in its phase. Each segment
% before the last holds a whole number of half-cycles (duration x
% frequency x 2 is a whole number), so every change falls where the wave
% crosses zero, and the step in amplitude makes no jump in the wave.
segmentStarts = [0, changeTimes];
segmentDurations = diff([segmentStarts, endTime]);
cyclesAtSegmentStart = [0, cumsum(segmentFrequencies(1:end-1).*segmentDurations(1:end-1))];
phaseValues = 2*pi*(cyclesAtSegmentStart(segmentIndex)' + frequencyValues.*(timeValues - segmentStarts(segmentIndex)'));
signalValues = amplitudeValues.*sin(phaseValues);

% The frames of the animation: the time at the left edge of the window in
% each frame, from the start until the window reaches the end
windowStarts = (0:frameStepTime:endTime-windowWidth)';

% The marks: for each change, the frame that puts the change at the
% middle of the window. A click on the progress bar near one lands there.
[~, changeFrames] = min(abs(windowStarts - (changeTimes - windowWidth/2)), [], 1);

% What the drawing function needs, in one structure
sceneData.TimeValues = timeValues;
sceneData.SignalValues = signalValues;
sceneData.ChangeTimes = changeTimes;
sceneData.SegmentAmplitudes = segmentAmplitudes;
sceneData.SegmentFrequencies = segmentFrequencies;
sceneData.EndTime = endTime;
sceneData.WindowWidth = windowWidth;
sceneData.WindowStarts = windowStarts;

%% The panels
% Three panels: the whole signal; the window sliding along it (one step
% per frame, with the changes as marks); and the amplitude and frequency
% over time. Each drawing function draws its panel from scratch, so any
% frame can be shown again.
% The animation also has a function that moves the window between one frame
% and the next while it plays, and the zoom controls.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
moveWindow = @(demoAxes, stepIndex, fraction) fcn_INTERNAL_moveWindow(demoAxes, sceneData, stepIndex, fraction);
panels = [ ...
	fcn_INTERNAL_makePanel({sprintf('Panel 1 (setup): a sine wave, %.0f s long, changes its amplitude and frequency at %.0f moments (purple lines).', endTime, numel(changeTimes)); ...
	sprintf('Next, a window %.0f s wide (shaded) slides along it.', windowWidth)}, ...
	1, secondsPerStep, drawStage(1), [], [], false); ...
	fcn_INTERNAL_makePanel({'Panel 2: the window slides along the signal. The blue ticks on the progress bar mark the changes:'; ...
	'click one to jump to that change, then press Play to go on from there.'}, ...
	numel(windowStarts), secondsPerFrame, drawStage(2), changeFrames, moveWindow, true); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 3 (summary): the amplitude (left axis) and frequency (right axis) hold steady between the %.0f changes.', numel(changeTimes)); ...
	'Notice: each blue tick on the progress bar is one of these changes; a continuous animation can still be jumped into.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(3), [], [], false)];

%% Play the panels
fcn_Templates_demoPanels(panels, Goal=goalText, FigureTag='script_demo_Templates_slidingWindow', StartPanel=startPanel);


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
function panel = fcn_INTERNAL_makePanel(lines, numSteps, secondsPerStep, drawFunction, markSteps, frameFunction, flagZoomControls)
% One panel, with the fields fcn_Templates_demoPanels reads. markSteps
% lists the steps worth jumping to ([] for none); frameFunction draws the
% moments between steps while playing ([] for none); flagZoomControls is
% true to show the zoom controls.
panel.Lines = lines;
panel.Nsteps = numSteps;
panel.Seconds = secondsPerStep;
panel.DrawFcn = drawFunction;
panel.Marks = markSteps;
panel.FrameFcn = frameFunction;
panel.AnimationControls = flagZoomControls;
end % Ends fcn_INTERNAL_makePanel

%% fcn_INTERNAL_drawScene
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex)
% Draws one panel into cleared axes: stage 1 the whole signal, stage 2 the
% window sliding along it (stepIndex is the frame), stage 3 the amplitude
% and frequency over time.
stepLines = {};
changeColor = [0.5 0.0 0.5]; % purple: unlike the signal's blue and the frequency's orange
switch stage
	case 1
		% The whole signal, the changes, and the window's size at the start
		fcn_INTERNAL_drawWindowShade(demoAxes, 0, sceneData.WindowWidth, sprintf('The window, %.0f s wide', sceneData.WindowWidth));
		plot(demoAxes, sceneData.TimeValues, sceneData.SignalValues, '-', 'Color', [0.2 0.4 0.8], 'LineWidth', 1.5, ...
			'DisplayName', 'The signal');
		fcn_INTERNAL_drawChanges(demoAxes, sceneData.ChangeTimes, changeColor);
		xlim(demoAxes, [0 sceneData.EndTime]);
		ylim(demoAxes, [-2 2]);
		xlabel(demoAxes, 'Time [s]');
		ylabel(demoAxes, 'Signal [V]');
		grid(demoAxes, 'on');
		legend(demoAxes); % fcn_Templates_demoPanels places it under the plot, centered (Sean, T003, Q057 A)

	case 2
		% The window at this frame: only its few seconds are seen, so the
		% time axis moves while the signal and its changes slide past.
		% The whole signal is drawn, so that between frames only the time
		% axis has to move (fcn_INTERNAL_moveWindow), and a reader who
		% zooms out sees more of it
		windowStart = sceneData.WindowStarts(stepIndex);
		plot(demoAxes, sceneData.TimeValues, sceneData.SignalValues, '-', 'Color', [0.2 0.4 0.8], 'LineWidth', 2, ...
			'DisplayName', 'The signal');
		fcn_INTERNAL_drawChanges(demoAxes, sceneData.ChangeTimes, changeColor);
		xlim(demoAxes, windowStart + [0 sceneData.WindowWidth]);
		ylim(demoAxes, [-2 2]);
		xlabel(demoAxes, 'Time [s]');
		ylabel(demoAxes, 'Signal [V]');
		grid(demoAxes, 'on');
		% No legend in the animation: building one takes about 60 ms, far
		% longer than the rest of the frame, and would make the window
		% slide in jerks. Panel 1's legend names the lines, and each change
		% is labelled in the plot.
		stepLines = fcn_INTERNAL_describeWindow(sceneData, windowStart);

	case 3
		% The amplitude on the left axis (in demoAxes), the frequency on
		% the right (in a see-through tile laid over it, with its own y
		% axis on the right). The tile is deleted before the next step.
		stairsTimes = [0, sceneData.ChangeTimes, sceneData.EndTime];
		amplitudeBlue = [0.2 0.4 0.8];
		frequencyOrange = [0.85 0.55 0.0];
		% The amplitude is wide and the frequency narrow, so both show where
		% they run over each other; the changes go under both
		fcn_INTERNAL_drawChanges(demoAxes, sceneData.ChangeTimes, changeColor);
		stairs(demoAxes, stairsTimes, sceneData.SegmentAmplitudes([1:end end]), '-', 'Color', amplitudeBlue, 'LineWidth', 5, ...
			'DisplayName', 'Amplitude (left axis)');
		% Drawn here only for the legend: the frequency line itself is in
		% the tile, which has no legend of its own
		plot(demoAxes, NaN, NaN, '-', 'Color', frequencyOrange, 'LineWidth', 2, 'DisplayName', 'Frequency (right axis)');
		xlim(demoAxes, [0 sceneData.EndTime]);
		ylim(demoAxes, [0 2]);
		xlabel(demoAxes, 'Time [s]');
		ylabel(demoAxes, 'Amplitude [V]');
		set(demoAxes, 'YColor', amplitudeBlue);
		grid(demoAxes, 'on');
		legend(demoAxes);

		frequencyAxes = axes(ancestor(demoAxes, 'figure'), 'Units', get(demoAxes, 'Units'), ...
			'Position', get(demoAxes, 'InnerPosition'), 'Color', 'none', 'Tag', 'demoPanels_tile', ...
			'YAxisLocation', 'right', 'XTick', [], 'XColor', 'none', 'YColor', frequencyOrange, 'Box', 'off');
		hold(frequencyAxes, 'on'); % without hold, the plot below would reset the axes, Tag included
		stairs(frequencyAxes, stairsTimes, sceneData.SegmentFrequencies([1:end end]), '-', 'Color', frequencyOrange, 'LineWidth', 2);
		xlim(frequencyAxes, [0 sceneData.EndTime]);
		ylim(frequencyAxes, [0 2]);
		ylabel(frequencyAxes, 'Frequency [Hz]');
end
end % Ends fcn_INTERNAL_drawScene

%% fcn_INTERNAL_moveWindow
function frameLines = fcn_INTERNAL_moveWindow(demoAxes, sceneData, stepIndex, fraction)
% Moves the window to a moment between frame stepIndex and the next, while
% the animation plays: fraction is how far the clock has gone from one to
% the other. Only the time axis moves; nothing is drawn again.
nextIndex = min(stepIndex+1, numel(sceneData.WindowStarts));
windowStart = sceneData.WindowStarts(stepIndex) + ...
	fraction*(sceneData.WindowStarts(nextIndex) - sceneData.WindowStarts(stepIndex));
xlim(demoAxes, windowStart + [0 sceneData.WindowWidth]);
frameLines = fcn_INTERNAL_describeWindow(sceneData, windowStart);
end % Ends fcn_INTERNAL_moveWindow

%% fcn_INTERNAL_describeWindow
function windowLines = fcn_INTERNAL_describeWindow(sceneData, windowStart)
% The narration for the window at one place: the times it shows, and any
% change in view, with what it changes from and to
windowEnd = windowStart + sceneData.WindowWidth;
windowLines = {sprintf('The window shows t = %.1f s to %.1f s.', windowStart, windowEnd)};
for ith_change = 1:numel(sceneData.ChangeTimes)
	changeTime = sceneData.ChangeTimes(ith_change);
	if changeTime >= windowStart && changeTime <= windowEnd
		windowLines{end+1} = sprintf('Change %.0f at t = %.0f s: amplitude %.2g V to %.2g V, frequency %.2g Hz to %.2g Hz.', ...
			ith_change, changeTime, sceneData.SegmentAmplitudes(ith_change), sceneData.SegmentAmplitudes(ith_change+1), ...
			sceneData.SegmentFrequencies(ith_change), sceneData.SegmentFrequencies(ith_change+1)); %#ok<AGROW>
	end
end
end % Ends fcn_INTERNAL_describeWindow

%% fcn_INTERNAL_drawChanges
function fcn_INTERNAL_drawChanges(demoAxes, changeTimes, changeColor)
% A thin vertical line at each change, as one line (NaN between the
% pieces) so the legend has one entry, and a label at the top of each
changeX = reshape([changeTimes; changeTimes; NaN(size(changeTimes))], 1, []);
changeY = repmat([-2 2 NaN], 1, numel(changeTimes));
plot(demoAxes, changeX, changeY, '-', 'Color', changeColor, 'LineWidth', 1.5, 'DisplayName', 'A change');
for ith_change = 1:numel(changeTimes)
	text(demoAxes, changeTimes(ith_change), 1.85, sprintf(' change %.0f', ith_change), 'Color', changeColor, ...
		'FontWeight', 'bold', 'HorizontalAlignment', 'left', 'VerticalAlignment', 'middle', 'Clipping', 'on');
end
end % Ends fcn_INTERNAL_drawChanges

%% fcn_INTERNAL_drawWindowShade
function fcn_INTERNAL_drawWindowShade(demoAxes, windowStart, windowEnd, displayName)
% The window as a shaded band across the plot
patch(demoAxes, [windowStart windowEnd windowEnd windowStart], [-2 -2 2 2], [1 0.8 0.4], ...
	'FaceAlpha', 0.3, 'EdgeColor', 'none', 'DisplayName', displayName);
end % Ends fcn_INTERNAL_drawWindowShade
