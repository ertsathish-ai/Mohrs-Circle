%% VM Mechanical Engineering Virtual Laboratory - Mohr's Circle
% Plane-stress transformation, Mohr's Circle, principal stresses and
% maximum in-plane shear stress.
% Units: MPa and degrees. Tension is positive.
% Sign convention: point A = (sigma_x, tau_xy), point B = (sigma_y, -tau_xy).
clear; clc; close all;

%% USER INPUTS
sigma_x = 80;       % Normal stress on x-plane (MPa)
sigma_y = 20;       % Normal stress on y-plane (MPa)
tau_xy  = 30;       % Positive shear stress (MPa)
theta_deg = 25;     % Counter-clockwise rotation of the physical element (deg)

%% VALIDATION
if any(~isfinite([sigma_x sigma_y tau_xy theta_deg]))
    error('All input values must be finite numeric values.');
end

%% MOHR'S CIRCLE GEOMETRY
C = (sigma_x + sigma_y)/2;
R = sqrt(((sigma_x - sigma_y)/2)^2 + tau_xy^2);
sigma_1 = C + R;
sigma_2 = C - R;
theta_p = 0.5 * atan2d(2*tau_xy, sigma_x - sigma_y);
theta_s = theta_p + 45;

%% STRESS TRANSFORMATION AT THE SELECTED ANGLE
theta = deg2rad(theta_deg);
sigma_theta = C + ((sigma_x - sigma_y)/2)*cos(2*theta) ...
                + tau_xy*sin(2*theta);
tau_theta = -((sigma_x - sigma_y)/2)*sin(2*theta) ...
             + tau_xy*cos(2*theta);

%% DISPLAY RESULTS
fprintf('\n===== MOHR''S CIRCLE RESULTS =====\n');
fprintf('Centre, C                 = %10.4f MPa\n', C);
fprintf('Radius, R                 = %10.4f MPa\n', R);
fprintf('Principal stress sigma_1  = %10.4f MPa\n', sigma_1);
fprintf('Principal stress sigma_2  = %10.4f MPa\n', sigma_2);
fprintf('Maximum in-plane shear    = %10.4f MPa\n', R);
fprintf('Principal plane angle     = %10.4f deg\n', theta_p);
fprintf('Second principal plane    = %10.4f deg\n', theta_p + 90);
fprintf('Maximum shear plane       = %10.4f deg\n', theta_s);
fprintf('Normal stress at max shear= %10.4f MPa\n', C);
fprintf('\nAt theta = %.4f deg:\n', theta_deg);
fprintf('Transformed sigma_theta   = %10.4f MPa\n', sigma_theta);
fprintf('Transformed tau_theta     = %10.4f MPa\n', tau_theta);

%% PLOT MOHR'S CIRCLE
phi = linspace(0, 2*pi, 500);
sigma_circle = C + R*cos(phi);
tau_circle = R*sin(phi);

figure('Color','w','Name','Mohr''s Circle');
plot(sigma_circle, tau_circle, 'b-', 'LineWidth', 2); hold on;
plot([sigma_x sigma_y], [tau_xy -tau_xy], 'ko', ...
    'MarkerFaceColor',[0.1 0.4 0.8], 'MarkerSize',8);
plot(C, 0, 'ks', 'MarkerFaceColor','k', 'MarkerSize',7);
plot([sigma_2 sigma_1], [0 0], 'ro', ...
    'MarkerFaceColor','r', 'MarkerSize',7);
plot(sigma_theta, tau_theta, 'md', ...
    'MarkerFaceColor','m', 'MarkerSize',8);
yline(0,'k-'); xline(0,'k:');
grid on; axis equal;
xlabel('Normal stress, \sigma (MPa)');
ylabel('Shear stress, \tau (MPa)');
title('Mohr''s Circle for Plane Stress');
legend('Mohr''s Circle','A and B','Centre C','Principal stresses', ...
       'Transformed stress point P','Location','best');
text(sigma_x,tau_xy,'  A');
text(sigma_y,-tau_xy,'  B');
text(C,0,'  C');
text(sigma_1,0,'  \sigma_1');
text(sigma_2,0,'  \sigma_2');
text(sigma_theta,tau_theta,'  P');

%% OPTIONAL: STRESS TRANSFORMATION CURVES
angle = linspace(0,180,361);
ang = deg2rad(angle);
sigma_rot = C + ((sigma_x-sigma_y)/2).*cos(2*ang) ...
              + tau_xy.*sin(2*ang);
tau_rot = -((sigma_x-sigma_y)/2).*sin(2*ang) ...
            + tau_xy.*cos(2*ang);

figure('Color','w','Name','Stress transformation');
subplot(2,1,1);
plot(angle,sigma_rot,'LineWidth',1.8); grid on;
xlabel('Element rotation, \theta (degrees)');
ylabel('\sigma_\theta (MPa)');
title('Normal stress transformation');
subplot(2,1,2);
plot(angle,tau_rot,'LineWidth',1.8); grid on;
xlabel('Element rotation, \theta (degrees)');
ylabel('\tau_\theta (MPa)');
title('Shear stress transformation');
