package engine.managers
{
   import com.poptropica.AppConfig;
   import com.poptropica.interfaces.INativeFileMethods;
   import deng.fzip.FZip;
   import deng.fzip.FZipFile;
   import engine.Manager;
   import engine.util.Command;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import game.managers.ManifestCheckManager;
   import game.util.PlatformUtils;
   import org.assetloader.AssetLoader;
   import org.assetloader.base.AbstractLoader;
   import org.assetloader.base.LoaderFactory;
   import org.assetloader.core.ILoader;
   import org.assetloader.signals.ErrorSignal;
   import org.assetloader.signals.LoaderSignal;
   import org.osflash.signals.Signal;
   
   public class FileManager extends Manager
   {
      
      public var dataPrefix:String = "";
      
      public var assetPrefix:String = "";
      
      public var contentPrefix:String = "";
      
      public var ioError:Signal = new Signal(String,String);
      
      public var stoppableLoaders:Dictionary;
      
      private var _cache:Dictionary = new Dictionary(true);
      
      private var _cacheExceptions:Dictionary = new Dictionary();
      
      private var _nativeMethods:INativeFileMethods;
      
      private var _fZip:FZip;
      
      private var _manifestCheckManager:ManifestCheckManager;
      
      public function FileManager()
      {
         super();
      }
      
      override protected function construct() : void
      {
         super.construct();
      }
      
      public function addManifestChecker() : void
      {
         if(_manifestCheckManager == null)
         {
            _manifestCheckManager = new ManifestCheckManager(super.shellApi);
         }
      }
      
      public function loadFiles(param1:Array, param2:Function = null, param3:Array = null, param4:Function = null, param5:String = null) : void
      {
         var _loc7_:String = null;
         var _loc8_:Number = NaN;
         var _loc6_:AssetLoader = new AssetLoader(this.shellApi.platform);
         _loc8_ = 0;
         while(_loc8_ < param1.length)
         {
            _loc7_ = verifyFileLocation(param1[_loc8_]);
            if(_loc7_ != null)
            {
               _loc6_.add(_loc7_,new URLRequest(_loc7_));
            }
            else
            {
               trace("WARNING :: FileManager :: loadFiles : url not found: " + _loc7_);
            }
            _loc8_++;
         }
         _loc6_.callback = param2;
         _loc6_.callbackArgs = param3;
         _loc6_.onComplete.addOnce(filesLoaded);
         _loc6_.onError.addOnce(loadError);
         _loc6_.fallbackPrefix = param5;
         if(param4 != null)
         {
            _loc6_.onProgress.add(param4);
         }
         _loc6_.start();
      }
      
      public function loadFile(param1:String, param2:Function = null, param3:Array = null, param4:Function = null, param5:String = null) : ILoader
      {
         param1 = verifyFileLocation(param1);
         if(param1 != null)
         {
            return createLoader(param1,false,param2,param3,false,param4,param5);
         }
         param3.unshift(null);
         param2.apply(null,param3);
         return null;
      }
      
      public function loadXMLFromServerAndAppStorage(param1:String, param2:Function = null, ... rest) : void
      {
         this.loadFiles([this.shellApi.serverPrefix + param1,"app-storage:/" + param1],loadedXMLFromServerAndStorage,[param1,param2,rest]);
      }
      
      private function loadedXMLFromServerAndStorage(param1:String, param2:Function = null, ... rest) : void
      {
         var _loc4_:XML = this.getFile(this.shellApi.serverPrefix + param1,true);
         var _loc5_:XML = this.getFile("app-storage:/" + param1,true);
         rest.unshift(_loc4_,_loc5_);
         if(param2 != null)
         {
            param2.apply(null,rest);
         }
      }
      
      public function cacheFile(param1:String, param2:Function = null, param3:Array = null, param4:Function = null) : void
      {
         param1 = verifyFileLocation(param1);
         if(param1 != null)
         {
            createLoader(param1,true,param2,param3,false,param4);
         }
         else
         {
            param3.unshift(null);
            param2.apply(null,param3);
         }
      }
      
      public function clearCache() : void
      {
         _cache = new Dictionary();
         for(var _loc1_:String in _cacheExceptions)
         {
            _cache[_loc1_] = _cacheExceptions[_loc1_];
         }
      }
      
      public function getFile(param1:String, param2:Boolean = false) : *
      {
         if(_cache["app-storage:/" + param1])
         {
            _cache[param1] = _cache["app-storage:/" + param1];
            delete _cache["app-storage:/" + param1];
         }
         else if(_cache["app:/" + param1])
         {
            _cache[param1] = _cache["app:/" + param1];
            delete _cache["app:/" + param1];
         }
         var _loc3_:* = _cache[param1];
         if(!_loc3_)
         {
            _loc3_ = _cache[param1];
         }
         if(param2)
         {
            _cache[param1] = null;
         }
         return _loc3_;
      }
      
      public function stopLoad(param1:Array) : void
      {
         var _loc2_:int = 0;
         if(this.stoppableLoaders != null)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.length)
            {
               if(this.stoppableLoaders[param1[_loc2_]])
               {
                  this.stoppableLoaders[param1[_loc2_]].onProgress.removeAll();
                  this.stoppableLoaders[param1[_loc2_]].onComplete.removeAll();
                  this.stoppableLoaders[param1[_loc2_]].onError.removeAll();
                  this.stoppableLoaders[param1[_loc2_]].stop();
                  delete this.stoppableLoaders[param1[_loc2_]];
               }
               _loc2_++;
            }
         }
      }
      
      public function deleteFiles(param1:Array) : void
      {
         var _loc2_:int = 0;
         if(_nativeMethods != null)
         {
            if(PlatformUtils.isMobileOS)
            {
               _loc2_ = 0;
               while(_loc2_ < param1.length)
               {
                  if(_nativeMethods.checkFileInStorage(param1[_loc2_]))
                  {
                     _nativeMethods.deleteFile(param1[_loc2_]);
                  }
                  _loc2_++;
               }
            }
         }
      }
      
      private function createLoader(param1:String, param2:Boolean = false, param3:Function = null, param4:Array = null, param5:Boolean = false, param6:Function = null, param7:String = null) : ILoader
      {
         var _loc8_:LoaderFactory = new LoaderFactory(this.shellApi.platform);
         var _loc9_:ILoader = _loc8_.produce(null,"AUTO",new URLRequest(param1));
         if(param5)
         {
            this.stoppableLoaders[param1] = _loc9_;
         }
         if(param6 != null)
         {
            _loc9_.onProgress.add(param6);
         }
         AbstractLoader(_loc9_).callback = param3;
         AbstractLoader(_loc9_).callbackArgs = param4;
         AbstractLoader(_loc9_).cache = param2;
         AbstractLoader(_loc9_).fallbackPrefix = param7;
         _loc9_.onComplete.addOnce(fileLoaded);
         _loc9_.onError.addOnce(loadError);
         _loc9_.start();
         return _loc9_;
      }
      
      private function filesLoaded(param1:LoaderSignal, param2:*, param3:Function = null, param4:Array = null) : void
      {
         var _loc6_:String = null;
         for(var _loc5_:String in param2)
         {
            _loc6_ = _loc5_;
            if(_nativeMethods)
            {
               _loc5_ = _nativeMethods.removeDownloadPath(_loc5_);
            }
            _cache[_loc5_] = param2[_loc6_];
         }
         param1.loader.onComplete.removeAll();
         param1.loader.onError.removeAll();
         param1.loader.onProgress.removeAll();
         param1.loader.destroy();
         param3 = AbstractLoader(param1.loader).callback;
         param4 = AbstractLoader(param1.loader).callbackArgs;
         if(Boolean(param3))
         {
            param3.apply(null,param4);
         }
      }
      
      private function fileLoaded(param1:LoaderSignal, param2:*) : void
      {
         var _loc6_:String = null;
         var _loc4_:Function = null;
         var _loc8_:String = null;
         var _loc9_:Function = AbstractLoader(param1.loader).callback;
         var _loc3_:Array = AbstractLoader(param1.loader).callbackArgs;
         var _loc5_:Boolean = Boolean(AbstractLoader(param1.loader).cache);
         var _loc7_:String = param1.loader.request.url;
         if(_loc3_ != null)
         {
            if(checkIsZip(String(_loc3_[0])))
            {
               _loc6_ = _loc3_.shift() as String;
               _loc4_ = _loc3_.shift() as Function;
               if(_loc4_ != null)
               {
                  if(_loc9_ != null)
                  {
                     _loc9_.apply(null,[false].concat(_loc3_));
                  }
                  unZip(param1.loader.data,_loc6_,_loc4_,_loc3_);
               }
               else
               {
                  unZip(param1.loader.data,_loc6_,_loc9_,_loc3_);
               }
               _loc9_ = null;
            }
         }
         if(_loc5_)
         {
            _loc8_ = param1.loader.id;
            _cache[_loc8_] = param2;
         }
         if(_loc9_ != null)
         {
            if(_loc3_ == null)
            {
               _loc3_ = [];
            }
            _loc3_.unshift(param2);
            _loc9_.apply(null,_loc3_);
         }
         param1.loader.onComplete.removeAll();
         param1.loader.onError.removeAll();
         param1.loader.onProgress.removeAll();
         param1.loader.destroy();
      }
      
      private function loadError(param1:ErrorSignal, param2:ILoader = null) : void
      {
         var _loc7_:String = null;
         var _loc6_:AssetLoader = null;
         var _loc4_:Array = null;
         var _loc10_:String = null;
         var _loc11_:Array = null;
         var _loc12_:int = 0;
         if(param2 == null)
         {
            param2 = param1.loader;
         }
         var _loc8_:Function = AbstractLoader(param2).callback;
         var _loc3_:Array = AbstractLoader(param2).callbackArgs;
         if(_loc3_ == null)
         {
            _loc3_ = [];
         }
         var _loc9_:Boolean = checkIsZip(String(_loc3_[0]));
         if(param2 is AssetLoader)
         {
            _loc6_ = param2 as AssetLoader;
            _loc4_ = [];
            if(_loc6_.fallbackPrefix != null)
            {
               _loc7_ = _loc6_.fallbackPrefix + removeAppStorageFromPath(_loc6_.failedIds[0]);
               if(PlatformUtils.isMobileOS && isWebUrl(_loc7_))
               {
                  _loc4_.push(removeAppStorageFromPath(_loc6_.failedIds[0]));
               }
               else
               {
                  _loc4_.push(_loc7_);
               }
            }
            else
            {
               this.ioError.dispatch(_loc6_.failedIds[0],param1.message);
            }
            for(var _loc5_:String in param2.data)
            {
               _cache[_loc5_] = param2.data[_loc5_];
            }
            _loc12_ = 0;
            while(_loc12_ < _loc6_.ids.length)
            {
               _loc10_ = _loc6_.ids[_loc12_];
               if(_loc6_.loadedIds.indexOf(_loc10_) < 0 && _loc6_.failedIds.indexOf(_loc10_) < 0)
               {
                  _loc4_.push(removeAppStorageFromPath(_loc10_));
               }
               _loc12_++;
            }
            if(_loc4_.length > 0)
            {
               param2.onComplete.removeAll();
               param2.onError.removeAll();
               param2.onProgress.removeAll();
               param2.destroy();
               if(PlatformUtils.isMobileOS && _loc7_ != null && isWebUrl(_loc7_))
               {
                  _loc11_ = [_loc4_,_loc6_.callback,_loc6_.callbackArgs];
                  _nativeMethods.saveFileToDownloads(_loc7_,removeServerPrefixFromPath(_loc7_),loadFiles,_loc11_);
               }
               else if(_loc4_.length > 0)
               {
                  loadFiles(_loc4_,_loc6_.callback,_loc6_.callbackArgs);
               }
               return;
            }
         }
         else
         {
            if(AbstractLoader(param2).fallbackPrefix != null)
            {
               _loc7_ = removeAppStorageFromPath(param2.id);
               _loc7_ = removeServerPrefixFromPath(_loc7_);
               _loc7_ = AbstractLoader(param2).fallbackPrefix + _loc7_;
               if(isWebUrl(_loc7_) && PlatformUtils.isMobileOS)
               {
                  _loc11_ = [removeAppStorageFromPath(param2.id),_loc8_,_loc3_];
                  _nativeMethods.saveFileToDownloads(_loc7_,removeServerPrefixFromPath(_loc7_),loadFile,_loc11_);
               }
               else
               {
                  loadFile(_loc7_,_loc8_,_loc3_);
               }
               return;
            }
            this.ioError.dispatch(param2.id,param1.message);
            _loc3_.unshift(null);
            if(_loc9_)
            {
               _loc3_ = new Array(true);
            }
         }
         if(Boolean(_loc8_))
         {
            _loc8_.apply(null,_loc3_);
         }
         param2.onComplete.removeAll();
         param2.onError.removeAll();
         param2.destroy();
      }
      
      public function removeAppStorageFromPath(param1:String) : String
      {
         var _loc2_:String = "app-storage:/";
         return param1.replace(_loc2_,"");
      }
      
      public function removeServerPrefixFromPath(param1:String) : String
      {
         var _loc2_:String = AppConfig.assetHost;
         return param1.replace(_loc2_,"");
      }
      
      public function setCache(param1:String, param2:*) : void
      {
         _cache[param1] = param2;
      }
      
      public function keepInCache(param1:String, param2:*) : void
      {
         _cacheExceptions[param1] = param2;
      }
      
      public function copyFileToStorage(param1:String) : void
      {
         if(this._nativeMethods)
         {
            this._nativeMethods.copyFileToStorage(param1);
         }
      }
      
      public function createFile(param1:ByteArray, param2:String) : void
      {
         if(this._nativeMethods)
         {
            this._nativeMethods.createFile(param1,param2);
         }
      }
      
      private function createFZip() : void
      {
         if(_fZip != null)
         {
            trace("WARNING : FileManager :: getDLCContent : fZip already exists, meaning zip is still in process, shouldn\'t retrieving another until the first is complete.");
         }
         _fZip = new FZip();
      }
      
      public function getDLCContent(param1:String, param2:Function = null, param3:Function = null, param4:Function = null, param5:String = "", param6:Array = null) : void
      {
         createFZip();
         if(param1.search(".zip") == -1)
         {
            param1 += ".zip";
         }
         if(param6 != null)
         {
            param6.unshift(param3);
            param6.unshift(param1);
         }
         else
         {
            param6 = new Array(param1,param3);
         }
         if(param5 == "")
         {
            param5 = getFullNetworkPath();
         }
         createLoader(param5 + param1,false,param2,param6,true,param4);
      }
      
      private function getFullNetworkPath() : String
      {
         var _loc1_:String = AppConfig.production ? "/zipfiles/PRD/" : "/zipfiles/DEV/";
         return "http://" + shellApi.siteProxy.fileHost + _loc1_ + AppConfig.zipfilesVersion + "/";
      }
      
      public function stopZipLoad(param1:String, param2:String = "") : void
      {
         if(param1.search(".zip") == -1)
         {
            param1 += ".zip";
         }
         if(param2 == "")
         {
            param2 = getFullNetworkPath();
         }
         stopLoad([param2 + param1]);
      }
      
      public function loadZip(param1:String, param2:Function = null, param3:Function = null, param4:Function = null, param5:String = "", param6:Array = null) : void
      {
         createFZip();
         if(param1.search(".zip") == -1)
         {
            param1 += ".zip";
         }
         if(param5 == "")
         {
            param5 = getFullNetworkPath();
         }
         createZipLoader(param5 + param1,param1,param2,param3,param4,false,param6,true);
      }
      
      public function installZip(param1:String, param2:Function = null, param3:Function = null, param4:Function = null, param5:Array = null) : void
      {
         var _loc6_:String = null;
         if(param1.search(".zip") == -1)
         {
            param1 += ".zip";
         }
         if(!this._nativeMethods.checkFileInStorage(param1))
         {
            if(this._nativeMethods.checkFileInApp(param1))
            {
               this._nativeMethods.copyFileToStorage(param1);
               _loc6_ = _nativeMethods.getFilePathInStorage(param1);
               createFZip();
               createZipLoader(param1,_loc6_,param2,param3,param4,false,param5,true);
            }
            else if(param2 != null)
            {
               param2.apply(null,[false].concat(param5));
            }
         }
         else
         {
            createFZip();
            _loc6_ = _nativeMethods.getFilePathInStorage(param1);
            createZipLoader(param1,_loc6_,param2,param3,param4,false,param5,true);
         }
      }
      
      private function createZipLoader(param1:String, param2:String, param3:Function = null, param4:Function = null, param5:Function = null, param6:Boolean = false, param7:Array = null, param8:Boolean = false) : void
      {
         var _loc9_:LoaderFactory = new LoaderFactory(shellApi.platform);
         var _loc10_:ILoader = _loc9_.produce(null,"AUTO",new URLRequest(param1));
         if(param8)
         {
            this.stoppableLoaders[param1] = _loc10_;
         }
         if(param5 != null)
         {
            _loc10_.onProgress.add(param5);
         }
         AbstractLoader(_loc10_).callback = param3;
         AbstractLoader(_loc10_).callbackArgs = param7;
         AbstractLoader(_loc10_).cache = param6;
         _loc10_.onComplete.addOnce(Command.create(zipFileLoaded,param2,param4));
         _loc10_.onError.addOnce(zipFileLoadError);
         _loc10_.start();
      }
      
      private function zipFileLoaded(param1:LoaderSignal, param2:*, param3:String, param4:Function = null) : void
      {
         var _loc7_:String = null;
         var _loc8_:Function = AbstractLoader(param1.loader).callback;
         var _loc5_:Array = AbstractLoader(param1.loader).callbackArgs;
         var _loc6_:Boolean = Boolean(AbstractLoader(param1.loader).cache);
         if(_loc8_ != null)
         {
            _loc8_.apply(null,[false].concat(_loc5_));
         }
         if(param4 != null)
         {
            unZip(param1.loader.data,param3,param4,_loc5_);
         }
         else
         {
            unZip(param1.loader.data,param3,_loc8_,_loc5_);
         }
         if(_loc6_)
         {
            _loc7_ = param1.loader.id;
            _cache[_loc7_] = param2;
         }
         param1.loader.onComplete.removeAll();
         param1.loader.onError.removeAll();
         param1.loader.onProgress.removeAll();
         param1.loader.destroy();
      }
      
      private function zipFileLoadError(param1:ErrorSignal, param2:ILoader = null) : void
      {
         if(param2 == null)
         {
            param2 = param1.loader;
         }
         var _loc4_:Function = AbstractLoader(param2).callback;
         var _loc3_:Array = AbstractLoader(param2).callbackArgs;
         this.ioError.dispatch(param2.id,param1.message);
         if(Boolean(_loc4_))
         {
            if(_loc3_ == null)
            {
               _loc3_ = [];
            }
            _loc3_.unshift(true);
            _loc4_.apply(null,_loc3_);
         }
         param2.onComplete.removeAll();
         param2.onError.removeAll();
         param2.destroy();
      }
      
      private function unZip(param1:ByteArray, param2:String, param3:Function = null, param4:Array = null) : void
      {
         var _loc9_:FZipFile = null;
         var _loc5_:String = null;
         var _loc8_:String = null;
         var _loc10_:ByteArray = null;
         if(_fZip == null)
         {
            _fZip = new FZip();
            trace("FileManager :: unZip : FZip was null, terminates unzip process.");
            if(param4 == null)
            {
               param4 = [];
            }
            param4.unshift(true);
            param3.apply(null,param4);
            return;
         }
         _fZip.loadBytes(param1);
         var _loc7_:int = int(_fZip.getFileCount());
         var _loc6_:int = 0;
         while(_loc6_ < _loc7_)
         {
            _loc9_ = _fZip.getFileAt(_loc6_);
            _loc6_++;
            _loc5_ = _loc9_.filename;
            _loc8_ = _loc5_.slice(_loc5_.lastIndexOf("."));
            _loc8_ = _loc8_.toLowerCase();
            _loc10_ = _loc9_.content;
            _loc10_.position = 0;
            switch(_loc8_)
            {
               case ".png":
               case ".jpg":
               case ".gif":
               case ".swf":
               case ".xml":
               case ".mp3":
                  createFile(_loc10_,_loc5_);
            }
         }
         _fZip.close();
         _fZip = null;
         if(_nativeMethods.checkFileInStorage(param2))
         {
            _nativeMethods.deleteFile(param2);
         }
         if(param3 != null)
         {
            if(param4 == null)
            {
               param4 = [];
            }
            param4.unshift(false);
            param3.apply(null,param4);
         }
      }
      
      private function isWebUrl(param1:String) : Boolean
      {
         var _loc2_:String = shellApi.serverPrefix;
         if(_loc2_ == null)
         {
            return false;
         }
         return param1.indexOf(_loc2_) > -1;
      }
      
      public function verifyFileLocation(param1:String, param2:Boolean = false) : String
      {
         if(this._nativeMethods && PlatformUtils.isMobileOS && !isWebUrl(param1))
         {
            if(this._nativeMethods.checkFileInStorage(param1))
            {
               return _nativeMethods.getFilePathInStorage(param1);
            }
            if(this._nativeMethods.checkFileInApp(param1))
            {
               this._nativeMethods.copyFileToStorage(param1);
               return _nativeMethods.getFilePathInApp(param1);
            }
            if(_nativeMethods.checkFileInDownloads(param1))
            {
               return _nativeMethods.checkFileInDownloads(param1);
            }
            trace(this," :: verifyFileLocation : File is not in the app or in storage : " + param1 + ".  Try to pull from server? : " + !param2);
            if(param2)
            {
               return null;
            }
            param1 = _nativeMethods.getFilePathInStorage(param1);
         }
         if(_manifestCheckManager)
         {
            param1 = _manifestCheckManager.verifyManifestPath(param1);
         }
         return param1;
      }
      
      private function checkIsZip(param1:String) : Boolean
      {
         return param1.search(".zip") != -1;
      }
      
      public function set nativeMethods(param1:INativeFileMethods) : void
      {
         _nativeMethods = param1;
      }
      
      public function get nativeMethods() : INativeFileMethods
      {
         return _nativeMethods;
      }
      
      public function get manifestCheckManager() : ManifestCheckManager
      {
         return _manifestCheckManager;
      }
   }
}

