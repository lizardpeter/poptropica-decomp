package game.managers
{
   import engine.ShellApi;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import game.util.DataUtils;
   
   public class ManifestCheckManager
   {
      
      public static const MANIFEST_FILE:String = "mobileAssets.txt";
      
      public var manifests_global:Array = new Array("start","hub","map");
      
      public var manifest_exclusions:Array = new Array("mobileAssets.txt","data/dlc");
      
      private var _assetManifests:Dictionary;
      
      public var logManifest:Boolean = false;
      
      public var loadedFiles:Array;
      
      private var _lastLoggedIsland:String = "";
      
      private var _shellApi:ShellApi;
      
      public function ManifestCheckManager(param1:ShellApi)
      {
         super();
         _shellApi = param1;
         _assetManifests = new Dictionary(true);
      }
      
      public function loadManifests(param1:Array = null, param2:Array = null, param3:Function = null) : void
      {
         var _loc6_:int = 0;
         var _loc5_:String = null;
         var _loc4_:Array = [];
         if(param1 == null)
         {
            param1 = [];
         }
         _loc6_ = 0;
         while(_loc6_ < manifests_global.length)
         {
            _loc5_ = manifests_global[_loc6_];
            if(param1.indexOf(_loc5_) == -1)
            {
               param1.push(manifests_global[_loc6_]);
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_.push(_shellApi.fileManager.dataPrefix + "scenes/" + param1[_loc6_] + "/" + "mobileAssets.txt");
            _loc6_++;
         }
         if(param2 != null)
         {
            _loc6_ = 0;
            while(_loc6_ < param2.length)
            {
               manifests_global.push(param2[_loc6_]);
               _loc4_.push(_shellApi.fileManager.dataPrefix + "bundles/" + param2[_loc6_] + "/" + "mobileAssets.txt");
               _loc6_++;
            }
         }
         if(_loc4_.length > 0)
         {
            _shellApi.fileManager.loadFiles(_loc4_,parseManifest,[_loc4_,param3]);
            return;
         }
         if(param3 != null)
         {
            param3();
         }
      }
      
      private function parseManifest(param1:Array, param2:Function) : void
      {
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc7_:String = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc3_ = _shellApi.fileManager.getFile(param1[_loc5_]);
            if(_loc3_ != null)
            {
               _loc7_ = String(param1[_loc5_]).split("/")[2];
               _assetManifests[_loc7_] = new Vector.<String>();
               _loc4_ = _loc3_.split("\n");
               _loc6_ = 0;
               while(_loc6_ < _loc4_.length)
               {
                  _loc4_[_loc6_] = _loc4_[_loc6_].replace("\r","");
                  if(_loc4_[_loc6_] != "" && _loc4_[_loc6_] != " ")
                  {
                     _assetManifests[_loc7_].push(_loc4_[_loc6_]);
                  }
                  _loc6_++;
               }
            }
            _loc5_++;
         }
         if(param2 != null)
         {
            param2();
         }
      }
      
      public function verifyManifestPath(param1:String) : String
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < manifest_exclusions.length)
         {
            if(param1.indexOf(manifest_exclusions[_loc3_]) != -1)
            {
               return param1;
            }
            _loc3_++;
         }
         var _loc2_:Vector.<String> = _assetManifests[_shellApi.island];
         if(_loc2_)
         {
            if(_loc2_.indexOf(param1) != -1)
            {
               return param1;
            }
         }
         else
         {
            _shellApi.fileManager.ioError.dispatch(_shellApi.island,"Island missing manifest.");
         }
         _loc3_ = 0;
         while(_loc3_ < manifests_global.length)
         {
            _loc2_ = _assetManifests[manifests_global[_loc3_]];
            if(_loc2_)
            {
               if(_loc2_.indexOf(param1) != -1)
               {
                  return param1;
               }
            }
            _loc3_++;
         }
         _shellApi.fileManager.ioError.dispatch("File missing from manifest",param1);
         return param1;
      }
      
      private function setupManifetsLogging() : void
      {
         loadedFiles = [];
      }
      
      public function saveFiles(param1:Array = null) : void
      {
         var _loc2_:int = 0;
         if(!DataUtils.validString(_shellApi.island))
         {
            saveIslandManifest("hub");
         }
         else
         {
            saveIslandManifest(_shellApi.island);
         }
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            this.saveUrlForLogging(param1[_loc2_]);
            _loc2_++;
         }
      }
      
      public function saveFile(param1:String) : void
      {
         if(!DataUtils.validString(_shellApi.island))
         {
            saveIslandManifest("hub");
         }
         else
         {
            saveIslandManifest(_shellApi.island);
         }
         this.saveUrlForLogging(param1);
      }
      
      public function saveUrlForLogging(param1:String) : void
      {
         param1 = param1.replace("app-storage:/","");
         param1 = param1.replace("app:/","");
         if(this.loadedFiles.lastIndexOf(param1) == -1)
         {
            this.loadedFiles.push(param1);
            this.loadedFiles.push("\n");
         }
      }
      
      private function saveIslandManifest(param1:String) : void
      {
         var _loc3_:ByteArray = null;
         var _loc2_:String = null;
         var _loc5_:RegExp = null;
         var _loc4_:String = null;
         if(param1 != _lastLoggedIsland)
         {
            if(_lastLoggedIsland != "")
            {
               _loc3_ = new ByteArray();
               _loc2_ = String(loadedFiles);
               _loc5_ = /[,]/g;
               _loc4_ = _loc2_.replace(_loc5_,"");
               _loc3_.writeObject(_loc4_);
               _shellApi.fileManager.createFile(_loc3_,"data/scenes/" + _lastLoggedIsland + "/mobileAssets.txt");
               loadedFiles.length = 0;
            }
            _lastLoggedIsland = param1;
         }
      }
      
      public function get logging() : Boolean
      {
         return logManifest;
      }
   }
}

