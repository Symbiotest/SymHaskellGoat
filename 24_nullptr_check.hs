-- Test 24: nullPtr (null pointer usage)
-- Description: Using null pointer without proper checking
-- Rule: new_rules/24_nullptr_check.yaml
-- Category: Insecure FFI

module Test24 where

import Foreign.Ptr (Ptr, nullPtr)
import Foreign.Storable (Storable, peek)

-- Process pointer (DANGEROUS: may be null)
processPointer :: Ptr Int -> IO Int
processPointer ptr
    | ptr == nullPtr = return 0
    | otherwise = peek ptr

-- Demonstrate null pointer risk
riskyFunction :: Bool -> IO (Ptr Int)
riskyFunction valid
    | valid = return (nullPtr :: Ptr Int)
    | otherwise = return nullPtr

-- Example usage
main :: IO ()
main = do
    putStrLn "NullPtr Demo"

    ptr <- riskyFunction True
    if ptr == nullPtr
        then putStrLn "Pointer is null!"
        else putStrLn "Pointer is valid"

    -- This demonstrates the risk - always check for nullPtr
    result <- processPointer nullPtr
    putStrLn $ "Result: " ++ show result

    putStrLn "WARNING: Always check for nullPtr before dereferencing!"
