clc;
clear;
close all;

s = tf('s');

L = ((s + 1)^2 + 1)/(s^2*(s + 2)*(s + 3));

figure('Name','Root Locus Caso (e)','NumberTitle','off');
rlocus(L);
grid on;
axis equal;
xlim([-5 2]);
ylim([-5 5]);

title('Root Locus - Caso (e)');
xlabel('Parte real');
ylabel('Parte imaginaria');

disp('Polos del caso (e):');
pole(L)

disp('Ceros del caso (e):');
zero(L)