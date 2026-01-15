-- Test 25: castPtr (unsafe pointer cast)
-- Description: Casting pointers without type safety
-- Rule: new_rules/25_castptr_unsafe.yaml
-- Category: Insecure FFI

module Test25 where

import Foreign.Ptr (Ptr, castPtr)
import Foreign.Storable (Storable, peek, poke)
import Foreign.Marshal.Alloc (malloc, free)

-- Cast pointer unsafely (DANGEROUS: type confusion)
unsafeCast :: Ptr Int -> Ptr Double
unsafeCast = castPtr

-- Read as different type (DANGEROUS)
readAsDouble :: Ptr Int -> IO Double
readAsDouble intPtr = do
    let doublePtr = castPtr intPtr :: Ptr Double
    peek doublePtr

-- Example usage
main :: IO ()
main = do
    putStrLn "Unsafe CastPtr Demo"

    intPtr <- malloc :: IO (Ptr Int)
    poke intPtr 42

    -- Read as Int (correct)
    intVal <- peek intPtr
    putStrLn $ "As Int: " ++ show intVal

    -- Cast and read as Double (DANGEROUS - undefined behavior)
    doubleVal <- readAsDouble intPtr
    putStrLn $ "As Double (unsafe cast): " ++ show doubleVal

    free intPtr
    putStrLn "WARNING: castPtr can cause memory corruption!"
