function [data_C, Y_C] = CorTri(data, Y)

Y_C=Y(Y==2|Y==4);

data_C=data(Y==2|Y==4, :, :);
end