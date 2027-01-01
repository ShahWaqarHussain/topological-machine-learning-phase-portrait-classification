function xout = rk4_step(x, t, tau, derivsRK, param)
% RK4_STEP  Fourth-order Runge-Kutta integration step.
%
% Inputs:
%   x        - Current state vector
%   t        - Current independent variable (time)
%   tau      - Integration time step
%   derivsRK - Function handle returning the system derivatives
%   param    - Parameter vector passed to the derivative function
%
% Output:
%   xout     - Updated state vector after one RK4 step
%
% The derivative function must follow the format:
%   derivsRK(x, t, param)

% Half and full time steps
half_tau = 0.5 * tau;

% First Runge-Kutta stage
F1 = derivsRK(x, t, param);

% Second Runge-Kutta stage
t_half = t + half_tau;
xtemp = x + half_tau * F1;
F2 = derivsRK(xtemp, t_half, param);

% Third Runge-Kutta stage
xtemp = x + half_tau * F2;
F3 = derivsRK(xtemp, t_half, param);

% Fourth Runge-Kutta stage
t_full = t + tau;
xtemp = x + tau * F3;
F4 = derivsRK(xtemp, t_full, param);

% Update the solution
xout = x + (tau / 6) * (F1 + 2*F2 + 2*F3 + F4);

end