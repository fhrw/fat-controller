{-# LANGUAGE NamedFieldPuns #-}
module Dockmaster.Dockmaster where

import Shared.State
import Control.Monad
import Control.Concurrent.STM
import Control.Concurrent

dockmaster :: AppState -> IO ()
dockmaster st = do
  forever $ do
    threadDelay (5 * 1000000)
    containers <- atomically $ do
      (State {containers}) <- readTVar st
      pure containers
    putStrLn $ "Current Container State: " <> show containers
