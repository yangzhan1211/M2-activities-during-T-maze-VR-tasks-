
NeuronalActivity = DRT.NeuronalActivity;

TrialType =DRT.TrialType;
%%
CorrectLeft = {};
CorrectRight = {};

for i = 1:length(NeuronalActivity)

    CorrectLeft{i, 1} = NeuronalActivity{i, 1}(TrialType == 4, :);

    CorrectRight{i, 1} = NeuronalActivity{i, 1}(TrialType == 2, :);

end


rng(1)
m = size(CorrectLeft{1, 1}, 1);
n = size(CorrectRight{1, 1}, 1);

idx_L_train = sort(randperm(m, floor(m/2)));
idx_L_test = setdiff(1:m, idx_L_train);

idx_R_train = sort(randperm(n, floor(n/2)));
idx_R_test = setdiff(1:n, idx_R_train);

%%

CD = {};
Modulus = [];

for j = 1:1000

    m_train = length(idx_L_train);
    n_train = length(idx_R_train);

    idx_L = sort(idx_L_train(randperm(m_train, floor(m_train/2))));

    idx_R = sort(idx_R_train(randperm(n_train, floor(n_train/2))));

    CorrectLeft_trian = {};
    CorrectRight_trian = {};

    for i = 1:length(NeuronalActivity)

        CorrectLeft_trian{i, 1} = CorrectLeft{i, 1}(idx_L, :);

        CorrectRight_trian{i, 1} = CorrectRight{i, 1}(idx_R, :);

    end

    LeftCorrectMean = MyMean(CorrectLeft_trian);
    RightCorrectMean = MyMean(CorrectRight_trian);

    CD_Current = normalize(LeftCorrectMean, 2, "range") - normalize(RightCorrectMean, 2, "range");

    Modulus_Current = vecnorm(CD_Current, 2, 1);

    CD{j, 1} = CD_Current;

    Modulus(j, :) = Modulus_Current;

end

CD_All = cat(3, CD{:});

nUnits = size(CD_All, 1);
nBins = size(CD_All, 2);

CD_Final = zeros(nUnits, nBins);

Threshold = zeros(1, nBins);
SelectedNumber = zeros(1, nBins);

for s = 1:nBins

    Modulus_Current = Modulus(:, s);

    threshold = prctile(Modulus_Current, 90);

    idx = Modulus_Current >= threshold;

    CD_Final(:, s) = mean(CD_All(:, s, idx), 3);

    Threshold(s) = threshold;

    SelectedNumber(s) = sum(idx);

end

CD = CD_Final;

b = vecnorm(CD, 2, 1);

b(b == 0) = NaN;

CD_Unit = CD ./ b;

CorrectLeftTrials = find(TrialType == 4);

CorrectRightTrials = find(TrialType == 2);

TrainLeftTrials = CorrectLeftTrials(idx_L_train);

TrainRightTrials = CorrectRightTrials(idx_R_train);

TrainTrials = [TrainLeftTrials; TrainRightTrials];

TestLeftTrials = CorrectLeftTrials(idx_L_test);

TestRightTrials = CorrectRightTrials(idx_R_test);

IncorrectLeftTrials = find(TrialType == 3);

IncorrectRightTrials = find(TrialType == 1);

IncorrectTrials = find(TrialType == 3 | TrialType == 1);

TestTrials = sort([TestLeftTrials; TestRightTrials;  IncorrectTrials]);

Unit_Trails = Unit2Trails(NeuronalActivity);

CDProjection = nan(length(Unit_Trails), nBins);

for j = 1:length(TestTrials)

    i = TestTrials(j);

    Current = normalize(Unit_Trails{i, 1}, 2, "range");

    CDProjection(i, :) = dot(Current, CD_Unit, 1);

end

CDProjectionCorrectLeft = CDProjection(TestLeftTrials, :);
CDProjectionCorrectRight = CDProjection(TestRightTrials, :);
x=0.5:1:19.5;
figure
nexttile(1)
for i=1:size(CDProjectionCorrectLeft, 1)
    h=plot(x, CDProjectionCorrectLeft(i, :).','Color', 'r');
    h.Color(4) = 0.1;   
    hold on
end

for i=1:size(CDProjectionCorrectRight, 1)
    h=plot(x, CDProjectionCorrectRight(i, :).','Color', 'b');
    h.Color(4) = 0.1;   
    hold on
end

h1=plot(x, mean(CDProjectionCorrectLeft, 1).','Color', 'r', 'LineWidth', 2.0);
h2=plot(x, mean(CDProjectionCorrectRight, 1).','Color', 'b', 'LineWidth', 2.0);

xlim([0 20]);
ylim([-2.5 2.5]);

xline([10.0 16.0], '--k', 'LineWidth', 2.0);
title("Correct trials")
set(gca,'XTick',[0 10 16 20])
xticklabels({'Start', 'Anchor', 'Turn', 'End'})

ylabel('CD Projection (a.u.)'); 
legend([h1 h2], {'Correct left','Correct right'}, "Box","off","Location","northwest")

%%
CDProjectionIncorrectLeft = CDProjection(IncorrectLeftTrials, :);
CDProjectionIncorrectRight = CDProjection(IncorrectRightTrials, :);

nexttile(2)
for i=1:size(CDProjectionIncorrectLeft, 1)
    h=plot(x, CDProjectionIncorrectLeft(i, :).','Color', 'r');
    h.Color(4) = 0.1;   
    hold on
end

for i=1:size(CDProjectionIncorrectRight, 1)
    h=plot(x, CDProjectionIncorrectRight(i, :).','Color', 'b');
    h.Color(4) = 0.1;  
    hold on
end
h1=plot(x, mean(CDProjectionIncorrectLeft, 1).','Color', 'r', 'LineWidth', 2.0);
h2=plot(x, mean(CDProjectionIncorrectRight, 1).','Color', 'b', 'LineWidth', 2.0);
xlim([0 20]);
ylim([-2.5 2.5]);

xline([10.0 16.0], '--k', 'LineWidth', 2.0);
title("Incorrect trials")
set(gca,'XTick',[0 10 16 20])
xticklabels({'Start', 'Anchor', 'Turn', 'End'})

ylabel('CD Projection (a.u.)'); 
legend([h1 h2], {'Incorrect left','Incorrect right'}, "Box","off","Location","northwest")
