-- Test 20: getStdGen (global random generator)
-- Description: Global non-cryptographic random generator
-- Rule: new_rules/20_getstdgen_global.yaml
-- Category: Weak Cryptography

module Test20 where

import System.IO.Unsafe (unsafePerformIO)
import Data.IORef

-- Simulated getStdGen (INSECURE)
-- In real code: import System.Random (getStdGen)
{-# NOINLINE globalSeed #-}
globalSeed :: IORef Int
globalSeed = unsafePerformIO (newIORef 1)

getStdGen :: IO Int
getStdGen = do
    seed <- readIORef globalSeed
    let newSeed = seed * 1103515245 + 12345
    writeIORef globalSeed newSeed
    return newSeed

-- Generate session token (INSECURE)
generateSessionToken :: IO String
generateSessionToken = do
    gen <- getStdGen
    let n1 = 1000 + (gen `mod` 9000)
    return $ "SESSION_" ++ show n1

-- Generate random OTP (INSECURE)
generateOTP :: IO Int
generateOTP = do
    gen <- getStdGen
    let otp = 100000 + (gen `mod` 900000)
    return otp

-- Example usage
main :: IO ()
main = do
    putStrLn "Global Random Generator Demo (INSECURE)"

    token <- generateSessionToken
    putStrLn $ "Session token: " ++ token

    otp <- generateOTP
    putStrLn $ "OTP code: " ++ show otp

    putStrLn "\nWARNING: getStdGen is NOT cryptographically secure!"
    putStrLn "Use Crypto.Random or similar for security-sensitive code!"
