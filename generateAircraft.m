function simulation = generateAircraft(simulation, numberOfAircraft)
% GENERATEAIRCRAFT Adds randomly generated arrivals and departures.
% Arrivals start near the edge of the airspace and head toward the airport.
% Departures begin at the airport and wait for runway clearance.

for k = 1:numberOfAircraft
    aircraftNumber = simulation.nextAircraftNumber;
    aircraftID = sprintf('AC%03d', aircraftNumber);

    aircraftType = 'ARRIVAL';
    if rand() < 0.35
        aircraftType = 'DEPARTURE';
    end

    speed = simulation.minSpeed + ...
        rand() * (simulation.maxSpeed - simulation.minSpeed);

    if strcmp(aircraftType, 'ARRIVAL')
        radius = 30 + 20 * rand();
        angle = 2 * pi * rand();

        xPosition = simulation.airportX + radius * cos(angle);
        yPosition = simulation.airportY + radius * sin(angle);

        % Point the aircraft generally toward the airport.
        directionToAirport = atan2d( ...
            simulation.airportY - yPosition, ...
            simulation.airportX - xPosition);
        direction = directionToAirport + (rand() - 0.5) * 20;

        altitude = simulation.minAltitude + ...
            rand() * (simulation.maxAltitude - simulation.minAltitude);
        status = 'APPROACHING';
    else
        xPosition = simulation.airportX;
        yPosition = simulation.airportY;
        direction = 360 * rand();
        altitude = 0;
        status = 'READY_FOR_TAKEOFF';
    end

    newAircraft = struct( ...
        'ID', aircraftID, ...
        'x', xPosition, ...
        'y', yPosition, ...
        'altitude', altitude, ...
        'speed', speed, ...
        'direction', direction, ...
        'type', aircraftType, ...
        'status', status, ...
        'emergency', false, ...
        'waitTime', 0);

    simulation.aircraft(end + 1) = newAircraft;
    simulation.nextAircraftNumber = simulation.nextAircraftNumber + 1;
    simulation.statistics.totalGenerated = ...
        simulation.statistics.totalGenerated + 1;

    fprintf('Generated %s (%s).\n', aircraftID, aircraftType);
end
end
