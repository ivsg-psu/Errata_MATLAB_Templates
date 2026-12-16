function [totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY, options)
% fcn_Templates_calculatePathLength
% Calculates the total length of a path, and the distance along the path
% at each of its points. This is the IVSG template's example function: it
% shows the standard layout every fcn_<Repo>_<verbNoun> function follows.
%
% FORMAT:
%
%       [totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY, ...
%           (IsClosed=isClosed), (FigNum=figNum))
%
%      Optional inputs are given as Name=Value pairs after the required
%      inputs, in any order. Any option not given takes its default.
%
% INPUTS:
%
%      pathXY: an N x 2 or N x 3 matrix of points, one point per row, with
%      N of at least 2
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      IsClosed: true to add the segment from the last point back to the
%      first, closing the path into a loop. Default is false.
%
%      FigNum: a figure number to plot results. If set to -1, skips any
%      input checking or debugging, no figures will be generated, and sets
%      up code to maximize speed.
%
% OUTPUTS:
%
%      totalLength: the total length of the path, a scalar
%
%      cumulativeDistance: an N x 1 vector of the distance along the path
%      to each point, starting at 0. For a closed path, the closing
%      segment adds to totalLength but not to cumulativeDistance.
%
% DEPENDENCIES:
%
%      (none outside base MATLAB)
%
% EXAMPLES:
%
%       See the script:
%       script_test_fcn_Templates_calculatePathLength for a full
%       test suite.
%
% This function was written on 2026_11_29 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2026_11_29 by Sean Brennan, sbrennan@psu.edu
% - wrote the code, as the example function of template v1.0
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Added the "IVSG template: function v1.0" line, as every template file
%   % has one (template release v1.3). No change to the code.
%
% 2026_12_14 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.1: the plot keeps its figure and axes handles
%   % and gives them to every plotting call (plot, text, title, labels,
%   % legend). Without them, a call draws into whichever figure is current,
%   % and in hidden runs (matlab -batch) MATLAB can make another figure
%   % current (found by the kit and MapGenClassLibrary). No change to the
%   % results.
%
% 2026_12_16 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2: the input checks are written out with
%   % MATLAB's own functions (isnumeric, size, ...), each error with its
%   % own ID (Templates:calculatePathLength:badPath, ...:badOption), in
%   % place of fcn_DebugTools_checkInputsToFunctions: much faster, and the
%   % function needs no library (Sean, Q033, Q039; Templates W036). No
%   % change to the results.

% TO-DO:
%
% 2026_11_29 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)



% Declare the inputs. This block only names the inputs and sets the
% option defaults: it has no class, size, or validator checks, so it
% adds little time to each call. The real input checks are in the
% gated section below, which can be skipped with FigNum=-1 or with
% the MATLABFLAG_TEMPLATES_FLAG_CHECK_INPUTS environment variable.
arguments
    pathXY
    options.IsClosed = false % true to close the path into a loop
    options.FigNum = []      % Figure to plot into; [] for no plot, -1 for fast mode
end

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the FigNum option is given
% a value of -1, which is not a valid figure number.
flag_max_speed = 0; % The default. This runs code with all error checking
if isequal(options.FigNum,-1)
    flag_do_debug = 0; % Flag to plot the results for debugging
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_do_debug = 0; % Flag to plot the results for debugging
    flag_check_inputs = 1; % Flag to perform input checking
    MATLABFLAG_TEMPLATES_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_TEMPLATES_FLAG_CHECK_INPUTS");
    MATLABFLAG_TEMPLATES_FLAG_DO_DEBUG = getenv("MATLABFLAG_TEMPLATES_FLAG_DO_DEBUG");
    if ~isempty(MATLABFLAG_TEMPLATES_FLAG_CHECK_INPUTS) && ~isempty(MATLABFLAG_TEMPLATES_FLAG_DO_DEBUG)
        flag_do_debug = str2double(MATLABFLAG_TEMPLATES_FLAG_DO_DEBUG);
        flag_check_inputs  = str2double(MATLABFLAG_TEMPLATES_FLAG_CHECK_INPUTS);
    end
end

% flag_do_debug = 1;

if flag_do_debug % If debugging is on, print on entry/exit to the function
    st = dbstack; %#ok<*UNRCH>
    fprintf(1,'STARTING function: %s, in file: %s\n',st(1).name,st(1).file);
    debug_figNum = 999978; %#ok<NASGU>
else
    debug_figNum = []; %#ok<NASGU>
end

%% check input arguments?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____                   _
%  |_   _|                 | |
%    | |  _ __  _ __  _   _| |_ ___
%    | | | '_ \| '_ \| | | | __/ __|
%   _| |_| | | | |_) | |_| | |_\__ \
%  |_____|_| |_| .__/ \__,_|\__|___/
%              | |
%              |_|
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if 0==flag_max_speed
    if flag_check_inputs
        % The number of inputs and the option names are checked by the
        % arguments block above

        % Check the pathXY input: 2D or 3D points, at least 2 of them. The
        % checks are MATLAB's own, written out here: much faster than a
        % general checking function, and no library is needed (function
        % template v1.2; Sean, Q033)
        if ~isnumeric(pathXY) || ~ismatrix(pathXY) || ~any(size(pathXY,2)==[2 3]) || size(pathXY,1)<2
            error('Templates:calculatePathLength:badPath', ...
                'pathXY must be an N x 2 or N x 3 matrix of points, with N of at least 2.');
        end
        if any(~isfinite(pathXY(:)))
            error('Templates:calculatePathLength:badPath', 'pathXY must hold only finite numbers (no NaN or Inf).');
        end

        % Check the IsClosed option
        if ~(islogical(options.IsClosed) || isnumeric(options.IsClosed)) || ~isscalar(options.IsClosed)
            error('Templates:calculatePathLength:badOption', 'The IsClosed option must be true or false.');
        end
    end
end

% Does user want to close the path?
flag_is_closed = logical(options.IsClosed);

% Does user want to show the plots?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed)
    temp = options.FigNum;
    if ~isempty(temp) % Did the user NOT give an empty figure number?
        figNum = temp;
        flag_do_plots = 1;
    end
end

%% Main code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Length of each segment, from point i to point i+1
segmentLengths = fcn_INTERNAL_calculateSegmentLengths(pathXY);

% Distance along the path to each point, starting at 0
cumulativeDistance = [0; cumsum(segmentLengths)];

% Total length, adding the closing segment if asked
totalLength = cumulativeDistance(end);
if flag_is_closed
    totalLength = totalLength + sqrt(sum((pathXY(end,:) - pathXY(1,:)).^2,2));
end

%% Plot the results (for debugging)?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____       _
%  |  __ \     | |
%  | |  | | ___| |__  _   _  __ _
%  | |  | |/ _ \ '_ \| | | |/ _` |
%  | |__| |  __/ |_) | |_| | (_| |
%  |_____/ \___|_.__/ \__,_|\__, |
%                            __/ |
%                           |___/
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if flag_do_plots

    % Prep the figure. Every plotting call below is given the figure or
    % axes handle, so nothing can land in another figure, even if MATLAB
    % makes another figure current part way through (it can, in hidden
    % runs)
    figHandle = figure(figNum);
    clf(figHandle);
    axesHandle = axes('Parent',figHandle);
    hold(axesHandle,'on');
    grid(axesHandle,'on');
    axis(axesHandle,'equal');

    % Plot the path, closing it if asked
    if flag_is_closed
        plotXY = [pathXY; pathXY(1,:)];
    else
        plotXY = pathXY;
    end
    plot(axesHandle,plotXY(:,1),plotXY(:,2),'b.-','MarkerSize',20,'LineWidth',2,'DisplayName','Path');

    % Label each point with its distance along the path
    for ith_point = 1:size(pathXY,1)
        text(axesHandle,pathXY(ith_point,1),pathXY(ith_point,2),sprintf('  %.2f',cumulativeDistance(ith_point)));
    end

    title(axesHandle,sprintf('Path length: %.2f',totalLength));
    xlabel(axesHandle,'X');
    ylabel(axesHandle,'Y');
    legend(axesHandle,'Interpreter','none');

end

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function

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

%% fcn_INTERNAL_calculateSegmentLengths
function segmentLengths = fcn_INTERNAL_calculateSegmentLengths(pathXY)
% Returns an (N-1) x 1 vector of the length of each segment of the path
segmentLengths = sqrt(sum(diff(pathXY,1,1).^2,2));
end % Ends fcn_INTERNAL_calculateSegmentLengths
