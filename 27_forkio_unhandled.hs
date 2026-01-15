-- Test 27: forkIO (unhandled exceptions)
-- Description: Forking threads without exception handling
-- Rule: new_rules/27_forkio_unhandled.yaml
-- Category: Concurrency

module Test27 where

import Control.Concurrent (forkIO, threadDelay)
import Control.Monad (forM_)

-- Spawn thread without error handling (DANGEROUS)
unsafeWorker :: Int -> IO ()
unsafeWorker n = do
    _ <- forkIO $ do
        putStrLn $ "Worker " ++ show n ++ " started"
        threadDelay 100000
        putStrLn $ "Worker " ++ show n ++ " done"
    return ()

-- Parallel computation without error handling
parallelSum :: [Int] -> IO ()
parallelSum numbers = do
    forM_ numbers $ \n -> do
        forkIO $ do
            let result = sum [1..n]
            putStrLn $ "Sum to " ++ show n ++ " = " ++ show result
    threadDelay 500000

-- Example usage
main :: IO ()
main = do
    putStrLn "ForkIO Demo (no exception handling)"

    forM_ [1..3] unsafeWorker

    parallelSum [100, 200, 300]

    putStrLn "WARNING: forkIO without exception handlers can crash silently!"
