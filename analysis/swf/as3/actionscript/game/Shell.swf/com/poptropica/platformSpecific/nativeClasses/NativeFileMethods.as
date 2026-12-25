package com.poptropica.platformSpecific.nativeClasses
{
   import com.poptropica.interfaces.INativeFileMethods;
   import engine.util.Command;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.OutputProgressEvent;
   import flash.filesystem.File;
   import flash.filesystem.FileStream;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.utils.ByteArray;
   
   public class NativeFileMethods implements INativeFileMethods
   {
      
      private var copyAssetsCallback:Function;
      
      private var fileCopyCallback:Function;
      
      private var foldersToCopy:Array;
      
      private var foldersCopied:int = 0;
      
      private var DOWNLOADS_FOLDER:String = "downloads";
      
      public function NativeFileMethods()
      {
         super();
      }
      
      public function createFile(param1:ByteArray, param2:String) : void
      {
         var _loc3_:File = File.applicationStorageDirectory.resolvePath(param2);
         _loc3_.preventBackup = true;
         var _loc4_:FileStream = new FileStream();
         _loc4_.open(_loc3_,"write");
         _loc4_.writeBytes(param1,0,param1.length);
         _loc4_.close();
      }
      
      public function getFilePathInStorage(param1:String) : String
      {
         try
         {
            return File.applicationStorageDirectory.resolvePath(param1).url;
         }
         catch(error:Error)
         {
            trace(this,"getFilePathInStorage File access error " + error.name,error.message);
         }
         return null;
      }
      
      public function getFilePathInApp(param1:String) : String
      {
         try
         {
            return File.applicationDirectory.resolvePath(param1).url;
         }
         catch(error:Error)
         {
            trace(this,"getFilePathInApp File access error " + error.name,error.message);
         }
         return null;
      }
      
      public function checkFileInStorage(param1:String) : Boolean
      {
         try
         {
            return File.applicationStorageDirectory.resolvePath(param1).exists;
         }
         catch(error:Error)
         {
            trace(this,"File access error " + error.name,error.message);
         }
         return false;
      }
      
      public function checkFilesInStorage(param1:Array) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:File = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = File.applicationStorageDirectory.resolvePath(param1[_loc3_]);
            if(_loc2_.exists == false)
            {
               return false;
            }
            _loc3_++;
         }
         return true;
      }
      
      public function checkFileInApp(param1:String) : Boolean
      {
         var _loc2_:File = File.applicationDirectory.resolvePath(param1);
         return _loc2_.exists;
      }
      
      public function checkFilesInApp(param1:Array) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:File = null;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = File.applicationDirectory.resolvePath(param1[_loc3_]);
            if(_loc2_.exists == false)
            {
               return false;
            }
            _loc3_++;
         }
         return true;
      }
      
      public function getFile(param1:String) : *
      {
         var _loc2_:File = File.applicationStorageDirectory.resolvePath(param1);
         return _loc2_.data;
      }
      
      public function copyFileToStorage(param1:String) : void
      {
         var _loc2_:File = File.applicationDirectory.resolvePath(param1);
         _loc2_.copyTo(File.applicationStorageDirectory.resolvePath(param1),true);
         File.applicationStorageDirectory.resolvePath(param1).preventBackup = true;
      }
      
      public function copyFilesToStorage(param1:Array, param2:Function) : void
      {
         var _loc4_:int = 0;
         var _loc3_:File = null;
         this.fileCopyCallback = param2;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = File.applicationDirectory.resolvePath(param1[_loc4_]);
            _loc3_.preventBackup = true;
            _loc3_.copyTo(File.applicationStorageDirectory,true);
            _loc4_++;
         }
      }
      
      public function deleteFile(param1:String) : void
      {
         var _loc2_:File = File.applicationStorageDirectory.resolvePath(param1);
         try
         {
            _loc2_.deleteFile();
         }
         catch(error:Error)
         {
            trace(this,"delete file failure: " + param1 + " : " + error.message);
         }
      }
      
      public function copyAssetsFolders(param1:Function) : void
      {
         var _loc4_:int = 0;
         var _loc2_:File = null;
         var _loc3_:File = File.applicationDirectory.resolvePath(foldersToCopy[0]);
         copyAssetsCallback = param1;
         _loc4_ = 0;
         while(_loc4_ < foldersToCopy.length)
         {
            _loc2_ = File.applicationDirectory.resolvePath(foldersToCopy[_loc4_]);
            _loc2_.addEventListener("complete",folderCopied,false,0,true);
            _loc2_.copyToAsync(File.applicationStorageDirectory,true);
            _loc4_++;
         }
      }
      
      public function createDownloadsFolder(param1:Boolean = false) : void
      {
         var _loc3_:String = File.applicationStorageDirectory.url + DOWNLOADS_FOLDER;
         var _loc2_:File = new File(_loc3_);
         if(!_loc2_.exists)
         {
            _loc2_.createDirectory();
         }
         else if(param1)
         {
            _loc2_.deleteDirectory(true);
            _loc2_.createDirectory();
         }
      }
      
      public function checkFileInDownloads(param1:String) : String
      {
         var _loc2_:String = null;
         var _loc3_:File = null;
         try
         {
            _loc2_ = File.applicationStorageDirectory.url + DOWNLOADS_FOLDER + "/" + param1;
            _loc3_ = new File(_loc2_);
            if(!_loc3_.exists)
            {
               _loc2_ = null;
            }
         }
         catch(error:Error)
         {
            _loc2_ = null;
         }
         return _loc2_;
      }
      
      public function saveFileToDownloads(param1:String, param2:String = null, param3:Function = null, param4:Array = null) : void
      {
         var _loc8_:LoaderContext = null;
         var _loc7_:Loader = null;
         var _loc6_:URLLoader = null;
         if(param2 == null)
         {
            param2 = param1;
         }
         var _loc5_:URLRequest = new URLRequest(param1);
         if(param1.indexOf(".swf") > -1)
         {
            _loc8_ = new LoaderContext(false,ApplicationDomain.currentDomain,null);
            _loc8_.allowCodeImport = false;
            _loc7_ = new Loader();
            _loc7_.contentLoaderInfo.addEventListener("init",Command.create(handleLoaded,param2,param3,param4),false,0,true);
            _loc7_.contentLoaderInfo.addEventListener("ioError",Command.create(errorHandler,param2,param3,param4),false,0,true);
            _loc7_.load(_loc5_,_loc8_);
         }
         else
         {
            _loc6_ = new URLLoader();
            _loc6_.addEventListener("complete",Command.create(handleBinaryDataLoaded,param2,param3,param4),false,0,true);
            _loc6_.addEventListener("ioError",Command.create(errorHandler,param2,param3,param4),false,0,true);
            _loc6_.dataFormat = "binary";
            _loc6_.load(_loc5_);
         }
      }
      
      private function errorHandler(param1:IOErrorEvent, param2:String, param3:Function = null, param4:Array = null) : void
      {
         param3.apply(null,param4);
      }
      
      private function handleBinaryDataLoaded(param1:Event, param2:String, param3:Function = null, param4:Array = null) : void
      {
         createFileInDownloads(param1.target.data,param2,param3,param4);
      }
      
      private function handleLoaded(param1:Event, param2:String, param3:Function = null, param4:Array = null) : void
      {
         createFileInDownloads(LoaderInfo(param1.currentTarget).bytes,param2,param3,param4);
      }
      
      private function createFileInDownloads(param1:ByteArray, param2:String, param3:Function = null, param4:Array = null) : void
      {
         var _loc6_:FileStream = new FileStream();
         var _loc5_:String = getDownloadPath(param2);
         if(Boolean(param3))
         {
            _loc6_.addEventListener("outputProgress",Command.create(handleFileStreamComplete,param3,param4),false,0,true);
         }
         _loc6_.openAsync(new File(_loc5_),"update");
         _loc6_.writeBytes(param1,0,param1.length);
      }
      
      public function getDownloadPath(param1:String) : String
      {
         var _loc2_:String = File.applicationStorageDirectory.url + DOWNLOADS_FOLDER;
         return _loc2_ + "/" + param1;
      }
      
      public function removeDownloadPath(param1:String) : String
      {
         var _loc2_:String = DOWNLOADS_FOLDER + "/";
         return param1.replace(_loc2_,"");
      }
      
      private function handleFileStreamComplete(param1:OutputProgressEvent, param2:Function, param3:Array) : void
      {
         if(param1.bytesPending <= 0)
         {
            param2.apply(null,param3);
         }
      }
      
      private function fileCopied(param1:Event) : void
      {
         param1.target.removeEventListener("complete",fileCopied);
      }
      
      private function folderCopied(param1:Event) : void
      {
         param1.target.removeEventListener("complete",folderCopied);
         foldersCopied = foldersCopied + 1;
         if(foldersCopied == foldersToCopy.length)
         {
            this.copyAssetsCallback();
            this.copyAssetsCallback = null;
         }
      }
   }
}

