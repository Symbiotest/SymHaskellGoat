-- Test 30: undefined (uninitialized value)
-- Description: Using undefined as placeholder
-- Rule: new_rules/30_undefined_value.yaml
-- Category: Other

module Test30 where

-- Placeholder with undefined (DANGEROUS)
calculateLater :: Int -> Int
calculateLater x
    | x > 0 = x * 2
    | otherwise = undefined

-- Partial implementation with undefined
complexFunction :: Int -> String -> (Int, String)
complexFunction n s =
    let part1 = n + length s
        part2 = undefined  -- TODO: implement later
    in (part1, part2)

-- Type signature with undefined implementation
futureFeature :: Int -> Int -> Int
futureFeature = undefined

-- Example usage
main :: IO ()
main = do
    putStrLn "Undefined Demo"

    putStrLn $ "Calculate 5: " ++ show (calculateLater 5)
    putStrLn $ "Calculate 10: " ++ show (calculateLater 10)

    -- These would crash:
    -- putStrLn $ show (calculateLater 0)
    -- putStrLn $ show (complexFunction 5 "hello")
    -- putStrLn $ show (futureFeature 1 2)

    putStrLn "WARNING: undefined crashes at runtime, use typed holes or Maybe!"
