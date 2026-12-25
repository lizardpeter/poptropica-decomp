package game.components.render
{
   import ash.core.Component;
   
   public class Reflective extends Component
   {
      
      public static const SURFACE_BACK:int = 0;
      
      public static const SURFACE_DOWN:int = 1;
      
      public static const SURFACE_UP:int = 2;
      
      public static const SURFACE_LEFT:int = 3;
      
      public static const SURFACE_RIGHT:int = 4;
      
      public var surface:int;
      
      public var type:String;
      
      public var offsetX:Number;
      
      public var offsetY:Number;
      
      public var waitTime:Number = 0.015;
      
      public var elapsedTime:Number = 0;
      
      public function Reflective(param1:int = 0, param2:String = "default", param3:Number = 10, param4:Number = -10)
      {
         super();
         this.surface = param1;
         this.type = param2;
         this.offsetX = param3;
         this.offsetY = param4;
      }
   }
}

