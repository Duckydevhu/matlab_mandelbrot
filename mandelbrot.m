% Interaktiv Mandelbrot Zoom - MATLAB 6.5
clear; clf;

% Alapbeallitasok
res = 300;       % Felbontas (zoomnal erdemes kicsit alacsonyabbra venni a sebesseg miatt)
iter = 80;        % Iteracioszam (melyebbre menve erdemes novelni)

% Kezdo koordinatak (a teljes halmaz)
xmin = -2.1; xmax = 0.6;
ymin = -1.1; ymax = 1.1;

while true
    % Tengelyek es racs letrehozasa
    x = linspace(xmin, xmax, res);
    y = linspace(ymin, ymax, res);
    [X, Y] = meshgrid(x, y);
    
    C = X + 1i*Y;
    Z = zeros(size(C));
    K = zeros(size(C));
    
    % Szamitas (vektorizalt)
    for n = 1:iter
        Z = Z.^2 + C;
        mask = abs(Z) <= 2;
        K(mask) = n;
    end
    
    % Megjelenites
    imagesc(x, y, K);
    colormap(jet);
    axis image;
    title('Kattints a bal felso, majd a jobb also sarokba a zoomhoz!');
    
    % Interakcio: ket pont bekerese az egerrel
    [px, py] = ginput(2);
    
    % Uj hatarok beallitasa a kattintasok alapjan
    xmin = min(px);
    xmax = max(px);
    ymin = min(py);
    ymax = max(py);
    
    % Opcionális: iteráció növelése, ahogy mélyebbre megyünk
    iter = iter + 20; 
end