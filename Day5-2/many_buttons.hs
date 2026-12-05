module Main(main) where

import Data.Char
import Data.List
import Data.Set (Set)
import qualified Data.Set as Set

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

type ButtonRes = (Set Int, Set Int)

applyButtonsToInt :: ButtonRes -> [Button] -> Int -> (Int, Maybe (Set Int))
applyButtonsToInt (remain, exhaust) bs n = if' (Set.null r'') (n, Nothing) $ (n, Just r'')
                                         where r   = Set.fromList (map ($ n) bs)
                                               r'  = Set.difference r remain
                                               r'' = Set.difference r' exhaust

filterExhausted :: Set Int -> [(Int, Maybe (Set Int))] -> Set Int
filterExhausted ex []                = ex
filterExhausted ex ((n, Nothing):rs) = filterExhausted (Set.insert n ex) rs
filterExhausted ex (_           :rs) = filterExhausted ex rs

filterRemaining :: Set Int -> [(Int, Maybe (Set Int))] -> Set Int
filterRemaining re []                = re
filterRemaining re ((_, Just nr):rs) = filterRemaining (Set.union re nr) rs
filterRemaining re (_           :rs) = filterExhausted re rs

applyButtons :: ButtonRes -> [Button] -> ButtonRes
applyButtons inp@(remain, exhaust) bs = (finalRemain, newEx)
                                      where results :: [(Int, Maybe (Set Int))]
                                            results = Set.foldr' ((:).(applyButtonsToInt inp bs)) [] remain

                                            prelimEx = filterExhausted exhaust results

                                            prelimRemain = filterRemaining remain results
                                            noExhaust    = Set.difference prelimRemain prelimEx
                                            finalRemain  = Set.filter (< 10000) noExhaust

                                            newEx = Set.union prelimEx $ Set.filter (> 9999) noExhaust

applyButtonsRecurse :: ButtonRes -> [Button] -> ButtonRes
applyButtonsRecurse inp@(remain, _) bs | Set.null remain = inp
                                       | otherwise       = applyButtonsRecurse (applyButtons inp bs) bs

getFinalResults :: ButtonRes -> Int
getFinalResults (_, ex) = sum (Set.filter (< 10000) ex)

main :: IO()
main = do
    fileData <- readFile "data.txt"
    print $ getFinalResults $ applyButtonsRecurse (Set.singleton(0), Set.empty) $ parseButtons fileData