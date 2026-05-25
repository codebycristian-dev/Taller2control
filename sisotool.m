clc;
clear;
close all;

s = tf('s');

% Valores encontrados analíticamente
a_star = 25281/8120;
K_star = 1015/8;

% Funcion L(s)
L = (s + a_star)/(s*(s + 1)*(s^2 + 8*s + 52));

% Abrir sisotool
sisotool(L)

% Verificar polos de lazo cerrado para K = K_star
T = feedback(K_star*L, 1);

disp('Valor de a:')
disp(a_star)

disp('Valor de K:')
disp(K_star)

disp('Polos de lazo cerrado:')
pole(T)