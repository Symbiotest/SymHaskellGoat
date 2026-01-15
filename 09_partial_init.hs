-- Test 09: init (partial function)
-- Description: Get all except last using unsafe init
-- Rule: new_rules/09_partial_init.yaml
-- Category: Partial Functions

module Test09 where

-- Remove last element (CRASHES on empty list)
removeLast :: [a] -> [a]
removeLast xs = init xs

-- Sum all except last
sumExceptLast :: [Int] -> Int
sumExceptLast xs = sum (removeLast xs)

-- Example usage
main :: IO ()
main = do
    putStrLn "Sum Calculator (excluding last element)"
    let numbers1 = [10, 20, 30, 40, 50]
    let numbers2 = [5, 15, 25, 35, 45]

    putStrLn $ "Numbers: " ++ show numbers1
    putStrLn $ "Sum (except last): " ++ show (sumExceptLast numbers1)
    putStrLn $ "Numbers: " ++ show numbers2
    putStrLn $ "Sum (except last): " ++ show (sumExceptLast numbers2)
    -- putStrLn $ show (removeLast []) -- This would crash!
