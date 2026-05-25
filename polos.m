clc;
clear;
close all;

s = tf('s');

%% Planta del motor
G = 600/(s+60);

%% ==========================================================
% CASO FÍSICAMENTE CORRECTO
% Controlador: va = kp*e + ki*int(e)
% Polos deseados: -60 +- 60j
% ==========================================================

kp = 0.1;
ki = 12;

C = kp + ki/s;

% Transferencia de W a Y
% Ecuación:
% (s+60)Y = 600Va - 1500W
% Va = C(R-Y)
% Para W -> Y, se toma R = 0
%
% Y/W = -1500 / (s+60 + 600C)

Gwy = -1500/(s + 60 + 600*C);

Gwy = minreal(Gwy);

disp('Funcion de transferencia estable Y(s)/W(s):');
Gwy

disp('Polos del sistema estable:');
pole(Gwy)

figure;
step(Gwy);
grid on;
title('Respuesta de Y ante un escalón en W - Sistema estable');
xlabel('Tiempo [s]');
ylabel('Velocidad y(t)');

%% ==========================================================
% CASO LITERAL DEL ENUNCIADO
% Controlador: va = -(kp*e + ki*int(e))
% Polos deseados: 60 +- 60j
% ==========================================================

kp_lit = 0.3;
ki_lit = -12;

C_lit = kp_lit + ki_lit/s;

% Como va = -C(e), la transferencia W -> Y es:
% Y/W = -1500 / (s+60 - 600C)

Gwy_lit = -1500/(s + 60 - 600*C_lit);

Gwy_lit = minreal(Gwy_lit);

disp('Funcion de transferencia literal del enunciado Y(s)/W(s):');
Gwy_lit

disp('Polos del sistema literal:');
pole(Gwy_lit)

figure;
step(Gwy_lit);
grid on;
title('Respuesta de Y ante un escalón en W - Caso literal inestable');
xlabel('Tiempo [s]');
ylabel('Velocidad y(t)');