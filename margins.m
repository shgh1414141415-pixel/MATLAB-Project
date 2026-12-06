% Gain margin and phase margin for G(s) = K / (s(s+1)(s+2))
clc; clear; close all;

K = 1;
G = tf(K, conv([1 0], conv([1 1], [1 2])));

[Gm, Pm, Wcg, Wcp] = margin(G);
GM_dB = 20*log10(Gm);

fprintf('GM = %.3f (%.2f dB) at w = %.3f rad/s\n', Gm, GM_dB, Wcg);
fprintf('PM = %.2f deg at w = %.3f rad/s\n', Pm, Wcp);

figure;
margin(G);
grid on

% Compare several values of K
fprintf('\n--- Different K values ---\n');
for K = [1 2 3]
    G = tf(K, conv([1 0], conv([1 1], [1 2])));
    [Gm, Pm, ~, ~] = margin(G);
    fprintf('K=%g: GM=%.2f (%.2f dB), PM=%.2f deg\n', K, Gm, 20*log10(Gm), Pm);
end
