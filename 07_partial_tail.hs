-- Test 07: tail (partial function)
-- Description: Remove first element using unsafe tail
-- Rule: new_rules/07_partial_tail.yaml
-- Category: Partial Functions

module Test07 where

-- Remove first element (CRASHES on empty list)
removeFirst :: [a] -> [a]
removeFirst xs = tail xs

-- Sum all except first
sumExceptFirst :: [Int] -> Int
sumExceptFirst xs = sum (removeFirst xs)

-- Example usage
main :: IO ()
main = do
    putStrLn "Sum Calculator (excluding first element)"
    let numbers1 = [10, 20, 30, 40, 50]
    let numbers2 = [5, 15, 25, 35]

    putStrLn $ "Numbers: " ++ show numbers1
    putStrLn $ "Sum (except first): " ++ show (sumExceptFirst numbers1)
    putStrLn $ "Numbers: " ++ show numbers2
    putStrLn $ "Sum (except first): " ++ show (sumExceptFirst numbers2)
    -- putStrLn $ show (removeFirst []) -- This would crash!
