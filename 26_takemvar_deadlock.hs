-- Test 26: takeMVar (potential deadlock)
-- Description: MVar operations without proper synchronization
-- Rule: new_rules/26_takemvar_deadlock.yaml
-- Category: Concurrency

module Test26 where

import Control.Concurrent (MVar, newMVar, takeMVar, putMVar)

-- Process with MVar (RISK: deadlock if not careful)
processWithMVar :: MVar Int -> IO Int
processWithMVar mvar = do
    val <- takeMVar mvar
    let result = val * 2
    putMVar mvar result
    return result

-- Calculate factorial using MVar
factorialMVar :: Int -> IO Int
factorialMVar n = do
    mvar <- newMVar 1
    mapM_ (\i -> processFactorial mvar i) [1..n]
    takeMVar mvar
  where
    processFactorial mv i = do
        current <- takeMVar mv
        putMVar mv (current * i)

-- Example usage
main :: IO ()
main = do
    putStrLn "TakeMVar Demo (deadlock risk)"

    mvar <- newMVar 10
    result <- processWithMVar mvar
    putStrLn $ "Result: " ++ show result

    fact <- factorialMVar 5
    putStrLn $ "5! = " ++ show fact

    putStrLn "WARNING: Improper MVar usage can cause deadlocks!"
