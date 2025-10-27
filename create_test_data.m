target_test = 0;
while target_test ~= 5

N=1;

data_test = zeros(16,N);
target_test = zeros(1,N);

for i=1:N
data_i = zeros(16,1);
cuts = zeros(14,1);
base = rand^2;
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

data_test(1:16,i) = data_i;
target_test(i) = floor(10*base + 1*rand);
end

end

clear base cuts data_i i j