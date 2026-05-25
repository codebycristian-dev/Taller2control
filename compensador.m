clc;
clear;
close all;

s = tf('s');

% Sistema equivalente despues de la cancelacion
L0 = 1/(s*(s+3));

% Valores de ganancia
Kvec = linspace(0, 20, 500);

% Obtener polos de lazo cerrado para cada K
R = rlocus(L0, Kvec);

% Asegurar orientación correcta
if size(R,2) == length(Kvec)
    R = R.';
end

figure;
plot(real(R), imag(R), 'LineWidth', 1.5)
grid on;
hold on;

% Polos abiertos
plot(0, 0, 'kx', 'MarkerSize', 10, 'LineWidth', 2)
plot(-3, 0, 'kx', 'MarkerSize', 10, 'LineWidth', 2)

% Polos deseados
plot(-1.5, 1.5, 'ro', 'MarkerSize', 10, 'LineWidth', 2)
plot(-1.5, -1.5, 'ro', 'MarkerSize', 10, 'LineWidth', 2)

% Polos para K = 4.5
K = 4.5;
T = feedback(K*L0, 1);
p = pole(T);

plot(real(p), imag(p), 'bs', 'MarkerSize', 8, 'LineWidth', 2)

title('Visualización de las ramas del lugar de raíces')
xlabel('Eje real')
ylabel('Eje imaginario')
xlim([-4 1])
ylim([-4 4])