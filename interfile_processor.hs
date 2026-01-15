-- Test interfile: Processor module
-- This module processes data (PROPAGATION)
module InterfileProcessor where

-- Process command by passing it through (TAINT PROPAGATION)
processCommand :: String -> String
processCommand cmd = "bash -c " ++ cmd

-- Another processing function (TAINT PROPAGATION)
formatCommand :: String -> String
formatCommand = id
