function value = validateInput(promptText, minimumValue, maximumValue)
% VALIDATEINPUT Reads and validates an integer within an allowed range.
% INPUT: promptText, minimumValue, maximumValue.
% OUTPUT: a valid integer entered by the user.

validInput = false;
value = minimumValue;

while ~validInput
    userText = input(promptText, 's');
    convertedValue = str2double(userText);

    if isfinite(convertedValue) && ...
            convertedValue == floor(convertedValue) && ...
            convertedValue >= minimumValue && ...
            convertedValue <= maximumValue
        value = convertedValue;
        validInput = true;
    else
        fprintf('Invalid input. Enter a whole number from %g to %g.\n', ...
            minimumValue, maximumValue);
    end
end
end
