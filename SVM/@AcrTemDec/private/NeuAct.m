function TriUniPos=NeuAct(data)

UniPos=Unit_Pos(data);
TriUniPos= cat(3, UniPos{:});
end