module DB.ResourceRepo
  ( searchResourcesByTitle
  , insertResource
  , updateResourceTitle
  ) where

import Database.HDBC
import qualified Data.Text as T

searchResourcesByTitle :: IConnection conn => conn -> T.Text -> IO [(Integer, String)]
searchResourcesByTitle conn q = do
  let pat = "%" ++ T.unpack q ++ "%"
  rows <- quickQuery' conn
    "SELECT id, title FROM resources WHERE title LIKE ? ORDER BY id DESC LIMIT 20"
    [toSql pat]
  pure [ (fromSql i, fromSql t) | [i,t] <- rows ]

insertResource :: IConnection conn => conn -> T.Text -> T.Text -> Int -> Int -> IO ()
insertResource conn title ann k p = do
  _ <- run conn
    "INSERT INTO resources(title,annotation,kind_id,purpose_id,open_date,usage_conditions) \
    \VALUES(?,?,?,?,CURDATE(),'Вільне використання')"
    [ toSql (T.unpack title)
    , toSql (T.unpack ann)
    , toSql k
    , toSql p
    ]
  commit conn

updateResourceTitle :: IConnection conn => conn -> Int -> T.Text -> IO ()
updateResourceTitle conn rid nt = do
  _ <- run conn
    "UPDATE resources SET title=? WHERE id=?"
    [toSql (T.unpack nt), toSql rid]
  commit conn
