function simulation = manageLandingQueue(simulation)
%  Places aircraft that have reached the approach area
% into the landing queue. The runway manager later selects the next airc.

for k = 1:length(simulation.aircraft)
    if strcmp(simulation.aircraft(k).status, 'WAITING')
        simulation.aircraft(k).status = 'QUEUED';
    end
end
end
