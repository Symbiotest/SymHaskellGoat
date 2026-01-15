-- Test interfile: Main module
-- This demonstrates taint flow across multiple files
-- EXPECTED: Should detect taint from getUserCommand -> processCommand -> executeCommand

module Main where

import InterfileSource (getUserCommand)
import InterfileProcessor (processCommand)
import InterfileExecutor (executeCommand)

-- This should trigger interfile taint detection:
-- getLine (SOURCE) -> processCommand (PROPAGATE) -> system (SINK)
main :: IO ()
main = do
    userInput <- getUserCommand          -- TAINT SOURCE (from interfile_source.hs)
    let processed = processCommand userInput  -- TAINT PROPAGATION (from interfile_processor.hs)
    executeCommand processed              -- TAINT SINK (from interfile_executor.hs)
    putStrLn "Command executed!"
