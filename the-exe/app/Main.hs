{-# OPTIONS_GHC -O0 -fignore-interface-pragmas #-}
{-# OPTIONS_GHC -ddump-simpl -dsuppress-all -dno-typeable-binds -dno-suppress-type-signatures -ddump-to-file #-}
module Main (main) where

import Prelude hiding (elem)

import Test.Tasty.Bench
import Lib

main :: IO ()
main = defaultMain
  [ bench "before" $ whnf (elem 973) [1..1000]
  , bench "after" $ whnf (elem' 973) [1..1000]
  ]
