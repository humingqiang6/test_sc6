% Bucle en MATLAB para calcular la suma de una serie
% En este ejemplo, calcularemos la suma de la serie 1/n^2 para n=1 hasta N

N = 1000;  % Número de términos en la serie
suma = 0;  % Inicializar la suma

% Bucle para calcular la suma de la serie
for n = 1:N
    suma = suma + 1/(n^2);
end

fprintf('La suma de la serie es: %f\n', suma);

% Opcional: Comparar con el valor teórico (pi^2/6)
fprintf('El valor teórico aproximado es: %f\n', pi^2/6);