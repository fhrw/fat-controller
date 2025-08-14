module Shared.State where

import Control.Concurrent.STM
import Data.Set
import Shared.Types

newtype State = State {containers :: Set Container}

type AppState = TVar State
