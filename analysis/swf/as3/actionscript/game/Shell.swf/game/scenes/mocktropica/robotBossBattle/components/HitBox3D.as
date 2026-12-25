package game.scenes.mocktropica.robotBossBattle.components
{
   import ash.core.Component;
   
   public class HitBox3D extends Component
   {
      
      public var halfHeight:Number;
      
      public var halfWidth:Number;
      
      public var halfDepth:Number;
      
      public function HitBox3D(width:Number, height:Number, depth:Number)
      {
         super();
         this.halfHeight = height / 2;
         this.halfWidth = width / 2;
         this.halfDepth = depth / 2;
      }
   }
}

