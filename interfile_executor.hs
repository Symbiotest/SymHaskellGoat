-- Test interfile: Executor module
-- This module executes system commands (TAINT SINK)
module InterfileExecutor where

import System.Process (system, callCommand)

-- Execute command using system (TAINT SINK)
executeCommand :: String -> IO ()
executeCommand cmd = do
    _ <- system cmd
    return ()

-- Execute using callCommand (TAINT SINK)
executeCallCommand :: String -> IO ()
executeCallCommand = callCommand
