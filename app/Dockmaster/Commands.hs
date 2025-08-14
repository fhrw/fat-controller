module Dockmaster.Commands where

import System.Process
import System.IO

listContainers :: IO ()
listContainers = do
  (_, out, err) <- readProcessWithExitCode "docker" ["ps"] []
  hPutStrLn stdout out
  hPutStrLn stderr err

