
function deriv = lorenz_rhs(s, t, param)
% Returns right-hand side of Lorenz model ODEs
% Inputs
%   s      State vector [x y z]
%   t      Time (not used)
%   param  Parameters [w1]
% Output
%   deriv  Derivatives [dx/dt; dy/dt; dz/dt]

% For clarity, unravel input vectors
x = s(1);
y = s(2);
z = s(3);

w1 = param(1);

sigma = 10;
b = 8/3;

% Lorenz system equations
dxdt = sigma * (y - x);
dydt = w1 * x - x * z - y;
dzdt = x * y - b * z;

% Return derivatives as a column vector
deriv = [dxdt; dydt; dzdt];

end
