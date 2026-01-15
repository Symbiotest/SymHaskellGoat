-- Test 14: system (command injection)
-- Description: Execute system command without sanitization
-- Rule: new_rules/14_system_command.yaml
-- Category: Command Injection

module Test14 where

import System.Process (system)
import System.Exit (ExitCode)

-- Execute command (DANGEROUS: command injection possible)
runCommand :: String -> IO ExitCode
runCommand cmd = system cmd

-- Example usage
main :: IO ()
main = do
    putStrLn "System Command Executor (UNSAFE)"
    putStrLn "This demonstrates command injection risk"

    -- Safe command
    putStrLn "\nExecuting: echo 'Hello from Haskell'"
    _ <- runCommand "echo 'Hello from Haskell'"

    -- DANGER: If user input, could inject: "echo test && rm -rf /"
    putStrLn "\nWARNING: Never use with user input!"
