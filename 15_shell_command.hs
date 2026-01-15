-- Test 15: shell (shell command execution)
-- Description: Shell command execution without validation
-- Rule: new_rules/15_shell_command.yaml
-- Category: Command Injection

module Test15 where

import System.Process (shell, readCreateProcess)

-- Execute shell command (DANGEROUS: injection risk)
execShell :: String -> IO String
execShell cmd = readCreateProcess (shell cmd) ""

-- Example usage
main :: IO ()
main = do
    putStrLn "Shell Command Executor (UNSAFE)"

    -- Demonstrate usage
    result <- execShell "echo 'Testing shell command'"
    putStrLn $ "Output: " ++ result

    putStrLn "WARNING: Vulnerable to command injection if using user input!"
