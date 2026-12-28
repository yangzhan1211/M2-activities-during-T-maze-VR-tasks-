classdef AcrTemDec

    properties

        Accuracy
    end

    methods
        function obj = AcrTemDec(data, Y)

            TriActSpa=NeuAct(data);

            [TriActSpa_C, Y_C] = CorTri(TriActSpa, Y);
            obj.Accuracy = AcrTemDecSVM(TriActSpa_C, Y_C);
        end
       
    end
end