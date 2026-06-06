%% EE111 Lab 4 - Problem 1
% x[n] = a^n * u[n], |a| < 1
% DTFT: X(e^jw) = 1 / (1 - a*e^(-jw))

clear; clc; close all;

%% Frequency axis
N  = 1024;                          % number of frequency points
w  = linspace(-pi, pi, N);          % omega from -pi to pi

% Values of a to explore
a_vals = [0.9, 0.5, 0.1, -0.5, -0.9];
colors = lines(length(a_vals));

%% --- Part (a): |X(e^jw)| vs omega ---
figure('Name','Problem 1 - Parts (a) & (b)','NumberTitle','off', ...
       'Position',[100 100 1000 700]);

subplot(2,1,1);
hold on;
legend_entries = cell(1, length(a_vals));

for k = 1:length(a_vals)
    a = a_vals(k);
    % X(e^jw) = 1 / (1 - a*e^(-jw))
    X = 1 ./ (1 - a*exp(-1j*w));
    plot(w, abs(X), 'Color', colors(k,:), 'LineWidth', 1.8);
    legend_entries{k} = sprintf('a = %.1f', a);
end

hold off;
xlabel('\omega (rad)', 'FontSize', 12);
ylabel('|X(e^{j\omega})|', 'FontSize', 12);
title('Part (a): Magnitude Spectrum |X(e^{j\omega})|', 'FontSize', 13);
legend(legend_entries, 'Location', 'best', 'FontSize', 10);
xlim([-pi pi]);
xticks([-pi, -pi/2, 0, pi/2, pi]);
xticklabels({'-\pi', '-\pi/2', '0', '\pi/2', '\pi'});
grid on;

%% --- Part (b): 20*log10|X(e^jw)| vs omega ---
subplot(2,1,2);
hold on;

for k = 1:length(a_vals)
    a = a_vals(k);
    X = 1 ./ (1 - a*exp(-1j*w));
    plot(w, 20*log10(abs(X)), 'Color', colors(k,:), 'LineWidth', 1.8);
end

hold off;
xlabel('\omega (rad)', 'FontSize', 12);
ylabel('20 log_{10}|X(e^{j\omega})| (dB)', 'FontSize', 12);
title('Part (b): Energy Spectrum in dB', 'FontSize', 13);
legend(legend_entries, 'Location', 'best', 'FontSize', 10);
xlim([-pi pi]);
xticks([-pi, -pi/2, 0, pi/2, pi]);
xticklabels({'-\pi', '-\pi/2', '0', '\pi/2', '\pi'});
grid on;

%% --- Parts (c) & (d): Individual plots to highlight low/high frequency ---
figure('Name','Problem 1 - Parts (c) & (d)','NumberTitle','off', ...
       'Position',[150 150 1000 700]);

% Part (c): Low-frequency concentration — a close to +1
subplot(2,2,1);
a_low = [0.7, 0.9, 0.99];
hold on;
for k = 1:length(a_low)
    a = a_low(k);
    X = 1 ./ (1 - a*exp(-1j*w));
    plot(w, abs(X), 'LineWidth', 1.8);
end
hold off;
xlabel('\omega (rad)', 'FontSize', 11);
ylabel('|X(e^{j\omega})|', 'FontSize', 11);
title('Part (c): Lowpass — a \rightarrow +1', 'FontSize', 12);
legend({'a = 0.7','a = 0.9','a = 0.99'}, 'Location','best', 'FontSize', 9);
xlim([-pi pi]);
xticks([-pi, -pi/2, 0, pi/2, pi]);
xticklabels({'-\pi', '-\pi/2', '0', '\pi/2', '\pi'});
grid on;

subplot(2,2,2);
hold on;
for k = 1:length(a_low)
    a = a_low(k);
    X = 1 ./ (1 - a*exp(-1j*w));
    plot(w, 20*log10(abs(X)), 'LineWidth', 1.8);
end
hold off;
xlabel('\omega (rad)', 'FontSize', 11);
ylabel('dB', 'FontSize', 11);
title('Part (c): Lowpass dB — a \rightarrow +1', 'FontSize', 12);
legend({'a = 0.7','a = 0.9','a = 0.99'}, 'Location','best', 'FontSize', 9);
xlim([-pi pi]);
xticks([-pi, -pi/2, 0, pi/2, pi]);
xticklabels({'-\pi', '-\pi/2', '0', '\pi/2', '\pi'});
grid on;

% Part (d): High-frequency concentration — a close to -1
a_high = [-0.7, -0.9, -0.99];
subplot(2,2,3);
hold on;
for k = 1:length(a_high)
    a = a_high(k);
    X = 1 ./ (1 - a*exp(-1j*w));
    plot(w, abs(X), 'LineWidth', 1.8);
end
hold off;
xlabel('\omega (rad)', 'FontSize', 11);
ylabel('|X(e^{j\omega})|', 'FontSize', 11);
title('Part (d): Highpass — a \rightarrow -1', 'FontSize', 12);
legend({'a = -0.7','a = -0.9','a = -0.99'}, 'Location','best', 'FontSize', 9);
xlim([-pi pi]);
xticks([-pi, -pi/2, 0, pi/2, pi]);
xticklabels({'-\pi', '-\pi/2', '0', '\pi/2', '\pi'});
grid on;

subplot(2,2,4);
hold on;
for k = 1:length(a_high)
    a = a_high(k);
    X = 1 ./ (1 - a*exp(-1j*w));
    plot(w, 20*log10(abs(X)), 'LineWidth', 1.8);
end
hold off;
xlabel('\omega (rad)', 'FontSize', 11);
ylabel('dB', 'FontSize', 11);
title('Part (d): Highpass dB — a \rightarrow -1', 'FontSize', 12);
legend({'a = -0.7','a = -0.9','a = -0.99'}, 'Location','best', 'FontSize', 9);
xlim([-pi pi]);
xticks([-pi, -pi/2, 0, pi/2, pi]);
xticklabels({'-\pi', '-\pi/2', '0', '\pi/2', '\pi'});
grid on;

sgtitle('Problem 1 — Effect of a on Spectrum Shape', 'FontSize', 14);

%% Print discussion to command window
fprintf('\n=== Problem 1 Discussion ===\n\n');
fprintf('(a) |X(e^jw)| vs omega:\n');
fprintf('  - For 0 < a < 1: spectrum peaks at w=0, rolls off toward |w|=pi (lowpass).\n');
fprintf('  - For -1 < a < 0: spectrum peaks at |w|=pi, rolls off toward w=0 (highpass).\n');
fprintf('  - As |a| -> 1: the peak becomes sharper and taller (pole approaches unit circle).\n');
fprintf('  - As |a| -> 0: spectrum flattens toward 1 (nearly white).\n\n');
fprintf('(b) dB spectrum:\n');
fprintf('  - Reveals dynamic range clearly. Large |a| -> large dB variation.\n');
fprintf('  - Small |a| -> nearly flat dB spectrum.\n\n');
fprintf('(c) Low-frequency energy: choose a close to +1 (e.g., a = 0.9).\n');
fprintf('    The z-transform pole at z=+a approaches z=+1 (w=0), boosting low freqs.\n\n');
fprintf('(d) High-frequency energy: choose a close to -1 (e.g., a = -0.9).\n');
fprintf('    The pole at z=a approaches z=-1 (w=pi), boosting high freqs.\n');