module Main(main) where

import Data.Char
import Data.List
import Data.IntSet (IntSet)
import qualified Data.IntSet as IntSet

type Button = Int -> Int

maxSize :: Int
maxSize = 10000

oct :: Button
oct 0 = 0
oct n = (n `mod` 8) + oct (n `div` 8) * 10

replace :: Int -> Int -> Button
replace a b n | n == a    = b
              | n < 10    = n
              | otherwise = (r (n `mod` 10)) + r (n `div` 10) * 10
              where r = replace a b

parseButton :: String -> Button 
parseButton "[oct]"               = oct
parseButton "[bksp]"              = (`div` 10)
parseButton ('[':n:"]")           = (+ (digitToInt n)).(* 10)
parseButton ('[':'/':n:"]")       = (`div` (digitToInt n))
parseButton ('[':'*':n:"]")       = (* (digitToInt n))
parseButton ('[':a:'-':'>':b:"]") = replace (digitToInt a) (digitToInt b)

parseButtons :: String -> [Button]
parseButtons = (map parseButton) . words

data ButtonRes = ButtonRes {re :: IntSet, ex :: IntSet}

resInit :: ButtonRes
resInit = ButtonRes (IntSet.singleton 0) IntSet.empty

applyButtonsToInt :: ButtonRes -> [Button] -> Int -> (Int, Maybe (IntSet))
applyButtonsToInt res bs n = if (IntSet.null r'') then (n, Nothing) else (n, Just r'')
                           where r   = IntSet.fromList (map ($ n) bs)
                                 r'  = IntSet.difference r  $ re res
                                 r'' = IntSet.difference r' $ ex res

filterResults :: ButtonRes -> [(Int, Maybe (IntSet))] -> ButtonRes
filterResults inp rs = foldl' filterResult inp rs
                     where filterResult res (n, Nothing) = res { ex = IntSet.insert n $ ex res}
                           filterResult res (_, Just nr) = res { re = IntSet.union nr $ re res}

applyButtons :: ButtonRes -> [Button] -> ButtonRes
applyButtons inp bs = ButtonRes finalRemain newEx
                    where results :: [(Int, Maybe IntSet)]
                          results = IntSet.foldr' ((:).(applyButtonsToInt inp bs)) [] $ re inp

                          (ButtonRes preRe preEx) = filterResults inp results
                          noExhaust    = IntSet.difference preRe preEx
                          finalRemain  = IntSet.filter (< maxSize) noExhaust

                          newEx = IntSet.union preEx $ IntSet.filter (>= maxSize) noExhaust

applyButtonsRecurse :: ButtonRes -> [Button] -> ButtonRes
applyButtonsRecurse inp bs | IntSet.null $ re inp = inp
                           | otherwise            = applyButtonsRecurse (applyButtons inp bs) bs

getFinalResults :: ButtonRes -> Int
getFinalResults res = IntSet.foldr' (+) 0 (IntSet.filter (< 10000) $ ex res)

main :: IO()
main = do
    fileData <- readFile "data.txt"
    print $ getFinalResults $ applyButtonsRecurse resInit $ parseButtons fileData