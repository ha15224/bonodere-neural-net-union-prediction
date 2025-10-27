N=500;

falsedata = zeros(N,14);

for i=1:N
indiv_data = zeros(1,14);
for j=1:14
    r = rand;
    if r<0.1
        indiv_data(j) = floor(500+50*rand);
    elseif r<0.2
        indiv_data(j) = floor(40+10*rand);
    else
        indiv_data(j) = floor(20+10*rand);
    end
end
falsedata(i,1:14) = sort(indiv_data);
end