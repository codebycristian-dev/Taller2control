clear; clc; close all;

s = tf('s');

% Funcion de lazo abierto sin K
L0 = 3*(s+1)/(s^2*(s^2 + 2*s + 3));

figure;
rlocus(L0);
grid on;
title('Lugar de las raices respecto a K');

% Valor maximo teorico de estabilidad
Kmax = 2/3;

fprintf('Kmax estable = %.6f\n', Kmax);

% Valor de K para los incisos restantes
K = 0.5;

% Polinomio caracteristico:
% s^4 + 2s^3 + 3s^2 + 3Ks + 3K
coef = [1 2 3 3*K 3*K];

poles_K = roots(coef);

disp('Polos de lazo cerrado para K = 0.5:');
disp(poles_K);

% Denominador comun del sistema
D = s^2*(s^2 + 2*s + 3) + 3*K*(s+1);

% Transferencias
Tr  = minreal((3*K)/D);      % Y/R
Tw1 = minreal((3*s^2)/D);    % Y/W1
Tw2 = minreal(3/D);          % Y/W2

disp('Funcion Y/R:');
Tr

disp('Funcion Y/W1:');
Tw1

disp('Funcion Y/W2:');
Tw2

% Valores finales ante entradas constantes unitarias
y_r_step  = dcgain(Tr);
y_w1_step = dcgain(Tw1);
y_w2_step = dcgain(Tw2);

fprintf('Valor final de y ante escalon en r = %.6f\n', y_r_step);
fprintf('Error e = r - y ante escalon en r = %.6f\n', 1 - y_r_step);

fprintf('Valor final de y ante perturbacion constante w1 = %.6f\n', y_w1_step);
fprintf('Valor final de y ante perturbacion constante w2 = %.6f\n', y_w2_step);

% Marcar polos para K = 0.5 sobre el lugar de raices
figure;
rlocus(L0);
grid on;
hold on;
plot(real(poles_K), imag(poles_K), 'rx', 'MarkerSize', 10, 'LineWidth', 2);
title('Lugar de raices y polos para K = 0.5');
legend('Lugar de raices', 'Polos para K = 0.5');