module Main where

import Api.Server
import Network.Wai.Handler.Warp
import Control.Concurrent
import Dockmaster.Dockmaster

main :: IO ()
main = do
  st <- initState
  _ <- forkIO $ dockmaster st
  run 8080 $ app st
