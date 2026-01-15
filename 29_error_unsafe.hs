-- Test 29: error (uncatchable exception)
-- Description: Using error for control flow
-- Rule: new_rules/29_error_unsafe.yaml
-- Category: Other

module Test29 where

-- Division with error (BAD: uncatchable)
divideWithError :: Int -> Int -> Int
divideWithError _ 0 = error "Division by zero!"
divideWithError a b = a `div` b

-- Parse with error (DANGEROUS)
parseNumber :: String -> Int
parseNumber str =
    case reads str of
        [(n, "")] -> n
        _ -> error $ "Failed to parse: " ++ str

-- Calculate average with error
averageOrError :: [Int] -> Int
averageOrError [] = error "Cannot average empty list"
averageOrError xs = sum xs `div` length xs

-- Example usage
main :: IO ()
main = do
    putStrLn "Error Demo (uncatchable exceptions)"

    putStrLn $ "10 / 2 = " ++ show (divideWithError 10 2)
    putStrLn $ "Parse '42' = " ++ show (parseNumber "42")
    putStrLn $ "Average [1,2,3] = " ++ show (averageOrError [1,2,3])

    -- These would crash:
    -- putStrLn $ show (divideWithError 10 0)
    -- putStrLn $ show (parseNumber "abc")
    -- putStrLn $ show (averageOrError [])

    putStrLn "WARNING: error cannot be caught, use Maybe/Either instead!"
