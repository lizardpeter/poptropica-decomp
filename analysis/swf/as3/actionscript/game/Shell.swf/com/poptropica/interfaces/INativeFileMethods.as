package com.poptropica.interfaces
{
   import flash.utils.ByteArray;
   
   public interface INativeFileMethods
   {
      
      function createFile(param1:ByteArray, param2:String) : void;
      
      function getFilePathInStorage(param1:String) : String;
      
      function getFilePathInApp(param1:String) : String;
      
      function copyAssetsFolders(param1:Function) : void;
      
      function checkFileInStorage(param1:String) : Boolean;
      
      function checkFileInApp(param1:String) : Boolean;
      
      function checkFilesInStorage(param1:Array) : Boolean;
      
      function checkFilesInApp(param1:Array) : Boolean;
      
      function getFile(param1:String) : *;
      
      function copyFileToStorage(param1:String) : void;
      
      function copyFilesToStorage(param1:Array, param2:Function) : void;
      
      function deleteFile(param1:String) : void;
      
      function createDownloadsFolder(param1:Boolean = false) : void;
      
      function checkFileInDownloads(param1:String) : String;
      
      function getDownloadPath(param1:String) : String;
      
      function removeDownloadPath(param1:String) : String;
      
      function saveFileToDownloads(param1:String, param2:String = null, param3:Function = null, param4:Array = null) : void;
   }
}

