

Decoding = AcrTemDec(IRT.NeuronalActivity, IRT.TrialType);

%%
figure;
imagesc(Decoding.Accuracy);
axis square;
colorbar;

xlabel('Test spatial bin');
ylabel('Train spatial bin');
title('Cross-temporal SVM decoding');

clim([0.5 1]);

set(gca,'XTick',[0.5 10.5 16.5 20.5])
xticklabels({'Start', 'Anchor', 'Turn', 'End'})

set(gca,'YTick',[0.5 10.5 16.5 20.5])
yticklabels({'Start', 'Anchor', 'Turn', 'End'})
ytickangle(90)

