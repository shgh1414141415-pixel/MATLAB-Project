s = tf('s');

G1 = 1/(s + 1);

G2 = 1/(s + 5);

figure;
step(G1, G2);
grid on;

legend('Pole = -1', 'Pole = -5');
title('Effect of Pole Location on System Speed');
xlabel('Time (seconds)');
ylabel('Output');


