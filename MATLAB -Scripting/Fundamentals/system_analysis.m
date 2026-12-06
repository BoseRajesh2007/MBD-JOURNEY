
clear; clc; close all;

%% 1. Define a Transfer Function: G(s) = 10 / (s^2 + 3s + 2)
num = 10;          % Numerator coefficients (descending powers of s)
den = [1 3 2];     % Denominator coefficients: 1*s^2 + 3*s + 2

G = tf(num, den);
disp('Transfer Function G(s):');
disp(G);

%% 2. Find the Order of the System
% The order of a standard transfer function is the highest power of s
% in the denominator (number of poles).
sysOrder = order(G);
fprintf('System Order: %d\n\n', sysOrder);

%% 3. Find Poles and Zeros
p = pole(G);       % Roots of the denominator
z = zero(G);       % Roots of the numerator

disp('Poles of G(s):');
disp(p);

disp('Zeros of G(s):');
disp(z);

% Check stability: for continuous-time systems, all poles must have
% negative real parts (Re(p) < 0).
if all(real(p) < 0)
    disp('Status: System is STABLE.');
else
    disp('Status: System is UNSTABLE or MARGINALLY STABLE.');
end
fprintf('\n');

%% 4. Step Response & Time-Domain Metrics
figure('Name', 'Control System Analysis');
step(G);
grid on;
title('Step Response of G(s) = 10 / (s^2 + 3s + 2)');

info = stepinfo(G);
disp('Step Response Characteristics:');
disp(info);