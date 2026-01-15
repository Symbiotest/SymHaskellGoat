-- Test 05: unsafeFixIO
-- Description: Circular value definition
-- Rule: new_rules/05_unsafe_fix_io.yaml
-- Category: Unsafe IO

module Test05 where

import System.IO.Unsafe (unsafePerformIO, unsafeFixIO)
import Data.IORef

-- Create circular list using unsafeFixIO (DANGEROUS)
circularList :: IO [Int]
circularList = unsafeFixIO $ \xs -> return (1:2:3:xs)

-- Compute power using unsafe IO
powerOfTwo :: Int -> Int
powerOfTwo n = unsafePerformIO $ do
    _ <- unsafeFixIO (\x -> return x :: IO ())
    return (2 ^ n)

-- Example usage
main :: IO ()
main = do
    putStrLn "Power of 2 Calculator (with unsafeFixIO)"
    putStrLn $ "2^5 = " ++ show (powerOfTwo 5)
    putStrLn $ "2^10 = " ++ show (powerOfTwo 10)
    putStrLn $ "2^15 = " ++ show (powerOfTwo 15)
