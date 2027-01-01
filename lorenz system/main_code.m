
clear all
clc

%% Initial conditions
% Initial state of the Lorenz system
wx = 1;
wy = 1;
wz = 20;

%% Numerical integration settings
tau = 0.00100;       % Integration time step
nstep = 2^15;        % Number of integration steps
time = 0;

% Time vector
tplot = zeros(nstep,1);

% State-variable time series
xplot = zeros(nstep,3);

%% Output directories
% Directory for saving phase portraits
outputDir = 'Lorenz_Phase_Portraits';

% Directory for saving time-series data
dataDir = 'Lorenz_Time_Series';

% Create output directories if they do not exist
if ~exist(outputDir,'dir')
    mkdir(outputDir);
end

if ~exist(dataDir,'dir')
    mkdir(dataDir);
end

%% Lorenz system simulation
% The control parameter w1 varies from 1 to 481
% with an increment of 20.

for j = 1:1:500

    w1 = j;

    % Reset initial conditions for each parameter value
    state = [wx wy wz];
    time = 0;

    % Main Runge-Kutta integration loop
    for istep = 1:nstep

        % Parameter vector
        param = [w1];

        % Fourth-order Runge-Kutta integration
        state = rk4_step(state,time,tau,@lorenz_rhs,param);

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

    %% Plot Lorenz phase portrait
    figure(1)

    plot3(xxplot1,yyplot1,zzplot1,'LineWidth',0.8);
    axis off;
    title(['Lorenz Phase Portrait, w_1 = ',num2str(w1)]);

    pause(0.01)

    %% Save phase portrait
    filename = fullfile(outputDir, ...
        ['Lorenz_PhaseSpace_w1_' num2str(w1) '.png']);

    print(filename,'-dpng','-r300');

    %% Save individual time series
    timeSeries = [tplot, xxplot1, yyplot1, zzplot1];

    filename = fullfile(dataDir, ...
        ['Lorenz_TimeSeries_w1_' num2str(w1) '.dat']);

    save(filename,'timeSeries','-ascii');

    %% Save state variables in the original matrix format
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
% % Each column corresponds to one parameter value.
% % Rows correspond to successive integration time steps.
% 
% save(fullfile(dataDir,'Lorenz_x_TimeSeries.dat'),'xx1','-ascii');
% save(fullfile(dataDir,'Lorenz_y_TimeSeries.dat'),'yy1','-ascii');
% save(fullfile(dataDir,'Lorenz_z_TimeSeries.dat'),'zz1','-ascii');
% save(fullfile(dataDir,'Lorenz_Time.dat'),'tplot','-ascii');
% 
% %% Save MATLAB workspace variables
% save(fullfile(dataDir,'Lorenz_TimeSeries_All.mat'), ...
%     'xx1','yy1','zz1','tplot');
% 
% disp('Lorenz simulations completed successfully.');
% disp('Phase portraits and time-series data have been saved.');
