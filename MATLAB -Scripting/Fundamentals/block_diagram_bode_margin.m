clear; clc; close all;

%% 1. Define Subsystems (Transfer Functions)
G1 = tf(5, [1 2]);          % First-order block: 5 / (s + 2)
G2 = tf(2, [1 5]);          % First-order block: 2 / (s + 5)
H  = tf(1, [1 1]);          % Feedback sensor/path: 1 / (s + 1)

%% 2. Combine Blocks: Series, Parallel, and Feedback
G_series   = series(G1, G2);              % G1 * G2 in cascade
G_parallel = parallel(G1, G2);            % G1 + G2 in parallel
T_closed   = feedback(G_series, H);       % Closed-loop with feedback H (negative by default)

fprintf('Closed-Loop System Order: %d\n\n', order(T_closed));
disp('Closed-Loop Transfer Function T(s):');
disp(T_closed);

%% 3. Check Gain Margin and Phase Margin of Open-Loop L(s) = G_series * H
L = G_series * H;
[gm, pm, wcg, wcp] = margin(L);

fprintf('Gain Margin (GM): %.2f (%.2f dB) at %.2f rad/s\n', gm, 20*log10(gm), wcg);
fprintf('Phase Margin (PM): %.2f deg at %.2f rad/s\n\n', pm, wcp);

%% 4. Plot Bode Diagram with Stability Margins Marked
figure('Name', 'Bode Plot & Stability Margins');
margin(L);
grid on;
title('Open-Loop Bode Plot with Gain & Phase Margins');