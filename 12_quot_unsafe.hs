-- Test 12: quot (quotient without zero check)
-- Description: Quotient operation without validation
-- Rule: new_rules/12_quot_unsafe.yaml
-- Category: Division

module Test12 where

-- Calculate quotient (UNSAFE: division by zero possible)
divideBy :: Int -> Int -> Int
divideBy a b = a `quot` b

-- Batch division
batchQuot :: [Int] -> Int -> [Int]
batchQuot xs divisor = map (`quot` divisor) xs

-- Example usage
main :: IO ()
main = do
    putStrLn "Quotient Calculator"
    putStrLn $ "100 quot 5 = " ++ show (divideBy 100 5)
    putStrLn $ "50 quot 3 = " ++ show (divideBy 50 3)
    putStrLn $ "Batch: " ++ show (batchQuot [100, 200, 300] 10)
    -- putStrLn $ show (divideBy 10 0) -- This would crash!
