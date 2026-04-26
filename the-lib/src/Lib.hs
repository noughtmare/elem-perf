{-# OPTIONS_GHC -ddump-simpl -dsuppress-all -dno-typeable-binds -dno-suppress-type-signatures -ddump-to-file #-}
module Lib (elem, elem') where

import Prelude hiding (elem)

elem                    :: (Eq a) => a -> [a] -> Bool
elem _ []       = False
elem x (y:ys)   = x==y || elem x ys
{-# NOINLINE [1] elem #-}

elem' :: Eq a => a -> [a] -> Bool
elem' x = foldr (\y r -> x == y || r) False
{-# INLINE elem' #-}
