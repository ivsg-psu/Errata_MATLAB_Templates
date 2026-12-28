%% script_demo_Templates_resamplePath
% Demo: resample a path, so that its new points are evenly spaced along
% it, using the distance along the path from
% fcn_Templates_calculatePathLength.
%
% How to run: first run script_demo_Templates from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_Templates_resamplePath
% To open it at a chosen panel (as an explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 3; script_demo_Templates_resamplePath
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
%
% 2026_12_22 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The narration's labels are the panel numbers ("Panel 3:"), as the
%   % figure counts them, where "Step 1" was on panel 3 (Templates D034)
%
% 2026_12_28 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - A unit (m) on both axes and on every number (the kit's request W124;
%   % Templates W064); the s labels moved to the upper left of each point,
%   % where the longer text covers nothing

% TO-DO:
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 2; % how long each step shows while playing
spacing = 2;        % the even spacing wanted along the path, in meters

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
goalText = sprintf('%s: resample a path to evenly spaced points', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% A path whose points are unevenly spaced, in meters (this example's
% choice: the function takes any unit)
pathXY = [0 0; 4 0; 4 3; 8 6];

% The distance along the path at each of its points
[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY);

% The distances wanted, and the new points there: interp1 finds x and y
% at each wanted s, between the path's own points
wantedDistance = (0:spacing:totalLength)';
newXY = [interp1(cumulativeDistance, pathXY(:,1), wantedDistance), ...
	interp1(cumulativeDistance, pathXY(:,2), wantedDistance)];

% Check, by measuring the new path
[newTotalLength, newCumulativeDistance] = fcn_Templates_calculatePathLength(newXY);
straightGaps = diff(newCumulativeDistance);

% What the drawing function needs, in one structure
sceneData.PathXY = pathXY;
sceneData.CumulativeDistance = cumulativeDistance;
sceneData.NewXY = newXY;
sceneData.StraightGaps = straightGaps;
sceneData.Spacing = spacing;

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage);
panels = [ ...
	fcn_INTERNAL_makePanel({sprintf('Panel 1 (goal): replace the path''s points with points every %.0f m along it', spacing)}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): a path of %.0f points, with segments of different lengths', size(pathXY,1))}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 3: s, the distance along the path, at each point (%s m): %.1f m in all', ...
	mat2str(cumulativeDistance'), totalLength)}, 1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4: new points at s = %s m, found by interpolating x and y in s', mat2str(wantedDistance'))}, ...
	1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 5: check: joined by straight lines, the new points make a path %.2f m long, not %.1f m', ...
	newTotalLength, totalLength)}, 1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 6 (summary): %.0f new points, every %.0f m along the path, which is %.1f m long.', ...
	size(newXY,1), spacing, totalLength); ...
	'Notice: the spacing is even along the path; where it turns a corner, the straight gap (red) is shorter.'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(5))];

%% Play the panels
fcn_Templates_demoPanels(panels, Goal=goalText, FigureTag='script_demo_Templates_resamplePath', StartPanel=startPanel);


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
% Draws the scene up to a stage (1 the goal, 2 the path, 3 the s values,
% 4 the new points, 5 the straight gaps shorter than the spacing) into
% cleared axes.
stepLines = {};
pathXY = sceneData.PathXY;
newXY = sceneData.NewXY;
grid(demoAxes,'on');
axis(demoAxes,'equal');
xlim(demoAxes,[-2 10]);
ylim(demoAxes,[-2 8]);
xlabel(demoAxes,'x (m)');
ylabel(demoAxes,'y (m)');

% Stage 2: the path's own points
if stage >= 2
	plot(demoAxes, pathXY(:,1), pathXY(:,2), 'b-o', 'LineWidth', 1.5, 'MarkerFaceColor', 'b', ...
		'DisplayName', 'The path''s own points');
end

% Stage 3: s at each of the path's points, up and to the left of each, where
% no line runs and no gap's length is written
if stage >= 3
	for ith_point = 1:size(pathXY,1)
		text(demoAxes, pathXY(ith_point,1)-0.3, pathXY(ith_point,2)+0.5, ...
			sprintf('s = %.0f m', sceneData.CumulativeDistance(ith_point)), 'Color', 'b', 'HorizontalAlignment', 'right');
	end
end

% Stage 5 (drawn before the new points, so they stay on top): each
% straight gap between new points that is shorter than the spacing
if stage >= 5
	for ith_gap = 1:numel(sceneData.StraightGaps)
		if abs(sceneData.StraightGaps(ith_gap) - sceneData.Spacing) > 1e-9
			middleXY = mean(newXY(ith_gap:ith_gap+1,:),1);
			plot(demoAxes, newXY(ith_gap:ith_gap+1,1), newXY(ith_gap:ith_gap+1,2), 'r-', 'LineWidth', 2.5, ...
				'HandleVisibility', 'off');
			text(demoAxes, middleXY(1)+0.35, middleXY(2), sprintf('%.2f m', sceneData.StraightGaps(ith_gap)), ...
				'Color', 'r', 'HorizontalAlignment', 'left', 'BackgroundColor', 'w');
		end
	end
end

% Stage 4: the new points, evenly spaced along the path
if stage >= 4
	plot(demoAxes, newXY(:,1), newXY(:,2), 'o', 'MarkerSize', 9, 'MarkerFaceColor', [0.2 0.7 0.3], ...
		'MarkerEdgeColor', 'k', 'DisplayName', sprintf('New points, every %.0f m along the path', sceneData.Spacing));
end
if stage >= 5
	plot(demoAxes, NaN, NaN, 'r-', 'LineWidth', 2.5, 'DisplayName', 'A straight gap shorter than the spacing');
end

if stage >= 2
	legend(demoAxes); % fcn_Templates_demoPanels places it under the plot, centered (Sean, T003, Q057 A)
end
end % Ends fcn_INTERNAL_drawScene
