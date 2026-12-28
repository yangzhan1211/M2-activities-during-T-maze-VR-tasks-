function Acc = AcrTemDecSVM(data, Y)

clear Acc

[~, ~, nTim] = size(data);

Y = Y(:);

K = 10;
cvp = cvpartition(Y, 'KFold', K);

Acc_fold = nan(K, nTim, nTim);

for k = 1:K

    fprintf('Fold %d / %d\n', k, K);

    trainIdx = training(cvp, k);
    testIdx  = test(cvp, k);

    Ytrain = Y(trainIdx);
    Ytest  = Y(testIdx);

    for tTrain = 1:nTim

        Xtrain = squeeze(data(trainIdx, :, tTrain));

        validTrain = all(~isnan(Xtrain), 2) & ~isnan(Ytrain);
        Xtrain_use = Xtrain(validTrain, :);
        Ytrain_use = Ytrain(validTrain);

        SVMModel = fitcsvm(Xtrain_use, Ytrain_use, 'KernelFunction', 'linear', 'Standardize', true);

        for tTest = 1:nTim

            Xtest = squeeze(data(testIdx, :, tTest));
            validTest = all(~isnan(Xtest), 2) & ~isnan(Ytest);
            Xtest_use = Xtest(validTest, :);
            Ytest_use = Ytest(validTest);
            Ypred = predict(SVMModel, Xtest_use);
            Acc_fold(k, tTrain, tTest) = mean(Ypred == Ytest_use);

        end
    end
end

Acc = squeeze(mean(Acc_fold, 1, 'omitnan'));
end