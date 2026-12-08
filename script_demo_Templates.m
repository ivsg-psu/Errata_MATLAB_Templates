%% Introduction to and Purpose of the Code
% This is the explanation of the code that can be found by running
%       script_demo_Templates.m
% This is a script to demonstrate the functions within the Templates code
% library. This code repo is typically located at:
%   https://github.com/ivsg-psu/Errata_MATLAB_Templates
%
% If you have questions or comments, please contact Sean Brennan at
% sbrennan@psu.edu
%
% IVSG template: main demo v1.4 (2026-12-06)
% IVSG template release: v1.4 (2026-12-06)
%
% The purpose of the code is to show, in one small working repo, how every
% IVSG MATLAB repo is laid out: this demo script (the only file a user runs
% first), function/test-script pairs in the Functions folder, demo scripts
% in the DemoScripts folder, run from this script's menu, and the standard
% install of dependencies into the Utilities folder.
%
% To start a new repo from this template, see README.md, "Starting a new
% repo". In short: copy the repo, replace "Templates" with the new repo's
% short name everywhere (file names and text), then edit only the sections
% marked EDIT HERE.

% REVISION HISTORY:
%
% Releases before the one in progress are one line each; their full notes
% are in README.md, "Release notes". The release in progress is written in
% full below. At release time, CUT its entry (not copy) into README.md,
% "Release notes", and leave one line here in its place.
%
% 2026_11_29 by Sean Brennan, sbrennan@psu.edu
% - Template v1.0 (in progress), from the Laps example (Laps repo,
%   % 2026_11_18 release) and review 3 of the Claude kit
%   % * Settings each repo changes are gathered in one section near the
%   %   % top, "Settings for this repo (EDIT HERE)"
%   % * The install code is one verbatim block at the end of this file,
%   %   % "IVSG BOOTSTRAP", identical in every repo: never edit it, copy a
%   %   % newer version over it
%   % * The expected MATLAB release is a setting, not hard-coded
%   % * Class-repo behavior (Submissions, StudentWork, Assignments) is
%   %   % switched on by one setting, FlagClassRepo
%   % * Settings for installed libraries (PlotRoad origin, image
%   %   % alignment) are shown commented out, to uncomment only to override
%   % * Laps functions replaced by one small example pair:
%   %   % fcn_Templates_calculatePathLength and its test script
%   % * Bootstrap v1.1: prints the repo's direct and indirect
%   %   % dependencies before installing (taken from the Laps repo)
%   % * Bootstrap v1.2: in a class repo, Submissions and StudentWork are
%   %   % created before the path is set, and ProjectFolders is the only
%   %   % list of folders put on the path (found in VDClass)
%
% 2026_12_06 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Template v1.3 (bootstrap v1.3, main demo v1.3), from two DebugTools
%   % change requests (Documents/Claude/requests/from_DebugTools_2026-12-04.md
%   % and from_DebugTools_2026-12-05.md)
%   % * The repo's dependencies are listed in dependencies.json at the repo
%   %   % root, not in EDIT HERE. Only direct dependencies are listed: the
%   %   % installer reads each library's own dependencies.json and installs
%   %   % those too. The four repoSettings.Dependency... settings are gone
%   % * Every demo start takes off the path, for this MATLAB session only,
%   %   % folders that could hide this repo's functions (other repos'
%   %   % library copies, older releases), with fcn_DebugTools_cleanPath
%   % * The newest installed DebugTools is found by the date in its folder
%   %   % name; before, an old DebugTools_v2023_... could win over a newer
%   %   % one by alphabetical order, and on Mac/Linux none was found
%   % * The path is split with pathsep, so clearing Utilities from the
%   %   % path also works on Mac/Linux (before, only ';' was used)
%   % * Offline use is left to the installer, which uses the newest
%   %   % installed release of each library and lists any missing ones
%   % * Installer/fcn_DebugTools_autoInstallRepos.m is the copy from the
%   %   % DebugTools release that reads dependencies.json
%   % * The header has a second version line, "IVSG template release":
%   %   % the set of template rules the whole repo follows. Each file's own
%   %   % "IVSG template: <kind> vX.Y" line changes only when that kind of
%   %   % file changes; README.md, "Release notes", lists each release's
%   %   % file versions (Q010, D007)
%
% 2026_12_06b by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Template v1.4 (main demo v1.4, new kind: demo script v1.0)
%   % * New folder DemoScripts, beside Functions, for demo scripts: scripts
%   %   % that show the repo's functions at work and that the demo menu runs.
%   %   % They are not functions and have no test-script pair, so they do
%   %   % not belong in Functions. DemoScripts is in ProjectFolders, so it is
%   %   % on the path (Sean's edit). Purpose and rules:
%   %   % Documents/Documentation_Templates_DemoScripts.md
%   % * Two example demo scripts, script_demo_Templates_measurePath and
%   %   % script_demo_Templates_fastMode; this script's three demo sections
%   %   % moved into them
%   % * The demo opens with a menu of the demo scripts (as in VDClass's
%   %   % script_demo_VD), built from one EDIT HERE list and run by
%   %   % fcn_DebugTools_menuManageSelections; skipped under matlab -batch
%   % * .gitignore: the menu's memory, Data/answersSoFar_*.mat
%   % * The two demo scripts are exemplars of the demo-script rules (W012):
%   %   % one figure each, titled with the menu option, whose title narrates
%   %   % goal, setup, steps (at least 2 s each) and summary; nothing printed
%   %   % to the Command Window; the menu tells each demo its option number
%   %   % and, after it, prints the one command that runs it outside the
%   %   % menu, until a key is pressed
%   % * Third demo, script_demo_Templates_findHalfway (W013): a simple
%   %   % demo of several steps, each drawn in the figure (distance at each
%   %   % point, half the total, the segment it falls in, the point, a
%   %   % check of both halves)
%   % * Three more demos in the same style, on other topics (W014):
%   %   % script_demo_Templates_resamplePath, _smoothSignal and _closestPoint
%   % * The RepoShortName comment spells out the two debug flags,
%   %   % MATLABFLAG_<REPO>_FLAG_CHECK_INPUTS and _FLAG_DO_DEBUG, which the
%   %   % release check looks for as text (as VDClass did, 2026_12_02;
%   %   % Q015). Before, every repo made from the template failed that check
%   % * Demo menu (2026_12_08, W011): every line has IsSubmit = false, so
%   %   % "s" (start over) no longer asks "Do you really want to submit
%   %   % this?", and "q" has IsDefaultWhenDone = true; under matlab -batch
%   %   % the menu runs when a test lists its answers in
%   %   % MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES (both from DebugTools
%   %   % 2026_12_07b)
%   % * The findHalfway and closestPoint demos place their point labels
%   %   % outside the path's corners, off the path line (2026_12_08)

% TO-DO:
%
% 2026_11_29 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Make sure we are running out of root directory
st = dbstack;
thisFile = which(st(1).file);
[filepath,~,~] = fileparts(thisFile);
cd(filepath);


%% Settings for this repo (EDIT HERE)
% Everything a repo changes is in this section. The bootstrap block at the
% end of this file reads these settings; it must not be edited.

% Short name of this repo, as used in function names (fcn_Templates_...)
% and in its environment flags (MATLABFLAG_TEMPLATES_...). The bootstrap
% sets the two flags every function reads,
% MATLABFLAG_TEMPLATES_FLAG_CHECK_INPUTS and
% MATLABFLAG_TEMPLATES_FLAG_DO_DEBUG, from this name. (They are spelled
% out here because fcn_DebugTools_testRepoForRelease looks for them as
% text; replace TEMPLATES in both with the new repo's name, upper case.)
repoSettings.RepoShortName = 'Templates';

% The MATLAB release this code is tested on. Users on another release are
% warned at install.
repoSettings.ExpectedRelease = '2025b';

% Folders of this repo to add to the MATLAB path
repoSettings.ProjectFolders = {'Functions','Data','DemoScripts'};

% Class repos only: set to true to create the Submissions and StudentWork
% folders. Folders go on the path only if listed in ProjectFolders above
% (for example 'Assignments' or 'Submissions')
repoSettings.FlagClassRepo = false;

% Dependencies: the GitHub repos this repo needs are listed in the file
% dependencies.json at the repo root, not here (see README.md,
% "Dependencies", for its format).


%% Settings for installed libraries (EDIT HERE)
% Uncomment a line only to override. The values shown are examples; the
% live defaults are set by the library named on each line.

% PlotRoad: the "center" of the ENU coordinate system for all plotting
% functions (here, the Test Track base station)
% setenv('MATLABFLAG_PLOTROAD_REFERENCE_LATITUDE','40.86368573');
% setenv('MATLABFLAG_PLOTROAD_REFERENCE_LONGITUDE','-77.83592832');
% setenv('MATLABFLAG_PLOTROAD_REFERENCE_ALTITUDE','344.189');

% PlotRoad: shifts in latitude and longitude that align MATLAB's geoplot
% images with true positions (the images are very slightly off at the
% Test Track)
% setenv('MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LAT','-0.0000008');
% setenv('MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LON','0.0000054');


%% START OF STANDARD INSTALLER CODE %%%%%%%%%
% Only the two flag names below carry the repo's short name; replace
% "Templates" in both when starting a new repo.

%%% Clear paths and folders, if needed
if 1==1
	clear flag_Templates_Folders_Initialized
end

if 1==0
	fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
end

if 1==0
	% Resets all paths to factory default
	restoredefaultpath;
end


% Do we need to set up the work space?
if ~exist('flag_Templates_Folders_Initialized','var') || 0==flag_Templates_Folders_Initialized
	fcn_INTERNAL_setupWorkspace(repoSettings);
	flag_Templates_Folders_Initialized = 1;
else
	fprintf(1,'Skipping installs as it appears this was completed previously in this session.\n');
end

%%%% END OF STANDARD INSTALLER CODE %%%%%%%%%


%% Check if repo is ready for release
% Slow: runs every test script in the repo. Use before a release only.
if 1==0
	figNum = 999999;
	repoShortName = ['_' repoSettings.RepoShortName '_'];
	fcn_DebugTools_testRepoForRelease(repoShortName, (figNum));
end

%% Start of Demo Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____ _             _            __   _____                          _____          _
%  / ____| |           | |          / _| |  __ \                        / ____|        | |
% | (___ | |_ __ _ _ __| |_    ___ | |_  | |  | | ___ _ __ ___   ___   | |     ___   __| | ___
%  \___ \| __/ _` | '__| __|  / _ \|  _| | |  | |/ _ \ '_ ` _ \ / _ \  | |    / _ \ / _` |/ _ \
%  ____) | || (_| | |  | |_  | (_) | |   | |__| |  __/ | | | | | (_) | | |___| (_) | (_| |  __/
% |_____/ \__\__,_|_|   \__|  \___/|_|   |_____/ \___|_| |_| |_|\___/   \_____\___/ \__,_|\___|
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Start%20of%20Demo%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

disp('Welcome to the demo code for the Templates library!')

%% The demo menu
% A menu, in the Command Window, of the demos in the DemoScripts folder:
% type an option's number and press Enter. Each option says about how long
% it takes. Each demo is one script that shows its work in one figure,
% titled with the option's number (rules: Documents/
% Documentation_Templates_DemoScripts.md). The menu runs it in the base
% workspace, so its results are there afterward, then prints the one line
% that runs it outside the menu, so it can be copied. q leaves the menu;
% s clears the "shown" marks. The menu remembers which demos were shown in
% Data/answersSoFar_Templates_demo.mat (git-ignored). It needs a person at
% the keyboard, so it is skipped when MATLAB was started with -batch,
% unless a test gives it scripted answers (see below).

% EDIT HERE: false skips the menu (for example, to only install)
flagShowDemoMenu = true;

% EDIT HERE: the demos, one row each: the script's name (in DemoScripts),
% its title, and about how long it takes. This is the only list of demos.
demoList = {
	'script_demo_Templates_measurePath', 'Measure a path, then close it into a loop', 'about 15 s';
	'script_demo_Templates_fastMode',    'Fast mode gives the same answer, in less time', 'about 10 s';
	'script_demo_Templates_findHalfway', 'Find the point halfway along a path',       'about 15 s';
	'script_demo_Templates_resamplePath', 'Resample a path to evenly spaced points',  'about 10 s';
	'script_demo_Templates_smoothSignal', 'Smooth a noisy signal with a moving average', 'about 15 s';
	'script_demo_Templates_closestPoint', 'Find the point on a path closest to a given point', 'about 15 s';
	};

if flagShowDemoMenu
	% One menu entry per demo, then "s" and "q"
	demoMenu = struct('MenuChar', cell(1,size(demoList,1)));
	for ith_demo = 1:size(demoList,1)
		demoMenu(ith_demo).MenuChar = sprintf('%.0f', ith_demo);
		demoMenu(ith_demo).Text = sprintf('%s (%s)', demoList{ith_demo,2}, demoList{ith_demo,3});
		% Tells the demo its option number (for its figure's title), runs
		% it in the base workspace, marks it shown, then prints the one
		% line that runs it outside the menu and keeps it on screen until a
		% key is pressed. The menu passes this text through sprintf, so it
		% holds no % or \
		demoMenu(ith_demo).FunctionSubmission = sprintf(['assignin(''base'',''demoMenuChoice'',''%s''); ' ...
			'evalin(''base'',''%s''); answers{%.0f} = ''shown''; ' ...
			'disp('' ''); disp(''The previous demonstration can be run outside the menu via the following command:''); ' ...
			'disp(''    %s''); disp('' ''); disp(''Press any key to return to the menu.''); pause;'], ...
			demoMenu(ith_demo).MenuChar, demoList{ith_demo,1}, ith_demo, demoList{ith_demo,1});
	end
	demoMenu(end+1).MenuChar = 's';
	demoMenu(end).Text = 'Start over: clear the "shown" marks';
	demoMenu(end).FunctionSubmission = 'answers = cell(size(answers));';
	demoMenu(end+1).MenuChar = 'q';
	demoMenu(end).Text = 'Quit the menu';
	demoMenu(end).FunctionSubmission = 'flag_exitMain = 1;';
	[demoMenu.AnswerDefault] = deal(' ');
	[demoMenu.FunctionMore] = deal('');
	[demoMenu.isAllowableMenuOption] = deal(true);
	[demoMenu.AssignmentString] = deal('Templates_demo');
	% No line submits anything, so "s" (start over) never asks "Do you
	% really want to submit this?"; Enter, once every demo has been shown,
	% picks "q" (these two fields need DebugTools 2026_12_07b or later;
	% the bootstrap installs the newest release)
	[demoMenu.IsSubmit] = deal(false);
	[demoMenu.IsDefaultWhenDone] = deal(false);
	demoMenu(end).IsDefaultWhenDone = true;

	% Under matlab -batch no one can type, so the menu is skipped, unless a
	% test has listed the answers in MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES
	% (for example '3|q': run demo 3, then quit)
	if batchStartupOptionUsed && isempty(getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES'))
		fprintf(1,'The demo menu is skipped: MATLAB was started with -batch, so no one can answer it.\n');
	else
		fcn_DebugTools_menuManageSelections(demoMenu);
	end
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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%§

%% IVSG BOOTSTRAP v1.3 (2026-12-06) BEGIN %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Copy this block verbatim from Errata_MATLAB_Templates. Do not edit it:
% everything a repo changes is in "Settings for this repo (EDIT HERE)" at
% the top of this file. A newer version of this block is copied over the
% whole block, from BEGIN to END.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% function fcn_INTERNAL_clearUtilitiesFromPathAndFolders
function fcn_INTERNAL_clearUtilitiesFromPathAndFolders
% Clear out the variables
clear global flag* FLAG*
clear flag*
clear path

% Clear out any path directories under Utilities. pathsep is ';' on
% Windows and ':' on Mac and Linux
path_dirs = regexp(path,pathsep,'split');
utilities_dir = fullfile(pwd,filesep,'Utilities');
for ith_dir = 1:length(path_dirs)
    utility_flag = strfind(path_dirs{ith_dir},utilities_dir);
    if ~isempty(utility_flag)
        rmpath(path_dirs{ith_dir});
    end
end

% Delete the Utilities folder, to be extra clean!
if  exist(utilities_dir,'dir')
    [status,message,message_ID] = rmdir(utilities_dir,'s');
    if 0==status
        error('Unable remove directory: %s \nReason message: %s \nand message_ID: %s\n',utilities_dir, message,message_ID);
    end
end

end % Ends fcn_INTERNAL_clearUtilitiesFromPathAndFolders

%% function fcn_INTERNAL_checkForPriorDebugInstall
function [flag_previousInstallFound, func_handle_autoInstallRepos] = fcn_INTERNAL_checkForPriorDebugInstall

% Initialize default outputs
flag_previousInstallFound = false;
func_handle_autoInstallRepos  = [];

% Look in the Utilities folder for installed DebugTools releases: folders
% only, named DebugTools_<date>, such as DebugTools_2026_12_05
utilitiesFolderSearch = fullfile(pwd,'Utilities');
if exist(utilitiesFolderSearch,'dir')
	listing = dir(fullfile(utilitiesFolderSearch,'DebugTools_*'));
	listing = listing([listing.isdir]);

	% Were any DebugTools installs found?
	if ~isempty(listing)
		% Pick the newest by the date in the folder name, not by
		% alphabetical order: an old DebugTools_v2023_01_18 sorts after
		% DebugTools_2026_12_05. A letter after the date (2026_12_04b)
		% counts as newer than the date alone.
		folderNames = {listing.name};
		sortKeys = cell(size(folderNames));
		for ith_name = 1:length(folderNames)
			dateParts = regexp(folderNames{ith_name}, '(\d{4})[_.](\d{2})[_.](\d{2})([a-z]?)', 'tokens', 'once');
			if isempty(dateParts)
				sortKeys{ith_name} = '';
			else
				sortKeys{ith_name} = cat(2, dateParts{:});
			end
		end
		[~, sortOrder] = sort(sortKeys);

		flag_previousInstallFound = true; % Mark flag that it was found
		mostRecentDebugInstall = fullfile(utilitiesFolderSearch, folderNames{sortOrder(end)}, 'Functions');

		currentFolder = pwd; % Save the current folder

		cd(mostRecentDebugInstall); % Move into the utilities folder

		% Create the function handle
		func_handle_autoInstallRepos = @fcn_DebugTools_autoInstallRepos;

		% Return to the root directory
		cd(currentFolder);
	end
end
end % Ends fcn_INTERNAL_checkForPriorDebugInstall


%% function fcn_INTERNAL_checkForAutoinstall
function [flag_previousInstallFound, func_handle_autoInstallRepos] = fcn_INTERNAL_checkForAutoinstall

flag_previousInstallFound = false;

% Navigate to the Utilities directory
autoinstallFolderSearch = fullfile(pwd,'Installer');
if exist(autoinstallFolderSearch,'dir')
	flag_previousInstallFound = true;% Set flag to indicate it was found
	currentFolder = pwd; % Save the current folder
	cd(autoinstallFolderSearch); % Move into the Installer folder
	func_handle_autoInstallRepos = @fcn_DebugTools_autoInstallRepos; % Create function handle
	cd(currentFolder); % Return to the root directory
end
end % fcn_INTERNAL_checkForAutoinstall

%% fcn_INTERNAL_setupWorkspace
function fcn_INTERNAL_setupWorkspace(repoSettings)

%% Install dependencies
% The repos this repo needs are listed in dependencies.json at its root.
% Only direct dependencies are listed there: each library lists its own,
% and the installer installs those too. DebugTools is always installed
% first and is never listed.
[dependencyURLs, dependencySubfolders, dependencyNames] = fcn_INTERNAL_readDependencyList(fullfile(pwd,'dependencies.json'));
fprintf(1,'This %s repo needs (dependencies.json): %s\n', repoSettings.RepoShortName, ...
	strjoin([{'DebugTools'}, dependencyNames], ', '));

% Check if prior installs exist
[flag_previousDebugFound, func_handle_autoInstallReposDebug] = fcn_INTERNAL_checkForPriorDebugInstall;
[flag_previousAutoinstallFound, func_handle_autoInstallReposAutoinstall] = fcn_INTERNAL_checkForAutoinstall;

if ~flag_previousDebugFound && ~flag_previousAutoinstallFound
	error('Installers are missing. Irrecoverable error!');
else
	% Decide which autoInstaller to use, defaulting to the most recent
	% one
	if flag_previousDebugFound
		func_handle_autoInstallRepos = func_handle_autoInstallReposDebug;
	else
		func_handle_autoInstallRepos = func_handle_autoInstallReposAutoinstall;
	end
end

% Clear prior global variable flags
clear global FLAG_*

% Call the function to do the install. Offline (or near GitHub's hourly
% limit), the installer itself uses the newest installed release of each
% library, and stops with one error listing any that are missing.
func_handle_autoInstallRepos(dependencyURLs, dependencySubfolders, (0), (-1));

%% Class repos only: create the Submissions and StudentWork folders
% Done before the path is set, so that Submissions exists when it is added
if repoSettings.FlagClassRepo
	if ~exist(fullfile(pwd,'Submissions'),'dir')
		mkdir('Submissions');
	end
	if ~exist(fullfile(pwd,'StudentWork'),'dir')
		mkdir('StudentWork');
	end
end

% Add this repo's folders to the path. ProjectFolders is the only list of
% folders put on the path, including class folders such as Assignments
this_project_folders = repoSettings.ProjectFolders;
fprintf(1,'\tAdding this project folders to the path: \n');
for ith_folder = 1:length(this_project_folders)
	thisFolder = this_project_folders{ith_folder};
	fprintf(1,'\t\tAdding subfolder: %s\n',thisFolder);
end
fcn_DebugTools_addSubdirectoriesToPath(pwd,this_project_folders)

% Take off the path any folders that could hide this repo's functions
% (other repos' library copies, older releases, same-named functions).
% This session only: restarting MATLAB gives back the usual path. The
% check keeps this working with a DebugTools older than the function.
if exist('fcn_DebugTools_cleanPath','file')
	fcn_DebugTools_cleanPath(RepoRoot=pwd);
end


%% Set environment flags for input checking in this library
% These are values to set if we want to check inputs or do debugging
upperName = upper(repoSettings.RepoShortName);
setenv(sprintf('MATLABFLAG_%s_FLAG_CHECK_INPUTS',upperName),'1');
setenv(sprintf('MATLABFLAG_%s_FLAG_DO_DEBUG',upperName),'0');


%% Set up warnings
thisVersion = version('-release');
thisVersionYear = str2double(thisVersion(1:4));
expectedRelease = repoSettings.ExpectedRelease;
expectedYear = str2double(expectedRelease(1:4));

% Confirm that this is the expected release
if ~strcmpi(thisVersion,expectedRelease)

	% Save current backtrace state, turn it off, issue the warning, then restore
	saved = warning("query","backtrace");
	warning("off","backtrace");
	if thisVersionYear<expectedYear
		warning('Expected MATLAB release %s, but found older release %s instead.',expectedRelease,thisVersion);
		fcn_DebugTools_cprintf('*red','Many errors may be introduced by using an older MATLAB version.\n Users of out-of-date versions are far more likely to face additional challenges in running this code.\n');
	else
		warning('Expected MATLAB release %s, but found release %s instead.',expectedRelease,thisVersion);
		fcn_DebugTools_cprintf('*red','Other versions have not been tested yet but should work.\nPlease report any code discrepancies so that the code can remain up-to-date!\n');
	end
	warning(saved);
	fprintf(1,'Press any key to continue.\n');
	pause;
end

thisPath = pwd;

% Confirm that path contains no spaces
if contains(thisPath,' ')
	warning('A space character was found in the working path: %s. Spaces in file names and paths can cause evaluation errors in some of the functions within this code set.',thisPath);
	fcn_DebugTools_cprintf('*red','Please consider installing the code into a folder that has no spaces.');
	fprintf(1,'Press any key to continue.\n');
	pause;
end

% Confirm that path contains no minus signs
if contains(thisPath,'-')
	warning('A minus character was found in the working path: %s. Minus signs in file names and paths will cause evaluation errors in some of the functions within this code set.',thisPath);
	fcn_DebugTools_cprintf('*red','Please re-install the code into a folder that has no minus signs in the path name.');
	fprintf(1,'Press any key to continue.\n');
	pause;
end


end % Ends fcn_INTERNAL_setupWorkspace

%% fcn_INTERNAL_readDependencyList
function [dependencyURLs, dependencySubfolders, dependencyNames] = fcn_INTERNAL_readDependencyList(listFile)
% Reads dependencies.json, the list of the repos this repo needs. Uses
% only MATLAB's own jsondecode, because DebugTools may not be installed
% yet. The file holds a list, [] when there are none, such as:
%   [ {"Name": "PathClass",
%      "URL": "https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary",
%      "Subfolders": ["Functions", "Data"]} ]
% A missing file counts as an empty list.
dependencyURLs = {};
dependencySubfolders = {};
dependencyNames = {};
if ~exist(listFile,'file')
	return;
end

dependencyList = jsondecode(fileread(listFile));

% jsondecode gives a struct array when every entry has the same fields,
% and a cell array of structs when they differ: make both a cell array
if isstruct(dependencyList)
	dependencyList = num2cell(dependencyList);
elseif ~iscell(dependencyList) && ~isempty(dependencyList)
	error('%s must hold a list of entries, [] when there are none.', listFile);
end

for ith_repo = 1:length(dependencyList)
	thisEntry = dependencyList{ith_repo};
	if ~isstruct(thisEntry) || ~all(isfield(thisEntry,{'Name','URL','Subfolders'}))
		error('Entry %d of %s needs the fields Name, URL and Subfolders.', ith_repo, listFile);
	end
	dependencyNames{ith_repo} = thisEntry.Name; %#ok<AGROW>
	dependencyURLs{ith_repo} = thisEntry.URL; %#ok<AGROW>
	% One subfolder decodes as text, several as a cell array: make both a
	% row cell array
	dependencySubfolders{ith_repo} = reshape(cellstr(thisEntry.Subfolders),1,[]); %#ok<AGROW>
end
end % Ends fcn_INTERNAL_readDependencyList

%% IVSG BOOTSTRAP v1.3 (2026-12-06) END %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
