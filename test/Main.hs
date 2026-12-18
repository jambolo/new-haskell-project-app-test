module Main (main) where

import MyLib (primeFactors)
import System.Exit (exitFailure)

main :: IO ()
main = do
  let cases = [(0, []), (1, []), (2, [2]), (12, [2, 2, 3]), (97, [97]), (600851475143, [71, 839, 1471, 6857])]
      bad = [(n, e, primeFactors n) | (n, e) <- cases, primeFactors n /= e]
  mapM_ print bad
  if null bad then putStrLn "ok" else exitFailure
