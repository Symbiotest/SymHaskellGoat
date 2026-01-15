-- Test 19: mkStdGen (weak random generator)
-- Description: Predictable random number generator
-- Rule: new_rules/19_mkstdgen_weak.yaml
-- Category: Weak Cryptography

module Test19 where

-- Simulated mkStdGen usage (INSECURE for crypto)
-- In real code: import System.Random (mkStdGen)
mkStdGen :: Int -> Int
mkStdGen seed = seed * 1103515245 + 12345

-- Generate predictable "random" (INSECURE)
weakRandom :: Int -> Int
weakRandom seed =
    let gen = mkStdGen seed
    in gen `mod` 100

-- Generate password using predictable seed (INSECURE)
generateWeakPassword :: Int -> String
generateWeakPassword seed =
    let r1 = mkStdGen seed
        r2 = mkStdGen (r1 + 1)
        r3 = mkStdGen (r2 + 1)
        r4 = mkStdGen (r3 + 1)
        char n = toEnum (97 + (n `mod` 26)) :: Char
    in [char r1, char r2, char r3, char r4]

-- Example usage
main :: IO ()
main = do
    putStrLn "Weak Random Generator Demo (INSECURE)"
    putStrLn $ "Random(seed=1): " ++ show (weakRandom 1)
    putStrLn $ "Random(seed=2): " ++ show (weakRandom 2)
    putStrLn $ "Random(seed=1): " ++ show (weakRandom 1) ++ " (same as first!)"

    putStrLn $ "\nWeak password: " ++ generateWeakPassword 42
    putStrLn "WARNING: Never use mkStdGen for security!"
