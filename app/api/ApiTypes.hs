{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE FlexibleInstances #-}
{-# LANGUAGE MultiParamTypeClasses #-}
{-# LANGUAGE RankNTypes #-}
{-# LANGUAGE ScopedTypeVariables #-}
{-# LANGUAGE TypeOperators #-}

module Api.ApiTypes where

import Servant.API
import Shared.Types

type ContainerAPI =
  "containers" :> Get '[JSON] [Container]
    :<|> "containers"
      :> Capture "containerName" ContainerName
      :> Get '[JSON] (Maybe Container)
    :<|> "containers"
      :> Capture "containerName" ContainerName
      :> Capture "networkName" NetworkName
      :> ReqBody '[JSON] NetworkState
      :> Put '[JSON] (Maybe Container)
