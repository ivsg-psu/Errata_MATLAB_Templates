%% script_demo_Templates_fastMode
% Demo: fast mode (FigNum=-1), which skips input checks and plotting,
% gives the same answer, and saves time when a function is called many
% times in a loop.
%
% How to run: first run script_demo_Templates from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_Templates_fastMode
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 3; script_demo_Templates_fastMode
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
%
% 2026_12_16 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Demo script v2.0: the demo is a list of panels played by
%   % fcn_Templates_demoPanels (VertexSkeleton's request W026, Templates
%   % W034): the timing is done first, then each panel redraws the scene
%   % from scratch up to its step; demoStartPanel opens it at a chosen
%   % panel. The helper functions openDemoFigure, narrate and waitForUser
%   % are gone.
%
% 2026_12_22 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The narration's labels are the panel numbers ("Panel 3:"), as the
%   % figure counts them, where "Step 1" was on panel 3 (Templates D034)
%
% 2026_12_28 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - A unit on every number (the kit's request W124; Templates W064)

% TO-DO:
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 2; % how long each step shows while playing
numRepeats = 1000;  % calls timed each way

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
goalText = sprintf('%s: fast mode (FigNum=-1) gives the same answer, in less time', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: the same answer both ways, then each way timed
% (2000 calls in all take well under 2 seconds)
% The path is in meters (this example's choice: the function takes any unit)
pathXY = [0 0; 3 4; 3 8; 0 8];
totalLength = fcn_Templates_calculatePathLength(pathXY);
totalLengthFast = fcn_Templates_calculatePathLength(pathXY, FigNum=-1);

tic;
for ith_repeat = 1:numRepeats
	fcn_Templates_calculatePathLength(pathXY);
end
microsecondsChecked = toc/numRepeats*1e6;

tic;
for ith_repeat = 1:numRepeats
	fcn_Templates_calculatePathLength(pathXY, FigNum=-1);
end
microsecondsFast = toc/numRepeats*1e6;

% What the drawing function needs, in one structure
sceneData.NumPoints = size(pathXY,1);
sceneData.NumRepeats = numRepeats;
sceneData.TotalLengthFast = totalLengthFast;
sceneData.MicrosecondsChecked = microsecondsChecked;
sceneData.MicrosecondsFast = microsecondsFast;

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): show that FigNum=-1 skips input checks and plotting, and what that saves'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): one %.0f-point path; each way is timed over %.0f calls', size(pathXY,1), numRepeats)}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 3: checks on gives %.1f m, fast mode gives %.1f m: the same length', totalLength, totalLengthFast)}, ...
	1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4: with input checks on, one call takes %.1f microseconds', microsecondsChecked)}, ...
	1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 5: in fast mode, one call takes %.1f microseconds', microsecondsFast)}, ...
	1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 6 (summary): fast mode was %.1f times faster here, with the same answer.', microsecondsChecked/microsecondsFast); ...
	'Notice: use FigNum=-1 inside loops, once the inputs are known to be good.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(5))];

%% Play the panels
fcn_Templates_demoPanels(panels, Goal=goalText, FigureTag='script_demo_Templates_fastMode', StartPanel=startPanel);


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
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage)
% Draws the scene up to a stage (1 the empty chart, 2 the setup, 3 the
% same answer both ways, 4 the bar for checks on, 5 the bar for fast
% mode) into cleared axes.
stepLines = {};
grid(demoAxes,'on');
xlim(demoAxes,[0.4 2.6]);
xticks(demoAxes,[1 2]);
xticklabels(demoAxes,{'Input checks on', 'Fast mode (FigNum=-1)'});
ylabel(demoAxes,'Time per call [microseconds]');
ylim(demoAxes, [0 1.3*sceneData.MicrosecondsChecked]);

% Stage 2: the setup, in a box at the top right
if stage >= 2
	text(demoAxes, 0.98, 0.97, {sprintf('Path: %.0f points', sceneData.NumPoints); ...
		sprintf('%.0f calls each way', sceneData.NumRepeats)}, ...
		'Units', 'normalized', 'VerticalAlignment', 'top', 'HorizontalAlignment', 'right', ...
		'BackgroundColor', 'w', 'EdgeColor', [0.5 0.5 0.5]);
end

% Stage 3: the same answer both ways
if stage >= 3
	text(demoAxes, 0.02, 0.97, sprintf('Same answer both ways: %.1f m', sceneData.TotalLengthFast), ...
		'Units', 'normalized', 'VerticalAlignment', 'top', 'HorizontalAlignment', 'left', ...
		'BackgroundColor', 'w', 'EdgeColor', 'k');
end

% Stage 4: time per call with input checks on
if stage >= 4
	bar(demoAxes, 1, sceneData.MicrosecondsChecked, 0.5, 'FaceColor', [0.2 0.4 0.8], 'DisplayName', 'Input checks on');
	text(demoAxes, 1, sceneData.MicrosecondsChecked, sprintf('%.1f microseconds',sceneData.MicrosecondsChecked), ...
		'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'center');
end

% Stage 5: time per call in fast mode
if stage >= 5
	bar(demoAxes, 2, sceneData.MicrosecondsFast, 0.5, 'FaceColor', [0.2 0.7 0.3], 'DisplayName', 'Fast mode (FigNum=-1)');
	text(demoAxes, 2, sceneData.MicrosecondsFast, sprintf('%.1f microseconds',sceneData.MicrosecondsFast), ...
		'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'center');
end

if stage >= 4
	legend(demoAxes); % fcn_Templates_demoPanels places it under the plot, centered (Sean, T003, Q057 A)
end
end % Ends fcn_INTERNAL_drawScene
