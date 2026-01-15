-- Test 03: newIORef
-- Description: Global mutable counter (breaks referential transparency)
-- Rule: new_rules/03_new_ioref.yaml
-- Category: Unsafe IO

module Test03 where

import Data.IORef
import System.IO.Unsafe (unsafePerformIO)

-- Global counter (BAD PRACTICE)
globalCounter :: IORef Int
globalCounter = unsafePerformIO (newIORef 0)

-- Increment counter (impure function!)
incrementCounter :: IO Int
incrementCounter = do
    modifyIORef globalCounter (+1)
    readIORef globalCounter

-- Get factorial and increment counter
factorialWithCount :: Int -> IO (Int, Int)
factorialWithCount n = do
    count <- incrementCounter
    let result = product [1..n]
    return (result, count)

-- Example usage
main :: IO ()
main = do
    putStrLn "Factorial Calculator with Global Counter"
    (f5, c1) <- factorialWithCount 5
    putStrLn $ "5! = " ++ show f5 ++ " (call #" ++ show c1 ++ ")"
    (f7, c2) <- factorialWithCount 7
    putStrLn $ "7! = " ++ show f7 ++ " (call #" ++ show c2 ++ ")"
