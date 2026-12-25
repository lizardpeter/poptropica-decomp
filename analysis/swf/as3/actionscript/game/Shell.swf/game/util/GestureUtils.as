package game.util
{
   import ash.core.Entity;
   import com.greensock.easing.Linear;
   import engine.components.Display;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.group.DisplayGroup;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import game.components.Emitter;
   import game.components.entity.Sleep;
   import game.components.render.Shadow;
   import game.components.timeline.Timeline;
   import game.components.ui.Gesture;
   import game.data.display.SpatialData;
   import game.data.ui.GestureData;
   import game.data.ui.GestureState;
   import game.particles.emitter.Ripple;
   import org.osflash.signals.Signal;
   
   public class GestureUtils
   {
      
      public static const HAND_GESTURE_URL:String = "scenes/ftue/shared/handGestures.swf";
      
      public static var gesturCreated:Signal = new Signal(Entity);
      
      public function GestureUtils()
      {
         super();
      }
      
      private static function handLoaded(param1:*, param2:Entity, param3:DisplayGroup, param4:DisplayObjectContainer) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc6_:MovieClip = param1.getChildAt(0);
         _loc6_.mouseChildren = _loc6_.mouseEnabled = false;
         var _loc5_:Display = EntityUtils.getDisplay(param2);
         _loc5_.swapDisplayObject(_loc6_);
         createGesture(param2,param3,param4);
      }
      
      public static function createGesture(param1:*, param2:DisplayGroup, param3:DisplayObjectContainer = null, param4:Function = null) : Entity
      {
         var _loc5_:Entity = null;
         var _loc6_:MovieClip = null;
         if(param4 != null)
         {
            gesturCreated.addOnce(param4);
         }
         if(param3 == null)
         {
            param3 = param2.groupContainer;
         }
         if(param1 is Entity)
         {
            _loc5_ = param1;
            param1 = EntityUtils.getDisplayObject(_loc5_);
         }
         else
         {
            if(param1 == null)
            {
               param1 = "scenes/ftue/shared/handGestures.swf";
            }
            if(param1 is String)
            {
               _loc6_ = param2.getAsset(param1,true,true);
               if(_loc6_ == null)
               {
                  _loc5_ = EntityUtils.createSpatialEntity(param2,new MovieClip(),param3);
                  param2.loadFileDeluxe(param1,true,true,Command.create(handLoaded,_loc5_,param2,param3));
                  return _loc5_;
               }
               param1 = _loc6_.getChildAt(0);
            }
            if(param1 is MovieClip)
            {
               _loc5_ = EntityUtils.createSpatialEntity(param2,param1,param3);
               param1.mouseChildren = param1.mouseEnabled = false;
            }
         }
         addGestureStates(_loc5_,param1);
         _loc5_.remove(Sleep);
         stop(_loc5_);
         gesturCreated.dispatch(_loc5_);
         return _loc5_;
      }
      
      private static function addGestureStates(param1:Entity, param2:MovieClip) : void
      {
         var _loc3_:MovieClip = null;
         var _loc5_:Entity = null;
         var _loc4_:Gesture = new Gesture(param1);
         param1.add(_loc4_);
         if(param2.totalFrames > 1)
         {
            TimelineUtils.convertAllClips(param2,null,param1.group,true,32,param1);
            _loc4_.animation = param1;
         }
         else
         {
            _loc3_ = param2.getChildAt(0) as MovieClip;
            _loc5_ = EntityUtils.createSpatialEntity(param1.group,_loc3_);
            EntityUtils.addParentChild(_loc5_,param1);
            _loc4_.animation = _loc5_;
         }
      }
      
      public static function performGesture(param1:Entity, param2:GestureData) : void
      {
         var _loc3_:Function = null;
         if(param2.onComplete != null)
         {
            if(param2.onComplete is Function)
            {
               _loc3_ = param2.onComplete;
            }
            if(param2.onComplete is GestureData)
            {
               _loc3_ = Command.create(performGesture,param1,param2.onComplete);
            }
         }
         switch(param2.type)
         {
            case "press":
               press(param1,_loc3_);
               break;
            case "release":
               release(param1,_loc3_);
               break;
            case "click":
               click(param1,param2.start,param2.repeat,_loc3_);
               break;
            case "move":
               move(param1,param2.end == null ? param2.start : param2.end,param2.speed,_loc3_);
               break;
            case "clickAndDrag":
               clickAndDrag(param1,param2.start,param2.end,param2.speed,param2.repeat,_loc3_);
               break;
            case "moveThenClick":
               moveThenClick(param1,param2.start,param2.end,param2.speed,param2.repeat,_loc3_);
               break;
            case "stop":
               stop(param1);
         }
      }
      
      public static function click(param1:Entity, param2:Point = null, param3:int = 0, param4:Function = null) : void
      {
         var _loc6_:Spatial = null;
         EntityUtils.visible(param1);
         if(param2 != null)
         {
            _loc6_ = param1.get(Spatial);
            _loc6_.x = param2.x;
            _loc6_.y = param2.y;
         }
         trace(param3);
         if(param3 != 0)
         {
            trace("not zero so repeat");
            param4 = Command.create(click,param1,param2,--param3,param4);
         }
         var _loc5_:Function = Command.create(release,param1,param4);
         setState(param1,"down",false,_loc5_);
      }
      
      public static function clickAndDrag(param1:Entity, param2:Point, param3:Point, param4:Number = 1, param5:int = 0, param6:Function = null) : void
      {
         EntityUtils.visible(param1);
         var _loc9_:Spatial = param1.get(Spatial);
         if(param2 == null)
         {
            param2.x = _loc9_.x;
            param2.y = _loc9_.y;
         }
         else
         {
            _loc9_.x = param2.x;
            _loc9_.y = param2.y;
         }
         if(param3 == null)
         {
            param3 = param2.clone();
         }
         if(param5 != 0)
         {
            param6 = Command.create(clickAndDrag,param1,param2,param3,param4,--param5,param6);
         }
         var _loc7_:Function = Command.create(release,param1,param6);
         var _loc8_:Function = Command.create(move,param1,param3,param4,_loc7_);
         setState(param1,"down",false,_loc8_);
      }
      
      public static function moveThenClick(param1:Entity, param2:Point, param3:Point, param4:Number, param5:int = 0, param6:Function = null) : void
      {
         EntityUtils.visible(param1);
         var _loc8_:Spatial = param1.get(Spatial);
         if(param2 == null)
         {
            param2.x = _loc8_.x;
            param2.y = _loc8_.y;
         }
         else
         {
            _loc8_.x = param2.x;
            _loc8_.y = param2.y;
         }
         if(param3 == null)
         {
            param3 = param2.clone();
         }
         if(param5 != 0)
         {
            param6 = Command.create(moveThenClick,param1,param2,param3,param4,--param5,param6);
         }
         var _loc7_:Function = Command.create(click,param1,null,0,param6);
         move(param1,param3,param4,_loc7_);
      }
      
      public static function move(param1:Entity, param2:Point, param3:Number = 1, param4:Function = null) : void
      {
         TweenUtils.entityTo(param1,Spatial,param3,{
            "x":param2.x,
            "y":param2.y,
            "ease":Linear.easeNone,
            "onComplete":param4
         });
      }
      
      public static function press(param1:Entity, param2:Function = null) : void
      {
         setState(param1,"down",false,param2);
      }
      
      public static function release(param1:Entity, param2:Function = null) : void
      {
         setState(param1,"up",false,param2);
      }
      
      public static function setState(param1:Entity, param2:String, param3:Boolean = false, param4:Function = null) : void
      {
         var _loc13_:String = null;
         var _loc5_:Shadow = null;
         var _loc8_:SpatialData = null;
         var _loc11_:Object = null;
         var _loc12_:Object = null;
         var _loc14_:Emitter = null;
         var _loc9_:Ripple = null;
         var _loc6_:Gesture = param1.get(Gesture);
         var _loc10_:Timeline = _loc6_.animation.get(Timeline);
         var _loc7_:GestureState = _loc6_.getState(param2);
         if(_loc6_.state)
         {
            _loc13_ = _loc6_.state.state;
         }
         else
         {
            _loc13_ = param2 == "up" ? "down" : "up";
         }
         _loc6_.state = _loc7_;
         if(_loc10_)
         {
            if(param3)
            {
               _loc10_.gotoAndStop(param2);
               if(param4 != null)
               {
                  param4();
               }
               return;
            }
            _loc10_.gotoAndPlay(_loc13_);
            _loc10_.handleLabel(param2,_loc10_.stop);
            if(param4 != null)
            {
               _loc10_.handleLabel(param2,param4);
            }
         }
         else
         {
            _loc5_ = _loc6_.animation.get(Shadow);
            if(param3)
            {
               _loc7_.spatialData.positionSpatial(_loc6_.animation.get(Spatial));
               if(_loc5_)
               {
                  _loc5_.median = param2 == "down" ? 1 : 0;
               }
               if(param4 != null)
               {
                  param4();
               }
               return;
            }
            _loc8_ = _loc6_.getState(_loc13_).spatialData;
            _loc11_ = {
               "x":_loc8_.x,
               "y":_loc8_.y,
               "rotation":_loc8_.rotation,
               "scaleX":_loc8_.scaleX,
               "scaleY":_loc8_.scaleY
            };
            _loc8_ = _loc7_.spatialData;
            _loc12_ = {
               "x":_loc8_.x,
               "y":_loc8_.y,
               "rotation":_loc8_.rotation,
               "scaleX":_loc8_.scaleX,
               "scaleY":_loc8_.scaleY
            };
            if(Boolean(param4))
            {
               _loc12_.onComplete = param4;
            }
            TweenUtils.entityFromTo(_loc6_.animation,Spatial,0.5,_loc11_,_loc12_);
            if(_loc5_)
            {
               TweenUtils.entityFromTo(_loc6_.animation,Shadow,0.5,{"median":(param2 == "down" ? 1 : 0)},{"median":(param2 == "down" ? 0 : 1)});
            }
            if(_loc6_.state.state == "down" && _loc6_.ripple)
            {
               _loc14_ = _loc6_.ripple.get(Emitter);
               if(_loc14_)
               {
                  _loc9_ = _loc14_.emitter as Ripple;
                  SceneUtil.delay(param1.group,_loc9_.lifeTime / _loc9_.ripples,Command.create(riple,_loc14_));
               }
            }
         }
      }
      
      private static function riple(param1:Emitter) : void
      {
         param1.emitter.resume();
         param1.start = true;
      }
      
      public static function stop(param1:Entity, param2:Boolean = true) : void
      {
         param1.remove(Tween);
         var _loc3_:Gesture = param1.get(Gesture);
         _loc3_.animation.remove(Tween);
         setState(param1,"up",true);
         EntityUtils.visible(param1,!param2);
      }
   }
}

