-- Test 04: unsafeDupablePerformIO
-- Description: Counter with unsafe dupable IO
-- Rule: new_rules/04_unsafe_dupable_perform_io.yaml
-- Category: Unsafe IO

module Test04 where

import System.IO.Unsafe (unsafeDupablePerformIO)
import Data.IORef

-- Global counter using unsafeDupablePerformIO (VERY DANGEROUS)
{-# NOINLINE counter #-}
counter :: IORef Int
counter = unsafeDupablePerformIO (newIORef 0)

-- Get next number (duplicable action)
getNext :: Int
getNext = unsafeDupablePerformIO $ do
    val <- readIORef counter
    writeIORef counter (val + 1)
    return val

-- Factorial with counter
factorialCounted :: Int -> (Int, Int)
factorialCounted n = (product [1..n], getNext)

-- Example usage
main :: IO ()
main = do
    putStrLn "Factorial with Counter (unsafe dupable)"
    let (f5, c1) = factorialCounted 5
    putStrLn $ "5! = " ++ show f5 ++ " (count: " ++ show c1 ++ ")"
    let (f7, c2) = factorialCounted 7
    putStrLn $ "7! = " ++ show f7 ++ " (count: " ++ show c2 ++ ")"
    putStrLn "\nNote: Counter may be duplicated unpredictably!"
