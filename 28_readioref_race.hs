-- Test 28: readIORef (race condition)
-- Description: Reading IORef in concurrent context
-- Rule: new_rules/28_readioref_race.yaml
-- Category: Concurrency

module Test28 where

import Data.IORef (IORef, newIORef, readIORef, writeIORef, modifyIORef)
import Control.Concurrent (forkIO, threadDelay)

-- Read and modify IORef (RACE CONDITION RISK)
incrementCounter :: IORef Int -> IO ()
incrementCounter ref = do
    current <- readIORef ref
    threadDelay 1000
    writeIORef ref (current + 1)

-- Concurrent counter (UNSAFE - race condition)
unsafeCounter :: IO Int
unsafeCounter = do
    counter <- newIORef 0
    mapM_ (\_ -> forkIO (incrementCounter counter)) [1..10]
    threadDelay 100000
    readIORef counter

-- Example usage
main :: IO ()
main = do
    putStrLn "ReadIORef Demo (race condition)"

    ref <- newIORef 100
    val1 <- readIORef ref
    putStrLn $ "Initial: " ++ show val1

    modifyIORef ref (+50)
    val2 <- readIORef ref
    putStrLn $ "After modify: " ++ show val2

    final <- unsafeCounter
    putStrLn $ "Concurrent counter (expected 10, got " ++ show final ++ ")"

    putStrLn "WARNING: readIORef in concurrent code can have race conditions!"
