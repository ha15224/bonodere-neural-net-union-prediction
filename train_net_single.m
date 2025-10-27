% net = feedforwardnet([10, 5]);
% net = configure(net, data, target);  % Use configure to set the number of inputs and outputs
% net.trainParam.epochs = 100;
% net.trainParam.lr = 0.01;
% net.performParam.regularization = 0.001;  % Regularization coefficient (adjust as needed)
% net = train(net, data, target);

net = feedforwardnet([10, 5]);
net = configure(net, traininginput_4000, trainingoutput_4000);  % Use configure to set the number of inputs and outputs
net.trainParam.epochs = 100;
net.trainParam.lr = 0.01;
net.performParam.regularization = 0.001;  % Regularization coefficient (adjust as needed)
net = train(net, traininginput_4000, trainingoutput_4000);

% prediction = net(data_validation);

% prediction = net(traininginput_1);

% predictions = net(new_data);
% save('trained_network.mat', 'net');