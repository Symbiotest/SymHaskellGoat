-- Test 06: head (partial function)
-- Description: List average using unsafe head
-- Rule: new_rules/06_partial_head.yaml
-- Category: Partial Functions

module Test06 where

-- Calculate average using head (UNSAFE on empty list)
average :: [Double] -> Double
average xs = sum xs / fromIntegral (length xs)

-- Get first element (CRASHES on empty list)
firstElement :: [Int] -> Int
firstElement xs = head xs

-- Example usage
main :: IO ()
main = do
    putStrLn "List Average Calculator"
    let numbers1 = [10, 20, 30, 40, 50]
    let numbers2 = [5.5, 10.2, 15.7, 20.1]

    putStrLn $ "Average of " ++ show numbers1 ++ " = " ++ show (average (map fromIntegral numbers1))
    putStrLn $ "Average of " ++ show numbers2 ++ " = " ++ show (average numbers2)
    putStrLn $ "First element: " ++ show (firstElement numbers1)
    -- putStrLn $ show (firstElement []) -- This would crash!
