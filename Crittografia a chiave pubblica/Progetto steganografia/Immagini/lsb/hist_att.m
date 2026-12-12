clc;
clear;
close all;

%Histogram attack lsb

%Prendi canale blu
A = imread("out.bmp");
B = A(:,:,3);

%Istogramma
h = imhist(B, 256);

figure;
bar(0:255, h);
xlabel('Valore pixel');
ylabel('Frequenza');
title('Istogramma dell''immagine');

%Valori pari e disp.
even = h(1:2:end);
odd  = h(2:2:end);

%Media
mean = (even + odd) / 2;

%Accorpa bin piccoli
even2 = [];
mean2 = [];
r = 0;
s = 0;

for i = 1:length(mean)
    s = s + mean(i);
    r = r + even(i);
    if s >= 5
        mean2(end+1) = s;
        even2(end+1) = r;
        s = 0;
        r = 0;
    end
end

if s > 0 && ~isempty(mean2)
    mean2(end) = mean2(end) + s;
    even2(end) = even2(end) + r;
end

%Test chi2 gof
S = sum((even2 - mean2).^2 ./ mean2);

df = length(mean2) - 1;

p = chi2cdf(S, df, 'upper');

fprintf('S = %.4f\n', S);
fprintf('df = %d\n', df);
fprintf('p-value = %.15e\n', p);

if p < 0.05
    fprintf("Rifiuto H0, provo alpha parziale");

    %Provo con metodo iterativo per msg "piccoli"

    B = reshape(B.', [], 1);
    N = numel(B);
    step = 1;

    h = zeros(256,1);

    p_values = [];
    pixel_counts = [];

    %Calcolo p-val per insiemi incrementali
    for n = 1:step:N

        nuovi = B(n-step+1:n);
        h = h + accumarray(double(nuovi)+1, 1, [256 1]);

        even = h(1:2:end);
        odd = h(2:2:end);

        mean = (even + odd) / 2;

        even2 = [];
        mean2 = [];

        r = 0;
        s = 0;

        for j = 1:length(mean)

            s = s + mean(j);
            r = r + even(j);

            if s >= 5
                mean2(end+1) = s;
                even2(end+1) = r;

                s = 0;
                r = 0;
            end
        end

        if s > 0 && ~isempty(mean2)
            mean2(end) = mean2(end) + s;
            even2(end) = even2(end) + r;
        end

        if length(mean2) >= 2
            S = sum((even2 - mean2).^2 ./ mean2);
            df = length(mean2) - 1;

            p_values(end+1) = chi2cdf(S, df, 'upper');
            pixel_counts(end+1) = n;
        end

    end

    %Mostro andamento
    figure;
    plot(pixel_counts/N, p_values);
    xlabel('Percentuale di pixel analizzati');
    ylabel('p-value');
    title('Histogram attack - embedding sequenziale');
    ylim([0 1]);
    grid on;

else
    fprintf("Non rifiuto H0");
end
