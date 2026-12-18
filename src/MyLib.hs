module MyLib (primeFactors) where

-- Prime factors of n in ascending order (with multiplicity).
primeFactors :: Integer -> [Integer]
primeFactors n
  | n < 2 = []
  | otherwise = go n 2
  where
    go m p
      | m == 1 = []
      | p * p > m = [m]
      | m `mod` p == 0 = p : go (m `div` p) p
      | otherwise = go m (if p == 2 then 3 else p + 2)
