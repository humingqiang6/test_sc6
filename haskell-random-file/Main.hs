{-# LANGUAGE OverloadedStrings #-}

import System.Random
import System.IO
import Control.Monad
import Data.Time
import Data.Char (isDigit)

-- Generate a random string for the filename
generateRandomName :: IO String
generateRandomName = do
    currentTime <- getCurrentTime
    let timePart = formatTime defaultTimeLocale "%Y%m%d_%H%M%S" currentTime
    randomPart <- randomIO :: IO Int
    return $ timePart ++ "_" ++ show (abs randomPart `mod` 10000)

-- Main function
main :: IO ()
main = do
    putStrLn "Digite seu texto (pressione Ctrl+D ou Ctrl+Z para finalizar):"
    
    -- Read multi-line input until EOF
    userInput <- getContents
    
    -- Generate random filename
    randomFileName <- generateRandomName
    let fileName = randomFileName ++ ".txt"
    
    -- Write to file
    writeFile fileName userInput
    
    putStrLn $ "Texto salvo no arquivo: " ++ fileName