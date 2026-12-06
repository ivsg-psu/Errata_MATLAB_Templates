%% script_demo_Templates_measurePath
% Demo: measure the length of a path, then the same path closed into a
% loop, with fcn_Templates_calculatePathLength.
%
% How to run: first run script_demo_Templates from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_Templates_measurePath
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

% TO-DO:
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_Templates_calculatePathLength','file')
	error('Run script_demo_Templates first, from the repo root: it puts this repo''s folders on the path.');
end

%% Measure the length of a path
% fcn_Templates_calculatePathLength returns the total length of a path and
% the distance along the path at each point. Giving FigNum plots the
% result.
pathXY = [0 0; 3 4; 3 8; 0 8];
figNum = 1;
[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY, FigNum=figNum);
fprintf(1,'The path is %.1f units long.\n', totalLength);
fprintf(1,'Distance along the path at each point: %s\n', mat2str(cumulativeDistance'));

%% The same path, closed into a loop
% IsClosed=true adds the segment from the last point back to the first.
figNum = 2;
totalLengthClosed = fcn_Templates_calculatePathLength(pathXY, IsClosed=true, FigNum=figNum);
fprintf(1,'Closed into a loop, the path is %.1f units long.\n', totalLengthClosed);
