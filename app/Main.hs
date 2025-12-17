module Main where

import DB.Connection
import DB.ResourceRepo
import qualified Data.Text.IO as TIO
import qualified Data.Text as T
import Text.Read (readMaybe)

menu :: IO ()
menu = do
  putStrLn ""
  putStrLn "========================="
  putStrLn "1) Search resource (by title)"
  putStrLn "2) Add resource"
  putStrLn "3) Update resource title (by id)"
  putStrLn "0) Exit"
  putStrLn "========================="
  putStr   "Your choice: "

askText :: String -> IO T.Text
askText msg = do
  putStrLn ""
  putStrLn msg
  TIO.getLine

askInt :: String -> IO Int
askInt msg = do
  putStrLn ""
  putStrLn (msg ++ " (just number, e.g. 1):")
  s <- getLine
  case readMaybe s of
    Just n  -> return n
    Nothing -> do
      putStrLn "Cannot parse number, try again."
      askInt msg

main :: IO ()
main = withConn $ \conn -> loop conn
  where
    loop conn = do
      menu
      c <- getLine
      case c of
        "1" -> do
          q <- askText "Enter part of title:"
          r <- searchResourcesByTitle conn q
          putStrLn ""
          putStrLn "Search result (id, title):"
          mapM_ print r
          loop conn

        "2" -> do
          t <- askText "Enter TITLE (text only):"
          a <- askText "Enter ANNOTATION (text only):"
          k <- askInt  "Enter kind_id"
          p <- askInt  "Enter purpose_id"
          insertResource conn t a k p
          putStrLn "OK: inserted."
          loop conn

        "3" -> do
          i <- askInt  "Enter resource id to update"
          n <- askText "Enter NEW TITLE:"
          updateResourceTitle conn i n
          putStrLn "OK: updated."
          loop conn

        "0" -> putStrLn "Bye."
        _   -> do
          putStrLn "Unknown command."
          loop conn
