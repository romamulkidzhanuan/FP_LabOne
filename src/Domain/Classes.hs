module Domain.Classes
  ( Entity(..)
  , HasId(..)
  ) where

class HasId a where
  getId :: a -> Int

class Entity a where
  tableName :: proxy a -> String
