-- Test 22: peek (unsafe pointer read)
-- Description: Reading from pointer without validation
-- Rule: new_rules/22_peek_unsafe.yaml
-- Category: Insecure FFI

module Test22 where

import Foreign.Ptr (Ptr, nullPtr, plusPtr)
import Foreign.Storable (Storable, peek, poke)
import Foreign.Marshal.Alloc (malloc, free)

-- Read value from pointer (DANGEROUS: no validation)
readFromPointer :: Ptr Int -> IO Int
readFromPointer ptr = peek ptr

-- Sum array via unsafe pointer arithmetic
sumArray :: Ptr Int -> Int -> IO Int
sumArray ptr size = go 0 0
  where
    go acc idx
        | idx >= size = return acc
        | otherwise = do
            val <- peek (ptr `plusPtr` (idx * 8))
            go (acc + val) (idx + 1)

-- Example usage
main :: IO ()
main = do
    putStrLn "Unsafe Peek Demo"

    -- Allocate and write
    ptr <- malloc :: IO (Ptr Int)
    poke ptr 42
    value <- readFromPointer ptr
    putStrLn $ "Value: " ++ show value

    free ptr
    putStrLn "WARNING: peek without validation can cause crashes!"
