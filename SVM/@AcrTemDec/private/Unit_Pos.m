function Unit_Pos= Unit_Pos(data)

Unit_Pos={};

for i=1:20

    [m, ~]=size(data);
    Pos=[];

    for j =1: m

        Pos_Cur=data{j, 1}(:, i);
        Pos=[Pos, Pos_Cur];

    end

    Unit_Pos=[Unit_Pos; Pos];

end

end
