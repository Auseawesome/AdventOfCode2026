module Main(main) where

import Data.Char

oct :: Int -> Int
oct 0 = 0
oct n = (n `mod` 8) + oct (n `div` 8) * 10

replace :: Int -> Int -> Int -> Int
replace a b n | n == a    = b
              | n == 0    = 0
              | n < 10    = n
              | otherwise = (r (n `mod` 10)) + r (n `div` 10) * 10
              where r = replace a b

parseButton :: String -> Int -> Int 
parseButton "[oct]"               = oct
parseButton "[bksp]"              = (`div` 10)
parseButton ('[':n:"]")           = (+ (digitToInt n)).(* 10)
parseButton ('[':'/':n:"]")       = (`div` (digitToInt n))
parseButton ('[':'*':n:"]")       = (* (digitToInt n))
parseButton ('[':a:'-':'>':b:"]") = replace (digitToInt a) (digitToInt b)

parseButtons :: String -> [Int -> Int]
parseButtons = (map parseButton) . words

main :: IO()
main = do
    fileData <- readFile "data.txt"
    print $ map ($ 0) (parseButtons fileData)