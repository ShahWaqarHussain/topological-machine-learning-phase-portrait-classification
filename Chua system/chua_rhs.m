
function deriv = chua_rhs(s, t, param)
% CHUA_RHS
% Returns the right-hand side of the Chua system ODEs.
%
% Input arguments:
%   s      - State vector [x; y; z]
%   t      - Independent variable (time; not explicitly used)
%   param  - Parameter vector [alpha]
%
% Output arguments:
%   deriv  - Derivative vector [dx/dt; dy/dt; dz/dt]
%
% Model parameters:
%   alpha  - Variable control parameter
%   beta   = 14.286
%   c1     = 1/16
%   c0     = -1/6

% Extract state variables
x = s(1);
y = s(2);
z = s(3);

% Variable control parameter
alpha = param(1);

% Fixed Chua system parameters
beta = 14.286;
c1 = 1/16;
c0 = -1/6;

% Chua system equations
dxdt = alpha * (y - c1*x^3 - c0*x);
dydt = x - y + z;
dzdt = -beta*y;

% Return derivatives as a column vector
deriv = [dxdt; dydt; dzdt];

end
