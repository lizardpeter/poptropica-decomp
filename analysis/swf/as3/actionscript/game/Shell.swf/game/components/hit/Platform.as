package game.components.hit
{
   import ash.core.Component;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class Platform extends Component
   {
      
      public var friction:Point;
      
      public var bounce:Number = 0;
      
      public var height:Number;
      
      public var top:Boolean;
      
      public var stickToPlatforms:Boolean = false;
      
      public var hitRect:Rectangle;
      
      public var limitHitRectAngle:Boolean = false;
      
      public function Platform()
      {
         super();
      }
   }
}

