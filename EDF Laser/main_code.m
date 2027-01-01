
clear all
clc

%% Numerical integration settings
tau   = 1e-7;          % Integration time step
nstep = 2^17;          % Number of integration steps

%% Modulation frequency parameter sweep
% Modulation frequency varies from 0 to 100000 Hz
% with an increment of 100 Hz.

f0_vec = 0:100:100000;

%% Output directories
% Directory for saving EDFL phase portraits
outputDir = 'EDFL_Phase_Portraits';

% Directory for saving EDFL time-series data
dataDir = 'EDFL_Time_Series';

% Create output directories if they do not exist
if ~exist(outputDir,'dir')
    mkdir(outputDir);
end

if ~exist(dataDir,'dir')
    mkdir(dataDir);
end

%% Construct time vector
% Time vector is constructed once for all simulations.

tplot = (0:nstep-1)' * tau;

% Save time vector
save(fullfile(dataDir,'EDFL_Time.dat'),'tplot','-ascii');

%% EDFL system simulation
% Simulations are performed for each modulation frequency.

for k = 1:length(f0_vec)

    %% Initial conditions
    % Random initial conditions (original expressions preserved)

    xinicial = (4.5 + 0.1*(1000-1)) * rand(1);
    yinicial = (0.102 + 0.00001*(1000-1)) * rand(1);

    %% Current modulation frequency
    f0 = f0_vec(k);

    fprintf('Simulating EDFL for f0 = %d Hz\n',f0);

    %% Initialize state variables
    state = [xinicial; yinicial];
    time  = 0;

    % Matrix for storing x and y time series
    xplot = zeros(nstep,2);

    %% Numerical integration using fourth-order Runge-Kutta
    for istep = 1:nstep

        % Parameter vector
        param = [f0];

        % RK4 integration step
        state = rk4_step(state,time,tau,@edfl_rhs,param);

        % Update time
        time = time + tau;

        % Store state variables [x, y]
        xplot(istep,:) = state';

    end

    %% Extract individual state variables
    xxplot1 = xplot(:,1);
    yyplot1 = xplot(:,2);

    %% Plot EDFL phase portrait
    % Initial transient is excluded from the phase portrait.

    figure(1)

    plot(xplot(2769:end,1),xplot(2769:end,2),'LineWidth',0.8);

    axis off;

    title(['EDFL Phase Portrait, f_0 = ',num2str(f0),' Hz']);

    %% Save phase portrait
    filename = fullfile(outputDir, ...
        ['EDFL_PhaseSpace_f0_' num2str(f0) '.png']);

    print(filename,'-dpng','-r300');

    pause(0.01)

    %% Save individual time series
    % Columns: x and y

    filename = fullfile(dataDir, ...
        ['EDFL_TimeSeries_f0_' num2str(f0) '.dat']);

    save(filename,'xplot','-ascii');

end

%% Save simulation information
save(fullfile(dataDir,'EDFL_Simulation_Info.mat'), ...
    'f0_vec','tau','nstep');

disp('EDFL simulations completed successfully.');
disp('Phase portraits and time-series data have been saved.');
