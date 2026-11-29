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
% IVSG template: main demo v1.2 (2026-11-29)
%
% The purpose of the code is to show, in one small working repo, how every
% IVSG MATLAB repo is laid out: this demo script (the only file a user runs
% first), function/test-script pairs in the Functions folder, and the
% standard install of dependencies into the Utilities folder.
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
% and in its environment flags (MATLABFLAG_TEMPLATES_...)
repoSettings.RepoShortName = 'Templates';

% The MATLAB release this code is tested on. Users on another release are
% warned at install.
repoSettings.ExpectedRelease = '2025b';

% Folders of this repo to add to the MATLAB path
repoSettings.ProjectFolders = {'Functions','Data'};

% Class repos only: set to true to create the Submissions and StudentWork
% folders. Folders go on the path only if listed in ProjectFolders above
% (for example 'Assignments' or 'Submissions')
repoSettings.FlagClassRepo = false;

% Dependencies: the GitHub repos this repo needs. DebugTools is always
% installed first, even if not listed. Copy the five lines of the example
% below once per dependency, and uncomment them.
repoSettings.DependencyURLs = {};
repoSettings.DependencySubfolders = {};
repoSettings.DependencyInstallRootNames = {};
repoSettings.DependencySubdependencyRootNames = {};

% % Example dependency:
% ithRepo = length(repoSettings.DependencyURLs) + 1;
% repoSettings.DependencyURLs{ithRepo} = 'https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary';
% repoSettings.DependencySubfolders{ithRepo} = {'Functions','Data'};
% repoSettings.DependencyInstallRootNames{ithRepo} = 'PathClass';
% repoSettings.DependencySubdependencyRootNames{ithRepo} = {'DebugTools','GPSClass'};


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

%% Demo: measure the length of a path
% fcn_Templates_calculatePathLength returns the total length of a path and
% the distance along the path at each point. Giving FigNum plots the
% result.
pathXY = [0 0; 3 4; 3 8; 0 8];
figNum = 1;
[totalLength, cumulativeDistance] = fcn_Templates_calculatePathLength(pathXY, FigNum=figNum);
fprintf(1,'The path is %.1f units long.\n', totalLength);
fprintf(1,'Distance along the path at each point: %s\n', mat2str(cumulativeDistance'));

%% Demo: the same path, closed into a loop
% IsClosed=true adds the segment from the last point back to the first.
figNum = 2;
totalLengthClosed = fcn_Templates_calculatePathLength(pathXY, IsClosed=true, FigNum=figNum);
fprintf(1,'Closed into a loop, the path is %.1f units long.\n', totalLengthClosed);

%% Demo: fast mode
% FigNum=-1 skips input checks and plotting, for speed inside loops.
totalLengthFast = fcn_Templates_calculatePathLength(pathXY, FigNum=-1);
fprintf(1,'Fast mode gives the same answer: %.1f\n', totalLengthFast);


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

%% IVSG BOOTSTRAP v1.2 (2026-11-29) BEGIN %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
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

% Clear out any path directories under Utilities
path_dirs = regexp(path,'[;]','split');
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
function [flag_previousInstallFound, func_handle_addSubdirectoriesToPath, func_handle_autoInstallRepos, func_handle_isThisComputerOnline] = fcn_INTERNAL_checkForPriorDebugInstall

% Initialize default outputs
flag_previousInstallFound = false;
func_handle_addSubdirectoriesToPath = [];
func_handle_autoInstallRepos  = [];
func_handle_isThisComputerOnline  = [];

% Navigate to the Utilities directory
utilitiesFolderSearch = fullfile(pwd,'Utilities');
if exist(utilitiesFolderSearch,'dir')
	dirCommand = fullfile(utilitiesFolderSearch,'DebugTools*.');
	debugsInstalled = dir(dirCommand);

	% Were any DebugTools installs found?
	if ~isempty(debugsInstalled)
		flag_previousInstallFound = true; % Mark flag that it was found
		mostRecentDebugInstall = fullfile(debugsInstalled(end).folder,debugsInstalled(end).name,'Functions');

		currentFolder = pwd; % Save the current folder

		cd(mostRecentDebugInstall); % Move into the utilities folder

		% Create a function handles
		func_handle_addSubdirectoriesToPath = @fcn_DebugTools_addSubdirectoriesToPath;
		func_handle_autoInstallRepos = @fcn_DebugTools_autoInstallRepos;
		func_handle_isThisComputerOnline = @fcn_DebugTools_isThisComputerOnline;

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
% The repos to install are listed in repoSettings (see "Settings for this
% repo (EDIT HERE)" at the top of the demo script). Note that DebugTools
% is always installed automatically, first, even if not listed.
dependencyURLs = repoSettings.DependencyURLs;
dependencySubfolders = repoSettings.DependencySubfolders;
dependencyInstallRootName = repoSettings.DependencyInstallRootNames;
dependencySubdependencyRootNames = repoSettings.DependencySubdependencyRootNames;

% Collect all the dependencies together in one list, and print them
directDependencies = {};
indirectDependencies = {};
for jth_repo = 1:length(dependencyURLs)
	directDependencies = unique([directDependencies; dependencyInstallRootName{jth_repo}], 'stable');
	indirectDependencies = unique([indirectDependencies; dependencySubdependencyRootNames{jth_repo}(:)], 'stable');
end
indirectDependencies = unique([indirectDependencies; directDependencies]);

fprintf(1,'This %s repo has the following direct dependencies:\n',repoSettings.RepoShortName);
if isempty(directDependencies)
	fprintf(1,'\t(none besides DebugTools)\n');
else
	fprintf(1,'\t%s\n', directDependencies{:});
end
fprintf(1,'This %s repo has the following indirect dependencies:\n',repoSettings.RepoShortName);
if isempty(indirectDependencies)
	fprintf(1,'\t(none besides DebugTools)\n');
else
	fprintf(1,'\t%s\n', indirectDependencies{:});
end

% Check if prior installs exist
[flag_previousDebugFound, func_handle_addSubdirectoriesToPath, func_handle_autoInstallReposDebug, func_handle_isThisComputerOnline] = fcn_INTERNAL_checkForPriorDebugInstall;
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

% Check if online?
if flag_previousDebugFound
	flag_isOnline = func_handle_isThisComputerOnline();
else
	flag_isOnline = true; % Default to assuming online
end

% If computer is offline, install folders manually
if ~flag_isOnline
	fprintf(1,'This computer appears to be offline. The code will be run with libraries that are already installed. However, any updates to these libraries including bug fixes may be missed. Use code with caution.\n');
	fprintf(1,'Press any key to continue.\n');
	% pause;

	if ~flag_previousDebugFound
		error('Computer appears offline and no prior installs found of debug folders. A prior install of this folder is needed to proceed. Quitting.');
	end
	pathToSearch = fullfile(pwd,'Utilities');
	subfolders = dir(pathToSearch);
	subfolders = subfolders([subfolders.isdir]);
	namedSubfolders = subfolders(~ismember({subfolders.name},{'.','..'}));
	existingFolderNameList = {namedSubfolders.name}';

	dependencyInstallRootName = [{'DebugTools'},dependencyInstallRootName(:)']';
	dependencySubfolders      = [{{'Functions','Data'}},dependencySubfolders(:)']';
	% Add each locally available dependency to the MATLAB path
	for ith_repo = 1:length(dependencyInstallRootName)
		thisRootName = dependencyInstallRootName{ith_repo};

		if ~any(contains(existingFolderNameList,thisRootName))
			error('A required dependency, named %s, was not found among the packages already installed in the Utilities folder. A prior install of this folder is needed to proceed. Quitting.',thisRootName);
		else
			folderIndexToAdd = find(contains(existingFolderNameList,thisRootName),1);
		end

		fprintf(1,'\tAdding already installed library to the path: %s\n',namedSubfolders(folderIndexToAdd).name);
		thisFolderRoot = fullfile(namedSubfolders(folderIndexToAdd).folder,namedSubfolders(folderIndexToAdd).name);
		func_handle_addSubdirectoriesToPath(thisFolderRoot,dependencySubfolders{ith_repo});
	end

else
	% Clear prior global variable flags
	clear global FLAG_*

	% Call the function to do the install
	func_handle_autoInstallRepos(dependencyURLs, dependencySubfolders, (0), (-1));
end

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

%% IVSG BOOTSTRAP v1.2 (2026-11-29) END %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
