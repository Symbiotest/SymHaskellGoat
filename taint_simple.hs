-- Simple taint test in single file
module TaintSimple where

import System.Process (system)

-- This should be detected: getLine -> system
dangerousCommand :: IO ()
dangerousCommand = do
    userInput <- getLine
    _ <- system userInput  -- SHOULD BE DETECTED
    return ()

-- Another variant
anotherDangerousCommand :: IO ()
anotherDangerousCommand = do
    cmd <- getLine
    _ <- system ("bash -c " ++ cmd)  -- SHOULD BE DETECTED
    return ()
