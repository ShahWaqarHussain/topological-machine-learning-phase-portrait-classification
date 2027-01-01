
clear all
clc

%% Initial conditions
% Initial state of the Chua system
wx = 0.1;
wy = -0.2;
wz = 0.1;

%% Numerical integration settings
tau = 0.01;          % Integration time step
nstep = 2^17;        % Number of integration steps

%% Output directories
% Directory for saving Chua phase portraits
outputDir = 'Chua_Phase_Portraits';

% Directory for saving time-series data
dataDir = 'Chua_Time_Series';

% Create output directories if they do not exist
if ~exist(outputDir,'dir')
    mkdir(outputDir);
end

if ~exist(dataDir,'dir')
    mkdir(dataDir);
end

%% Chua system simulation
% Control parameter alpha varies according to the original
% parameter-sweep definition.

for j = 1:1:500

    alpha = 6 + (j - 1) * 0.0100;

    % Reset initial conditions for each parameter value
    state = [wx wy wz];
    time = 0;

    % Initialize time and state-variable storage
    xplot = zeros(nstep,3);
    tplot = zeros(nstep,1);

    %% Main Runge-Kutta integration loop
    for istep = 1:nstep

        % Parameter vector
        param = [alpha];

        % Fourth-order Runge-Kutta integration
        state = rk4_step(state,time,tau,@chua_rhs,param);

        % Update time
        time = time + tau;

        % Store state variables and time
        xplot(istep,1:3) = state(1:3);
        tplot(istep) = time;

    end

    %% Extract individual state variables
    xxplot1 = xplot(:,1);
    yyplot1 = xplot(:,2);
    zzplot1 = xplot(:,3);

    %% Plot Chua phase portrait (x-y plane)
    figure(1)

    plot(xxplot1,yyplot1,'LineWidth',0.8);
    axis off;

    title(['Chua Phase Portrait, \alpha = ',num2str(alpha)]);

    pause(0.01)

    %% Save phase portrait
    filename = fullfile(outputDir, ...
        ['Chua_PhaseSpace_alpha_' num2str(alpha) '.png']);

    print(filename,'-dpng','-r300');

    %% Save individual time series
    % Columns: time, x, y, z
    timeSeries = [tplot,xxplot1,yyplot1,zzplot1];

    filename = fullfile(dataDir, ...
        ['Chua_TimeSeries_alpha_' num2str(alpha) '.dat']);

    save(filename,'timeSeries','-ascii');

    %% Store state variables using original indexing
    xx1(j,:) = xxplot1;
    yy1(j,:) = yyplot1;
    zz1(j,:) = zzplot1;

end

%% Transpose stored state-variable matrices
xx1 = xx1';
yy1 = yy1';
zz1 = zz1';
tplot = tplot';

% %% Save combined time-series data
% save(fullfile(dataDir,'Chua_x_TimeSeries.dat'),'xx1','-ascii');
% save(fullfile(dataDir,'Chua_y_TimeSeries.dat'),'yy1','-ascii');
% save(fullfile(dataDir,'Chua_z_TimeSeries.dat'),'zz1','-ascii');
% save(fullfile(dataDir,'Chua_Time.dat'),'tplot','-ascii');
% 
% %% Save MATLAB workspace variables
% save(fullfile(dataDir,'Chua_TimeSeries_All.mat'), ...
%     'xx1','yy1','zz1','tplot');
% 
% disp('Chua system simulations completed successfully.');
% disp('Phase portraits and time-series data have been saved.');
