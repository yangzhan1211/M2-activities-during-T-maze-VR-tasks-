function Mean = MyMean(data)

Mean=[];

for i=1: length(data)

    [m, ~]=size(data{i,1});

     Mean(i,:)=nansum(data{i,1},1)/m;
end

end

