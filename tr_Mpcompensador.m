clc;
clear;
close all;

s = tf('s');

% Planta
G = (s + 7)/(s*(s + 9)*(s + 5));

% Parametros del compensador lag
K = 19.24;
z = -0.03490;
p = -0.01045;

% Compensador en la forma del enunciado
Dc = K*(s - z)/(s - p);

% Lazo abierto
L = Dc*G;

% Lazo cerrado con realimentacion unitaria
T = feedback(L, 1);

disp('Compensador Dc(s):')
Dc

disp('Polos de lazo cerrado:')
pole(T)

% Constante de velocidad
Kv = dcgain(s*L);

disp('Constante Kv:')
disp(Kv)

disp('Error estacionario para entrada rampa:')
ess_rampa = 1/Kv;
disp(ess_rampa)

% Lugar de las raices sin incluir K
L0 = ((s - z)/(s - p))*G;

figure;
rlocus(L0)
grid on;
hold on;

% Polos deseados aproximados
sd1 = -2.916 + 1j*2.811;
sd2 = -2.916 - 1j*2.811;

plot(real(sd1), imag(sd1), 'ro', 'MarkerSize', 10, 'LineWidth', 2)
plot(real(sd2), imag(sd2), 'ro', 'MarkerSize', 10, 'LineWidth', 2)

title('Lugar de raíces con compensador lag')
xlabel('Eje real')
ylabel('Eje imaginario')

text(real(sd1), imag(sd1), '  Polo deseado')
text(real(sd2), imag(sd2), '  Polo deseado')

% Respuesta al escalon
figure;
step(T)
grid on;
title('Respuesta al escalón del sistema compensado')

% Informacion de la respuesta
info = stepinfo(T);
disp('Informacion de la respuesta al escalon:')
disp(info)