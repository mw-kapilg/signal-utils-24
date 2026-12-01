function sig = signRequest(payload)
%SIGNREQUEST Signature for a request to the calibration service.
%   SIG = SIGNREQUEST(PAYLOAD) returns a checksum of PAYLOAD keyed with the
%   API key in the SIGNALUTILS_API_KEY environment variable.

arguments
    payload (1,1) string
end

key = getenv("SIGNALUTILS_API_KEY");
if key == ""
    error("signalutils:missingApiKey", ...
        "Set the SIGNALUTILS_API_KEY environment variable to your API key.");
end
codes = double(char(key + ":" + payload));
sig = mod(sum(codes .* (1:numel(codes))), 65521);
end
