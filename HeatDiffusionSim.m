clc; clear; close all;

% Parameters (press Enter to use defaults)
L = askValue('Rod length L', 1.0, @(v) isscalar(v) && isnumeric(v) && isfinite(v) && v > 0, 'L must be a positive scalar value.');

nx = askValue('Number of spatial points nx', 50, @(v) isscalar(v) && isnumeric(v) && isfinite(v) && v >= 3, 'nx must be a scalar >= 3.');
nx = round(nx);

dx = L / (nx - 1);

alpha = askValue('Thermal diffusivity alpha', 0.01, @(v) isscalar(v) && isnumeric(v) && isfinite(v) && v > 0, 'alpha must be a positive scalar value.');

dt_max = dx^2 / (2 * alpha);
dt = askValue('Time step dt', 0.0005, @(v) isscalar(v) && isnumeric(v) && isfinite(v) && v > 0 && v <= dt_max, ['dt must be positive and <= stability limit ', num2str(dt_max, '%.6g'), '.']);

nt = askValue('Number of time steps nt', 300, @(v) isscalar(v) && isnumeric(v) && isfinite(v) && v >= 1, 'nt must be a scalar >= 1.');
nt = round(nt);

% Spatial grid
x = linspace(0, L, nx);

% Initial condition: localized heat bump u = exp(-k*(x-c)^2)
c = askValue('Initial bump center c', 0.5, @(v) isscalar(v) && isnumeric(v) && isfinite(v), 'c must be a finite scalar value.');

k = askValue('Initial bump sharpness k', 100, @(v) isscalar(v) && isnumeric(v) && isfinite(v) && v > 0, 'k must be a positive scalar value.');

plotEvery = askValue('Plot every N steps', 10, @(v) isscalar(v) && isnumeric(v) && isfinite(v) && v >= 1, 'Plot interval must be a scalar >= 1.');
plotEvery = round(plotEvery);

yMax = askValue('Plot y-axis upper limit', 1.0, @(v) isscalar(v) && isnumeric(v) && isfinite(v) && v > 0, 'y-axis upper limit must be a positive scalar value.');

u = exp(-k * (x - c).^2);

% Plot setup
figure;
for t = 1:nt
    u_new = u;
    
    % Finite difference update
    for i = 2:nx-1
        u_new(i) = u(i) + alpha * dt / dx^2 * (u(i+1) - 2*u(i) + u(i-1));
    end
    
    % Boundary conditions (fixed ends)
    u_new(1) = 0;
    u_new(end) = 0;
    
    u = u_new;
    
    % Plot every selected number of steps
    if mod(t, plotEvery) == 0
        plot(x, u, 'r', 'LineWidth', 2);
        xlabel('Position');
        ylabel('Temperature');
        title(['Heat Diffusion at t = ', num2str(t*dt)]);
        ylim([0 yMax]);
        grid on;
        drawnow;
    end
end

fprintf('Simulation complete. Final time = %.4f, max temperature = %.4f\n', nt*dt, max(u));

function value = askValue(name, defaultValue, validator, errorMessage)
while true
    userValue = input([name, ' [', num2str(defaultValue), ']: ']);
    if isempty(userValue)
        value = defaultValue;
    else
        value = userValue;
    end

    if validator(value)
        break;
    end

    fprintf('Invalid input: %s\n', errorMessage);
end
end