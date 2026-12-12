clc; clear; close all;

% Tekli Kondansatorler (C1 ve C2) - Nominal 47.000 uF, R = 1 kohm
c_nom = 47.000;
c1_est = 45.991;
c2_est = 45.433;

tau1 = c1_est; % ms (R = 1 kohm -> tau_ms == C_uF)
tau2 = c2_est; % ms

soh1 = (c1_est / c_nom) * 100;
soh2 = (c2_est / c_nom) * 100;

fprintf('Tekli C1 -> tau: %.3f ms | C_est: %.3f uF | SoH: %.2f %%\n', tau1, c1_est, soh1);
fprintf('Tekli C2 -> tau: %.3f ms | C_est: %.3f uF | SoH: %.2f %%\n', tau2, c2_est, soh2);
fprintf('------------------------------------------------------\n');
fprintf('Teorik Seri ((C1*C2)/(C1+C2)) : %.3f uF\n', (c1_est * c2_est) / (c1_est + c2_est));
fprintf('Teorik Paralel (C1+C2)         : %.3f uF\n', c1_est + c2_est);

% Figure 1: Tekli C1 ve Tekli C2 Sarj Egrileri
figure(1);
t_ms = linspace(0, 260, 200); % 0 - 260 ms (~5.6 * tau)
v_inf = 1020; % ADC (0-1023)

v1 = v_inf * (1 - exp(-t_ms / tau1));
v2 = v_inf * (1 - exp(-t_ms / tau2));
v_nom = v_inf * (1 - exp(-t_ms / c_nom));

plot(t_ms, v1, 'b-', 'LineWidth', 2); hold on;
plot(t_ms, v2, 'g-', 'LineWidth', 2);
plot(t_ms, v_nom, 'r--', 'LineWidth', 1.5);
grid on;
xlabel('Zaman (ms)');
ylabel('ADC Degeri (0-1023)');
title('Tekli Kondansatorler (C1 ve C2) - Sarj Egrileri');
legend('Tekli C1 (45.991 uF)', 'Tekli C2 (45.433 uF)', 'Nominal (47.000 uF)', 'Location', 'southeast');

% Figure 2: Tekli C1 ve C2 Siga / SoH Karsilastirmasi
figure(2);
bar([c_nom, c1_est, c2_est]);
set(gca, 'XTickLabel', {'Nominal (47 uF)', 'Tekli C1', 'Tekli C2'});
grid on;
ylabel('Siga (uF)');
title('Tekli C1 ve C2 Olculen Siga Degerleri');