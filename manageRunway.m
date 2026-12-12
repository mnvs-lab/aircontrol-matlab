function simulation = manageRunway(simulation)
% MANAGERUNWAY Controls the single runway.
% A landing takes 3 simulated minutes; a takeoff takes 2.
% Emergency arrivals are selected before non-emergency arrivals.

% First finish an operation already in progress.
if strcmp(simulation.runway.status, 'OCCUPIED')
    simulation.runway.remainingTime = ...
        simulation.runway.remainingTime - simulation.timeStep;

    if simulation.runway.remainingTime <= 0
        completedID = simulation.runway.aircraftID;
        completedOperation = simulation.runway.operation;

        for k = 1:length(simulation.aircraft)
            if strcmp(simulation.aircraft(k).ID, completedID)
                if strcmp(completedOperation, 'LANDING')
                    simulation.aircraft(k).status = 'LANDED';
                    simulation.statistics.totalLandings = ...
                        simulation.statistics.totalLandings + 1;
                    simulation.statistics.totalWaitingTime = ...
                        simulation.statistics.totalWaitingTime + ...
                        simulation.aircraft(k).waitTime;
                    % Move the landed aircraft to the airport.
                    simulation.aircraft(k).x = simulation.airportX;
                    simulation.aircraft(k).y = simulation.airportY;
                    simulation.aircraft(k).altitude = 0;
                elseif strcmp(completedOperation, 'TAKEOFF')
                    simulation.aircraft(k).status = 'DEPARTING';
                    simulation.statistics.totalDepartures = ...
                        simulation.statistics.totalDepartures + 1;
                end
            end
        end

        simulation.runway.status = 'AVAILABLE';
        simulation.runway.aircraftID = '';
        simulation.runway.operation = 'NONE';
        simulation.runway.remainingTime = 0;
        fprintf('Runway operation completed for %s.\n', completedID);
    end
end

% If the runway is free, select the next aircraft.
if strcmp(simulation.runway.status, 'AVAILABLE')
    selectedIndex = 0;
    selectedPriority = -1;
    selectedDistance = inf;

    % Search for queued arrivals. Emergency arrivals have priority.
    for k = 1:length(simulation.aircraft)
        if strcmp(simulation.aircraft(k).status, 'QUEUED')
            distance = sqrt( ...
                (simulation.aircraft(k).x - simulation.airportX)^2 + ...
                (simulation.aircraft(k).y - simulation.airportY)^2);

            priority = 1;
            if simulation.aircraft(k).emergency
                priority = 2;
            end

            if priority > selectedPriority || ...
                    (priority == selectedPriority && distance < selectedDistance)
                selectedIndex = k;
                selectedPriority = priority;
                selectedDistance = distance;
            end
        end
    end

    if selectedIndex > 0
        simulation.runway.status = 'OCCUPIED';
        simulation.runway.aircraftID = ...
            simulation.aircraft(selectedIndex).ID;
        simulation.runway.operation = 'LANDING';
        simulation.runway.remainingTime = 3;
        simulation.aircraft(selectedIndex).status = 'LANDING';

        fprintf('%s has been cleared to land.\n', ...
            simulation.aircraft(selectedIndex).ID);
    else
        % No arrival is waiting, so check for a departure.
        for k = 1:length(simulation.aircraft)
            if strcmp(simulation.aircraft(k).status, 'READY_FOR_TAKEOFF') && ...
                    selectedIndex == 0
                selectedIndex = k;
            end
        end

        if selectedIndex > 0
            simulation.runway.status = 'OCCUPIED';
            simulation.runway.aircraftID = ...
                simulation.aircraft(selectedIndex).ID;
            simulation.runway.operation = 'TAKEOFF';
            simulation.runway.remainingTime = 2;

            fprintf('%s has been cleared for takeoff.\n', ...
                simulation.aircraft(selectedIndex).ID);
        end
    end
end
end
