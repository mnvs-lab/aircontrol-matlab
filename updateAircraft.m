function simulation = updateAircraft(simulation)
% UPDATEAIRCRAFT Updates positions and altitudes for one time step.
% Speed is in km/h, so multiplying by minutes/60 gives distance in km

for k = 1:length(simulation.aircraft)
    currentStatus = simulation.aircraft(k).status;

    if strcmp(currentStatus, 'APPROACHING')
        distanceTravelled = simulation.aircraft(k).speed * ...
            simulation.timeStep / 60;

        angleRadians = deg2rad(simulation.aircraft(k).direction);
        simulation.aircraft(k).x = simulation.aircraft(k).x + ...
            distanceTravelled * cos(angleRadians);
        simulation.aircraft(k).y = simulation.aircraft(k).y + ...
            distanceTravelled * sin(angleRadians);

        simulation.aircraft(k).altitude = max(0, ...
            simulation.aircraft(k).altitude - ...
            simulation.verticalRate * simulation.timeStep);

        distanceToAirport = sqrt( ...
            (simulation.aircraft(k).x - simulation.airportX)^2 + ...
            (simulation.aircraft(k).y - simulation.airportY)^2);

        if distanceToAirport <= 8
            simulation.aircraft(k).status = 'WAITING';
        end

    elseif strcmp(currentStatus, 'WAITING') || ...
            strcmp(currentStatus, 'QUEUED')
        simulation.aircraft(k).waitTime = ...
            simulation.aircraft(k).waitTime + simulation.timeStep;

    elseif strcmp(currentStatus, 'DEPARTING')
        distanceTravelled = simulation.aircraft(k).speed * ...
            simulation.timeStep / 60;

        angleRadians = deg2rad(simulation.aircraft(k).direction);
        simulation.aircraft(k).x = simulation.aircraft(k).x + ...
            distanceTravelled * cos(angleRadians);
        simulation.aircraft(k).y = simulation.aircraft(k).y + ...
            distanceTravelled * sin(angleRadians);

        simulation.aircraft(k).altitude = min( ...
            simulation.maxAltitude, ...
            simulation.aircraft(k).altitude + ...
            simulation.verticalRate * simulation.timeStep);

        distanceFromAirport = sqrt( ...
            (simulation.aircraft(k).x - simulation.airportX)^2 + ...
            (simulation.aircraft(k).y - simulation.airportY)^2);

        if distanceFromAirport > simulation.airspaceRadius
            simulation.aircraft(k).status = 'EXITED';
        end
    end
end
end
