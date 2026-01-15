-- Test 21: randomR (weak random range)
-- Description: Non-cryptographic random in range
-- Rule: new_rules/21_randomr_weak.yaml
-- Category: Weak Cryptography

module Test21 where

-- Simulated randomR (INSECURE for crypto)
-- In real code: import System.Random (randomR)
randomR :: (Int, Int) -> Int -> (Int, Int)
randomR (minVal, maxVal) gen =
    let r = (gen * 1103515245 + 12345) `mod` (maxVal - minVal + 1)
        newGen = gen * 1664525 + 1013904223
    in (minVal + r, newGen)

-- Generate API key (INSECURE)
generateAPIKey :: Int -> String
generateAPIKey seed =
    let (r1, g1) = randomR (1000, 9999) seed
        (r2, g2) = randomR (1000, 9999) g1
        (r3, _)  = randomR (1000, 9999) g2
    in "API-" ++ show r1 ++ "-" ++ show r2 ++ "-" ++ show r3

-- Example usage
main :: IO ()
main = do
    putStrLn "RandomR Demo (INSECURE)"
    putStrLn $ "API Key 1: " ++ generateAPIKey 12345
    putStrLn $ "API Key 2: " ++ generateAPIKey 67890
    putStrLn $ "API Key 1 (again): " ++ generateAPIKey 12345 ++ " (predictable!)"
    putStrLn "\nWARNING: randomR is NOT cryptographically secure!"
