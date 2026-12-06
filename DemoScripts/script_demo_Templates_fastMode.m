%% script_demo_Templates_fastMode
% Demo: fast mode (FigNum=-1), which skips input checks and plotting, and
% how much time it saves when a function is called many times in a loop.
%
% How to run: first run script_demo_Templates from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_Templates_fastMode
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

% TO-DO:
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_Templates_calculatePathLength','file')
	error('Run script_demo_Templates first, from the repo root: it puts this repo''s folders on the path.');
end

%% Fast mode gives the same answer
% FigNum=-1 skips input checks and plotting, for speed inside loops.
pathXY = [0 0; 3 4; 3 8; 0 8];
totalLength = fcn_Templates_calculatePathLength(pathXY);
totalLengthFast = fcn_Templates_calculatePathLength(pathXY, FigNum=-1);
fprintf(1,'Normal call: %.1f units. Fast mode: %.1f units.\n', totalLength, totalLengthFast);

%% How much time fast mode saves
% The same call, many times, with input checks on and in fast mode.
numRepeats = 1000;

tic;
for ith_repeat = 1:numRepeats
	fcn_Templates_calculatePathLength(pathXY);
end
timeChecked = toc;

tic;
for ith_repeat = 1:numRepeats
	fcn_Templates_calculatePathLength(pathXY, FigNum=-1);
end
timeFast = toc;

fprintf(1,'%.0f calls with input checks: %.3f s. In fast mode: %.3f s.\n', numRepeats, timeChecked, timeFast);
