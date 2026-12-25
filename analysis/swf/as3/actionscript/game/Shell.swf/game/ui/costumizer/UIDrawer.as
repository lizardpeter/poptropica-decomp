package game.ui.costumizer
{
   import ash.core.Entity;
   import com.greensock.easing.Sine;
   import engine.components.Display;
   import engine.components.Id;
   import engine.components.Spatial;
   import engine.components.Tween;
   import engine.group.Group;
   import flash.display.DisplayObjectContainer;
   import game.ui.elements.UIElement;
   import game.util.TweenUtils;
   import game.util.Utils;
   
   public class UIDrawer extends UIElement
   {
      
      public static const VERTICAL_TRAVEL:uint = 1;
      
      public static const HORIZONTAL_TRAVEL:uint = 2;
      
      public static const DEFAULT_DURATION:Number = 0.5;
      
      public static const OFFSCREEN_TOP:uint = 1;
      
      public static const OFFSCREEN_RIGHT:uint = 2;
      
      public static const OFFSCREEN_BOTTOM:uint = 3;
      
      public static const OFFSCREEN_LEFT:uint = 4;
      
      public static const HIDDEN_STATE:uint = 0;
      
      public static const ARRIVING_STATE:uint = 1;
      
      public static const SHOWING_STATE:uint = 2;
      
      public static const DEPARTING_STATE:uint = 3;
      
      public static const DEFAULT_LERP:Function = Sine.easeInOut;
      
      public var offscreenEdge:uint = 0;
      
      public var offscreenX:Number;
      
      public var offscreenY:Number;
      
      public var onscreenX:Number;
      
      public var onscreenY:Number;
      
      public var entranceDuration:Number;
      
      public var exitDuration:Number;
      
      public var entranceLerp:Function;
      
      public var exitLerp:Function;
      
      public var entranceCallback:Function;
      
      public var exitCallback:Function;
      
      public var drawerView:DisplayObjectContainer;
      
      private var drawerState:uint = 0;
      
      private var drawerEntity:Entity;
      
      public function UIDrawer(param1:Group, param2:DisplayObjectContainer, param3:Boolean = false, param4:String = null)
      {
         super();
         drawerView = param2;
         drawerEntity = new Entity().add(new Display(drawerView)).add(new Spatial()).add(new Tween());
         if(param4)
         {
            drawerEntity.add(new Id(param4));
            drawerEntity.name = param4;
         }
         param1.addEntity(drawerEntity);
         this.drawerState = param3 ? 2 : 0;
      }
      
      public static function instanceFromInitializer(param1:Group, param2:DisplayObjectContainer, param3:Object) : UIDrawer
      {
         var _loc4_:String = "";
         if(param3.hasOwnProperty("id"))
         {
            _loc4_ = param3.id;
         }
         return Utils.overlayObjectProperties(param3,new UIDrawer(param1,param2,_loc4_)) as UIDrawer;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         entranceLerp = null;
         exitLerp = null;
         entranceCallback = null;
         exitCallback = null;
         drawerView = null;
         drawerEntity = null;
      }
      
      public function set visible(param1:Boolean) : void
      {
         var _loc2_:Display = drawerEntity.get(Display);
         _loc2_.visible = _loc2_.displayObject.visible = param1;
      }
      
      public function get visible() : Boolean
      {
         return (drawerEntity.get(Display) as Display).visible;
      }
      
      public function get state() : uint
      {
         return drawerState;
      }
      
      private function get isOperational() : Boolean
      {
         if(0 < offscreenEdge && 5 > offscreenEdge)
         {
            if(1 == offscreenEdge || 3 == offscreenEdge)
            {
               return !(isNaN(offscreenY) || isNaN(onscreenY));
            }
            return !(isNaN(offscreenX) || isNaN(onscreenX));
         }
         return false;
      }
      
      private function get directionOfTravel() : uint
      {
         if(!isOperational)
         {
            throw new Error("Can\'t determine direction of uninitialized drawer");
         }
         if(1 == offscreenEdge || 3 == offscreenEdge)
         {
            return 1;
         }
         return 2;
      }
      
      public function toggle() : void
      {
         var _loc1_:Tween = null;
         if(2 == state || 0 == state)
         {
            _loc1_ = drawerEntity.get(Tween) as Tween;
            _loc1_.to(drawerEntity.get(Spatial),transitionDuration(0 == state),tweenVars(this.directionOfTravel,0 == state));
            drawerState = 2 == state ? 3 : 1;
         }
      }
      
      public function show(param1:Boolean = true) : void
      {
         if(param1)
         {
            if(0 == state)
            {
               TweenUtils.entityTo(drawerEntity,Spatial,transitionDuration(true),tweenVars(this.directionOfTravel,true));
               drawerState = 1;
            }
         }
         else if(2 == state)
         {
            TweenUtils.entityTo(drawerEntity,Spatial,transitionDuration(false),tweenVars(this.directionOfTravel,false));
            drawerState = 3;
         }
      }
      
      private function transitionDuration(param1:Boolean) : Number
      {
         var _loc2_:Number = NaN;
         if(param1)
         {
            _loc2_ = isNaN(entranceDuration) ? 0.5 : entranceDuration;
         }
         else
         {
            _loc2_ = isNaN(exitDuration) ? 0.5 : exitDuration;
         }
         return _loc2_;
      }
      
      private function tweenVars(param1:uint, param2:Boolean) : Object
      {
         var _loc4_:Function = param2 ? entranceLerp : exitLerp;
         if(_loc4_ == null)
         {
            _loc4_ = DEFAULT_LERP;
         }
         var _loc3_:Object = {
            "ease":_loc4_,
            "onComplete":(param2 ? onArrival : onDeparture)
         };
         if(2 == param1)
         {
            _loc3_.x = param2 ? onscreenX : offscreenX;
         }
         else
         {
            _loc3_.y = param2 ? onscreenY : offscreenY;
         }
         return _loc3_;
      }
      
      private function onArrival() : void
      {
         drawerState = 2;
         if(entranceCallback != null)
         {
            entranceCallback();
         }
      }
      
      private function onDeparture() : void
      {
         drawerState = 0;
         if(exitCallback != null)
         {
            exitCallback();
         }
      }
   }
}

