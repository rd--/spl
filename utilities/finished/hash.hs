module Hash where

import qualified Data.Word {- base -}

import qualified Data.ByteString {- bytestring -}

import qualified Data.Dish.Murmur3 {- Dish -}
import qualified Data.Hash.Murmur {- murmur3 -}

fromString :: String -> Data.ByteString.ByteString
fromString = Data.ByteString.pack . map (fromIntegral . fromEnum)

{- | Dish

>>> dishMurmur3 0x00000000 (fromString "The quick brown fox jumps over the lazy dog")
776_992_547

>>> dishMurmur3 0x9747B28C (fromString "The quick brown fox jumps over the lazy dog")
799_549_133
-}
dishMurmur3 :: Data.Dish.Murmur3.Murmur3Hashable a => Int -> a -> Int
dishMurmur3 k x =
  case Data.Dish.Murmur3.murmur3 x k Data.Dish.Murmur3.X86_32 of
    [r, _, _, _] -> r
    _ -> error "dishMurmur3"

{- | murmur3

>>> murmur3 0x00000000 (fromString "The quick brown fox jumps over the lazy dog")
776_992_547

>>> murmur3 0x9747B28C (fromString "The quick brown fox jumps over the lazy dog")
799_549_133
-}
murmur3 :: Data.Word.Word32 -> Data.ByteString.ByteString -> Data.Word.Word32
murmur3 k x = Data.Hash.Murmur.murmur3 k x
