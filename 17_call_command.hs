-- Test 17: callCommand (command execution)
-- Description: Call external command without validation
-- Rule: new_rules/17_call_command.yaml
-- Category: Command Injection

module Test17 where

import System.Process (callCommand)

-- Call command (DANGEROUS: injection possible)
executeCmd :: String -> IO ()
executeCmd cmd = callCommand cmd

-- Example usage
main :: IO ()
main = do
    putStrLn "Command Executor (UNSAFE)"

    -- Demo
    putStrLn "Executing: echo 'Testing callCommand'"
    executeCmd "echo 'Testing callCommand'"

    putStrLn "\nWARNING: Never concatenate user input into commands!"
