clc;
clear;
close all;

% ------------------------------------------------------------
% TAREA - LABORATORIO
% Ecuación de Van der Pol:
% x'' - mu(1 - x^2)x' + x = 0
%
% Sistema equivalente:
% x' = v
% v' = mu(1 - x^2)v - x
% ------------------------------------------------------------

% Parámetros
mu = 1.5;
h = 0.05;
t0 = 0;
tf = 20;

% Vector de tiempo
t = t0:h:tf;
N = length(t);

% Inicialización
x = zeros(1, N);
v = zeros(1, N);

% Condiciones iniciales
x(1) = 2.0;
v(1) = 0.0;

% Función del sistema
f = @(t, y) [ ...
    y(2); ...
    mu*(1 - y(1)^2)*y(2) - y(1) ...
];

% Método RK4
for i = 1:N-1
    
    y = [x(i); v(i)];
    
    k1 = f(t(i), y);
    k2 = f(t(i) + h/2, y + (h/2)*k1);
    k3 = f(t(i) + h/2, y + (h/2)*k2);
    k4 = f(t(i) + h, y + h*k3);
    
    y_next = y + (h/6)*(k1 + 2*k2 + 2*k3 + k4);
    
    x(i+1) = y_next(1);
    v(i+1) = y_next(2);
end

% ------------------------------------------------------------
% Tabla de datos: primeras 10 iteraciones y estado final
% ------------------------------------------------------------

fprintf('PRIMERAS 10 ITERACIONES\n');
fprintf('Iteracion\tTiempo(s)\t x(t)\t\t v(t)\n');

for i = 1:11
    fprintf('%d\t\t %.2f\t\t %.6f\t %.6f\n', i-1, t(i), x(i), v(i));
end

fprintf('\nESTADO FINAL\n');
fprintf('Tiempo final: %.2f s\n', t(end));
fprintf('x(20) = %.6f\n', x(end));
fprintf('v(20) = %.6f\n', v(end));

% ------------------------------------------------------------
% Gráfica 1: Evolución temporal de x(t) y v(t)
% ------------------------------------------------------------

figure;
plot(t, x, 'LineWidth', 1.5);
hold on;
plot(t, v, 'LineWidth', 1.5);
grid on;
xlabel('Tiempo t (s)');
ylabel('Respuesta');
title('Evolución temporal de x(t) y v(t)');
legend('Desplazamiento x(t)', 'Velocidad v(t)', 'Location', 'best');

% ------------------------------------------------------------
% Gráfica 2: Diagrama de fases x vs v
% ------------------------------------------------------------

figure;
plot(x, v, 'LineWidth', 1.5);
grid on;
xlabel('Desplazamiento x(t)');
ylabel('Velocidad v(t)');
title('Diagrama de fases x vs v');