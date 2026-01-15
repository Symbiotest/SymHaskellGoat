-- Test interfile: Source module
-- This module receives user input (TAINT SOURCE)
module InterfileSource where

import System.Environment (getArgs)

-- Function that gets user input (TAINT SOURCE)
getUserCommand :: IO String
getUserCommand = do
    putStrLn "Enter command:"
    getLine

-- Get command from args (TAINT SOURCE)
getCommandFromArgs :: IO [String]
getCommandFromArgs = getArgs
