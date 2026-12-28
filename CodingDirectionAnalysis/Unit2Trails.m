function Unit2Trail= Unit2Trails(Units_Session)

Unit2Trail_Current=[];

Unit2Trail={};
[m,~]=size(Units_Session{1, 1});

for j=1: m

    for i=1: length(Units_Session)

        Unit2Trail_Current(i, :)=Units_Session{i, 1}(j, :);

    end

    Unit2Trail=[Unit2Trail; Unit2Trail_Current];

end

end