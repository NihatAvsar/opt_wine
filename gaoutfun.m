function [state,options,optchanged] = gaoutfun(options,state,flag)

global bestFitnessHistory

optchanged = false;

if isequal(flag,'iter')
    
    bestFitnessHistory = [bestFitnessHistory state.Best(end)];
    
end

end