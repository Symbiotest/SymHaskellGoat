-- Test 18: xor (weak cryptography)
-- Description: XOR-based encryption (not secure)
-- Rule: new_rules/18_xor_crypto.yaml
-- Category: Weak Cryptography

module Test18 where

import Data.Bits (xor)
import Data.Char (ord, chr)

-- XOR "encryption" (INSECURE!)
xorEncrypt :: String -> Int -> String
xorEncrypt msg key = map (\c -> chr (ord c `xor` key)) msg

-- XOR decrypt (same as encrypt)
xorDecrypt :: String -> Int -> String
xorDecrypt = xorEncrypt

-- Example usage
main :: IO ()
main = do
    putStrLn "XOR Encryption Demo (INSECURE)"

    let message = "Secret Message"
    let key = 42

    let encrypted = xorEncrypt message key
    let decrypted = xorDecrypt encrypted key

    putStrLn $ "Original: " ++ message
    putStrLn $ "Encrypted: " ++ show encrypted
    putStrLn $ "Decrypted: " ++ decrypted
    putStrLn "\nWARNING: XOR is NOT secure cryptography!"
