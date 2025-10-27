N=10000;

data = zeros(17,N);
target = zeros(1,N);

for i=1:N
data_i = zeros(17,1);
cuts = zeros(14,1);

base = rand^4;
if rand < 0.15
    base = 0.1;
end
if rand < 0.05
    base = 0.20 + 0.13*rand;
end
if rand < 0.1
    base = 0.1*rand;
end

cannon = 0;
for j=1:14
    if mod(j,2) == 0
        cuts(j) = round(140*base*(0.8+0.4*rand));
    else
        cuts(j) = round(280*base*(0.8+0.4*rand));
    end
    if rand < 0.2*(1-sqrt(base)) && cannon <= 4330
        bonus = 330 + (4000-cannon)*rand;
        cuts(j) = round(cuts(j) + bonus);
        cannon = cannon + bonus;
    end
end
data_i(1:14) = sort(cuts);
data_i(15) = sum(data_i(1:14) > 200 & data_i(1:14) < 400);
data_i(16) = sum(data_i(1:14) < 20);
data_i(17) = std(data_i(1:14))/mean(data_i(1:14));

data(1:17,i) = data_i;
% target(i) = floor(10*base + 1*rand);
weekmanual = 7*420*base;
if weekmanual <= 150
    target(i) = 0;
elseif weekmanual <= 500
    target(i) = 1;
elseif weekmanual <= 1000
    target(i) = 2;
elseif weekmanual <= 1300
    target(i) = 3;
elseif weekmanual <= 1500
    target(i) = 4;
elseif weekmanual <= 1700
    target(i) = 5;
elseif weekmanual <= 1900
    target(i) = 6;
elseif weekmanual <= 2100
    target(i) = 7;
elseif weekmanual <= 2300
    target(i) = 8;
else
    target(i) = 9;
end

end

clear base cuts data_i i j bonus cannon weekmanual