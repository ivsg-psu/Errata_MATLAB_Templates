function menuResult = fcn_Templates_demoMenu(demoList, options)
% fcn_Templates_demoMenu
% Shows a repo's demos as a menu in one figure: one button per demo, with
% its title and about how long it takes. Clicking a demo runs it (in the
% base workspace, so its results stay there), marks it "shown", and
% prints the one command that runs it outside the menu. The next demo not
% yet shown is marked "next"; Enter runs it, so pressing Enter again and
% again leads the reader through every demo. "Play all" runs every demo
% not yet shown, in order; "Start over" clears the marks; "Close" (or q,
% or Escape) closes the menu. A demo's number key runs it too.
%
% It needs nothing outside base MATLAB. It replaces the Command Window
% menu that used fcn_DebugTools_menuManageSelections (Templates W034, D024).
% Another repo copies it renamed fcn_<Repo>_demoMenu, with its error IDs
% renamed too, as for fcn_Templates_demoPanels.
%
% The menu waits in a loop, and runs each chosen demo from that loop (not
% from inside a button's callback), so a demo that waits for its own
% figure (fcn_Templates_demoPanels does) never runs inside the menu's
% callback.
%
% FORMAT:
%
%       menuResult = fcn_Templates_demoMenu(demoList, ...
%           (MenuTitle=menuTitle), (FigureTag=figureTag), ...
%           (MemoryFile=memoryFile), (Responses=responses), ...
%           (WaitForChoice=waitForChoice), (FigNum=figNum))
%
%      Optional inputs are given as Name=Value pairs after the required
%      input, in any order. Any option not given takes its default.
%
% INPUTS:
%
%      demoList: an N x 3 cell array, one row per demo: the script's name
%      (on the path), its title, and about how long it takes (text, such
%      as 'about 15 s').
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      MenuTitle: the line at the top of the menu, and the figure's name.
%      Default is 'Demos: click one to run it'.
%
%      FigureTag: the Tag of the menu's figure. If a figure with this Tag
%      is open, it is reused (cleared). Default is
%      'fcn_Templates_demoMenu'.
%
%      MemoryFile: a .mat file that keeps the "shown" marks between runs
%      (read at the start, written after each change). Default is '' (no
%      memory: every demo starts unshown).
%
%      Responses: answers given in advance, for tests and hidden runs, as
%      one text separated by '|': a demo's number runs it, '' (nothing
%      between two bars) is Enter, 'a' is Play all, 's' is Start over, 'q'
%      is Close. For example '3|q' runs demo 3 then closes; '1|2|' runs
%      demos 1 and 2, then Enter. When given, the menu's figure is hidden,
%      the answers are used in order, and the function returns when they
%      run out (closing the menu). Default is '' (a person answers).
%
%      WaitForChoice: true to wait for the reader's choices until the menu
%      is closed; false to build the menu and return at once (for a test
%      that presses its buttons). Under matlab -batch with no Responses it
%      never waits, since no one can answer. Default is true.
%
%      FigNum: a figure number to use instead of the figure found by
%      FigureTag. Default is [] (use FigureTag). If set to -1, skips any
%      input checking or debugging (the menu is still shown).
%
% OUTPUTS:
%
%      menuResult: a structure with the fields
%         Shown      - N x 1 logical: which demos are marked shown
%         DemosRun   - the script names run, in order (a cell array)
%         MenuFigure - the menu's figure (deleted once the menu is closed)
%
%      While the menu is open, its figure's application data
%      'demoMenuState' holds the fields DemoList, Shown and Choice (the
%      choice waiting to be run: '' for none). Its buttons have the Tags
%      'demoMenu_demo<n>' (n = 1, 2, ...), 'demoMenu_playAll',
%      'demoMenu_startOver' and 'demoMenu_close'; each demo's mark has the
%      Tag 'demoMenu_mark<n>', and the line under the buttons the Tag
%      'demoMenu_status', so a test can press the buttons and read them.
%
% DEPENDENCIES:
%
%      (none outside base MATLAB)
%
% EXAMPLES:
%
%       % Two demos: the scripts must be on the path
%       demoList = {
%           'script_demo_Templates_measurePath', 'Measure a path', 'about 15 s';
%           'script_demo_Templates_fastMode',    'Fast mode',      'about 10 s'};
%       fcn_Templates_demoMenu(demoList, MenuTitle='Templates demos');
%
%       See the script:
%       script_test_fcn_Templates_demoMenu for a full test suite, and the
%       demo menu in script_demo_Templates.
%
% This function was written on 2026_12_16 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.1 (2026-12-14)

% REVISION HISTORY:
%
% 2026_12_16 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - wrote the code: a figure menu of the demos, in Templates' own code,
%   % to replace the Command Window menu of DebugTools (Templates W034,
%   % Sean's Q033 and Q037). It keeps what Sean liked in the old menu
%   % (T002): Enter runs the next demo not yet shown, and the shown marks
%   % are kept between runs.

% TO-DO:
%
% 2026_12_16 by Sean Brennan, sbrennan@psu.edu
% - if the demo helpers grow into a small self-contained set, move them
%   % to their own repo (for example DemoHelper; Sean, Templates Q026)


% Declare the inputs. This block only names the inputs and sets the
% option defaults: it has no class, size, or validator checks, so it
% adds little time to each call. The real input checks are in the
% gated section below, which can be skipped with FigNum=-1 or with
% the MATLABFLAG_TEMPLATES_FLAG_CHECK_INPUTS environment variable.
arguments
    demoList
    options.MenuTitle = 'Demos: click one to run it' % Top line and figure name
    options.FigureTag = 'fcn_Templates_demoMenu'      % Tag of the menu's figure
    options.MemoryFile = ''                           % .mat file for the shown marks; '' for none
    options.Responses = ''                            % Answers given in advance, separated by |
    options.WaitForChoice = true                      % Wait for choices until the menu is closed
    options.FigNum = []                               % Figure to use; [] by tag, -1 for fast mode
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

        % Check the list: N x 3 cells of text, N at least 1
        if ~iscell(demoList) || isempty(demoList) || size(demoList,2)~=3 || ~all(cellfun(@(x) ischar(x) || isstring(x), demoList(:)))
            error('Templates:demoMenu:badList','demoList must be an N x 3 cell array of text: script name, title, about how long.');
        end

        % Check the options
        if ~(ischar(options.Responses) || isstring(options.Responses))
            error('Templates:demoMenu:badOption','The Responses option must be text, such as ''3|q''.');
        end
        if ~(ischar(options.MemoryFile) || isstring(options.MemoryFile))
            error('Templates:demoMenu:badOption','The MemoryFile option must be text: a file name, or '''' for none.');
        end
        if ~isscalar(options.WaitForChoice)
            error('Templates:demoMenu:badOption','The WaitForChoice option must be true or false.');
        end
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

flagScripted = ~isempty(char(options.Responses));
numDemos = size(demoList,1);

% The shown marks: from the memory file, if there is one with this list
state.DemoList = demoList;
state.Shown = false(numDemos,1);
state.Choice = '';
state.MemoryFile = char(options.MemoryFile);
% (A file made by something else, such as the old DebugTools menu, which
% used the same name, is left unread: the marks then start empty and the
% file is rewritten at the first change.)
if ~isempty(state.MemoryFile) && isfile(state.MemoryFile)
    savedNames = whos('-file', state.MemoryFile);
    if any(strcmp({savedNames.name}, 'shownScripts'))
        savedMemory = load(state.MemoryFile, 'shownScripts');
        state.Shown = ismember(demoList(:,1), savedMemory.shownScripts);
    end
end

% The figure: by number if given, else the one with this menu's Tag.
% Hidden when the answers are given in advance.
if ~isempty(options.FigNum) && ~isequal(options.FigNum,-1)
    menuFigure = figure(options.FigNum);
    set(menuFigure,'Tag',options.FigureTag);
else
    menuFigure = findobj(groot, 'Type', 'figure', 'Tag', options.FigureTag);
    if isempty(menuFigure)
        if flagScripted
            menuFigure = figure('Tag', options.FigureTag, 'Visible', 'off');
        else
            menuFigure = figure('Tag', options.FigureTag);
        end
    else
        menuFigure = menuFigure(1);
    end
end
clf(menuFigure);
fcn_INTERNAL_makeControls(menuFigure, demoList, char(options.MenuTitle));
setappdata(menuFigure, 'demoMenuState', state);
set(menuFigure, 'WindowKeyPressFcn', @(figureHandle, keyEvent) fcn_INTERNAL_keyPressed(figureHandle, keyEvent));
fcn_INTERNAL_render(menuFigure);

demosRun = {};
if flagScripted
    % Answers given in advance: use them in order, then close the menu
    answerList = strsplit(char(options.Responses), '|', 'CollapseDelimiters', false);
    for ith_answer = 1:numel(answerList)
        try
            [demosRun, flagQuit] = fcn_INTERNAL_doChoice(menuFigure, strtrim(answerList{ith_answer}), demosRun);
        catch choiceError
            delete(menuFigure); % a wrong answer leaves no hidden menu behind
            rethrow(choiceError);
        end
        if flagQuit
            break
        end
    end
    state = getappdata(menuFigure, 'demoMenuState');
    delete(menuFigure);
elseif options.WaitForChoice && ~batchStartupOptionUsed
    % A person answers: wait for a choice, run it here (outside the
    % button's callback), and wait again, until the menu is closed
    while ishghandle(menuFigure)
        uiwait(menuFigure);
        if ~ishghandle(menuFigure)
            break
        end
        state = getappdata(menuFigure, 'demoMenuState');
        thisChoice = state.Choice;
        state.Choice = '';
        setappdata(menuFigure, 'demoMenuState', state);
        [demosRun, flagQuit] = fcn_INTERNAL_doChoice(menuFigure, thisChoice, demosRun);
        if ishghandle(menuFigure)
            state = getappdata(menuFigure, 'demoMenuState'); % the latest marks, for the output
        end
        if flagQuit && ishghandle(menuFigure)
            delete(menuFigure);
        end
    end
else
    % Build the menu and return (a test presses the buttons)
    state = getappdata(menuFigure, 'demoMenuState');
end

menuResult.Shown = state.Shown;
menuResult.DemosRun = demosRun;
menuResult.MenuFigure = menuFigure;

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
% Nothing more to plot: the menu is the plot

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

%% fcn_INTERNAL_makeControls
function fcn_INTERNAL_makeControls(menuFigure, demoList, menuTitle)
% The menu's title, one button and one mark per demo, the three buttons
% along the bottom, and the help line, in pixels from the top down. The
% figure is sized to fit the number of demos.
numDemos = size(demoList,1);
rowHeight = 34;
figureWidth = 620;
figureHeight = 70 + rowHeight*numDemos + 95;
oldPosition = get(menuFigure, 'Position');
set(menuFigure, 'Position', [oldPosition(1) oldPosition(2)+oldPosition(4)-figureHeight figureWidth figureHeight], ...
    'Name', menuTitle, 'NumberTitle', 'off', 'MenuBar', 'none', 'ToolBar', 'none', 'Resize', 'off');
backgroundColor = get(menuFigure, 'Color');

uicontrol(menuFigure, 'Style', 'text', 'Units', 'pixels', 'Position', [15 figureHeight-45 figureWidth-30 30], ...
    'String', menuTitle, 'FontSize', 13, 'FontWeight', 'bold', 'HorizontalAlignment', 'left', ...
    'BackgroundColor', backgroundColor, 'Tag', 'demoMenu_title');

for ith_demo = 1:numDemos
    rowBottom = figureHeight - 60 - rowHeight*ith_demo;
    uicontrol(menuFigure, 'Style', 'pushbutton', 'Units', 'pixels', 'Position', [15 rowBottom 480 rowHeight-6], ...
        'String', sprintf('%.0f.  %s  (%s)', ith_demo, demoList{ith_demo,2}, demoList{ith_demo,3}), ...
        'HorizontalAlignment', 'left', 'FontSize', 10, 'Tag', sprintf('demoMenu_demo%.0f', ith_demo), ...
        'TooltipString', sprintf('Runs %s (key %.0f)', demoList{ith_demo,1}, ith_demo), ...
        'Callback', @(buttonHandle, ~) fcn_INTERNAL_choose(ancestor(buttonHandle,'figure'), sprintf('%.0f', ith_demo)));
    uicontrol(menuFigure, 'Style', 'text', 'Units', 'pixels', 'Position', [505 rowBottom+3 100 rowHeight-12], ...
        'String', '', 'FontSize', 10, 'HorizontalAlignment', 'left', 'BackgroundColor', backgroundColor, ...
        'Tag', sprintf('demoMenu_mark%.0f', ith_demo));
end

bottomSpecs = {
    'demoMenu_playAll',   'Play all not yet shown', 'Runs every demo not yet shown, in order (key a)', 'a', 180;
    'demoMenu_startOver', 'Start over',             'Clears the "shown" marks (key s)',                's', 120;
    'demoMenu_close',     'Close',                  'Closes the menu (q or Escape)',                   'q', 100};
buttonLeft = 15;
for ith_button = 1:size(bottomSpecs,1)
    thisChoice = bottomSpecs{ith_button,4};
    uicontrol(menuFigure, 'Style', 'pushbutton', 'Units', 'pixels', 'Position', [buttonLeft 50 bottomSpecs{ith_button,5} 30], ...
        'String', bottomSpecs{ith_button,2}, 'TooltipString', bottomSpecs{ith_button,3}, 'FontSize', 10, ...
        'Tag', bottomSpecs{ith_button,1}, ...
        'Callback', @(buttonHandle, ~) fcn_INTERNAL_choose(ancestor(buttonHandle,'figure'), thisChoice));
    buttonLeft = buttonLeft + bottomSpecs{ith_button,5} + 10;
end

uicontrol(menuFigure, 'Style', 'text', 'Units', 'pixels', 'Position', [15 8 figureWidth-30 34], ...
    'String', '', 'FontSize', 9, 'HorizontalAlignment', 'left', 'BackgroundColor', backgroundColor, ...
    'Tag', 'demoMenu_status');
end % Ends fcn_INTERNAL_makeControls

%% fcn_INTERNAL_choose
function fcn_INTERNAL_choose(menuFigure, thisChoice)
% A button (or its key) only records the choice and wakes the menu's
% loop, which runs it; nothing slow happens inside the callback
if ~ishghandle(menuFigure)
    return
end
state = getappdata(menuFigure, 'demoMenuState');
state.Choice = thisChoice;
setappdata(menuFigure, 'demoMenuState', state);
uiresume(menuFigure);
end % Ends fcn_INTERNAL_choose

%% fcn_INTERNAL_keyPressed
function fcn_INTERNAL_keyPressed(menuFigure, keyEvent)
% The keyboard: a demo's number runs it (demos 1 to 9), Enter runs the
% next demo not yet shown, a plays all, s starts over, q or Escape closes
try
    typedCharacter = keyEvent.Character;
catch
    typedCharacter = ''; % a key event made by a test may have no Character
end
state = getappdata(menuFigure, 'demoMenuState');
if ~isempty(typedCharacter) && any(typedCharacter == '123456789') && str2double(typedCharacter) <= size(state.DemoList,1)
    fcn_INTERNAL_choose(menuFigure, typedCharacter);
    return
end
switch keyEvent.Key
    case 'return'
        fcn_INTERNAL_choose(menuFigure, 'enter');
    case 'a'
        fcn_INTERNAL_choose(menuFigure, 'a');
    case 's'
        fcn_INTERNAL_choose(menuFigure, 's');
    case {'q','escape'}
        fcn_INTERNAL_choose(menuFigure, 'q');
end
end % Ends fcn_INTERNAL_keyPressed

%% fcn_INTERNAL_doChoice
function [demosRun, flagQuit] = fcn_INTERNAL_doChoice(menuFigure, thisChoice, demosRun)
% Does one choice: a demo's number, '' or 'enter' (the next demo not yet
% shown; once all are shown, close), 'a' (play all not yet shown), 's'
% (start over) or 'q' (close)
flagQuit = false;
state = getappdata(menuFigure, 'demoMenuState');
numDemos = size(state.DemoList,1);
switch thisChoice
    case {'', 'enter'}
        nextDemo = find(~state.Shown, 1, 'first');
        if isempty(nextDemo)
            flagQuit = true;
        else
            demosRun = fcn_INTERNAL_runDemo(menuFigure, nextDemo, demosRun);
        end
    case 'a'
        for ith_demo = reshape(find(~state.Shown), 1, [])
            if ~ishghandle(menuFigure)
                break
            end
            demosRun = fcn_INTERNAL_runDemo(menuFigure, ith_demo, demosRun);
        end
    case 's'
        state.Shown(:) = false;
        setappdata(menuFigure, 'demoMenuState', state);
        fcn_INTERNAL_saveMemory(state);
        fcn_INTERNAL_render(menuFigure);
    case 'q'
        flagQuit = true;
    otherwise
        demoNumber = str2double(thisChoice);
        if ~isnan(demoNumber) && demoNumber==round(demoNumber) && demoNumber>=1 && demoNumber<=numDemos
            demosRun = fcn_INTERNAL_runDemo(menuFigure, demoNumber, demosRun);
        else
            error('Templates:demoMenu:badChoice','"%s" is not a choice of this menu: a demo''s number, '''' (Enter), a, s or q.', thisChoice);
        end
end
end % Ends fcn_INTERNAL_doChoice

%% fcn_INTERNAL_runDemo
function demosRun = fcn_INTERNAL_runDemo(menuFigure, demoNumber, demosRun)
% Runs one demo in the base workspace, with the menu's buttons switched
% off meanwhile; marks it shown, and prints the one command that runs it
% outside the menu. An error in the demo is printed, and the menu goes on.
state = getappdata(menuFigure, 'demoMenuState');
scriptName = state.DemoList{demoNumber,1};
set(findobj(menuFigure, 'Style', 'pushbutton'), 'Enable', 'off');
set(findobj(menuFigure, 'Tag', 'demoMenu_status'), 'String', ...
    sprintf('Running demo %.0f. Press its Close button (or q) to come back to this menu.', demoNumber));
drawnow;

% The demo names its figure "Demo <n>: ..." from demoMenuChoice, and
% clears it
assignin('base', 'demoMenuChoice', sprintf('%.0f', demoNumber));
try
    evalin('base', scriptName);
catch demoError
    fprintf(1, 'Demo %.0f (%s) stopped with an error:\n%s\n', demoNumber, scriptName, demoError.message);
end
demosRun{end+1} = scriptName;
fprintf(1, ' \nThe previous demonstration can be run outside the menu via the following command:\n    %s\n \n', scriptName);

if ishghandle(menuFigure)
    state = getappdata(menuFigure, 'demoMenuState');
    state.Shown(demoNumber) = true;
    setappdata(menuFigure, 'demoMenuState', state);
    fcn_INTERNAL_saveMemory(state);
    set(findobj(menuFigure, 'Style', 'pushbutton'), 'Enable', 'on');
    fcn_INTERNAL_render(menuFigure);
end
end % Ends fcn_INTERNAL_runDemo

%% fcn_INTERNAL_saveMemory
function fcn_INTERNAL_saveMemory(state)
% Keeps the shown marks in the memory file, by script name, so a demo
% added to the list later starts unshown
if isempty(state.MemoryFile)
    return
end
shownScripts = state.DemoList(state.Shown,1);
save(state.MemoryFile, 'shownScripts');
end % Ends fcn_INTERNAL_saveMemory

%% fcn_INTERNAL_render
function fcn_INTERNAL_render(menuFigure)
% Shows each demo's mark ("shown", or "next >" on the first demo not yet
% shown, in bold), colours shown demos' buttons light green, and writes
% the help line
state = getappdata(menuFigure, 'demoMenuState');
numDemos = size(state.DemoList,1);
nextDemo = find(~state.Shown, 1, 'first');
defaultColor = get(0, 'DefaultUicontrolBackgroundColor');
for ith_demo = 1:numDemos
    buttonHandle = findobj(menuFigure, 'Tag', sprintf('demoMenu_demo%.0f', ith_demo));
    markHandle = findobj(menuFigure, 'Tag', sprintf('demoMenu_mark%.0f', ith_demo));
    if state.Shown(ith_demo)
        set(buttonHandle, 'BackgroundColor', [0.80 0.93 0.80], 'FontWeight', 'normal');
        set(markHandle, 'String', 'shown', 'FontWeight', 'normal', 'ForegroundColor', [0 0.45 0]);
    elseif isequal(ith_demo, nextDemo)
        set(buttonHandle, 'BackgroundColor', defaultColor, 'FontWeight', 'bold');
        set(markHandle, 'String', '< next', 'FontWeight', 'bold', 'ForegroundColor', [0 0 0]);
    else
        set(buttonHandle, 'BackgroundColor', defaultColor, 'FontWeight', 'normal');
        set(markHandle, 'String', '', 'FontWeight', 'normal', 'ForegroundColor', [0 0 0]);
    end
end
if isempty(nextDemo)
    helpLine = 'Every demo has been shown. Click one to see it again; Enter or q closes the menu.';
else
    helpLine = sprintf('Click a demo, or type its number. Enter runs the next one (%.0f); a plays all not yet shown; s starts over; q closes.', nextDemo);
end
set(findobj(menuFigure, 'Tag', 'demoMenu_status'), 'String', helpLine);
end % Ends fcn_INTERNAL_render
