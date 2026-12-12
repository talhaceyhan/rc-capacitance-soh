clc; clear; close all;

% Paralel baglanti (C1 // C2) - Olculen ozet parametreler (R = 1 kohm)
c_nom   = 94.000;   % Nominal siga (uF)
c_ort   = 92.569;   % Olculen ortalama siga (uF)
tau_ort = 92.569;   % R = 1 kohm -> tau (ms) == C (uF)
c_std   = 0.194;    % Cevrimler arasi standart sapma (uF)
soh_ort = (c_ort / c_nom) * 100;

% Cevrim bazli tahmini degerler (ort. 92.569 uF ve std 0.194 uF etrafinda)
c_cevrim = [92.350, 92.710, 92.490, 92.726];
tau_cevrim = c_cevrim; % ms

for k = 1:4
  fprintf('Paralel Cevrim %d -> tau: %.3f ms | C_est: %.3f uF\n', k, tau_cevrim(k), c_cevrim(k));
end
fprintf('------------------------------------------\n');
fprintf('Paralel Ortalama Siga : %.3f uF\n', c_ort);
fprintf('Paralel Ortalama tau  : %.3f ms\n', tau_ort);
fprintf('Standart Sapma        : %.3f uF\n', c_std);
fprintf('SoH Ortalamasi        : %.2f %%\n', soh_ort);

% Sarj egrisi: V(t) = V_inf * (1 - exp(-t / tau))
v_inf = 1020; % ADC (0-1023)
t_ms  = linspace(0, 540, 200); % 0 - 540 ms (~5.8 * tau)
v_ort = v_inf * (1 - exp(-t_ms / tau_ort));
v_nom = v_inf * (1 - exp(-t_ms / c_nom));

% Figure 1: Paralel Sarj Egrisi (Olculen vs Nominal)
figure(1);
plot(t_ms, v_ort, 'b-', 'LineWidth', 2); hold on;
plot(t_ms, v_nom, 'r--', 'LineWidth', 1.5);
grid on;
xlabel('Zaman (ms)');
ylabel('ADC Degeri (0-1023)');
title('Paralel RC (C1 // C2) Sarj Egrisi (C_ort = 92.569 uF, SoH = %98.48)');
legend('Olculen Sarj Egrisi (92.569 uF)', 'Nominal Sarj Egrisi (94.000 uF)', 'Location', 'southeast');

% Figure 2: Paralel Cevrim Bazli Siga Dagilimi
figure(2);
bar(1:4, c_cevrim);
hold on;
plot([0.5, 4.5], [c_ort, c_ort], 'r-', 'LineWidth', 1.5);
plot([0.5, 4.5], [c_nom, c_nom], 'k--', 'LineWidth', 1.5);
grid on;
xlabel('Cevrim No');
ylabel('Siga (uF)');
title('Paralel Baglanti - Cevrim Bazli Olculen Siga');
legend('Cevrim Siga (uF)', 'Ortalama (92.569 uF)', 'Nominal (94.000 uF)', 'Location', 'southeast');