-- Test 08: last (partial function)
-- Description: Get last element using unsafe last
-- Rule: new_rules/08_partial_last.yaml
-- Category: Partial Functions

module Test08 where

-- Get last element (CRASHES on empty list)
getLastElement :: [a] -> a
getLastElement xs = last xs

-- Check if sequence is increasing
isIncreasing :: [Int] -> Bool
isIncreasing xs
    | length xs < 2 = True
    | otherwise = getLastElement xs > head xs

-- Example usage
main :: IO ()
main = do
    putStrLn "Sequence Analyzer"
    let seq1 = [1, 3, 5, 7, 9]
    let seq2 = [10, 8, 6, 4, 2]
    let seq3 = [5, 5, 5, 5, 5]

    putStrLn $ show seq1 ++ " is increasing: " ++ show (isIncreasing seq1)
    putStrLn $ show seq2 ++ " is increasing: " ++ show (isIncreasing seq2)
    putStrLn $ show seq3 ++ " is increasing: " ++ show (isIncreasing seq3)
    -- putStrLn $ show (getLastElement []) -- This would crash!
