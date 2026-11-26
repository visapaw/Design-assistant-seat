clear; clc; close all;

%% PART 1: PARAMETER DEFINITION
g = 9.81;           % Gravitational acceleration (m/s^2)
M = 4.4;              % Seat mass (kg)
m = 50;             % Pregnant woman's mass (kg)
L = 0.40;           % Seat length (m)
% Cu = 10;            % Additional force constant (N)เวลาลุก
Cd = 20;            % Additional force constant (N)เวลานั่ง
theta = 0:0.1:85;   % human angle (degree)
h=0.08;                  % Thickness of the seat (m)
Ls=0.40;             %ระยะติดgas spring จากจุดหมุน (m)

%% PART 2: TORQUE CALCULATION
% Case 1: Seat moving upward
%tau_up = (M*g*cosd(theta))*(L/2) ...
%       + (m*g + Cu)*(L/2).*cosd(theta + 5);

% Case 2: Seat moving downward
tau_down = (M*g*cosd(theta))*(L/2) ...
         + (m*g - Cd)*(L/2).*cosd(theta + 5);

%% Part 3: GAS SPRING CALCULATION

% Gas spring length at different seat angles
gs_length = sqrt((Ls-(L/2).*cosd(theta)).^2 + ...
                 ((L/2).*sind(theta)+h).^2);

gs_length_min = gs_length(1);
gs_length_max = sqrt((Ls-(L/2*cosd(60)))^2 + ...
                     ((L/2*sind(60)+h)^2));

fprintf('Gas spring length min = %.4f m\n',gs_length_min);
fprintf('Gas spring length at 60 deg = %.4f m\n',gs_length_max);
gs_angle = atan((sind(theta)+((2*h)/L))./((2*(Ls/L))-cosd(theta)));
idx = find(theta == 60);
gs_angle_60 = gs_angle(idx);
T_60 = tau_down(idx);
F_dtSheet = T_60/(1.2*sin(gs_angle_60+deg2rad(60))*L);
fprintf('Torque at 60 degree = %.2f Nm\n', T_60);
fprintf('Need Gas spring = %.2f N each\n', F_dtSheet);

%{
สำหรับsim gas spring ที่ใช้จริง
gs_length_ext=0.4;  %ระยะขยายสุด
gs_length_comp=0.2; %ระยะหดสุด
F_use=100;          %แรงของโช็คที่ใช้ตามdata sheet

F3 = 1.2*F_use;             % Force at fully extended position (N)
K = 1.3;              % Force progression ratio
F4 = K*F3;            % Force at fully compressed position (N)

%Calculate compression distance from geometry
gs_compression = gs_length_ext - gs_length;  % m

% Total compression stroke based on geometry
gs_stroke = gs_length_ext - gs_length_comp;    % m

% Compression ratio (0 = fully extended, 1 = fully compressed)
compression_ratio = gs_compression/gs_stroke;

% Gas spring force during compression
F_gs = F3 + (F4-F3).*compression_ratio;

% Torque from gas spring
T_gs = F_gs.*sin(gs_angle+deg2rad(theta))*L;
%}

%% PART 4: PLOT GAS SPRING TORQUE VS SEAT ANGLE
%{
Plot graph
figure;

plot(theta, T_gs, 'b-', 'LineWidth', 2);
hold on;

plot(theta, tau_down, 'r-', 'LineWidth', 2);

yline(0, 'k--', 'LineWidth', 1);

xlabel('Seat Angle, \theta (degree)');
ylabel('Torque, \tau (N.m)');

title('Seat Torque vs Seat Angle');

legend('Torque from gas spring', 'Downward Motion', ...
       'Location', 'best');

grid on;
xlim([0 85]);

hold off;
%}