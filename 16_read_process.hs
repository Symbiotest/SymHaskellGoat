-- Test 16: readProcess (process output reading)
-- Description: Read process output without sanitization
-- Rule: new_rules/16_read_process.yaml
-- Category: Command Injection

module Test16 where

import System.Process (readProcess)

-- Read output from process (RISK: if args from user input)
getProcessOutput :: String -> [String] -> IO String
getProcessOutput prog args = readProcess prog args ""

-- Example usage
main :: IO ()
main = do
    putStrLn "Process Output Reader (UNSAFE)"

    -- Safe usage
    output <- getProcessOutput "echo" ["Hello", "World"]
    putStrLn $ "Echo output: " ++ output

    putStrLn "WARNING: Validate all inputs before passing to readProcess!"
