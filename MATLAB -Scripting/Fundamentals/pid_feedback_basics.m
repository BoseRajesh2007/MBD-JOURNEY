
clear; clc; close all;

%% 1. Define the Plant Transfer Function: G(s) = 1 / (s^2 + 4s + 4)
G = tf(1, [1 4 4]);
fprintf('Plant Order: %d\n', order(G));

%% 2. Define Controllers (Kp, Ki, Kd)
Kp = 10;
Ki = 15;
Kd = 3;

C_p   = pid(Kp, 0, 0);      % Proportional only
C_pi  = pid(Kp, Ki, 0);     % Proportional + Integral
C_pid = pid(Kp, Ki, Kd);    % Proportional + Integral + Derivative

%% 3. Build Closed-Loop Systems (Unity Negative Feedback: H(s) = 1)
T_open = G;                          % Open-loop (no feedback, no controller)
T_p    = feedback(C_p * G, 1);       % Closed-loop with P controller
T_pi   = feedback(C_pi * G, 1);      % Closed-loop with PI controller
T_pid  = feedback(C_pid * G, 1);     % Closed-loop with PID controller

%% 4. Compare Step Responses
figure('Name', 'Open-Loop vs P, PI, PID Control');
step(T_open, T_p, T_pi, T_pid);
grid on;
legend('Open-Loop', 'P Control', 'PI Control', 'PID Control', 'Location', 'southeast');
title('Step Response Comparison');

%% 5. Print Key Metrics for PID Closed-Loop
disp('PID Closed-Loop Step Metrics:');
disp(stepinfo(T_pid));