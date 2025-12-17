module DB.Connection (withConn) where

import Database.HDBC (disconnect)
import Database.HDBC.ODBC (connectODBC, Connection)

withConn :: (Connection -> IO a) -> IO a
withConn action = do
  -- DSN даёт сервер/порт/БД, а логин и пароль задаём явно
  conn <- connectODBC "DSN=dept_resources;UID=root;PWD=123!;"
  r <- action conn
  disconnect conn
  pure r
