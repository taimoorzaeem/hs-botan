{-|
Module      : Botan.Bindings.MLDSA
Description : Algorithm specific key operations: ML-DSA
Copyright   : (c) 2023-2024, Apotheca Labs
              (c) 2024-2025, Haskell Foundation
              (c) 2026, Taimoor Zaeem
License     : BSD-3-Clause
Maintainer  : joris@well-typed.com, leo@apotheca.io
Stability   : experimental
Portability : POSIX
-}

{-# LANGUAGE CApiFFI #-}

module Botan.Bindings.PubKey.MLDSA (
    botan_privkey_load_ml_dsa
  , botan_pubkey_load_ml_dsa
  ) where

import           Botan.Bindings.ConstPtr
import           Botan.Bindings.PubKey
import           Data.Word
import           Foreign.C.Types
import           Foreign.Ptr

foreign import capi safe "botan/ffi.h botan_privkey_load_ml_dsa"
    botan_privkey_load_ml_dsa
        :: Ptr BotanPrivKey   -- ^ __key__
        -> ConstPtr Word8     -- ^ __privkey[]__
        -> CSize              -- ^ __key_len__
        -> ConstPtr CChar     -- ^ __mldsa_mode__
        -> IO CInt

foreign import capi safe "botan/ffi.h botan_pubkey_load_ml_dsa"
    botan_pubkey_load_ml_dsa
        :: Ptr BotanPubKey    -- ^ __key__
        -> ConstPtr Word8     -- ^ __pubkey[]__
        -> CSize              -- ^ __key_len__
        -> ConstPtr CChar     -- ^ __mldsa_mode__
        -> IO CInt
