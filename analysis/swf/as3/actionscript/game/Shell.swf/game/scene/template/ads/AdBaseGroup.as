package game.scene.template.ads
{
   import ash.core.Entity;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.group.DisplayGroup;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.components.motion.FollowTarget;
   import game.data.ads.AdData;
   import game.data.scene.CameraLayerData;
   import game.data.scene.SceneData;
   import game.managers.ads.AdManager;
   import game.managers.ads.AdManagerBrowser;
   import game.scene.template.PlatformerGameScene;
   import game.util.SceneUtil;
   import game.util.TimelineUtils;
   import game.utils.AdUtils;
   
   public class AdBaseGroup extends DisplayGroup
   {
      
      public var brandedClips:Array;
      
      private var _vcHotSpot:MovieClip;
      
      private var _brandingRemoved:Boolean = false;
      
      protected var _parentScene:PlatformerGameScene;
      
      protected var _adManager:AdManager;
      
      protected var _adData:AdData;
      
      protected var _sceneData:SceneData;
      
      protected var _adOffsetY:int = 0;
      
      protected var _adOffsetX:int = 0;
      
      protected var _offsetX:int = 0;
      
      protected var _offsetY:int = 0;
      
      protected var _rolloverText:Entity;
      
      public function AdBaseGroup(container:DisplayObjectContainer = null, adManager:AdManager = null)
      {
         super(container);
         _adManager = adManager;
      }
      
      public function prepAdGroup(scene:PlatformerGameScene) : Boolean
      {
         _parentScene = scene;
         shellApi = scene.shellApi;
         return true;
      }
      
      protected function sceneXMLLoaded(sceneXML:XML) : Boolean
      {
         if(sceneXML == null)
         {
            trace("Error :: AdBaseGroup :: No scene.xml for ad. No ad loaded for " + _adData.campaign_name);
            shellApi.track("MissingAd","MissingXML",_adData.campaign_name);
            return false;
         }
         AdUtils.checkBranding(_parentScene,_adData.campaign_name);
         return true;
      }
      
      protected function mergeProcessor(adFile:*, adURL:String, originalFile:*, originalUrl:String) : Boolean
      {
         var displayOffsetX:Number = NaN;
         var displayOffsetY:Number = NaN;
         var nextChild:MovieClip = null;
         var addedChild:MovieClip = null;
         var vcHotSpot:* = null;
         var hasBranding:Boolean = false;
         var videoList:Array = null;
         var i:int = 0;
         var bitmapHitsClip:MovieClip = null;
         var isBranded:Boolean = false;
         var layerId:String = null;
         var layerData:CameraLayerData = null;
         if(adURL.indexOf("npcs.xml") != -1)
         {
            for each(var position_node:XML in adFile..position)
            {
               position_node.x = parseInt(position_node.x) + _offsetX;
               position_node.y = parseInt(position_node.y) + _offsetY;
            }
         }
         else if(adURL.indexOf(".swf") != -1)
         {
            displayOffsetX = _offsetX;
            displayOffsetY = _offsetY;
            if(_adOffsetY < 0)
            {
               displayOffsetX = _offsetX - _adOffsetX;
               displayOffsetY = _offsetY - _adOffsetY;
            }
            if(adURL.indexOf("interactive.swf") != -1 || adURL.indexOf("hits.swf") != -1)
            {
               if(!originalFile)
               {
                  if(adURL.indexOf("interactive.swf") > -1)
                  {
                     originalUrl = originalUrl.replace("interactive.swf","hits.swf");
                  }
                  else if(adURL.indexOf("hits.swf") > -1)
                  {
                     originalUrl = originalUrl.replace("hits.swf","interactive.swf");
                  }
                  originalFile = shellApi.getFile(originalUrl);
               }
               hasBranding = false;
               videoList = [];
               for(i = adFile.numChildren - 1; i != -1; i--)
               {
                  nextChild = adFile.getChildAt(i);
                  if(nextChild.name == "bitmapHits")
                  {
                     if(originalFile.bitmapHits == null)
                     {
                        bitmapHitsClip = new MovieClip();
                        bitmapHitsClip = MovieClip(originalFile.addChild(bitmapHitsClip));
                        originalFile.bitmapHits = bitmapHitsClip;
                        bitmapHitsClip.name = "bitmapHits";
                     }
                     addedChild = originalFile.bitmapHits.addChild(adFile.bitmapHits);
                  }
                  else
                  {
                     isBranded = nextChild.name.toLowerCase().indexOf("branded") != -1;
                     if(isBranded)
                     {
                        hasBranding = true;
                     }
                     if(_brandingRemoved && isBranded)
                     {
                        trace("Branding: expired clip: " + nextChild.name);
                        continue;
                     }
                     addedChild = originalFile.addChildAt(nextChild,0);
                     originalFile[addedChild.name] = addedChild;
                     if(isBranded)
                     {
                        trace("Branding: branded clip: " + nextChild.name);
                        if(brandedClips == null)
                        {
                           brandedClips = [];
                        }
                        brandedClips.push(addedChild);
                     }
                     if(nextChild.name.indexOf("videoContainer") != -1)
                     {
                        videoList.push(addedChild);
                     }
                  }
                  addedChild.alpha = nextChild.alpha;
                  if(nextChild.name.indexOf("message") == 0)
                  {
                     addedChild.visible = false;
                  }
                  addedChild.x += displayOffsetX;
                  addedChild.y += displayOffsetY;
                  processClipByName(nextChild.name,addedChild);
               }
               if(hasBranding)
               {
                  for each(var video:MovieClip in videoList)
                  {
                     if(_brandingRemoved)
                     {
                        originalFile.removeChild(video);
                     }
                     else
                     {
                        brandedClips.push(video);
                     }
                  }
               }
               processInteractiveLayer(adFile);
               if(_rolloverText)
               {
                  if(_vcHotSpot)
                  {
                     _vcHotSpot.addEventListener("rollOver",showRolloverText);
                     _vcHotSpot.addEventListener("rollOut",hideRolloverText);
                  }
                  else
                  {
                     trace("AdBaseGroup: error: missing hotspot for rollover text. It must be named \'poster\' or \'hotspot\'");
                  }
               }
               return false;
            }
            adFile.x += displayOffsetX;
            adFile.y += displayOffsetY;
            layerId = getIdFromLayerUrl(adURL);
            layerData = SceneUtil.getCameraLayerDataById(_sceneData,"custom_" + layerId);
            if(layerData != null)
            {
               if(layerData.condition == "alwaysMerge" || layerData.id.indexOf("background") != -1)
               {
                  _parentScene.sceneData.layers[layerData.id] = new Dictionary();
                  _parentScene.sceneData.layers[layerData.id]["default"] = layerData;
                  layerData.asset = adURL;
                  layerData.absoluteFilePaths = true;
                  layerData.condition = "alwaysMerge";
                  layerData.conditionValue = ["background","placeOver"];
                  return false;
               }
            }
            if(addChildAdToBackground(adFile))
            {
               return false;
            }
         }
         return true;
      }
      
      protected function processInteractiveLayer(adFile:MovieClip) : void
      {
      }
      
      protected function processClipByName(name:String, addedChild:MovieClip) : void
      {
         var display:Display = null;
         var followTarget:FollowTarget = null;
         switch(name)
         {
            case "poster":
            case "hotspot":
               _vcHotSpot = addedChild;
               break;
            case "rolloverText":
               trace("AdBaseGroup: Create floating rollover text for vendor cart");
               _rolloverText = new Entity();
               _rolloverText.add(new Spatial(addedChild.x,addedChild.y));
               display = new Display(addedChild);
               display.visible = false;
               _rolloverText.add(display);
               addedChild.mouseEnabled = false;
               addedChild.mouseChildren = false;
               _parentScene.addEntity(_rolloverText);
               followTarget = new FollowTarget();
               followTarget.target = _parentScene.shellApi.inputEntity.get(Spatial);
               followTarget.rate = 1;
               followTarget.applyCameraOffset = true;
               _rolloverText.add(followTarget);
               break;
            case "animation":
               TimelineUtils.convertClip(addedChild,_parentScene);
         }
      }
      
      private function addChildAdToBackground(adFile:MovieClip) : Boolean
      {
         var gender:String = null;
         var layerData:CameraLayerData = null;
         var allLayerData:Dictionary = null;
         var n:uint = 0;
         var tempLayerData:CameraLayerData = null;
         var clip:MovieClip = adFile["bgVector"];
         if(clip != null)
         {
            gender = shellApi.profileManager.active.gender;
            if(gender == null)
            {
               gender = "male";
            }
            if(clip["boy"] != null && gender == "female")
            {
               clip["boy"].visible = false;
            }
            if(clip["girl"] != null && gender == "male")
            {
               clip["girl"].visible = false;
            }
         }
         var events:Vector.<String> = shellApi.getEvents().slice();
         events.unshift("default");
         for each(allLayerData in _parentScene.sceneData.layers)
         {
            for(n = 0; n < events.length; )
            {
               tempLayerData = allLayerData[events[n]];
               if(tempLayerData)
               {
                  if(tempLayerData.id == "background" || layerData == null && tempLayerData.id.indexOf("background") != -1)
                  {
                     layerData = tempLayerData;
                  }
               }
               n++;
            }
         }
         if(layerData)
         {
            clip = shellApi.getFile(shellApi.assetPrefix + _parentScene.groupPrefix + layerData.asset);
            clip.addChild(adFile);
            return true;
         }
         clip = shellApi.getFile(shellApi.assetPrefix + _parentScene.groupPrefix + "background.swf");
         if(clip)
         {
            clip.addChild(adFile);
            return true;
         }
         return false;
      }
      
      private function getIdFromLayerUrl(url:String) : String
      {
         var parts:Array = url.split("/");
         var filePath:String = parts[parts.length - 1];
         return filePath.substring(0,filePath.length - 4);
      }
      
      public function removeBranding() : void
      {
         var adVideoGroup:DisplayGroup = null;
         if(!_brandingRemoved)
         {
            _brandingRemoved = true;
            _adData.unbranded = true;
            for each(var clip:MovieClip in brandedClips)
            {
               trace("Branding: remove branding: " + clip.name);
               clip.visible = false;
               clip.y += 99999;
            }
            adVideoGroup = shellApi.groupManager.getGroupById("AdVideoGroup") as DisplayGroup;
            if(adVideoGroup)
            {
               if(adVideoGroup.hasOwnProperty("removeAll"))
               {
                  adVideoGroup["removeAll"]();
               }
            }
            if(_adManager.campaignStreetType == "Main Street" && _adManager.getAdData("Wrapper",false))
            {
               AdManagerBrowser(_adManager).wrapperManager.expireMainStreetWrapper();
            }
         }
      }
      
      private function showRolloverText(aEvent:MouseEvent) : void
      {
         Display(_rolloverText.get(Display)).visible = true;
      }
      
      private function hideRolloverText(aEvent:MouseEvent) : void
      {
         if(_rolloverText && _rolloverText.get(Display))
         {
            Display(_rolloverText.get(Display)).visible = false;
         }
      }
   }
}

