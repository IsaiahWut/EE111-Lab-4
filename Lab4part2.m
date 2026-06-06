%% EE111 Lab 4 - Problem 2
% x[n] = u[n+M] - u[n-M-1]  (rectangular window of length 2M+1)
% DTFT: X(e^jw) = sin((2M+1)*w/2) / sin(w/2)

clear; clc; close all;

%% Frequency axis
N = 4096;                           % high resolution to capture narrow mainlobes
w = linspace(-pi, pi, N);

%% --- Part (a): Verify DTFT formula ---
% x[n] is nonzero for n = -M, ..., 0, ..., M  (length = 2M+1)
% Direct sum:  X(e^jw) = sum_{n=-M}^{M} e^{-jwn}
%            = e^{jwM} * (1 - e^{-jw(2M+1)}) / (1 - e^{-jw})   [geometric series]
%            = sin((2M+1)*w/2) / sin(w/2)

fprintf('=== Problem 2 Part (a) Verification ===\n\n');
M_test = 5;
n = -M_test : M_test;               % time indices where x[n] = 1

% Method 1: direct DTFT sum
X_direct = zeros(1, N);
for idx = 1:N
    X_direct(idx) = sum(exp(-1j * w(idx) * n));
end

% Method 2: closed-form formula (handle w=0 separately to avoid 0/0)
X_formula = zeros(1, N);
for idx = 1:N
    if abs(w(idx)) < 1e-9
        X_formula(idx) = 2*M_test + 1;
    else
        X_formula(idx) = sin((2*M_test+1)*w(idx)/2) / sin(w(idx)/2);
    end
end

max_err = max(abs(abs(X_direct) - abs(X_formula)));
fprintf('Max error between direct sum and closed-form (M=%d): %.2e\n', M_test, max_err);
fprintf('  -> Formula verified (error is numerical noise only).\n\n');

%% --- Part (b): |X(e^jw)| for various M ---
M_vals = [2, 5, 10, 20];
colors  = lines(length(M_vals));

figure('Name','Problem 2 - Part (b): Magnitude Spectrum','NumberTitle','off', ...
       'Position',[100 100 1100 750]);

legend_entries = cell(1, length(M_vals));

for k = 1:length(M_vals)
    M = M_vals(k);
    L = 2*M + 1;

    % Closed-form DTFT (handle w=0)
    Xmag = abs(sin(L*w/2) ./ sin(w/2));
    Xmag(abs(w) < 1e-9) = L;       % limit as w->0 is L = 2M+1

    subplot(2, 2, k);
    plot(w, Xmag, 'Color', colors(k,:), 'LineWidth', 1.8);
    xlabel('\omega (rad)', 'FontSize', 11);
    ylabel('|X(e^{j\omega})|', 'FontSize', 11);
    title(sprintf('M = %d  (length = %d)', M, L), 'FontSize', 12);
    xlim([-pi pi]);
    ylim([0, L*1.1]);
    xticks([-pi, -pi/2, 0, pi/2, pi]);
    xticklabels({'-\pi', '-\pi/2', '0', '\pi/2', '\pi'});
    grid on;

    legend_entries{k} = sprintf('M = %d, L = %d', M, L);
end

sgtitle('Problem 2 Part (b): |X(e^{j\omega})| — Rectangular Window DTFT', 'FontSize', 14);

%% --- Part (c): Normalized dB spectrum 20*log10(|X|/(2M+1)) ---
figure('Name','Problem 2 - Part (c): Normalized dB Spectrum','NumberTitle','off', ...
       'Position',[150 150 1100 750]);

for k = 1:length(M_vals)
    M = M_vals(k);
    L = 2*M + 1;

    Xmag = abs(sin(L*w/2) ./ sin(w/2));
    Xmag(abs(w) < 1e-9) = L;

    Xdb = 20*log10(Xmag / L);      % normalized by (2M+1)

    % Mainlobe width = 4*pi/L
    mainlobe_w = 4*pi / L;

    subplot(2, 2, k);
    plot(w, Xdb, 'Color', colors(k,:), 'LineWidth', 1.6);
    xlabel('\omega (rad)', 'FontSize', 11);
    ylabel('20 log_{10}(|X|/(2M+1)) dB', 'FontSize', 11);
    title(sprintf('M = %d,  mainlobe width \\approx %.3f rad', M, mainlobe_w), 'FontSize', 11);
    xlim([-pi pi]);
    ylim([-60, 5]);
    xticks([-pi, -pi/2, 0, pi/2, pi]);
    xticklabels({'-\pi', '-\pi/2', '0', '\pi/2', '\pi'});
    grid on;

    % Annotate first sidelobe level
    % First sidelobe peak is near w = 3*pi/L
    w_sl = 3*pi/L;
    [~, idx_sl] = min(abs(w - w_sl));
    sl_level = Xdb(idx_sl);
    hold on;
    plot(w(idx_sl), sl_level, 'rv', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
    text(w(idx_sl)+0.05, sl_level+2, sprintf('%.1f dB', sl_level), ...
         'FontSize', 9, 'Color', 'r');
    hold off;
end

sgtitle('Problem 2 Part (c): Normalized dB Spectrum — Effect of M', 'FontSize', 14);

%% --- Overlay plot: all M on one axes for direct comparison ---
figure('Name','Problem 2 - Overlay Comparison','NumberTitle','off', ...
       'Position',[200 200 900 400]);

subplot(1,2,1);
hold on;
for k = 1:length(M_vals)
    M = M_vals(k);
    L = 2*M + 1;
    Xmag = abs(sin(L*w/2) ./ sin(w/2));
    Xmag(abs(w) < 1e-9) = L;
    plot(w, Xmag/L, 'Color', colors(k,:), 'LineWidth', 1.6, ...
         'DisplayName', sprintf('M=%d', M));
end
hold off;
xlabel('\omega (rad)', 'FontSize', 11);
ylabel('|X| / (2M+1)', 'FontSize', 11);
title('Normalized magnitude', 'FontSize', 12);
legend('Location','best', 'FontSize', 9);
xlim([-pi pi]);
xticks([-pi, -pi/2, 0, pi/2, pi]);
xticklabels({'-\pi', '-\pi/2', '0', '\pi/2', '\pi'});
grid on;

subplot(1,2,2);
hold on;
for k = 1:length(M_vals)
    M = M_vals(k);
    L = 2*M + 1;
    Xmag = abs(sin(L*w/2) ./ sin(w/2));
    Xmag(abs(w) < 1e-9) = L;
    plot(w, 20*log10(Xmag/L), 'Color', colors(k,:), 'LineWidth', 1.6, ...
         'DisplayName', sprintf('M=%d', M));
end
hold off;
xlabel('\omega (rad)', 'FontSize', 11);
ylabel('dB', 'FontSize', 11);
title('Normalized dB (overlay)', 'FontSize', 12);
legend('Location','best', 'FontSize', 9);
xlim([-pi pi]);
ylim([-60, 5]);
xticks([-pi, -pi/2, 0, pi/2, pi]);
xticklabels({'-\pi', '-\pi/2', '0', '\pi/2', '\pi'});
grid on;

sgtitle('Problem 2 — All M Compared', 'FontSize', 13);

%% Print discussion
fprintf('=== Problem 2 Discussion ===\n\n');
fprintf('(b) |X(e^jw)| vs omega:\n');
fprintf('  - Peak value at w=0 equals 2M+1 (all terms add coherently).\n');
fprintf('  - Mainlobe is centered at w=0 with width ~4*pi/(2M+1).\n');
fprintf('  - Sidelobes appear at w = 3pi/L, 5pi/L, ... with decreasing amplitude.\n');
fprintf('  - Larger M -> taller peak, but mainlobe stays the same relative shape.\n\n');
fprintf('(c) Normalized dB spectrum:\n');
fprintf('  - After normalizing by (2M+1), peaks align at 0 dB for all M.\n');
fprintf('  - Larger M -> NARROWER mainlobe (better frequency resolution).\n');
fprintf('  - First sidelobe level stays ~-13 dB regardless of M.\n');
fprintf('    This is a fundamental property of the rectangular window.\n');
fprintf('  - Sidelobe structure repeats more densely as M increases.\n\n');

for k = 1:length(M_vals)
    M = M_vals(k);
    L = 2*M + 1;
    fprintf('  M = %2d:  length = %2d,  mainlobe width = 4*pi/%d = %.4f rad\n', ...
            M, L, L, 4*pi/L);
end