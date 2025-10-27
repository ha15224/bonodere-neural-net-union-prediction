N=500;

truedata = zeros(N,14);

for i=1:N
indiv_data = zeros(1,14);
for j=1:14
    r = rand;
    if r<0.1
        indiv_data(j) = floor(500+50*rand);
    elseif r<0.55
        indiv_data(j) = floor(80+10*rand);
    else
        indiv_data(j) = floor(240+10*rand);
    end
end
truedata(i,1:14) = sort(indiv_data);
end