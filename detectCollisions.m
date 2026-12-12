
function simulation = detectCollisions(simulation)
% DETECTCOLLISIONS Checks every pair of active aircraft.
% A warning is recorded when BOTH horizontal and vertical thresholds
% are violated. This is a simplified educational model, not a real
% aviation separation standard.

activeStatuses = {'APPROACHING', 'WAITING', 'QUEUED', ...
                  'LANDING', 'DEPARTING'};

for i = 1:length(simulation.aircraft)

    firstIsActive = any(strcmp(simulation.aircraft(i).status, activeStatuses));

    if firstIsActive

        for j = i + 1:length(simulation.aircraft)

            secondIsActive = any(strcmp(simulation.aircraft(j).status, activeStatuses));

            if secondIsActive

                % Calculate horizontal distance.
                dx = simulation.aircraft(i).x - simulation.aircraft(j).x;
                dy = simulation.aircraft(i).y - simulation.aircraft(j).y;

                horizontalDistance = sqrt(dx^2 + dy^2);

                % Calculate vertical distance.
                verticalDistance = abs( ...
                    simulation.aircraft(i).altitude - ...
                    simulation.aircraft(j).altitude);

                % Check both separation conditions.
                if horizontalDistance < simulation.horizontalSeparation && ...
                        verticalDistance < simulation.verticalSeparation

                    % Create a warning record.
                    newWarning = struct( ...
                        'aircraftID1', simulation.aircraft(i).ID, ...
                        'aircraftID2', simulation.aircraft(j).ID, ...
                        'horizontalDistance', horizontalDistance, ...
                        'verticalDistance', verticalDistance, ...
                        'time', simulation.currentTime + simulation.timeStep);

                    % Add warning to the existing warning array.
                    simulation.warnings(end + 1) = newWarning;

                    % Update total warning counter.
                    simulation.statistics.collisionWarnings = ...
                        simulation.statistics.collisionWarnings + 1;

                    fprintf(2, ['WARNING: possible separation conflict between ', ...
                        '%s and %s.\n'], ...
                        simulation.aircraft(i).ID, ...
                        simulation.aircraft(j).ID);

                end
            end
        end
    end
end
end
