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

applyAndFilter :: [Button] -> Int -> ButtonRes -> ButtonRes
applyAndFilter bs n inp = if (IntSet.null r3) then
                            inp { ex = IntSet.insert n $ ex inp} 
                          else 
                            inp { re = IntSet.union r3 $ re inp}
                        where r0 = IntSet.fromList (map ($ n) bs)
                              r1 = IntSet.difference r0 $ re inp
                              r2 = IntSet.difference r1 $ ex inp
                              r3 = IntSet.takeWhileAntitone (< maxSize) r2

applyButtons :: ButtonRes -> [Button] -> ButtonRes
applyButtons inp bs = ButtonRes newRe newEx
                    where (ButtonRes preRe newEx) = IntSet.foldr' (applyAndFilter bs) inp $ re inp
                          newRe = IntSet.difference preRe newEx

applyButtonsRecurse :: ButtonRes -> [Button] -> ButtonRes
applyButtonsRecurse inp bs | IntSet.null $ re inp = inp
                           | otherwise            = applyButtonsRecurse (applyButtons inp bs) bs

getFinalResults :: ButtonRes -> Int
getFinalResults res = IntSet.foldr' (+) 0 (IntSet.filter (< 10000) $ ex res)

main :: IO()
main = do
    fileData <- readFile "data.txt"
    print $ getFinalResults $ applyButtonsRecurse resInit $ parseButtons fileData