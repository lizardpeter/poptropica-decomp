package game.scene.template
{
   import ash.core.Entity;
   import engine.components.Camera;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.components.SpatialWrap;
   import engine.creators.CameraLayerCreator;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import engine.group.Scene;
   import engine.systems.CameraSystem;
   import engine.systems.CameraZoomSystem;
   import engine.systems.RenderSystem;
   import engine.systems.SpatialWrapSystem;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import game.components.motion.TargetSpatial;
   import game.data.display.BitmapWrapper;
   import game.data.scene.CameraLayerData;
   import game.util.PerformanceUtils;
   import game.util.PlatformUtils;
   
   public class CameraGroup extends Group
   {
      
      public static const GROUP_ID:String = "cameraGroup";
      
      public static const CAMERA_ID:String = "camera";
      
      public static const LAYER_BACKGROUND:String = "background";
      
      public static const LAYER_BACKDROP:String = "backdrop";
      
      public static const LAYER_INTERACTIVE:String = "interactive";
      
      public var allowLayerGrid:Boolean = true;
      
      public function CameraGroup()
      {
         super();
         this.id = "cameraGroup";
      }
      
      public function setupScene(param1:Scene, param2:Number = 1, param3:Boolean = true) : void
      {
         param1.addChildGroup(this);
         param2 = create(param1,super.shellApi.viewportWidth,shellApi.viewportHeight,param1.sceneData.cameraLimits.width,param1.sceneData.cameraLimits.height,param1.sceneData.cameraLimits.x,param1.sceneData.cameraLimits.y,param3,param2);
         if(param1.sceneData.layers != null)
         {
            setupLayers(param1.sceneData.layers,param1.sceneData.cameraLimits.x,param1.sceneData.cameraLimits.y,param1.sceneData.cameraLimits.width,param1.sceneData.cameraLimits.height,param2);
         }
         super.shellApi.camera = super.getSystem(CameraSystem) as CameraSystem;
      }
      
      public function createCameraEntity(param1:DisplayObjectContainer, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number, param7:Number, param8:Number) : Entity
      {
         var _loc11_:Entity = new Entity();
         var _loc9_:Camera = new Camera(param2,param3,param4,param5,param6,param7);
         var _loc10_:Spatial = new Spatial(0,0);
         _loc10_.scale = param8;
         _loc9_.updateLimits(param8);
         _loc9_.scaleTarget = param8;
         _loc11_.add(_loc9_);
         _loc11_.add(_loc10_);
         _loc11_.add(new TargetSpatial(new Spatial(0,0)));
         _loc11_.add(new Id("camera"));
         _loc11_.add(new Display(param1));
         return _loc11_;
      }
      
      public function create(param1:Group, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number, param7:Number, param8:Boolean = true, param9:Number = 1) : Number
      {
         var _loc13_:Number = NaN;
         if(param4 * param9 < param2)
         {
            param9 = param2 / param4;
         }
         if(param5 * param9 < param3)
         {
            _loc13_ = param3 / param5;
            if(!isNaN(param9))
            {
               if(_loc13_ > param9)
               {
                  param9 = _loc13_;
               }
            }
            else
            {
               param9 = _loc13_;
            }
         }
         var _loc11_:CameraSystem = new CameraSystem();
         var _loc12_:DisplayGroup = super.parent as DisplayGroup;
         var _loc10_:Entity = createCameraEntity(_loc12_.container,param2,param3,param4,param5,param6,param7,param9);
         var _loc14_:Spatial = _loc10_.get(Spatial);
         _loc14_.scale = param9;
         _loc11_.camera = _loc10_.get(Camera);
         if(param8)
         {
            _loc14_.x = param2 * 0.5;
            _loc14_.y = param3 * 0.5;
         }
         _loc12_.addSystem(new RenderSystem(),92);
         _loc12_.addSystem(new CameraZoomSystem(),16);
         _loc12_.addSystem(_loc11_,17);
         _loc12_.addEntity(_loc10_);
         return param9;
      }
      
      public function setupLayers(param1:Dictionary, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number = 1) : void
      {
         var _loc10_:Entity = null;
         var _loc8_:Display = null;
         var _loc14_:CameraLayerData = null;
         var _loc15_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc16_:DisplayObjectContainer = null;
         var _loc7_:Array = null;
         var _loc11_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc9_:CameraLayerCreator = new CameraLayerCreator();
         var _loc12_:Array = getOrderedLayers(param1);
         compositeLayers(_loc12_);
         for each(_loc14_ in _loc12_)
         {
            if(!isNaN(_loc14_.width))
            {
               _loc15_ = _loc14_.width;
            }
            else
            {
               _loc15_ = param2 + param4;
            }
            if(!isNaN(_loc14_.height))
            {
               _loc17_ = _loc14_.height;
            }
            else
            {
               _loc17_ = param3 + param5;
            }
            _loc16_ = getCameraLayerAsset(_loc14_);
            _loc7_ = bitmapChildren(_loc14_,_loc16_);
            _loc11_ = 1;
            _loc13_ = 1;
            _loc10_ = _loc9_.create(_loc16_,_loc14_.rate,_loc14_.id,_loc14_.bitmap,_loc15_,_loc17_,_loc14_.offsetX,_loc14_.offsetY,param6,_loc14_.wrapX,_loc14_.wrapY,_loc13_,_loc11_,_loc14_.tileSize,super.shellApi.viewportWidth,super.shellApi.viewportHeight,_loc14_.autoScale,_loc14_.matchViewportSize,this.allowLayerGrid,param2,param3);
            _loc8_ = _loc10_.get(Display);
            sortBitmappedChildren(_loc7_,_loc8_.displayObject);
            if(_loc10_.get(SpatialWrap))
            {
               super.addSystem(new SpatialWrapSystem(),81);
            }
            DisplayGroup(super.parent).groupContainer.addChild(_loc8_.displayObject);
            super.parent.addEntity(_loc10_);
         }
      }
      
      private function bitmapChildren(param1:CameraLayerData, param2:DisplayObjectContainer) : Array
      {
         var _loc5_:BitmapWrapper = null;
         var _loc7_:DisplayObjectContainer = null;
         var _loc8_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc4_:int = 0;
         var _loc3_:Array = [];
         if(param1.elementsToBitmap.length > 0)
         {
            _loc8_ = 1;
            _loc6_ = 2800;
            _loc4_ = 0;
            while(_loc4_ < param1.elementsToBitmap.length)
            {
               _loc7_ = param2[param1.elementsToBitmap[_loc4_]];
               if(_loc7_ != null)
               {
                  if(PerformanceUtils.qualityLevel < 40)
                  {
                     _loc8_ = 0.5;
                  }
                  if(_loc7_.width * _loc8_ > _loc6_ || _loc7_.height * _loc8_ > _loc6_)
                  {
                     if(_loc7_.width > _loc7_.height)
                     {
                        _loc8_ = _loc6_ / (_loc7_.width * _loc8_);
                     }
                     else
                     {
                        _loc8_ = _loc6_ / (_loc7_.height * _loc8_);
                     }
                  }
                  _loc5_ = DisplayGroup(super.parent).convertToBitmapSprite(_loc7_,null,true,_loc8_);
                  if(!param1.hit && PlatformUtils.isMobileOS)
                  {
                     _loc3_.push(_loc5_);
                  }
               }
               _loc4_++;
            }
            if(_loc3_.length > 0)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc3_.length)
               {
                  _loc3_[_loc4_].depth = param2.getChildIndex(_loc3_[_loc4_].sprite);
                  _loc4_++;
               }
               _loc4_ = 0;
               while(_loc4_ < _loc3_.length)
               {
                  param2.removeChild(_loc3_[_loc4_].sprite);
                  _loc4_++;
               }
            }
         }
         return _loc3_;
      }
      
      private function sortBitmappedChildren(param1:Array, param2:DisplayObjectContainer) : void
      {
         var _loc3_:int = 0;
         if(param1.length > 0)
         {
            param1.sortOn("depth",16);
            _loc3_ = 0;
            while(_loc3_ < param1.length)
            {
               param2.addChild(param1[_loc3_].sprite);
               _loc3_++;
            }
         }
      }
      
      private function compositeLayers(param1:Array) : void
      {
         var _loc14_:CameraLayerData = null;
         var _loc7_:DisplayObjectContainer = null;
         var _loc5_:DisplayObjectContainer = null;
         var _loc4_:String = null;
         var _loc12_:String = null;
         var _loc16_:* = undefined;
         var _loc2_:Boolean = false;
         var _loc15_:CameraLayerData = null;
         var _loc3_:DisplayObjectContainer = null;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         var _loc11_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:int = PerformanceUtils.qualityLevel;
         var _loc13_:int = int(param1.length);
         _loc9_ = _loc13_ - 1;
         while(_loc9_ >= 0)
         {
            _loc14_ = param1[_loc9_];
            _loc12_ = _loc14_.condition;
            _loc16_ = _loc14_.conditionValue;
            _loc2_ = false;
            if(_loc14_.id == "backdrop" && _loc12_ == null)
            {
               _loc12_ = "merge";
               _loc16_ = "background";
            }
            if(_loc12_ == "hide")
            {
               _loc10_ = _loc16_.substring(0,1);
               _loc11_ = int(_loc16_.substring(1));
               if(_loc10_ == "-")
               {
                  if(_loc6_ < _loc11_)
                  {
                     _loc2_ = true;
                  }
               }
               else if(_loc10_ == "+")
               {
                  if(_loc6_ > _loc11_)
                  {
                     _loc2_ = true;
                  }
               }
               else if(_loc6_ != _loc11_)
               {
                  _loc2_ = true;
               }
            }
            else if(_loc12_ == "merge" || _loc12_ == "alwaysMerge")
            {
               if(_loc6_ < 50 || _loc12_ == "alwaysMerge")
               {
                  _loc5_ = getCameraLayerAsset(_loc14_);
                  _loc8_ = 0;
                  while(_loc8_ < param1.length)
                  {
                     _loc15_ = param1[_loc8_];
                     if(_loc16_.indexOf(_loc15_.id) > -1)
                     {
                        _loc7_ = getCameraLayerAsset(_loc15_);
                        if(_loc15_.absoluteFilePaths)
                        {
                           _loc4_ = _loc15_.asset;
                        }
                        else
                        {
                           _loc4_ = super.shellApi.assetPrefix + Scene(super.parent).groupPrefix + _loc15_.asset;
                        }
                        break;
                     }
                     _loc8_++;
                  }
                  if(_loc7_ != null)
                  {
                     if(_loc16_.indexOf("placeOver") > -1)
                     {
                        _loc3_ = _loc5_;
                        _loc5_ = _loc7_;
                        _loc7_ = _loc3_;
                     }
                     _loc5_.addChild(_loc7_);
                     super.shellApi.setCache(_loc4_,_loc5_);
                     _loc2_ = true;
                  }
               }
            }
            else if(_loc12_ == "platform")
            {
               if((_loc16_ == "mobile" || _loc16_ == "tablet") && !PlatformUtils.isMobileOS || _loc16_ == "desktop" && PlatformUtils.isMobileOS)
               {
                  _loc2_ = true;
               }
            }
            if(_loc2_)
            {
               param1.splice(param1.indexOf(_loc14_),1);
            }
            _loc9_--;
         }
      }
      
      public function setZoomByMotionTarget(param1:Motion, param2:Number = 1, param3:Number = 1) : void
      {
         var _loc4_:CameraZoomSystem = super.parent.getSystem(CameraZoomSystem) as CameraZoomSystem;
         if(_loc4_ == null)
         {
            _loc4_ = new CameraZoomSystem();
            super.addSystem(_loc4_,17);
         }
         _loc4_.maxCameraScale = param2;
         _loc4_.minCameraScale = param3;
         _loc4_.target = param1;
         _loc4_.scaleByMotion = true;
      }
      
      public function setTarget(param1:Spatial, param2:Boolean = false) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:CameraSystem = super.parent.getSystem(CameraSystem) as CameraSystem;
         _loc4_.target = param1;
         if(param2)
         {
            _loc3_ = _loc4_.rate;
            _loc4_.rate = 1;
            _loc4_.update(1);
            _loc4_.rate = _loc3_;
            _loc4_.startUpdateCheck();
            _loc4_.updateCheckComplete.addOnce(cameraUpdateDone);
         }
      }
      
      public function getOrderedLayers(param1:Dictionary) : Array
      {
         var _loc4_:CameraLayerData = null;
         var _loc3_:Dictionary = null;
         var _loc7_:uint = 0;
         var _loc2_:Array = [];
         var _loc6_:Vector.<String> = super.shellApi.getEvents().slice();
         _loc6_.unshift("default");
         for each(_loc3_ in param1)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc6_.length)
            {
               if(_loc3_[_loc6_[_loc7_]])
               {
                  _loc4_ = _loc3_[_loc6_[_loc7_]];
               }
               _loc7_++;
            }
            if(_loc4_)
            {
               _loc2_.push(_loc4_);
               for each(var _loc5_:CameraLayerData in _loc3_)
               {
                  if(_loc5_ != _loc4_)
                  {
                     getCameraLayerAsset(_loc5_);
                  }
               }
               _loc4_ = null;
            }
         }
         _loc2_.sortOn("zIndex",16);
         return _loc2_;
      }
      
      private function getCameraLayerAsset(param1:CameraLayerData) : DisplayObjectContainer
      {
         if(param1.asset != null)
         {
            if(param1.absoluteFilePaths)
            {
               return super.shellApi.getFile(param1.asset,true);
            }
            return DisplayGroup(super.parent).getAsset(param1.asset,true);
         }
         return new Sprite();
      }
      
      private function cameraUpdateDone() : void
      {
         super.groupReady();
      }
      
      public function set target(param1:Spatial) : void
      {
         CameraSystem(super.parent.getSystem(CameraSystem)).target = param1;
      }
      
      public function get target() : Spatial
      {
         return CameraSystem(super.parent.getSystem(CameraSystem)).target;
      }
      
      public function set rate(param1:Number) : void
      {
         CameraSystem(super.parent.getSystem(CameraSystem)).rate = param1;
      }
      
      public function get rate() : Number
      {
         return CameraSystem(super.parent.getSystem(CameraSystem)).rate;
      }
      
      public function set zoomTarget(param1:Number) : void
      {
         CameraZoomSystem(super.parent.getSystem(CameraZoomSystem)).scaleTarget = param1;
      }
      
      public function get zoomTarget() : Number
      {
         return CameraZoomSystem(super.parent.getSystem(CameraZoomSystem)).scaleTarget;
      }
      
      public function set zoomRate(param1:Number) : void
      {
         CameraZoomSystem(super.parent.getSystem(CameraZoomSystem)).scaleRate = param1;
      }
      
      public function get zoomRate() : Number
      {
         return CameraZoomSystem(super.parent.getSystem(CameraZoomSystem)).scaleRate;
      }
      
      public function set zoomByMotion(param1:Boolean) : void
      {
         CameraZoomSystem(super.parent.getSystem(CameraZoomSystem)).scaleByMotion = param1;
      }
      
      public function get zoomByMotion() : Boolean
      {
         return CameraZoomSystem(super.parent.getSystem(CameraZoomSystem)).scaleByMotion;
      }
      
      public function set zoomMotionTarget(param1:Motion) : void
      {
         CameraZoomSystem(super.parent.getSystem(CameraZoomSystem)).target = param1;
      }
      
      public function get zoomMotionTarget() : Motion
      {
         return CameraZoomSystem(super.parent.getSystem(CameraZoomSystem)).target;
      }
   }
}

