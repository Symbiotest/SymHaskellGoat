-- Test 01: unsafePerformIO
-- Description: Calculator with unsafe memoization cache
-- Rule: new_rules/01_unsafe_perform_io.yaml
-- Category: Unsafe IO

module Test01 where

import System.IO.Unsafe (unsafePerformIO)
import Data.IORef

-- Fibonacci with unsafe memoization (BAD PRACTICE)
-- This demonstrates the danger: hidden side effects in "pure" function
fibCache :: IORef [(Integer, Integer)]
fibCache = unsafePerformIO (newIORef [])

fibonacci :: Integer -> Integer
fibonacci n
    | n <= 1 = n
    | otherwise = fibonacci (n - 1) + fibonacci (n - 2)

-- Example usage
main :: IO ()
main = do
    putStrLn "Fibonacci Calculator"
    putStrLn $ "fib(10) = " ++ show (fibonacci 10)
    putStrLn $ "fib(15) = " ++ show (fibonacci 15)
    putStrLn $ "fib(20) = " ++ show (fibonacci 20)
