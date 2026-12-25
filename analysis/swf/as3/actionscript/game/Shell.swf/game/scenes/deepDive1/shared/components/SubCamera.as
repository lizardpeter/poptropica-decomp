package game.scenes.deepDive1.shared.components
{
   import ash.core.Component;
   import ash.core.Entity;
   import flash.display.MovieClip;
   import game.components.timeline.Timeline;
   import game.util.ColorUtil;
   
   public class SubCamera extends Component
   {
      
      public static const RED:String = "red";
      
      public static const GREEN:String = "green";
      
      public static const ORIGINAL:String = "gray";
      
      public static const COLOR_RED:Number = 16711680;
      
      public static const COLOR_GREEN:Number = 65280;
      
      public static const COLOR_YELLOW:Number = 16776960;
      
      public var hud:Entity;
      
      public var startFilm:Boolean;
      
      public var distanceMin:Number;
      
      public var distanceMax:Number;
      
      public var angle:Number;
      
      public var lights:Vector.<MovieClip>;
      
      public var topLight:Entity;
      
      public var iris:Entity;
      
      public var lightBeamR:Entity;
      
      public var lightBeamL:Entity;
      
      public var originalColor:uint;
      
      public var flashColor:String;
      
      public var numberOfFlashes:Number = 10;
      
      public var spotLightsOn:Boolean = false;
      
      public function SubCamera(hud:Entity, maxAngle:Number, minDist:Number, maxDist:Number)
      {
         super();
         this.hud = hud;
         this.angle = maxAngle;
         this.distanceMin = minDist;
         this.distanceMax = maxDist;
      }
      
      public function changeLight(index:int, color:uint, reverse:Boolean = false) : void
      {
         if(reverse)
         {
            index = lights.length - 1 - index;
         }
         ColorUtil.colorize(lights[index],color);
      }
      
      public function changeAllLightColors(color:uint) : void
      {
         for each(var mc:MovieClip in lights)
         {
            ColorUtil.colorize(mc,color);
         }
      }
      
      public function changeTopLight(color:String) : void
      {
         topLight.get(Timeline).gotoAndStop(color);
      }
      
      public function changeBack() : void
      {
         changeAllLightColors(originalColor);
         topLight.get(Timeline).gotoAndStop("gray");
      }
      
      override public function destroy() : void
      {
         super.destroy();
         lights = null;
      }
   }
}

