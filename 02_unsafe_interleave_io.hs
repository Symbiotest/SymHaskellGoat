-- Test 02: unsafeInterleaveIO
-- Description: Lazy file reader with resource leak potential
-- Rule: new_rules/02_unsafe_interleave_io.yaml
-- Category: Unsafe IO

module Test02 where

import System.IO.Unsafe (unsafeInterleaveIO)
import System.IO

-- Lazy file reading (DANGEROUS: can cause resource leaks)
lazyReadFile :: FilePath -> IO String
lazyReadFile path = do
    h <- openFile path ReadMode
    contents <- unsafeInterleaveIO (hGetContents h)
    return contents

-- Count words in file
countWords :: String -> Int
countWords = length . words

-- Example usage
main :: IO ()
main = do
    putStrLn "Word Counter (with lazy IO)"
    -- This works but may leak file handle
    let testContent = "Hello world from Haskell\nTesting word count"
    putStrLn $ "Words: " ++ show (countWords testContent)
