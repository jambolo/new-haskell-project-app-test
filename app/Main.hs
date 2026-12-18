module Main (main) where

import MyLib (primeFactors)
import System.Environment (getArgs, getProgName)
import System.Exit (exitFailure)
import System.IO (hPutStrLn, stderr)
import Text.Read (readMaybe)

main :: IO ()
main = do
  args <- getArgs
  case args of
    [s] | Just n <- readMaybe s -> putStrLn (unwords (map show (primeFactors n)))
    _ -> do
      prog <- getProgName
      hPutStrLn stderr ("usage: " ++ prog ++ " <integer>")
      exitFailure
