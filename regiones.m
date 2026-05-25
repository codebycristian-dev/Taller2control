clear; clc; close all;

s = tf('s');

Gm = 10/(0.5*s + 1);
Gp = 1/(0.1*s + 1);

G = Gm*Gp;
controlSystemDesigner(G)