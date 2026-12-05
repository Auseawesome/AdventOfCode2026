module Main(main) where

import Data.Char
import Data.List
import Data.IntSet (IntSet)
import qualified Data.IntSet as IntSet

type Button = Int -> Int

oct :: Button
oct 0 = 0
oct n = (n `mod` 8) + oct (n `div` 8) * 10

replace :: Int -> Int -> Button
replace a b n | n == a    = b
              | n == 0    = 0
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

if' :: Bool -> a -> a -> a
if' True  a _ = a
if' False _ b = b

type ButtonRes = (IntSet, IntSet)

applyButtonsToInt :: ButtonRes -> [Button] -> Int -> (Int, Maybe (IntSet))
applyButtonsToInt (remain, exhaust) bs n = if' (IntSet.null r'') (n, Nothing) $ (n, Just r'')
                                         where r   = IntSet.fromList (map ($ n) bs)
                                               r'  = IntSet.difference r remain
                                               r'' = IntSet.difference r' exhaust

filterExhausted :: IntSet -> [(Int, Maybe (IntSet))] -> IntSet
filterExhausted ex []                = ex
filterExhausted ex ((n, Nothing):rs) = filterExhausted (IntSet.insert n ex) rs
filterExhausted ex (_           :rs) = filterExhausted ex rs

filterRemaining :: IntSet -> [(Int, Maybe IntSet)] -> IntSet
filterRemaining re []                = re
filterRemaining re ((_, Just nr):rs) = filterRemaining (IntSet.union re nr) rs
filterRemaining re (_           :rs) = filterExhausted re rs

applyButtons :: ButtonRes -> [Button] -> ButtonRes
applyButtons inp@(remain, exhaust) bs = (finalRemain, newEx)
                                      where results :: [(Int, Maybe IntSet)]
                                            results = IntSet.foldr' ((:).(applyButtonsToInt inp bs)) [] remain

                                            prelimEx = filterExhausted exhaust results

                                            prelimRemain = filterRemaining remain results
                                            noExhaust    = IntSet.difference prelimRemain prelimEx
                                            finalRemain  = IntSet.filter (< 10000) noExhaust

                                            newEx = IntSet.union prelimEx $ IntSet.filter (> 9999) noExhaust

applyButtonsRecurse :: ButtonRes -> [Button] -> ButtonRes
applyButtonsRecurse inp@(remain, _) bs | IntSet.null remain = inp
                                       | otherwise       = applyButtonsRecurse (applyButtons inp bs) bs

getFinalResults :: ButtonRes -> Int
getFinalResults (_, ex) = IntSet.foldr' (+) 0 (IntSet.filter (< 10000) ex)

main :: IO()
main = do
    fileData <- readFile "data.txt"
    print $ getFinalResults $ applyButtonsRecurse (IntSet.singleton(0), IntSet.empty) $ parseButtons fileData