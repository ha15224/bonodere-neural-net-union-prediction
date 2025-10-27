if ~exist('plots', 'dir')
   mkdir('plots');
end

for k = 1:10
for kk = 1:10

close all
data_i = zeros(16,1);
cuts = zeros(14,1);
% base = rand^2;
base = k/10;
for j=1:14
    if mod(j,2) == 0
        cuts(j) = 140*base*(0.8+0.4*rand);
    else
        cuts(j) = 280*base*(0.8+0.4*rand);
    end
    if rand < 0.1
        cuts(j) = cuts(j) + 100 + 500*rand;
    end
end
if rand<0.1
    cuts(randi([1, 14])) = 1000 + 2000*rand;
end
data_i(1:14) = sort(cuts);
data_i(15) = sum(data_i(1:14) > 200 & data_i(1:14) < 400);
data_i(16) = sum(data_i(1:14) < 20);

senka = zeros(15,1);
% senka(1) = 100 + rand*1000;
senka(1) = 0;
for j=1:14
    senka(j+1) = senka(j) + cuts(j);
end

target = floor(10*base + 0.5);

figure;           % Create a new figure window
plot(senka);       % Plot x vs. y
text(2, 3000, num2str(target-1),'FontSize', 20);
ylim([0,4500])

% prediction = net(data_i);

% Create the file name using the number
file_name = fullfile('plots', sprintf('%d_%d.png', target-1, kk));

% Save the current figure to the 'plots' folder as a .png file
saveas(gcf, file_name);

end
end