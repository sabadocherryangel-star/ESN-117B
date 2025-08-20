// Deflection of a Simply Supported Beam Under Uniformly Distributed Load

// Given Data
L = 8;          // Length of beam in meters
w = 5e3;        // Uniformly distributed load in N/m (5 kN/m)
b = 0.3;        // Width of beam in meters
h = 0.5;        // Height of beam in meters
E = 25e9;       // Modulus of elasticity in N/m^2 (25 GPa)

// Moment of inertia
I = (b * h^3) / 12;

// Deflection calculation along the beam
x = 0:0.01:L;
delta = (w .* x ./ (24 * E * I)) .* (L^3 - 2*L*x.^2 + x.^3);

// Maximum deflection at midspan
delta_max = (5 * w * L^4) / (384 * E * I);
disp("Maximum deflection at midspan: " + string(delta_max) + " m");

// Plotting deflection curve
plot(x, delta)
xlabel("Position along beam (m)")
ylabel("Deflection (m)")
title("Deflection of Simply Supported Beam under UDL")