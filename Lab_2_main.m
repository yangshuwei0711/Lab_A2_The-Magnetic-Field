clc; clear;
%% 大線圈 (放大1000倍)
N_l = 10;
R_l = 20/1e2;
epsilon_xp_l = 110/1e6/2;
epsilon_yp_l = 162/1e6/2;
epsilon_zp_l = 120/1e6/2;
t_x_l = 4.06;
t_y_l = 4.04;
t_z_l = 4;
omega_x_l = 8*pi/t_x_l;
omega_y_l = 8*pi/t_y_l;
omega_z_l = 8*pi/t_z_l;

% 磁場
B_E_l = sqrt(((epsilon_xp_l/omega_x_l)^2 + (epsilon_yp_l/omega_y_l)^2 + (epsilon_zp_l/omega_z_l)^2)...
    /(2 * N_l^2 * (pi * R_l^2)^2));
% 磁傾角
psi_l = asin(sqrt(((epsilon_xp_l/omega_x_l)^2 + (epsilon_yp_l/omega_y_l)^2 - (epsilon_zp_l/omega_z_l)^2) ... 
    /((epsilon_xp_l/omega_x_l)^2 + (epsilon_yp_l/omega_y_l)^2 + (epsilon_zp_l/omega_z_l)^2)));
psi_deg_l = psi_l*180/pi; % deg

%% 小線圈 (放大10000倍)
N_s = 10;
R_s = 10/1e2;
epsilon_xp_s = 288/1e7/2;
epsilon_yp_s = 404/1e7/2;
epsilon_zp_s = 284/1e7/2;
t_x_s = 4.08;
t_y_s = 4.12;
t_z_s = 4.18;
omega_x_s = 8*pi/t_x_s;
omega_y_s = 8*pi/t_y_s;
omega_z_s = 8*pi/t_z_s;

% 磁場
B_E_s = sqrt(((epsilon_xp_s/omega_x_s)^2 + (epsilon_yp_s/omega_y_s)^2 + (epsilon_zp_s/omega_z_s)^2)...
    /(2 * N_s^2 * (pi * R_s^2)^2));
% 磁傾角
psi_s = asin(sqrt(((epsilon_xp_s/omega_x_s)^2 + (epsilon_yp_s/omega_y_s)^2 - (epsilon_zp_s/omega_z_s)^2) ... 
    /((epsilon_xp_s/omega_x_s)^2 + (epsilon_yp_s/omega_y_s)^2 + (epsilon_zp_s/omega_z_s)^2)));
psi_deg_s = psi_s*180/pi; % deg

%% 實際值
B_E = 4.56578*1e-5;
psi = 37.3187; %deg
%% 實驗值 (平均)
meanB = (B_E_l + B_E_s)/2;
meanpsi = (psi_deg_l + psi_deg_s)/2;
%% 誤差
errorB = abs(meanB - B_E)/B_E*100;
errorpsi = abs(meanpsi - psi)/psi*100;

fprintf('--------------------------------\n');
fprintf('實際磁場      = %.4f * 1e-5 (T)\n', B_E * 1e5);
fprintf('實際磁傾角    = %.4f (deg)\n', psi);
fprintf('--------------------------------\n');
fprintf('實驗磁場      = %.4f * 1e-5 (T)\n', meanB * 1e5);
fprintf('實驗磁傾角    = %.4f (deg)\n', meanpsi);
fprintf('--------------------------------\n');
fprintf('磁場   Error = %.4f%%\n', errorB);
fprintf('磁傾角 Error  = %.4f%%\n', errorpsi);
fprintf('--------------------------------\n');