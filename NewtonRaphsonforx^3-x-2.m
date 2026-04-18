clc; clear;

% Define function and derivative
f = @(x) x.^3 - x - 2;
df = @(x) 3*x.^2 - 1;

% Initial guess
x0 = input('Enter initial guess: ');
tol = 1e-6;
max_iter = 50;
x1 = x0;

fprintf('\nIter\t x\t\t f(x)\n');

for i = 1:max_iter
    fx = f(x0);
    dfx = df(x0);
    
    if abs(dfx) < 1e-10
        disp('Derivative too small. Stopping.');
        break;
    end
    
    x1 = x0 - fx/dfx;
    
    fprintf('%d\t %.6f\t %.6f\n', i, x1, f(x1));
    
    if abs(x1 - x0) < tol
        disp('Converged!');
        break;
    end
    
    x0 = x1;
end

fprintf('\nApproximate root: %.6f\n', x1);

% Plot function
x_vals = linspace(-3, 3, 100);
y_vals = f(x_vals);

figure;
plot(x_vals, y_vals, 'b', 'LineWidth', 2);
hold on;
plot(x1, f(x1), 'ro', 'MarkerSize', 8);
yline(0, '--k');
xlabel('x');
ylabel('f(x)');
title('Newton-Raphson Root Finding');
grid on;