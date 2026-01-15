-- Test 23: poke (unsafe pointer write)
-- Description: Writing to pointer without validation
-- Rule: new_rules/23_poke_unsafe.yaml
-- Category: Insecure FFI

module Test23 where

import Foreign.Ptr (Ptr, plusPtr)
import Foreign.Storable (Storable, peek, poke)
import Foreign.Marshal.Alloc (malloc, free)

-- Write value to pointer (DANGEROUS: no validation)
writeToPointer :: Ptr Int -> Int -> IO ()
writeToPointer ptr val = poke ptr val

-- Fill array via unsafe pointer
fillArray :: Ptr Int -> [Int] -> IO ()
fillArray ptr values = go 0 values
  where
    go _ [] = return ()
    go idx (v:vs) = do
        poke (ptr `plusPtr` (idx * 8)) v
        go (idx + 1) vs

-- Example usage
main :: IO ()
main = do
    putStrLn "Unsafe Poke Demo"

    ptr <- malloc :: IO (Ptr Int)

    writeToPointer ptr 100
    val <- peek ptr
    putStrLn $ "Written value: " ++ show val

    free ptr
    putStrLn "WARNING: poke without bounds checking is dangerous!"
