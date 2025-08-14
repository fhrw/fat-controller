{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE FlexibleInstances #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE RankNTypes #-}
{-# LANGUAGE ScopedTypeVariables #-}
{-# LANGUAGE TypeOperators #-}

module Shared.Types where

import Data.Aeson
import GHC.Generics

data Container = Container
  { contID :: ContainerID,
    contName :: ContainerName,
    networks :: [Network]
  }
  deriving (Eq, Show, Generic)

instance ToJSON Container

type ContainerID = String

type ContainerName = String

data Network = Network
  { netID :: NetworkID,
    netName :: NetworkName,
    netState :: NetworkState
  }
  deriving (Eq, Show, Generic)

instance ToJSON Network

type NetworkName = String

type NetworkID = String

data NetworkState = NetworkState {rate :: Int, loss :: Float}
  deriving (Eq, Show, Generic)

instance ToJSON NetworkState

instance FromJSON NetworkState
