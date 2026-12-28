% script_test_fcn_Templates_calculatePathLength.m
% tests fcn_Templates_calculatePathLength.m
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2026_11_29 by Sean Brennan, sbrennan@psu.edu
% - first write of the code, as the example test script of template v1.0
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Test script template v1.1: each DEMO case shows the call exactly as a
%   % person would type it, on its own line, with a comment explaining
%   % each input; lines only the test needs are marked "For automatic
%   % testing only"; checks that need captured output (evalc) or hidden
%   % setup belong in TEST cases, never DEMO (the kit's request W051)
%   % * The speed comparison shows the pattern for long steps: one line
%   %   % before it saying what and about how long, and a progress bar
%   %   % made hidden when there is no desktop (the kit's request W018)
%
% 2026_12_12 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Test script template v1.2: "Make sure plot opened up" looks in the
%   % case's own figure, kept in figHandle, not in gcf. In hidden runs
%   % (matlab -batch), MATLAB sometimes makes an earlier figure current, so
%   % the gcf check failed at random. The sgtitle call names the figure
%   % too, so the title cannot land in another one (the kit's request W079)
%
% 2026_12_16 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - TEST 20005: wrong inputs are errors with their own IDs (function
%   % template v1.2 checks inputs with MATLAB's own functions; W036)
%
% 2026_12_28 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Test script template v1.3: the speed comparison's axis label has its
%   % unit in square brackets, "Execution time [ms]" (Sean, T008; W064)

% TO-DO:
%
% 2026_11_29 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Set up the workspace
close all

%% Code demos start here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 1
%
% Each DEMO case is written to be copied: the call is on its own line,
% exactly as a person would type it, with a comment explaining each input.
% Anything only the test needs is marked "For automatic testing only".
% Checks that need captured output (evalc) or hidden setup go in the TEST
% cases below, never here.

close all;
fprintf(1,'Figure: 1XXXXXX: DEMO cases\n');

%% DEMO case: Basic demo
figNum = 10001;
titleString = sprintf('DEMO case: Basic demo');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% The path: one row per point, in order; columns x and y (a third column,
% z, is allowed)
pathXY = [0 0; 3 4; 3 8; 0 8];

% The call, exactly as you would type it:
%   pathXY - the points of the path, defined above
%   FigNum - the figure to plot into (omit it for no plot)
[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY, FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isnumeric(totalLength));
assert(isnumeric(cumulativeDistance));

% Check variable sizes
assert(isscalar(totalLength));
assert(isequal(size(cumulativeDistance),[size(pathXY,1) 1]));

% Check variable values
assert(isequal(totalLength,12));
assert(isequal(cumulativeDistance,[0; 5; 9; 12]));

% Make sure plot opened up: this case's figure has axes in it. (Do not
% check gcf: in hidden runs MATLAB can make an earlier figure current. For
% a map, look for 'geoaxes' instead of 'axes'.)
assert(~isempty(findobj(figHandle,'Type','axes')));

%% DEMO case: Closed path
figNum = 10002;
titleString = sprintf('DEMO case: Closed path');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% The path: the same four points as above
pathXY = [0 0; 3 4; 3 8; 0 8];

% The call, exactly as you would type it:
%   pathXY   - the points of the path, defined above
%   IsClosed - true adds the segment from the last point back to the first
%   FigNum   - the figure to plot into (omit it for no plot)
[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY, IsClosed=true, FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(isnumeric(totalLength));
assert(isnumeric(cumulativeDistance));

% Check variable sizes
assert(isscalar(totalLength));
assert(isequal(size(cumulativeDistance),[size(pathXY,1) 1]));

% Check variable values: the closing segment, from [0 8] to [0 0], adds 8
assert(isequal(totalLength,20));
assert(isequal(cumulativeDistance,[0; 5; 9; 12]));

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes')));


%% Check assertions for basic path operations and function testing
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                              _   _                 
%      /\                     | | (_)                
%     /  \   ___ ___  ___ _ __| |_ _  ___  _ __  ___ 
%    / /\ \ / __/ __|/ _ \ '__| __| |/ _ \| '_ \/ __|
%   / ____ \\__ \__ \  __/ |  | |_| | (_) | | | \__ \
%  /_/    \_\___/___/\___|_|   \__|_|\___/|_| |_|___/
%                                                    
%                                                    
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Assertions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 2

close all;
fprintf(1,'Figure: 2XXXXXX: TEST cases\n');

%% TEST case: Two points give one segment
figNum = 20001;
titleString = sprintf('TEST case: Two points give one segment');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength([1 1; 4 5], FigNum=[]);

assert(isequal(totalLength,5));
assert(isequal(cumulativeDistance,[0; 5]));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% TEST case: 3D points
figNum = 20002;
titleString = sprintf('TEST case: 3D points');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength([0 0 0; 2 3 6; 2 3 10], FigNum=[]);

assert(isequal(totalLength,11));
assert(isequal(cumulativeDistance,[0; 7; 11]));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% TEST case: Name=Value options can be given in any order
figNum = 20003;
titleString = sprintf('TEST case: Name=Value options can be given in any order');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

pathXY = [0 0; 3 4; 3 8; 0 8];
lengthInOneOrder = fcn_Templates_calculatePathLength(pathXY, IsClosed=true, FigNum=-1);
lengthInOtherOrder = fcn_Templates_calculatePathLength(pathXY, FigNum=-1, IsClosed=true);

% Same results either way
assert(isequal(lengthInOneOrder, lengthInOtherOrder));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% TEST case: Misspelled option names and old positional calls are rejected
figNum = 20004;
titleString = sprintf('TEST case: Misspelled option names and old positional calls are rejected');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

pathXY = [0 0; 3 4; 3 8; 0 8];

% NOTE: MATLAB arguments blocks match option names case-insensitively and
% accept unambiguous partial names, and this cannot be turned off. Use
% full, correctly cased names by convention. A name that is not the start
% of any option name is an error, even in fast mode.
didError = false;
try
    fcn_Templates_calculatePathLength(pathXY, IsClsoed=true, FigNum=-1);
catch
    didError = true;
end
assert(didError);

% Positional optional inputs are not accepted
didError = false;
try
    fcn_Templates_calculatePathLength(pathXY, true, -1);
catch
    didError = true;
end
assert(didError);

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% TEST case: Wrong inputs are errors, each with its own ID
figNum = 20005;
titleString = sprintf('TEST case: Wrong inputs are errors, each with its own ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% The function checks its inputs with MATLAB's own functions (function
% template v1.2), so it needs no library, and each error has an ID a
% test can check
badCases = {
    {[1 2]},                              'Templates:calculatePathLength:badPath';   % one point only
    {[1 2 3 4; 5 6 7 8]},                 'Templates:calculatePathLength:badPath';   % four columns
    {'abc'},                              'Templates:calculatePathLength:badPath';   % not numbers
    {[0 0; NaN 1]},                       'Templates:calculatePathLength:badPath';   % a NaN
    {[0 0; 1 1], 'IsClosed', 'yes'},      'Templates:calculatePathLength:badOption'; % not true or false
    {[0 0; 1 1], 'IsClosed', [true true]},'Templates:calculatePathLength:badOption'};% not one value
for ith_case = 1:size(badCases,1)
    flag_errored = false;
    try
        fcn_Templates_calculatePathLength(badCases{ith_case,1}{:});
    catch ME
        flag_errored = true;
        assert(strcmp(ME.identifier, badCases{ith_case,2}), 'case %.0f: error ID %s', ith_case, ME.identifier);
    end
    assert(flag_errored, 'case %.0f did not error', ith_case);
end

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Fast Mode Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ______        _     __  __           _        _______        _
% |  ____|      | |   |  \/  |         | |      |__   __|      | |
% | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
% |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
% | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
% |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Fast%20Mode%20Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 8

close all;
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% Basic example - NO FIGURE
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

pathXY = [0 0; 3 4; 3 8; 0 8];
[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY, FigNum=[]);

assert(isequal(totalLength,12));
assert(isequal(cumulativeDistance,[0; 5; 9; 12]));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

pathXY = [0 0; 3 4; 3 8; 0 8];
[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY, FigNum=-1);

assert(isequal(totalLength,12));
assert(isequal(cumulativeDistance,[0; 5; 9; 12]));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Compare speeds of normal mode, checks off by environment variable, and fast mode
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum);
close(figNum);

Niterations = 100;
pathXY = [0 0; 3 4; 3 8; 0 8];

% A step that may take more than about 2 s says so first, in one line:
% what it does, and roughly how long. (Here it is quick; the pattern is
% what to copy.)
fprintf(1,'Timing %.0f calls in each of three modes (about 1 s)...\n', Niterations);

% A long loop shows its progress. A waitbar pops up even where other
% figures are hidden, so make it hidden when there is no desktop to show
% it on (matlab -batch, or Claude's MATLAB). Never use dialogs such as
% uiprogressdlg or uialert there: they stop with an error.
if usejava('desktop')
    waitbarVisible = 'on';
else
    waitbarVisible = 'off';
end
progressBar = waitbar(0, 'Timing normal mode...', 'Visible', waitbarVisible);

% Normal mode
tic;
for ith_test = 1:Niterations
    totalLength = fcn_Templates_calculatePathLength(pathXY, FigNum=[]);
end
slow_method = toc;

% Fast mode, FigNum=-1
waitbar(1/3, progressBar, 'Timing fast mode...');
tic;
for ith_test = 1:Niterations
    totalLength = fcn_Templates_calculatePathLength(pathXY, FigNum=-1);
end
fast_method = toc;
waitbar(2/3, progressBar, 'Timing with input checks off...');

% Input checks turned off by environment variable. The code reads these
% variables only when both are set. Save the user's settings and restore
% them afterward, even if a call errors.
old_check_inputs = getenv("MATLABFLAG_TEMPLATES_FLAG_CHECK_INPUTS");
old_do_debug     = getenv("MATLABFLAG_TEMPLATES_FLAG_DO_DEBUG");
setenv("MATLABFLAG_TEMPLATES_FLAG_CHECK_INPUTS","0");
setenv("MATLABFLAG_TEMPLATES_FLAG_DO_DEBUG","0");
try
    tic;
    for ith_test = 1:Niterations
        totalLength = fcn_Templates_calculatePathLength(pathXY, FigNum=[]);
    end
    env_method = toc;
catch ME
    setenv("MATLABFLAG_TEMPLATES_FLAG_CHECK_INPUTS",old_check_inputs);
    setenv("MATLABFLAG_TEMPLATES_FLAG_DO_DEBUG",old_do_debug);
    close(progressBar);
    rethrow(ME);
end
setenv("MATLABFLAG_TEMPLATES_FLAG_CHECK_INPUTS",old_check_inputs);
setenv("MATLABFLAG_TEMPLATES_FLAG_DO_DEBUG",old_do_debug);
close(progressBar); % the progress bar is done

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

% Plot results as bar chart
figure(373737);
clf;
hold on;

barLabels = {'Normal mode','Checks off (environment variable)','Fast mode (FigNum=-1)'};
X = categorical(barLabels);
X = reordercats(X,barLabels); % Forces bars to appear in this exact order, not alphabetized
Y = [slow_method env_method fast_method]*1000/Niterations;
bar(X,Y)
ylabel('Execution time [ms]')
fprintf(1,'Average time per call (ms): normal %.3f, checks off by environment variable %.3f, fast mode %.3f\n',Y(1),Y(2),Y(3));


%% BUG cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% See: http://patorjk.com/software/taag/#p=display&v=0&f=Big&t=BUG%20cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% All bug case figures start with the number 9

% close all;

%% BUG
% (none yet)

%% Fail conditions
if 1==0

    %% Fails because pathXY has only one point
    fcn_Templates_calculatePathLength([1 2]);

    %% Fails because pathXY has four columns
    fcn_Templates_calculatePathLength([1 2 3 4; 5 6 7 8]);

    %% Fails because IsClosed is not true or false
    fcn_Templates_calculatePathLength([0 0; 1 1], IsClosed='yes');

end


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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
