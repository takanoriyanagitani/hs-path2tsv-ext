module Main (main) where

import System.FilePath (takeExtension)
import System.IO (isEOF)

-- | Indicates if end-of-file has been reached.
newtype IsEof = IsEof Bool

-- | Reads paths from stdin, extracts file extensions, and prints them to stdout.
stdin2path2ext2stdout :: IsEof -> IO ()
stdin2path2ext2stdout (IsEof True) = return ()
stdin2path2ext2stdout (IsEof False) = do
    path :: String <- getLine
    let ext :: String = takeExtension path
    putStrLn (ext ++ "\t" ++ path)
    eof' :: Bool <- isEOF
    stdin2path2ext2stdout (IsEof eof')

-- | Main entry point to process paths from stdin.
main :: IO ()
main = do
    eof' :: Bool <- isEOF
    stdin2path2ext2stdout (IsEof eof')
