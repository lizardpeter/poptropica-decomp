package game.managers
{
   import engine.group.Scene;
   import flash.display.MovieClip;
   import game.data.character.LookAspectData;
   import game.data.character.LookData;
   import game.data.character.LookParser;
   import game.data.scene.SceneData;
   import game.data.scene.SceneParser;
   import game.util.DataUtils;
   import org.osflash.signals.Signal;
   
   public class SceneDataManager
   {
      
      public var loaded:Signal;
      
      public var filesLoaded:Signal;
      
      private var _scene:Scene;
      
      private const SHARED_PATH:String = "scenes/shared/";
      
      public function SceneDataManager(param1:Scene)
      {
         super();
         this.loaded = new Signal();
         this.filesLoaded = new Signal(Array);
         _scene = param1;
      }
      
      public function loadSceneConfiguration(param1:String = null, param2:String = null, param3:Function = null, param4:Function = null) : void
      {
         if(!DataUtils.validString(param1))
         {
            param1 = "scene.xml";
         }
         if(param2 == null)
         {
            param2 = _scene.groupPrefix;
         }
         var _loc6_:String = getFullUrl(param1,param2);
         var _loc5_:XML = _scene.shellApi.getFile(_loc6_);
         if(_loc5_ == null)
         {
            _scene.shellApi.loadFile(_loc6_,parseSceneData,param2,param3);
         }
         else
         {
            parseSceneData(_loc5_,param2,param3,param4);
         }
      }
      
      public function mergeSceneFiles(param1:Array = null, param2:String = "", param3:String = null, param4:Function = null) : void
      {
         var _loc6_:* = undefined;
         var _loc7_:* = undefined;
         var _loc10_:String = null;
         var _loc9_:String = null;
         var _loc8_:String = null;
         var _loc5_:Array = null;
         var _loc11_:int = 0;
         if(param3 != null)
         {
            if(param1 != null)
            {
               _loc11_ = 0;
               for(; _loc11_ < param1.length; _loc11_++)
               {
                  _loc10_ = getFullUrl(param1[_loc11_],param2);
                  if(param1[_loc11_].indexOf(_scene.shellApi.assetPrefix) > -1 || param1[_loc11_].indexOf(_scene.shellApi.dataPrefix) > -1)
                  {
                     _loc8_ = param1[_loc11_];
                     _loc5_ = _loc8_.split("/");
                     _loc8_ = _loc5_[_loc5_.length - 1];
                     _loc9_ = getFullUrl(_loc8_,param3);
                  }
                  else
                  {
                     _loc9_ = getFullUrl(param1[_loc11_],param3);
                  }
                  _loc6_ = _scene.shellApi.getFile(_loc10_);
                  if(_loc6_ != null)
                  {
                     _loc7_ = _scene.shellApi.getFile(_loc9_);
                     if(param4 != null)
                     {
                        if(!param4.apply(null,[_loc6_,_loc10_,_loc7_,_loc9_]))
                        {
                           continue;
                        }
                     }
                     if(_loc10_.indexOf(".xml") > -1)
                     {
                        if(_loc7_ != null)
                        {
                           _loc7_ = DataUtils.mergeXML(_loc6_.copy(),_loc7_,"combine");
                        }
                        else
                        {
                           _loc7_ = _loc6_.copy();
                        }
                        _scene.shellApi.setCache(_loc9_,_loc7_);
                     }
                     else if(_loc10_.indexOf(".swf") > -1)
                     {
                        if(_loc7_ != null && (_loc10_.indexOf("interactive.swf") > -1 || _loc10_.indexOf("hits.swf") > -1))
                        {
                           mergeHits(_loc6_,_loc7_);
                        }
                        else if(_loc7_ != null)
                        {
                           _loc7_.addChild(_loc6_);
                        }
                        else
                        {
                           _scene.shellApi.setCache(_loc9_,_loc6_);
                        }
                     }
                  }
               }
            }
         }
      }
      
      private function getFullUrl(param1:String, param2:String = "") : String
      {
         var _loc3_:String = null;
         var _loc4_:String = _scene.shellApi.assetPrefix;
         if(param1.indexOf(".xml") > -1)
         {
            _loc4_ = _scene.shellApi.dataPrefix;
         }
         if(param1.indexOf(_loc4_) > -1)
         {
            _loc3_ = param1;
         }
         else
         {
            _loc3_ = _loc4_ + param2 + param1;
         }
         return _loc3_;
      }
      
      private function parseSceneData(param1:XML, param2:String, param3:Function = null, param4:Function = null) : void
      {
         var _loc5_:SceneParser = null;
         var _loc9_:SceneData = null;
         var _loc8_:Array = null;
         var _loc7_:Array = null;
         var _loc11_:int = 0;
         var _loc6_:Number = NaN;
         var _loc10_:LookData = null;
         if(param1 != null)
         {
            _loc5_ = new SceneParser();
            _loc9_ = _loc5_.parse(param1,_scene.shellApi);
            _loc8_ = _loc9_.data.concat(_loc9_.assets);
            if(param2 == _scene.groupPrefix)
            {
               _loc9_.absoluteFilePaths.push("scenes/shared/" + "dialog.xml");
               if(_loc9_.prependTypePath)
               {
                  _loc7_ = [];
                  _loc11_ = 0;
                  while(_loc11_ < _loc9_.absoluteFilePaths.length)
                  {
                     _loc7_.push(getFullUrl(_loc9_.absoluteFilePaths[_loc11_]));
                     _loc11_++;
                  }
                  _loc9_.absoluteFilePaths = _loc7_;
               }
               if(_loc9_.hasPlayer)
               {
                  if(isNaN(_scene.shellApi.profileManager.active.lastX) || isNaN(_scene.shellApi.profileManager.active.lastY))
                  {
                     _scene.shellApi.profileManager.active.lastX = _loc9_.startPosition.x;
                     _scene.shellApi.profileManager.active.lastY = _loc9_.startPosition.y;
                     _scene.shellApi.profileManager.active.lastDirection = _loc9_.startDirection;
                  }
                  if(param1.player.hasOwnProperty("skin"))
                  {
                     _loc6_ = _scene.shellApi.profileManager.active.look.gender;
                     _loc10_ = new LookData();
                     if(_loc6_ == 0)
                     {
                        _loc10_ = _loc9_.hasPlayer ? LookParser.parseChar(XML(param1.player.skin.girlLook)) : null;
                     }
                     else
                     {
                        _loc10_ = _loc9_.hasPlayer ? LookParser.parseChar(XML(param1.player.skin.boyLook)) : null;
                     }
                     if(_loc10_.getValue("skinColor") == null)
                     {
                        _loc10_.applyAspect(new LookAspectData("skinColor",_scene.shellApi.profileManager.active.look.skinColor));
                     }
                     if(_loc10_.getValue("hairColor") == null)
                     {
                        _loc10_.applyAspect(new LookAspectData("hairColor",_scene.shellApi.profileManager.active.look.hairColor));
                     }
                     _loc10_.applyAspect(new LookAspectData("gender",_scene.shellApi.profileManager.active.gender));
                     _scene.shellApi.saveLook(_loc10_);
                  }
               }
               _scene.sceneData = _loc9_;
            }
            loadSceneFiles(_loc8_,_loc9_.absoluteFilePaths,param2,param3);
         }
         else
         {
            trace("ERROR :: SceneDataManager :: parseSceneData : sceneXml received was null, TODO :: hand this error case.");
            if(param4 != null)
            {
               param4();
            }
         }
      }
      
      private function loadSceneFiles(param1:Array, param2:Array, param3:String, param4:Function = null) : void
      {
         var _loc5_:Array = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         if(param1.length > 0)
         {
            _loc5_ = [];
            _loc7_ = 0;
            while(_loc7_ < param1.length)
            {
               _loc6_ = getFullUrl(param1[_loc7_],param3);
               if(_scene.shellApi.getFile(_loc6_) == null)
               {
                  _loc5_.push(_loc6_);
               }
               _loc7_++;
            }
            _loc5_ = _loc5_.concat(param2);
            if(_loc5_.length > 0)
            {
               _scene.shellApi.loadFiles(_loc5_,sceneFilesLoaded,param1.concat(param2),param4);
               return;
            }
         }
         sceneFilesLoaded();
      }
      
      private function sceneFilesLoaded(param1:Array = null, param2:Function = null) : void
      {
         loaded.dispatch();
         filesLoaded.dispatch(param1);
         if(param2 != null)
         {
            param2.apply(null,[param1]);
         }
      }
      
      private function mergeHits(param1:*, param2:*) : void
      {
         var _loc4_:MovieClip = null;
         var _loc3_:MovieClip = null;
         while(param1.numChildren > 0)
         {
            _loc4_ = param1.getChildAt(0);
            if(_loc4_.name == "bitmapHits")
            {
               _loc3_ = param2.bitmapHits.addChild(param1.bitmapHits);
            }
            else
            {
               _loc3_ = param2.addChild(_loc4_);
               param2[_loc3_.name] = _loc3_;
            }
         }
      }
   }
}

