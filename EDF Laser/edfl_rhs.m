
function deriv = edfl_rhs(s,t,param)
% EDFL_RHS
% Returns the right-hand side of the Erbium-Doped Fiber Laser
% model differential equations.
%
% Input arguments:
%   s      - State vector [x; y]
%   t      - Independent variable (time)
%   param  - Parameter vector [f0]
%
% Output arguments:
%   deriv  - Derivative vector [dx/dt; dy/dt]
%
% Model parameters:
%   f0     - Modulation frequency
%   modl   = 1
%   a      = 6.6207e7
%   b      = 7.4151e6
%   c      = 0.0163
%   d      = 4.0763e3

% Extract state variables
x = s(1);
y = s(2);

% Variable modulation frequency
f0 = param(1);

% Modulation parameter
modl = 1;

% Fixed EDFL model parameters
a = 6.6207e7;
b = 7.4151e6;
c = 0.0163;
d = 4.0763e3;

% Modulated pump power
Ppmod = 506*(1 + modl*sin(2*pi*f0*t));

% EDFL system equations
dxdt = a*x*y - b*x + c*(y + 0.3075);

dydt = -d*x*y - (y + 0.3075) + ...
       Ppmod*(1 - exp(-18*(1 - (y + 0.3075)/0.6150)));

% Return derivatives as a column vector
deriv = [dxdt; dydt];

end
