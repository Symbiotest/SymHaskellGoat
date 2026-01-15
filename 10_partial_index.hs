-- Test 10: (!!) index operator (partial function)
-- Description: Array access using unsafe index
-- Rule: new_rules/10_partial_index.yaml
-- Category: Partial Functions

module Test10 where

-- Get element at index (CRASHES on out of bounds)
getAt :: [a] -> Int -> a
getAt xs idx = xs !! idx

-- Get middle element
getMiddle :: [Int] -> Int
getMiddle xs = xs !! (length xs `div` 2)

-- Example usage
main :: IO ()
main = do
    putStrLn "Array Index Calculator"
    let numbers = [10, 20, 30, 40, 50, 60, 70]

    putStrLn $ "Array: " ++ show numbers
    putStrLn $ "Element at index 0: " ++ show (getAt numbers 0)
    putStrLn $ "Element at index 3: " ++ show (getAt numbers 3)
    putStrLn $ "Middle element: " ++ show (getMiddle numbers)
    -- putStrLn $ show (getAt numbers 100) -- This would crash!
