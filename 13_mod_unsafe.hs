-- Test 13: mod (modulo without zero check)
-- Description: Modulo operation without validation
-- Rule: new_rules/13_mod_unsafe.yaml
-- Category: Division

module Test13 where

-- Check if even using mod (UNSAFE: division by zero possible)
isEvenMod :: Int -> Int -> Bool
isEvenMod n divisor = (n `mod` divisor) == 0

-- Filter multiples
filterMultiples :: [Int] -> Int -> [Int]
filterMultiples xs divisor = filter (\x -> x `mod` divisor == 0) xs

-- Example usage
main :: IO ()
main = do
    putStrLn "Modulo Calculator"
    let numbers = [10, 15, 20, 25, 30, 35, 40]

    putStrLn $ "Numbers: " ++ show numbers
    putStrLn $ "Multiples of 5: " ++ show (filterMultiples numbers 5)
    putStrLn $ "Multiples of 10: " ++ show (filterMultiples numbers 10)
    -- putStrLn $ show (filterMultiples numbers 0) -- This would crash!
