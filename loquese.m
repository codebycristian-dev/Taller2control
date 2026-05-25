clc; clear;
s = tf('s');
G = (3*(s+1)) / (s^2*(s^2 + 2*s + 3));

% Obtener los ceros y polos directamente
mis_ceros = zero(G);
mis_polos = pole(G);