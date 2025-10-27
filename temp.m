% grid search possible to determine good net dimensions

% Range of lambda values to try
lambda_values = logspace(-19, 0, 39);

% Perform k-fold cross-validation
for i = 1:length(lambda_values)
    net = feedforwardnet([14, 7]);
    net = configure(net, data, target);  % Use configure to set the number of inputs and outputs
    net.trainParam.epochs = 100;
    net.trainParam.lr = 0.01;

    lambda = lambda_values(i);
    net.performParam.regularization = lambda;  % Regularization coefficient (adjust as needed)
    % Train the model with lambda and calculate validation error

    net = train(net, data, target);

    prediction = net(data_validation);
    validationError(i) = mean((prediction - target_validation).^2);
end

% Select the best lambda
[~, bestIndex] = min(validationError);
best_lambda = lambda_values(bestIndex);



% prediction = net(data_validation);

% predictions = net(new_data);
% save('trained_network.mat', 'net');