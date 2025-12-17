module Domain.Types
  ( Resource(..)
  , Author(..)
  , User(..)
  ) where

import Domain.Classes

data Resource = Resource
  { resourceId :: Int
  , title      :: String
  , annotation :: String
  , kindId     :: Int
  , purposeId  :: Int
  } deriving (Show, Eq)

instance HasId Resource where
  getId = resourceId

instance Entity Resource where
  tableName _ = "resources"


data Author = Author
  { authorId :: Int
  , fullName :: String
  , email    :: String
  } deriving (Show, Eq)

instance HasId Author where
  getId = authorId

instance Entity Author where
  tableName _ = "authors"


data User = User
  { userId    :: Int
  , login     :: String
  , userName  :: String
  , userEmail :: String
  } deriving (Show, Eq)

instance HasId User where
  getId = userId

instance Entity User where
  tableName _ = "users"
