package game.util
{
   import com.greensock.TweenLite;
   import com.greensock.easing.Linear;
   import engine.util.Command;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   
   public class ScreenEffects
   {
      
      private var _box:Sprite;
      
      public var offset:Point = new Point();
      
      public var darkenAlpha:Number;
      
      private var _loadingDisplay:MovieClip;
      
      public function ScreenEffects(param1:DisplayObjectContainer = null, param2:Number = 0, param3:Number = 0, param4:Number = 1, param5:Number = 0, param6:Point = null)
      {
         super();
         if(param1)
         {
            if(param6 != null)
            {
               this.offset = param6;
            }
            _box = createBox(param2,param3,param5);
            this.darkenAlpha = param4;
            _box.alpha = this.darkenAlpha;
            param1.addChild(_box);
         }
      }
      
      public function fadeFromBlack(param1:Number = 0, param2:Function = null) : void
      {
         if(param1 > 0)
         {
            _box.visible = true;
            _box.alpha = darkenAlpha;
            TweenLite.to(_box,param1,{
               "alpha":0,
               "ease":Linear.easeNone,
               "onComplete":Command.create(fadeInComplete,param2)
            });
         }
         else
         {
            fadeInComplete(param2);
         }
      }
      
      public function fadeInComplete(param1:Function) : void
      {
         if(param1 != null)
         {
            param1();
         }
         hide();
      }
      
      public function fadeToBlack(param1:Number = 0, param2:Function = null, param3:Array = null) : void
      {
         if(param1 > 0)
         {
            _box.visible = true;
            _box.alpha = 0;
            TweenLite.to(_box,param1,{
               "alpha":darkenAlpha,
               "ease":Linear.easeNone,
               "onComplete":param2,
               "onCompleteParams":param3
            });
         }
         else if(Boolean(param2))
         {
            param2.apply(param3);
         }
         else
         {
            show();
         }
      }
      
      public function screenFlash(param1:DisplayObjectContainer, param2:Number, param3:Number, param4:uint = 16777215, param5:Number = 1) : void
      {
         var _loc6_:Sprite = createBox(param2,param3,param4);
         param1.addChild(_loc6_);
         TweenLite.to(_loc6_,param5,{
            "delay":0.1,
            "alpha":0,
            "ease":Linear.easeNone,
            "onComplete":deleteBox,
            "onCompleteParams":[_loc6_]
         });
      }
      
      public function deleteBox(param1:Sprite) : void
      {
         param1.parent.removeChild(param1);
      }
      
      public function createBox(param1:Number, param2:Number, param3:uint = 0) : Sprite
      {
         var _loc4_:Sprite = new Sprite();
         _loc4_.graphics.beginFill(param3);
         _loc4_.graphics.drawRect(offset.x,offset.y,param1,param2);
         _loc4_.graphics.endFill();
         return _loc4_;
      }
      
      public function hide() : void
      {
         _box.visible = false;
      }
      
      public function show() : void
      {
         _box.visible = true;
      }
      
      public function get box() : Sprite
      {
         return _box;
      }
   }
}

