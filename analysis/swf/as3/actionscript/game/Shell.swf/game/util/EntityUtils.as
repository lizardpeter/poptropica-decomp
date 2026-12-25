package game.util
{
   import ash.core.Entity;
   import ash.core.NodeList;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Interaction;
   import engine.components.Motion;
   import engine.components.OwningGroup;
   import engine.components.Spatial;
   import engine.creators.InteractionCreator;
   import engine.group.DisplayGroup;
   import engine.group.Group;
   import engine.systems.MotionSystem;
   import engine.systems.RenderSystem;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.Timer;
   import game.components.audio.HitAudio;
   import game.components.entity.Children;
   import game.components.entity.Parent;
   import game.components.entity.Sleep;
   import game.components.entity.collider.EmitterCollider;
   import game.components.motion.Edge;
   import game.components.motion.FollowTarget;
   import game.components.motion.TargetSpatial;
   import game.components.scene.SceneInteraction;
   import game.components.timeline.TimelineClip;
   import game.components.ui.Button;
   import game.creators.ui.ToolTipCreator;
   import game.data.TimedEvent;
   import game.data.scene.hit.EmitterHitData;
   import game.data.scene.hit.HitAudioData;
   import game.data.sound.SoundData;
   import game.nodes.ui.WordBalloonNode;
   import game.systems.TimerSystem;
   import game.systems.motion.PositionSmoothingSystem;
   
   public class EntityUtils
   {
      
      public function EntityUtils()
      {
         super();
      }
      
      public static function createMovingTimelineEntity(param1:Group = null, param2:DisplayObjectContainer = null, param3:DisplayObjectContainer = null, param4:Boolean = false, param5:int = 32) : Entity
      {
         return TimelineUtils.convertClip(param2 as MovieClip,param1,createMovingEntity(param1,param2,param3),null,param4,param5);
      }
      
      public static function createMovingEntity(param1:Group = null, param2:DisplayObjectContainer = null, param3:DisplayObjectContainer = null) : Entity
      {
         var _loc5_:Entity = EntityUtils.createSpatialEntity(param1,param2,param3);
         var _loc4_:Motion = new Motion();
         _loc5_.add(_loc4_);
         if(param1)
         {
            if(!param1.getSystem(MotionSystem))
            {
               param1.addSystem(new MotionSystem(),10);
            }
            if(!param1.getSystem(PositionSmoothingSystem))
            {
               param1.addSystem(new PositionSmoothingSystem(),81);
            }
         }
         return _loc5_;
      }
      
      public static function createSpatialEntity(param1:Group = null, param2:* = null, param3:DisplayObjectContainer = null) : Entity
      {
         var _loc5_:Entity = EntityUtils.createDisplayEntity(param1,param2,param3);
         var _loc4_:Spatial = new Spatial();
         if(param2)
         {
            EntityUtils.syncSpatial(_loc4_,param2);
         }
         _loc5_.add(_loc4_);
         return _loc5_;
      }
      
      public static function createDisplayEntity(param1:Group = null, param2:* = null, param3:DisplayObjectContainer = null) : Entity
      {
         var _loc4_:Display = null;
         var _loc5_:Entity = new Entity();
         if(param2 == null)
         {
            param2 = new MovieClip();
         }
         if(param3)
         {
            _loc4_ = new Display(param2,param3);
         }
         else
         {
            _loc4_ = new Display(param2);
            if(param2.parent)
            {
               _loc4_.setContainer(param2.parent);
            }
         }
         _loc5_.add(_loc4_);
         if(param1)
         {
            if(!param1.getSystem(RenderSystem))
            {
               param1.addSystem(new RenderSystem(),92);
            }
            param1.addEntity(_loc5_);
         }
         return _loc5_;
      }
      
      public static function getDisplay(param1:Entity) : Display
      {
         if(param1)
         {
            if(param1.get(Display))
            {
               return param1.get(Display);
            }
         }
         return null;
      }
      
      public static function getDisplayObject(param1:Entity) : DisplayObjectContainer
      {
         var _loc2_:* = EntityUtils.getDisplay(param1);
         if(_loc2_)
         {
            return _loc2_.displayObject as DisplayObjectContainer;
         }
         return null;
      }
      
      public static function visible(param1:Entity, param2:Boolean = true, param3:Boolean = false) : void
      {
         var _loc4_:Display = param1.get(Display);
         if(_loc4_)
         {
            _loc4_.visible = param2;
            if(param3)
            {
               if(_loc4_.displayObject)
               {
                  _loc4_.displayObject.visible = param2;
               }
            }
         }
      }
      
      public static function replaceDisplayObject(param1:Entity, param2:DisplayObject) : void
      {
         var _loc5_:Display = param1.get(Display);
         if(_loc5_)
         {
            _loc5_.refresh(param2,_loc5_.container);
         }
         var _loc4_:TimelineClip = param1.get(TimelineClip);
         if(_loc4_)
         {
            _loc4_.mc = param2 as MovieClip;
         }
         var _loc3_:Button = param1.get(Button);
         if(_loc3_)
         {
            _loc3_.invalidate = true;
         }
         InteractionCreator.refresh(param1,param2 as DisplayObjectContainer);
      }
      
      public static function getIdName(param1:Entity) : String
      {
         var _loc2_:Id = param1.get(Id);
         if(_loc2_ != null)
         {
            return _loc2_.id;
         }
         return param1.name;
      }
      
      public static function syncSpatial(param1:Spatial, param2:*) : void
      {
         param1.x = param2.x;
         param1.y = param2.y;
         param1.rotation = param2.rotation;
         param1.scaleX = param2.scaleX;
         param1.scaleY = param2.scaleY;
         param1._invalidate = true;
      }
      
      public static function syncFromSpatial(param1:Spatial, param2:*) : void
      {
         if(!isNaN(param1.x))
         {
            param2.x = param1.x;
         }
         if(!isNaN(param1.y))
         {
            param2.y = param1.y;
         }
         if(!isNaN(param1.rotation))
         {
            param2.rotation = param1.rotation;
         }
         if(!isNaN(param1.scaleX))
         {
            param2.scaleX = param1.scaleX;
         }
         if(!isNaN(param1.scaleY))
         {
            param2.scaleY = param1.scaleY;
         }
      }
      
      public static function position(param1:Entity, param2:int, param3:int, param4:Number = NaN) : void
      {
         var _loc5_:Spatial = param1.get(Spatial);
         if(_loc5_)
         {
            _loc5_.x = param2;
            _loc5_.y = param3;
            if(!isNaN(param4))
            {
               _loc5_.rotation = param4;
            }
         }
      }
      
      public static function getPosition(param1:Entity) : Point
      {
         var _loc2_:Spatial = null;
         if(param1 != null)
         {
            _loc2_ = param1.get(Spatial);
            if(_loc2_)
            {
               return new Point(_loc2_.x,_loc2_.y);
            }
         }
         return null;
      }
      
      public static function setScale(param1:Entity, param2:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc3_:Edge = param1.get(Edge);
         var _loc8_:Spatial = param1.get(Spatial);
         if(_loc8_)
         {
            if(_loc3_ && _loc8_.scale != 0)
            {
               _loc4_ = _loc3_.rectangle.top / _loc8_.scale;
               _loc6_ = _loc3_.rectangle.bottom / _loc8_.scale;
               _loc5_ = _loc3_.rectangle.left / _loc8_.scale;
               _loc7_ = _loc3_.rectangle.right / _loc8_.scale;
               _loc9_ = _loc6_ * param2 - _loc3_.rectangle.bottom;
               _loc3_.rectangle.top = _loc4_ * param2;
               _loc3_.rectangle.bottom = _loc6_ * param2;
               _loc3_.rectangle.left = _loc5_ * param2;
               _loc3_.rectangle.right = _loc7_ * param2;
            }
            _loc8_.scale = param2;
         }
      }
      
      public static function setScaleFromComponents(param1:Edge, param2:Spatial, param3:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         if(param2)
         {
            if(param1 && param2.scale != 0)
            {
               _loc4_ = param1.rectangle.top / param2.scale;
               _loc6_ = param1.rectangle.bottom / param2.scale;
               _loc5_ = param1.rectangle.left / param2.scale;
               _loc7_ = param1.rectangle.right / param2.scale;
               _loc8_ = _loc6_ * param3 - param1.rectangle.bottom;
               param1.rectangle.top = _loc4_ * param3;
               param1.rectangle.bottom = _loc6_ * param3;
               param1.rectangle.left = _loc5_ * param3;
               param1.rectangle.right = _loc7_ * param3;
            }
            param2.scale = param3;
         }
      }
      
      public static function positionByEntity(param1:Entity, param2:Entity, param3:Boolean = false, param4:Boolean = true) : Spatial
      {
         var _loc5_:Number = NaN;
         var _loc7_:Spatial = param2.get(Spatial);
         var _loc6_:Spatial = param1.get(Spatial);
         if(_loc7_ && _loc6_)
         {
            _loc5_ = _loc7_.rotation;
            _loc6_.x = _loc7_.x;
            _loc6_.y = _loc7_.y;
            if(param4)
            {
               _loc6_.rotation = _loc5_;
            }
            if(param3)
            {
               EntityUtils.setScale(param1,_loc7_.scale);
            }
            return _loc6_;
         }
         return null;
      }
      
      public static function createTargetSpatial(param1:Entity) : TargetSpatial
      {
         var _loc2_:Spatial = param1.get(Spatial);
         if(_loc2_)
         {
            return new TargetSpatial(param1.get(Spatial));
         }
         return null;
      }
      
      public static function followTarget(param1:Entity, param2:Entity, param3:Number = 1, param4:Point = null, param5:Boolean = false, param6:Vector.<String> = null) : FollowTarget
      {
         var _loc9_:Spatial = param2.get(Spatial);
         if(!_loc9_)
         {
            trace("Error :: followTarget : target entity must have a Spatial component.");
            return null;
         }
         if(!param1.has(Spatial))
         {
            param1.add(new Spatial());
         }
         var _loc8_:FollowTarget = param1.get(FollowTarget);
         if(!_loc8_)
         {
            _loc8_ = new FollowTarget();
            param1.add(_loc8_);
         }
         if(param4)
         {
            _loc8_.offset = param4;
         }
         _loc8_.applyCameraOffset = param5;
         _loc8_.target = _loc9_;
         _loc8_.rate = param3;
         if(param6 == null)
         {
            param6 = new <String>["x","y"];
         }
         _loc8_.properties = param6;
         var _loc7_:Sleep = param1.get(Sleep);
         if(!_loc7_)
         {
            _loc7_ = new Sleep();
            param1.add(_loc7_);
         }
         _loc7_.ignoreOffscreenSleep = true;
         _loc7_.sleeping = false;
         return _loc8_;
      }
      
      public static function stopFollowTarget(param1:Entity) : void
      {
         param1.remove(FollowTarget);
         var _loc2_:Sleep = param1.get(Sleep);
         if(_loc2_ != null)
         {
            _loc2_.ignoreOffscreenSleep = false;
         }
      }
      
      public static function onPress(param1:Entity, param2:Function, param3:Boolean = true) : Interaction
      {
         var _loc4_:DisplayObjectContainer = null;
         var _loc5_:Interaction = param1.get(Interaction);
         if(!_loc5_)
         {
            _loc5_ = InteractionCreator.addToEntity(param1,["down"]);
         }
         else if(!_loc5_.down)
         {
            _loc4_ = EntityUtils.getDisplayObject(param1);
            if(!_loc4_)
            {
               return null;
            }
            InteractionCreator.addToComponent(_loc4_,["down"],_loc5_);
         }
         if(_loc5_)
         {
            if(param3)
            {
               _loc5_.down.addOnce(param2);
            }
            else
            {
               _loc5_.down.add(param2);
            }
         }
         return _loc5_;
      }
      
      public static function freeze(param1:Entity, param2:Boolean = true) : void
      {
         var _loc3_:Motion = param1.get(Motion);
         if(_loc3_)
         {
            _loc3_.pause = param2;
         }
      }
      
      public static function sleeping(param1:Entity) : Boolean
      {
         if(param1.managedSleep)
         {
            return param1.sleeping;
         }
         if(param1.group == null)
         {
            return false;
         }
         return param1.sleeping || param1.group.paused && !param1.ignoreGroupPause;
      }
      
      public static function paused(param1:Entity) : Boolean
      {
         if(param1.managedSleep)
         {
            return param1.paused;
         }
         if(param1.group == null)
         {
            return false;
         }
         return param1.group.paused && !param1.ignoreGroupPause;
      }
      
      public static function canSleep(param1:Entity) : Boolean
      {
         var _loc3_:Parent = null;
         var _loc2_:Sleep = param1.get(Sleep);
         if(_loc2_ == null)
         {
            _loc3_ = param1.get(Parent);
            if(_loc3_ != null)
            {
               return canSleep(_loc3_.parent);
            }
            return false;
         }
         return true;
      }
      
      public static function setSleep(param1:Entity, param2:Boolean) : Sleep
      {
         var _loc3_:Sleep = param1.get(Sleep);
         if(_loc3_ == null)
         {
            param1.add(new Sleep());
            _loc3_ = param1.get(Sleep);
         }
         _loc3_.sleeping = param2;
         _loc3_.ignoreOffscreenSleep = param2;
         param1.ignoreGroupPause = param2;
         return _loc3_;
      }
      
      public static function addParentChild(param1:Entity, param2:Entity, param3:Boolean = false) : void
      {
         var _loc6_:Children = null;
         var _loc4_:Parent = null;
         var _loc7_:Children = null;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:uint = 0;
         var _loc9_:Group = null;
         _loc6_ = param2.get(Children);
         _loc4_ = param1.get(Parent);
         if(_loc6_ == null)
         {
            _loc6_ = new Children();
            param2.add(_loc6_);
         }
         else
         {
            _loc10_ = 0;
            while(_loc10_ < _loc6_.children.length)
            {
               if(_loc6_.children[_loc10_] == param1)
               {
                  return;
               }
               _loc10_++;
            }
         }
         if(_loc4_ == null)
         {
            _loc4_ = new Parent();
            param1.add(_loc4_);
         }
         else
         {
            _loc7_ = _loc4_.parent.get(Children);
            _loc5_ = int(_loc7_.children.length);
            _loc8_ = _loc5_ - 1;
            while(_loc8_ > -1)
            {
               if(_loc7_.children[_loc8_] == param1)
               {
                  _loc7_.children.splice(_loc8_,1);
               }
               _loc8_--;
            }
         }
         _loc4_.parent = param2;
         _loc6_.children.push(param1);
         if(!param1.get(Sleep))
         {
            param1.sleeping = param2.sleeping;
            param1.ignoreGroupPause = param2.ignoreGroupPause;
         }
         param1.managedSleep = true;
         if(param3)
         {
            _loc9_ = getOwningGroup(param2);
            _loc9_.addEntity(param1);
         }
      }
      
      public static function getChildById(param1:Entity, param2:String, param3:Boolean = true) : Entity
      {
         var _loc7_:Entity = null;
         var _loc9_:Id = null;
         var _loc10_:Array = null;
         var _loc5_:Entity = null;
         var _loc11_:int = 0;
         var _loc6_:Children = null;
         var _loc12_:Entity = null;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         if(param2.indexOf(".") > -1)
         {
            _loc10_ = param2.split(".");
            _loc5_ = param1;
            _loc9_ = param1.get(Id);
            if(_loc9_.id == _loc10_[0])
            {
               _loc10_.shift();
            }
            _loc11_ = 0;
            while(_loc11_ < _loc10_.length)
            {
               _loc7_ = getChildById(_loc5_,_loc10_[_loc11_]);
               if(_loc7_ != null)
               {
                  _loc5_ = _loc7_;
               }
               _loc11_++;
            }
            return _loc7_;
         }
         _loc6_ = param1.get(Children);
         if(_loc6_)
         {
            _loc4_ = int(_loc6_.children.length);
            _loc8_ = _loc4_ - 1;
            while(_loc8_ > -1)
            {
               _loc12_ = _loc6_.children[_loc8_];
               _loc9_ = _loc12_.get(Id);
               if(_loc9_)
               {
                  if(_loc9_.id == param2)
                  {
                     return _loc12_;
                  }
               }
               if(param3)
               {
                  _loc7_ = getChildById(_loc12_,param2,true);
                  if(_loc7_)
                  {
                     return _loc7_;
                  }
               }
               _loc8_--;
            }
         }
         return null;
      }
      
      public static function distanceBetween(param1:Entity, param2:Entity) : Number
      {
         var _loc4_:Spatial = param1.get(Spatial);
         var _loc3_:Spatial = param2.get(Spatial);
         if(_loc4_ && _loc3_)
         {
            return GeomUtils.dist(_loc4_.x,_loc4_.y,_loc3_.x,_loc3_.y);
         }
         return NaN;
      }
      
      public static function lockSceneInteraction(param1:Entity, param2:Boolean = true) : void
      {
         param1.get(SceneInteraction).disabled = param2;
         param1.get(Interaction).lock = param2;
         var _loc3_:Children = param1.get(Children);
         var _loc4_:Display = param1.get(Display);
         if(_loc4_ != null)
         {
            if(_loc4_.displayObject != null && _loc4_.displayObject is DisplayObjectContainer)
            {
               DisplayObjectContainer(_loc4_.displayObject).mouseEnabled = !param2;
               DisplayObjectContainer(_loc4_.displayObject).mouseChildren = !param2;
            }
         }
         if(param2)
         {
            ToolTipCreator.removeFromEntity(param1);
         }
         else
         {
            ToolTipCreator.addToEntity(param1);
         }
      }
      
      public static function removeInteraction(param1:Entity) : void
      {
         param1.remove(SceneInteraction);
         param1.remove(Interaction);
         var _loc2_:Display = param1.get(Display);
         if(_loc2_ != null)
         {
            if(_loc2_.displayObject != null && _loc2_.displayObject is DisplayObjectContainer)
            {
               DisplayObjectContainer(_loc2_.displayObject).mouseEnabled = false;
               DisplayObjectContainer(_loc2_.displayObject).mouseChildren = false;
            }
         }
         ToolTipCreator.removeFromEntity(param1);
      }
      
      public static function getOwningGroup(param1:Entity) : Group
      {
         var _loc2_:OwningGroup = param1.get(OwningGroup);
         if(_loc2_)
         {
            if(_loc2_.group)
            {
               return _loc2_.group;
            }
         }
         return null;
      }
      
      public static function getParent(param1:Entity) : Entity
      {
         var _loc2_:Parent = param1.get(Parent) as Parent;
         if(_loc2_)
         {
            if(_loc2_.parent)
            {
               return _loc2_.parent;
            }
         }
         return null;
      }
      
      public static function playAudioAction(param1:HitAudio, param2:HitAudioData, param3:String = "impact") : void
      {
         var _loc4_:SoundData = null;
         if(param1 && param2)
         {
            if(param2.currentActions)
            {
               _loc4_ = param2.currentActions[param3];
               if(_loc4_)
               {
                  param1.soundData = _loc4_;
                  param1.active = true;
                  param1.action = param3;
               }
            }
         }
      }
      
      public static function playEmitterAction(param1:EmitterCollider, param2:EmitterHitData, param3:String = "impact") : void
      {
         if(param1 && param2)
         {
            if(param2.impactClass)
            {
               param1.setEmitterData(param2,param3);
            }
         }
      }
      
      public static function addTimer(param1:Entity, param2:TimedEvent) : void
      {
         if(param1.group)
         {
            param1.group.addSystem(new TimerSystem(),2);
         }
         var _loc3_:Timer = param1.get(Timer);
         if(_loc3_ == null)
         {
            _loc3_ = new Timer();
            param1.add(_loc3_);
         }
         _loc3_.addTimedEvent(param2);
      }
      
      public static function turnOffSleep(param1:Entity) : void
      {
         param1.sleeping = false;
         var _loc2_:Sleep = param1.get(Sleep);
         if(!_loc2_)
         {
            _loc2_ = new Sleep();
         }
         _loc2_.sleeping = false;
         _loc2_.ignoreOffscreenSleep = true;
      }
      
      public static function loadAndSetToDisplay(param1:DisplayObjectContainer, param2:String, param3:Entity, param4:DisplayGroup, param5:Function = null, param6:Boolean = false) : void
      {
         param4.loadFileDeluxe(param2,true,true,fileLoaded,param1,param3,param5,param6);
      }
      
      public static function fileLoaded(param1:DisplayObjectContainer, param2:DisplayObjectContainer, param3:Entity, param4:Function = null, param5:Boolean = false) : void
      {
         var _loc6_:Display = param3.get(Display);
         if(_loc6_ == null)
         {
            _loc6_ = new Display();
            param3.add(_loc6_);
         }
         if(param2 != null)
         {
            _loc6_.setContainer(param2);
         }
         if(_loc6_.container != null && !_loc6_.container.contains(param1))
         {
            _loc6_.container.addChild(param1);
         }
         _loc6_.displayObject = param1;
         var _loc7_:Spatial = param3.get(Spatial);
         if(_loc7_ != null)
         {
            EntityUtils.syncFromSpatial(_loc7_,param1);
         }
         if(param5)
         {
            param1.mouseChildren = false;
            param1.mouseEnabled = false;
         }
         if(param4 != null)
         {
            param4(param1,param3);
         }
      }
      
      public static function removeAllWordBalloons(param1:Group, param2:Entity = null) : void
      {
         var _loc3_:WordBalloonNode = null;
         var _loc4_:Parent = null;
         var _loc5_:NodeList = param1.systemManager.getNodeList(WordBalloonNode);
         _loc3_ = _loc5_.head;
         while(_loc3_)
         {
            _loc4_ = _loc3_.entity.get(Parent);
            if(param2 == null || _loc4_.parent == param2)
            {
               _loc3_.entity.group.removeEntity(_loc3_.entity,true);
            }
            _loc3_ = _loc3_.next;
         }
      }
   }
}

