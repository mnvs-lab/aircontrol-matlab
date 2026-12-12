function generateStatistics(simulation)
% GENERATESTATISTICS Displays the main performance indicators.

fprintf('\n============= SIMULATION STATISTICS =============\n');
fprintf('Simulation time:             %.0f minute(s)\n', ...
    simulation.currentTime);
fprintf('Aircraft generated:          %d\n', ...
    simulation.statistics.totalGenerated);
fprintf('Successful landings:         %d\n', ...
    simulation.statistics.totalLandings);
fprintf('Successful departures:       %d\n', ...
    simulation.statistics.totalDepartures);
fprintf('Collision warnings recorded: %d\n', ...
    simulation.statistics.collisionWarnings);
fprintf('Emergencies declared:        %d\n', ...
    simulation.statistics.emergencies);

if simulation.statistics.totalLandings > 0
    averageWaitingTime = simulation.statistics.totalWaitingTime / ...
        simulation.statistics.totalLandings;
    fprintf('Average landing wait:        %.2f minute(s)\n', ...
        averageWaitingTime);
else
    fprintf('Average landing wait:        Not available yet\n');
end

fprintf('Runway status:               %s\n', simulation.runway.status);
fprintf('==================================================\n');
end
