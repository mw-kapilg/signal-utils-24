classdef tSignRequest < matlab.unittest.TestCase
    % Tests for signRequest.

    methods (Test)
        function isRepeatable(testCase)
            testCase.verifyEqual(signRequest("reading=20.5"), signRequest("reading=20.5"));
        end

        function dependsOnPayload(testCase)
            testCase.verifyNotEqual(signRequest("reading=20.5"), signRequest("reading=21.0"));
        end
    end
end
