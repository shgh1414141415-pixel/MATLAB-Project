
clc;
clear;
close all;

alpha = 0.1;
beta = 0.02;
gamma = 0.3;
delta = 0.01;

x0 = 40;   
y0 = 9;     

tspan = [0 100];

[t, z] = ode45(@(t,z) [
    alpha*z(1) - beta*z(1)*z(2);
    delta*z(1)*z(2) - gamma*z(2)
], tspan, [x0; y0]);

plot(t, z(:,1), 'b', 'LineWidth', 2);
hold on;
plot(t, z(:,2), 'r', 'LineWidth', 2);

xlabel('Time');
ylabel('Population');
title('Lotka-Volterra Model');
legend('Prey', 'Predator');
grid on;

figure;
plot(z(:,1), z(:,2), 'w', 'LineWidth', 2);
xlabel('Prey Population');
ylabel('Predator Population');
title('Phase Portrait');
grid on;
