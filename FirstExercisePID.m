clear; clc; 
s=tf('s');
K = 100;

Gm = 10/(0.5*s + 1);
Gp = 1/(0.1*s + 1);

T = feedback(K*Gm*Gp, 1);
p = pole(T);

disp('Polos del sistema cerrado:')
disp(p)

%% ===============================
% Inciso b: polos
% ===============================

figure;
pzmap(T);
grid on;
title('Inciso b: Polos del sistema cerrado con K = 100');

%% ===============================
% Inciso b: respuesta al escalón
% ===============================

figure;
step(T, 1.2);
grid on;
title('Inciso b: Respuesta al escalón con K = 100');
xlabel('Tiempo [s]');
ylabel('\omega_m(t)');

%% ===============================
% Inciso c: región aceptable
% ===============================

Ts = 0.1;
Mp = 0.05;

sigma_min = 4.6/Ts;

zeta_min = -log(Mp)/sqrt(pi^2 + log(Mp)^2);

m = sqrt(1 - zeta_min^2)/zeta_min;

x = linspace(-250, 0, 1000);

y1 =  m*(-x);
y2 = -m*(-x);

figure;
hold on; grid on;

% Ejes
xline(0,'k');
yline(0,'k');

% Límite por tiempo de establecimiento
xline(-sigma_min,'r--','LineWidth',1.5);

% Límites por sobreimpulso
plot(x, y1,'b--','LineWidth',1.5);
plot(x, y2,'b--','LineWidth',1.5);

% Polos reales del sistema con K=100
plot(real(p), imag(p),'rx','MarkerSize',12,'LineWidth',2);

axis([-250 20 -250 250]);

xlabel('Parte real');
ylabel('Parte imaginaria');
title('Inciso c: Región aceptable de polos');

legend('Eje imaginario', ...
       'Eje real', ...
       'Re(s) = -46', ...
       '\zeta = 0.69', ...
       '\zeta = 0.69', ...
       'Polos con K = 100', ...
       'Location','best');