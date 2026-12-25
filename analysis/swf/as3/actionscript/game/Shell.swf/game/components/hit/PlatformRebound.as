package game.components.hit
{
   import ash.core.Component;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class PlatformRebound extends Component
   {
      
      public var friction:Point;
      
      public var height:Number;
      
      public var bounce:Number = 0;
      
      public var top:Boolean;
      
      public var stickToPlatforms:Boolean = false;
      
      public var hitRect:Rectangle;
      
      public function PlatformRebound()
      {
         super();
      }
   }
}

