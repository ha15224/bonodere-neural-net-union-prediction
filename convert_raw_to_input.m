function output = convert_raw_to_input(input)
vector = sort(input);
vector = [vector;sum(vector > 200 & vector < 400);sum(vector < 20);std(vector)/(1+mean(vector))];

output = vector;
end