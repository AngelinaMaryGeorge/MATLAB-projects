# MATLAB Numerical Methods Demos

This workspace contains two MATLAB scripts:

1. Newton-Raphson root finding for a nonlinear equation.
2. One-dimensional heat diffusion simulation using finite differences.

## Files

- `NewtonRaphson.m`: Finds a root of f(x) = x^3 - x - 2 using the Newton-Raphson method.
- `HeatDiffusionSim.m`: Simulates heat diffusion in a 1D rod with interactive inputs.

## 1) Newton-Raphson Script

### What it does

`NewtonRaphson.m` solves:

f(x) = x^3 - x - 2 = 0

using iterative updates:

x_(n+1) = x_n - f(x_n)/f'(x_n), where f'(x) = 3x^2 - 1

### User input

- Initial guess `x0`

### Internal settings

- Tolerance: `1e-6`
- Maximum iterations: `50`

### Output

- Iteration table: iteration number, current estimate, and function value.
- Final approximate root.
- Plot of the function on [-3, 3] with the computed root marked.

### How to run

1. Open MATLAB in this folder.
2. Run:

	 `NewtonRaphson`

3. Enter an initial guess when prompted.

## 2) Heat Diffusion Simulation

### What it does

`HeatDiffusionSim.m` solves the 1D heat equation:

du/dt = alpha * d2u/dx2

with an explicit finite-difference scheme and fixed-end boundary conditions:

u(0, t) = 0, u(L, t) = 0

### User inputs (interactive)

- Rod length `L`
- Number of spatial points `nx`
- Thermal diffusivity `alpha`
- Time step `dt`
- Number of time steps `nt`
- Initial Gaussian bump center `c`
- Initial Gaussian bump sharpness `k`
- Plot interval `plotEvery`
- Plot y-axis upper limit `yMax`

Press Enter to use defaults.

### Validation and stability

- Inputs are validated and re-prompted until valid.
- The explicit scheme stability condition is enforced via:

	`dt <= dx^2 / (2 * alpha)`

### Output

- Animated temperature profile over time.
- Final summary in command window:
	- final simulated time
	- final maximum temperature

### How to run

1. Open MATLAB in this folder.
2. Run:

	 `HeatDiffusionSim`

3. Enter values (or press Enter for defaults).

## Notes

- If your simulation looks too short in time, increase `nt`.
- If animation is too fast or slow, adjust `plotEvery`.
- If the curve is visually clipped, increase `yMax`.
