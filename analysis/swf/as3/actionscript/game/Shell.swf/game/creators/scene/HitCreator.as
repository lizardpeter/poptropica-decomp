package game.creators.scene
{
   import ash.core.Component;
   import ash.core.Entity;
   import engine.ShellApi;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Motion;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.components.audio.HitAudio;
   import game.components.entity.Sleep;
   import game.components.entity.collider.BitmapCollider;
   import game.components.entity.collider.SceneCollider;
   import game.components.entity.collider.WaterCollider;
   import game.components.hit.BitmapHit;
   import game.components.hit.Bounce;
   import game.components.hit.BounceWire;
   import game.components.hit.Ceiling;
   import game.components.hit.Climb;
   import game.components.hit.CurrentHit;
   import game.components.hit.EntityIdList;
   import game.components.hit.Hazard;
   import game.components.hit.Mover;
   import game.components.hit.Platform;
   import game.components.hit.PlatformRebound;
   import game.components.hit.Radial;
   import game.components.hit.Wall;
   import game.components.hit.Water;
   import game.components.hit.Zone;
   import game.components.motion.FollowTarget;
   import game.components.motion.Looper;
   import game.components.render.PlatformDepthCollision;
   import game.components.render.Reflective;
   import game.components.scene.SceneInteraction;
   import game.creators.ui.ToolTipCreator;
   import game.data.scene.hit.HazardHitData;
   import game.data.scene.hit.HitAudioData;
   import game.data.scene.hit.HitData;
   import game.data.scene.hit.HitDataComponent;
   import game.data.scene.hit.MovingHitData;
   import game.data.scene.labels.LabelData;
   import game.data.sound.SoundData;
   import game.systems.hit.BounceHitSystem;
   import game.systems.hit.BounceWireSystem;
   import game.systems.hit.CeilingHitSystem;
   import game.systems.hit.ClimbHitSystem;
   import game.systems.hit.HazardHitSystem;
   import game.systems.hit.MoverHitSystem;
   import game.systems.hit.MovingHitSystem;
   import game.systems.hit.PlatformHitSystem;
   import game.systems.hit.PlatformReboundHitSystem;
   import game.systems.hit.ZoneHitSystem;
   import game.systems.render.ReflectionSystem;
   import game.util.DataUtils;
   import game.util.DisplayUtils;
   import game.util.EntityUtils;
   import game.util.PerformanceUtils;
   
   public class HitCreator
   {
      
      public var showHits:Boolean = false;
      
      public function HitCreator()
      {
         super();
      }
      
      public function addHitsFromContainer(param1:DisplayObjectContainer, param2:Dictionary, param3:Group, param4:Dictionary = null) : Vector.<Class>
      {
         var _loc6_:DisplayObjectContainer = null;
         var _loc8_:* = null;
         var _loc9_:Number = NaN;
         var _loc5_:Number = param1.numChildren;
         var _loc7_:Vector.<Class> = new Vector.<Class>();
         _loc9_ = _loc5_ - 1;
         while(_loc9_ >= 0)
         {
            _loc6_ = param1.getChildAt(_loc9_) as DisplayObjectContainer;
            if(_loc6_ != null)
            {
               if(param3.getEntityById(_loc6_.name) == null)
               {
                  addHit(_loc6_,_loc7_,param2[_loc6_.name],param3,param4);
               }
               else
               {
                  trace("HitCreator :: hit already exists : " + _loc6_.name);
               }
            }
            _loc9_--;
         }
         return _loc7_;
      }
      
      public function addHitSoundsToEntity(param1:Entity, param2:Dictionary, param3:ShellApi, param4:String = null) : void
      {
         var _loc7_:Id = null;
         var _loc5_:Dictionary = null;
         var _loc6_:HitAudio = null;
         var _loc8_:HitAudioData = null;
         if(param2 != null)
         {
            if(!DataUtils.validString(param4))
            {
               _loc7_ = param1.get(Id);
               if(_loc7_)
               {
                  param4 = _loc7_.id;
               }
               else
               {
                  param4 = param1.name;
               }
            }
            if(DataUtils.validString(param4))
            {
               _loc5_ = param2[param4];
               _loc6_ = param1.get(HitAudio);
               _loc8_ = param1.get(HitAudioData);
               if(_loc6_ == null)
               {
                  _loc6_ = new HitAudio();
                  param1.add(_loc6_);
               }
               if(_loc8_ == null)
               {
                  _loc8_ = new HitAudioData();
                  param1.add(_loc8_);
               }
               if(_loc5_ != null)
               {
                  _loc8_.allEventAudio = _loc5_;
                  param3.setupEventTrigger(_loc8_);
               }
            }
         }
      }
      
      public function addAudioToHit(param1:Entity, param2:*, param3:String = "impact", param4:ShellApi = null) : void
      {
         var _loc5_:Dictionary = null;
         var _loc6_:SoundData = null;
         var _loc7_:HitAudioData = param1.get(HitAudioData);
         if(_loc7_ == null)
         {
            _loc7_ = new HitAudioData();
            param1.add(_loc7_);
         }
         if(param2 is Dictionary)
         {
            _loc5_ = param2;
            _loc7_.allEventAudio = _loc5_;
            if(param4 != null)
            {
               param4.setupEventTrigger(_loc7_);
            }
         }
         else
         {
            _loc6_ = new SoundData();
            _loc6_.asset = "effects/" + param2;
            _loc6_.type = "effects";
            _loc7_.currentActions[param3] = _loc6_;
         }
      }
      
      public function addBitmapHitsFromData(param1:Dictionary, param2:Group, param3:Dictionary = null) : Vector.<Class>
      {
         var _loc6_:* = null;
         var _loc4_:Vector.<Class> = new Vector.<Class>();
         for each(var _loc5_:HitData in param1)
         {
            if(_loc5_.color)
            {
               addBitmapHit(_loc4_,_loc5_,param2,param3);
            }
         }
         return _loc4_;
      }
      
      public function createHit(param1:DisplayObjectContainer, param2:String, param3:* = null, param4:Group = null, param5:Boolean = true, param6:Boolean = false) : Entity
      {
         var _loc7_:Entity = new Entity();
         var _loc8_:Vector.<Class> = new Vector.<Class>();
         var _loc10_:Spatial = new Spatial();
         _loc10_.x = param1.x;
         _loc10_.y = param1.y;
         var _loc9_:Display = new Display();
         _loc9_.displayObject = param1;
         _loc9_.isStatic = param5;
         _loc9_.visible = this.showHits || param6;
         param1.mouseEnabled = false;
         param1.mouseChildren = false;
         if(param1.name.indexOf("instance") < 0)
         {
            _loc7_.add(new Id(param1.name));
         }
         _loc7_.add(_loc10_);
         _loc7_.add(new Sleep());
         _loc7_.add(_loc9_);
         makeHit(_loc7_,param2,param3,param4);
         if(param4)
         {
            param4.addEntity(_loc7_);
         }
         return _loc7_;
      }
      
      public function makeHit(param1:Entity, param2:String, param3:* = null, param4:Group = null) : Entity
      {
         var _loc5_:Vector.<Class> = new Vector.<Class>();
         var _loc6_:Display = param1.get(Display);
         if(_loc6_)
         {
            addHitComponent(param1,param2,_loc5_,_loc6_.displayObject,param4,param3);
            if(param4)
            {
               addHitSystemForType(param2,param4);
            }
            return param1;
         }
         trace("HitCreator :: Error!  Cannot use \'makeHit\' on an entity without a Display component.");
         return null;
      }
      
      private function addHitType(param1:Class, param2:Vector.<Class>, param3:DisplayObjectContainer = null) : *
      {
         addType(param1,param2);
         return new param1();
      }
      
      private function addType(param1:Class, param2:Vector.<Class>) : void
      {
         if(param2.indexOf(param1) < 0)
         {
            param2.push(param1);
         }
      }
      
      private function addBitmapHit(param1:Vector.<Class>, param2:HitData, param3:Group, param4:Dictionary = null) : Entity
      {
         var _loc8_:Component = null;
         var _loc6_:Entity = new Entity();
         var _loc9_:BitmapHit = new BitmapHit();
         var _loc7_:Dictionary = param2.components;
         for each(var _loc5_:HitDataComponent in _loc7_)
         {
            _loc8_ = addHitComponent(_loc6_,_loc5_.type,param1,null,null,_loc5_);
         }
         _loc9_.data = _loc5_;
         _loc9_.color = param2.color;
         _loc6_.add(_loc9_);
         _loc6_.add(param2);
         _loc6_.add(new Id(param2.id));
         addHitSoundsToEntity(_loc6_,param4,param3.shellApi);
         param3.addEntity(_loc6_);
         return _loc6_;
      }
      
      private function addHit(param1:DisplayObjectContainer, param2:Vector.<Class>, param3:HitData, param4:Group = null, param5:Dictionary = null) : Entity
      {
         var _loc8_:Entity = null;
         var _loc7_:Boolean = false;
         var _loc13_:Spatial = null;
         var _loc6_:Display = null;
         var _loc11_:Dictionary = null;
         var _loc9_:String = null;
         var _loc12_:Boolean = false;
         if(param3)
         {
            if(param3.color)
            {
               _loc12_ = true;
            }
         }
         if(param1 is MovieClip && !_loc12_)
         {
            _loc8_ = new Entity();
            _loc7_ = false;
            _loc13_ = new Spatial();
            _loc13_.x = param1.x;
            _loc13_.y = param1.y;
            _loc6_ = new Display();
            _loc6_.displayObject = param1;
            _loc6_.isStatic = true;
            _loc6_.visible = showHits;
            param1.mouseEnabled = false;
            param1.mouseChildren = false;
            if(param1.name.indexOf("instance") < 0)
            {
               _loc8_.add(new Id(param1.name));
            }
            _loc8_.add(_loc13_);
            _loc8_.add(new Sleep());
            _loc8_.add(_loc6_);
            if(param3 != null)
            {
               _loc8_.add(param3);
               _loc11_ = param3.components;
               if(_loc11_ != null)
               {
                  for each(var _loc10_:HitDataComponent in _loc11_)
                  {
                     if(addHitComponent(_loc8_,_loc10_.type,param2,param1,param4,_loc10_) != null)
                     {
                        _loc7_ = true;
                     }
                  }
               }
            }
            else
            {
               _loc9_ = getHitType(param1.name.toLowerCase());
               if(addHitComponent(_loc8_,_loc9_,param2,param1,param4) != null)
               {
                  _loc7_ = true;
               }
            }
            if(_loc7_)
            {
               if(param4 != null)
               {
                  addHitSoundsToEntity(_loc8_,param5,param4.shellApi);
                  param4.addEntity(_loc8_);
               }
               return _loc8_;
            }
         }
         return null;
      }
      
      private function getHitType(param1:String) : String
      {
         var _loc2_:String = null;
         var _loc4_:Number = NaN;
         var _loc3_:Array = ["ceiling","wall","bounce","climb","mover","interaction","animation","hazard","movingPlatform","movingHit","platform","scene","water","platformTop","zone","radial","wireBounce","reflective","looper","platformRebound"];
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            if(param1.indexOf(_loc2_) > -1)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         if(param1.indexOf("instance") > -1)
         {
            return "platform";
         }
         return null;
      }
      
      private function setupMovingHit(param1:Entity, param2:MovingHitData, param3:DisplayObjectContainer) : void
      {
         var _loc4_:Sleep = param1.get(Sleep);
         var _loc7_:Spatial = param1.get(Spatial);
         var _loc6_:Boolean = false;
         var _loc5_:Entity = null;
         _loc4_.ignoreOffscreenSleep = true;
         _loc4_.sleeping = false;
         param1.get(Display).isStatic = false;
         param1.add(param2);
         param1.add(new Motion());
      }
      
      private function addVisibleEntity(param1:DisplayObjectContainer, param2:HitDataComponent, param3:Spatial) : Entity
      {
         var _loc5_:Entity = null;
         var _loc6_:Display = null;
         var _loc7_:Spatial = null;
         var _loc8_:FollowTarget = null;
         var _loc10_:int = 0;
         var _loc9_:Id = null;
         var _loc4_:MovieClip = param1.parent[param2.visible];
         if(_loc4_ != null)
         {
            _loc4_.mouseChildren = false;
            _loc4_.mouseEnabled = false;
            _loc5_ = new Entity();
            _loc6_ = new Display();
            _loc7_ = new Spatial();
            _loc6_.displayObject = _loc4_;
            EntityUtils.syncSpatial(_loc7_,_loc4_);
            _loc8_ = new FollowTarget();
            _loc8_.target = param3;
            _loc8_.rate = 1;
            if(param2.followProperties)
            {
               _loc8_.properties = new Vector.<String>();
               _loc10_ = 0;
               while(_loc10_ < param2.followProperties.length)
               {
                  _loc8_.properties.push(param2.followProperties[_loc10_]);
                  _loc10_++;
               }
            }
            _loc9_ = new Id();
            _loc9_.id = param2.visible;
            _loc5_.add(_loc9_);
            _loc5_.add(_loc6_);
            _loc5_.add(_loc7_);
            _loc5_.add(_loc8_);
            return _loc5_;
         }
         trace("HitCreator :: Visible displayObject " + param2.visible + " not found.");
         return null;
      }
      
      private function addVisibleEntities(param1:DisplayObjectContainer, param2:String, param3:HitDataComponent, param4:Spatial) : Entity
      {
         var _loc6_:Entity = null;
         var _loc7_:Display = null;
         var _loc8_:Spatial = null;
         var _loc9_:FollowTarget = null;
         var _loc11_:int = 0;
         var _loc10_:Id = null;
         var _loc5_:MovieClip = param1.parent[param2];
         if(_loc5_ != null)
         {
            _loc5_.mouseChildren = false;
            _loc5_.mouseEnabled = false;
            _loc6_ = new Entity();
            _loc7_ = new Display();
            _loc8_ = new Spatial();
            _loc7_.displayObject = _loc5_;
            EntityUtils.syncSpatial(_loc8_,_loc5_);
            _loc9_ = new FollowTarget();
            _loc9_.target = param4;
            _loc9_.rate = 1;
            if(param3.followProperties)
            {
               _loc9_.properties = new Vector.<String>();
               _loc11_ = 0;
               while(_loc11_ < param3.followProperties.length)
               {
                  _loc9_.properties.push(param3.followProperties[_loc11_]);
                  _loc11_++;
               }
            }
            _loc10_ = new Id();
            _loc10_.id = param2;
            _loc6_.add(_loc10_);
            _loc6_.add(_loc7_);
            _loc6_.add(_loc8_);
            _loc6_.add(_loc9_);
            return _loc6_;
         }
         trace("HitCreator :: Visible displayObject " + param2 + " not found.");
         return null;
      }
      
      private function addHitComponent(param1:Entity, param2:String, param3:Vector.<Class>, param4:DisplayObjectContainer = null, param5:Group = null, param6:* = null) : Component
      {
         var _loc10_:* = undefined;
         var _loc7_:LabelData = null;
         var _loc11_:* = null;
         var _loc17_:Number = NaN;
         var _loc14_:XML = null;
         var _loc12_:int = 0;
         var _loc13_:PlatformDepthCollision = null;
         var _loc18_:Rectangle = null;
         var _loc19_:Spatial = null;
         var _loc8_:Motion = null;
         var _loc15_:WaterCollider = null;
         var _loc16_:String = null;
         var _loc9_:Display = param1.get(Display);
         switch(param2)
         {
            case "wall":
               _loc10_ = addHitType(Wall,param3,param4);
               break;
            case "ceiling":
               _loc10_ = addHitType(Ceiling,param3,param4);
               break;
            case "bounce":
               _loc10_ = addHitType(Bounce,param3,param4);
               _loc10_.velocity = new Point(0,-800);
               if(param6 != null)
               {
                  if(param6.velocity != null)
                  {
                     _loc10_.velocity = param6.velocity;
                  }
                  if(param6.animate != null)
                  {
                     _loc10_.animate = param6.animate;
                  }
                  if(param6.timeline != null)
                  {
                     _loc10_.timeline = param6.timeline;
                  }
               }
               break;
            case "climb":
               _loc10_ = addHitType(Climb,param3,param4);
               break;
            case "mover":
               if(param6 != null)
               {
                  _loc10_ = addHitType(Mover,param3,param4);
                  _loc10_.velocity = param6.velocity;
                  _loc10_.acceleration = param6.acceleration;
                  _loc10_.rotationVelocity = param6.rotationVelocity;
                  _loc10_.friction = param6.friction;
                  _loc10_.stickToPlatforms = param6.stickToPlatforms;
                  _loc10_.overrideVelocity = param6.overrideVelocity;
               }
               break;
            case "water":
               _loc10_ = addHitType(Water,param3,param4);
               _loc10_.splashColor1 = 4284927231;
               _loc10_.splashColor2 = 855677439;
               if(param6 != null)
               {
                  if(param6.splashColor1 != null)
                  {
                     _loc10_.splashColor1 = param6.splashColor1;
                  }
                  if(param6.splashColor2 != null)
                  {
                     _loc10_.splashColor2 = param6.splashColor2;
                  }
                  if(!isNaN(param6.density))
                  {
                     _loc10_.density = param6.density;
                  }
                  if(!isNaN(param6.viscosity))
                  {
                     _loc10_.viscosity = param6.viscosity;
                  }
                  if(param6.sceneWide)
                  {
                     _loc10_.sceneWide = param6.sceneWide;
                  }
               }
               break;
            case "movingHit":
               addHitType(Motion,param3,param4);
               setupMovingHit(param1,param6,param4);
               if(param6.visible == null)
               {
                  if(_loc9_)
                  {
                     _loc9_.visible = true;
                  }
               }
               break;
            case "movingPlatform":
               addHitType(Motion,param3,param4);
               setupMovingHit(param1,param6,param4);
               if(param6.visible == null)
               {
                  if(_loc9_)
                  {
                     _loc9_.visible = true;
                  }
               }
            case "platformTop":
            case "platform":
            case "platformRebound":
               if(param2 == "platformRebound")
               {
                  _loc10_ = addHitType(PlatformRebound,param3,param4);
               }
               else
               {
                  _loc10_ = addHitType(Platform,param3,param4);
               }
               _loc10_.top = param2 == "platformTop";
               if(param4)
               {
                  _loc17_ = param4.rotation;
                  param4.rotation = 0;
                  _loc10_.height = param4.height * 0.5;
                  param4.rotation = _loc17_;
               }
               _loc12_ = 0;
               if(param6 != null)
               {
                  if(param6.friction != null)
                  {
                     _loc10_.friction = new Point();
                     _loc10_.friction.x = param6.friction.x;
                     _loc10_.friction.y = param6.friction.y;
                     break;
                  }
                  if(_loc10_.hasOwnProperty("bounce") && param6.hasOwnProperty("bounce"))
                  {
                     _loc10_.bounce = param6.bounce;
                  }
                  _loc14_ = HitDataComponent(param6).xml;
                  if(_loc14_ && _loc14_.hasOwnProperty("depth"))
                  {
                     _loc12_ = int(_loc14_.depth);
                  }
               }
               _loc13_ = new PlatformDepthCollision();
               _loc13_.depth = _loc12_;
               param1.add(_loc13_);
               break;
            case "interaction":
               _loc10_ = addHitType(SceneInteraction,param3,param4);
               if(param6 != null)
               {
                  _loc7_ = param6.label;
               }
               if(_loc7_ == null)
               {
                  _loc7_ = new LabelData();
                  _loc7_.type = "click";
               }
               if(_loc7_.offset == null)
               {
                  _loc18_ = param4.getBounds(param4.parent);
                  _loc7_.offset = new Point();
                  _loc7_.offset.x = _loc18_.x - param4.x + _loc18_.width * 0.5;
                  _loc7_.offset.y = _loc18_.y - param4.y + _loc18_.height;
               }
               if(_loc7_.id == null)
               {
                  _loc7_.id = param4.name;
               }
               if(param5 != null)
               {
                  param5.addEntity(ToolTipCreator.addToEntity(param1,_loc7_.type,_loc7_.text,_loc7_.offset,false));
               }
               _loc9_.alpha = 1;
               _loc9_.visible = true;
               param4.mouseEnabled = true;
               InteractionCreator.addToEntity(param1,["click"]);
               break;
            case "animation":
               _loc9_.visible = true;
               break;
            case "hazard":
               _loc10_ = addHitType(Hazard,param3,param4);
               if(param6 != null)
               {
                  Hazard(_loc10_).velocity = HazardHitData(param6).knockBackVelocity;
                  Hazard(_loc10_).coolDown = HazardHitData(param6).knockBackCoolDown;
                  Hazard(_loc10_).interval = HazardHitData(param6).knockBackInterval;
                  Hazard(_loc10_).velocityByHitAngle = HazardHitData(param6).velocityByHitAngle;
                  Hazard(_loc10_).slipThrough = HazardHitData(param6).slipThrough;
                  if(param6.visible == null)
                  {
                     if(_loc9_)
                     {
                        _loc9_.visible = true;
                     }
                  }
                  if(_loc9_)
                  {
                     _loc9_.isStatic = false;
                  }
               }
               else
               {
                  Hazard(_loc10_).velocity = new Point(200,200);
                  Hazard(_loc10_).coolDown = 1;
                  Hazard(_loc10_).interval = 0;
               }
               break;
            case "scene":
               _loc19_ = param1.get(Spatial);
               _loc8_ = new Motion();
               _loc8_.acceleration.y = 1320;
               _loc8_.maxVelocity = new Point(700,900);
               _loc8_.minVelocity = new Point(32,32);
               param1.add(_loc8_);
               _loc10_ = addHitType(SceneCollider,param3,param4);
               _loc15_ = new WaterCollider();
               param1.add(_loc15_);
               param1.add(new BitmapCollider());
               param1.add(new CurrentHit());
               if(param6.visible == null)
               {
                  if(_loc9_)
                  {
                     _loc9_.visible = true;
                  }
               }
               _loc9_.isStatic = false;
               break;
            case "zone":
               _loc10_ = addHitType(Zone,param3,param4);
               break;
            case "radial":
               _loc10_ = addHitType(Radial,param3,param4);
               _loc10_.rebound = 0.5;
               if(param4)
               {
                  _loc17_ = param4.rotation;
                  param4.rotation = 0;
                  _loc10_.height = param4.height * 0.5;
                  param4.rotation = _loc17_;
               }
               if(param6 != null)
               {
                  if(!isNaN(param6.rebound))
                  {
                     _loc10_.rebound = Math.abs(param6.rebound);
                  }
               }
               break;
            case "wireBounce":
               _loc9_.visible = true;
               _loc10_ = addHitType(BounceWire,param3,param4);
               if(param6 != null)
               {
                  _loc10_.hitChild = param6.hitChild;
                  _loc10_.radius = param6.radius;
                  _loc10_.lineColor = param6.lineColor;
                  _loc10_.lineSize = param6.lineSize;
                  _loc10_.tension = param6.tension;
                  _loc10_.dampening = param6.dampening;
               }
               break;
            case "reflective":
               _loc14_ = HitDataComponent(param6).xml;
               _loc9_.displayObject = DisplayUtils.convertToBitmap(_loc9_.displayObject).bitmap;
               _loc9_.visible = true;
               _loc9_.alpha = _loc14_.alpha;
               _loc10_ = addHitType(Reflective,param3,param4);
               _loc10_.surface = _loc14_.surface;
               _loc10_.type = _loc14_.type;
               _loc10_.offsetX = _loc14_.offsetX;
               _loc10_.offsetY = _loc14_.offsetY;
               break;
            case "looper":
               _loc10_ = addHitType(Looper,param3,param4);
               _loc9_.isStatic = false;
               param1.add(new Sleep(true,true)).add(new Motion());
               break;
            case "emitter":
               param1.add(param6);
         }
         if(_loc10_ != null)
         {
            param1.add(_loc10_);
            param1.add(new EntityIdList());
         }
         if(param6 != null && param1 != null && param5 != null)
         {
            _loc19_ = param1.get(Spatial);
            if(param6.visibles != null)
            {
               for each(_loc16_ in param6.visibles)
               {
                  if(!param5.getEntityById(_loc16_))
                  {
                     param5.addEntity(addVisibleEntities(param4,_loc16_,param6,_loc19_));
                  }
               }
            }
            if(param6.visible != null)
            {
               if(!param5.getEntityById(param6.visible))
               {
                  param5.addEntity(addVisibleEntity(param4,param6,_loc19_));
               }
            }
         }
         return _loc10_;
      }
      
      public function addHitSystemForType(param1:String, param2:Group) : void
      {
         if(param2)
         {
            switch(param1)
            {
               case "platform":
                  param2.addSystem(new PlatformHitSystem(),12);
                  break;
               case "platformRebound":
                  param2.addSystem(new PlatformReboundHitSystem(),12);
                  break;
               case "ceiling":
                  param2.addSystem(new CeilingHitSystem(),12);
                  break;
               case "movingHit":
                  param2.addSystem(new MovingHitSystem(),10);
                  break;
               case "bounce":
                  param2.addSystem(new BounceHitSystem(),12);
                  break;
               case "climb":
                  param2.addSystem(new ClimbHitSystem(),12);
                  break;
               case "mover":
                  param2.addSystem(new MoverHitSystem(),13);
                  break;
               case "hazard":
                  param2.addSystem(new HazardHitSystem(),12);
                  break;
               case "zone":
                  param2.addSystem(new ZoneHitSystem(),12);
                  break;
               case "reflective":
                  if(PerformanceUtils.qualityLevel > 50)
                  {
                     param2.addSystem(new ReflectionSystem());
                  }
                  break;
               case "wireBounce":
                  param2.addSystem(new BounceWireSystem(),12);
            }
         }
      }
   }
}

