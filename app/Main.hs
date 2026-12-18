module Main (main) where

import MyLib (someFunc)

main :: IO ()
main = do
  putStrLn "Hello, Haskell!"
  someFunc
