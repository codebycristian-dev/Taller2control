clc;
clear;
close all;

s = tf('s');

% Valor especial de a
a_star = 25281/8120;

% Valor especial de K
K_star = 1015/8;

% Funcion de transferencia L(s)
L = (s + a_star)/(s*(s + 1)*(s^2 + 8*s + 52));

% Mostrar valores
disp('Valor especial de a:')
disp(a_star)

disp('Valor especial de K:')
disp(K_star)

% Sistema en lazo cerrado con realimentacion unitaria
T = feedback(K_star*L, 1);

disp('Polos de lazo cerrado para K = K_star:')
pole(T)

% Abrir Control System Designer
controlSystemDesigner(L)