{-|
Module      : Botan.Low.PubKey.MLDSA
Description : Algorithm specific key operations: ML-DSA
Copyright   : (c) 2023-2024, Apotheca Labs
              (c) 2024-2025, Haskell Foundation
              (C) 2026, Taimoor Zaeem
License     : BSD-3-Clause
Maintainer  : joris@well-typed.com, leo@apotheca.io
Stability   : experimental
Portability : POSIX
-}

module Botan.Low.PubKey.MLDSA (
    privKeyLoadMLDSA
  , pubKeyLoadMLDSA
  ) where

import           Botan.Bindings.PubKey.MLDSA
import           Botan.Low.Error.Internal
import           Botan.Low.Internal.ByteString
import           Botan.Low.PubKey
import           Botan.Low.Remake
import           Data.ByteString (ByteString)

-- /*
-- * Algorithm specific key operations: ML-DSA
-- */

privKeyLoadMLDSA
    :: ByteString       -- ^ __privkey[]__
    -> ByteString       -- ^ __mldsa_mode__
    -> IO PrivKey       -- ^ __key__
privKeyLoadMLDSA = mkPrivKeyLoadBytes_mldsa botan_privkey_load_ml_dsa

pubKeyLoadMLDSA
    :: ByteString   -- ^ __pubkey[]__
    -> ByteString   -- ^ __mldsa_mode__
    -> IO PubKey    -- ^ __key__
pubKeyLoadMLDSA = mkPubKeyLoadBytes_mldsa botan_pubkey_load_ml_dsa
