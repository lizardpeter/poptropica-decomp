package game.scenes.carnival.shared.game3d.geom
{
   public class Shape3D
   {
      
      public static const HIT:int = 1;
      
      public static const NO_HIT:int = 0;
      
      public static const UNDEFINED:int = -1;
      
      public var x:Number;
      
      public var y:Number;
      
      public var z:Number;
      
      public function Shape3D(tx:Number = 0, ty:Number = 0, tz:Number = 0)
      {
         super();
         this.x = tx;
         this.y = ty;
         this.z = tz;
      }
      
      public function testHit(s:Shape3D) : int
      {
         return -1;
      }
   }
}

