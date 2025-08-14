{-# LANGUAGE NamedFieldPuns #-}

module Api.Server where

import Api.ApiTypes
import Control.Concurrent.STM
import Control.Monad.IO.Class (liftIO)
import Data.Foldable (find)
import Data.Set
import Servant
import Shared.State
import Shared.Types

containerAPI :: Proxy ContainerAPI
containerAPI = Proxy

server :: AppState -> Server ContainerAPI
server st =
  allContainers st
    :<|> getContainer st
    :<|> updateContainerNetwork st

app :: AppState -> Application
app st = serve containerAPI $ server st

initState :: IO AppState
initState = do
  newTVarIO $ State {containers = empty}

allContainers :: AppState -> Handler [Container]
allContainers st = liftIO $ do
  (State {containers}) <- readTVarIO st
  pure $ toList containers

getContainer :: AppState -> String -> Handler (Maybe Container)
getContainer st wantid = liftIO $ do
  (State {containers}) <- readTVarIO st
  pure $ find (\(Container {contID}) -> contID == wantid) containers

updateContainerNetwork :: AppState -> NetworkName -> NetworkID -> NetworkState -> Handler (Maybe Container)
updateContainerNetwork st _ _ _ = liftIO $ do
  (State {containers}) <- readTVarIO st
  pure $
    Just $
      Container
        { contID = "0dccc82",
          contName = "test_container",
          networks = []
        }
