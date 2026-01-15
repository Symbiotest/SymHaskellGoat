-- Test 11: div (division by zero)
-- Description: Integer division without zero check
-- Rule: new_rules/11_div_by_zero.yaml
-- Category: Division

module Test11 where

-- Calculate average (UNSAFE: division by zero possible)
averageDiv :: [Int] -> Int
averageDiv xs = sum xs `div` length xs

-- Example usage
main :: IO ()
main = do
    putStrLn "Average Calculator (using div)"
    let numbers1 = [10, 20, 30, 40, 50]
    let numbers2 = [100, 200, 300]

    putStrLn $ "Numbers: " ++ show numbers1
    putStrLn $ "Average: " ++ show (averageDiv numbers1)
    putStrLn $ "Numbers: " ++ show numbers2
    putStrLn $ "Average: " ++ show (averageDiv numbers2)
    -- putStrLn $ show (averageDiv []) -- This would crash with division by zero!
