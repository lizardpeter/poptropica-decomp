package game.scenes.deepDive2.shared.components
{
   import ash.core.Component;
   import flash.geom.Point;
   
   public class PieceData extends Component
   {
      
      public var startingPos:Point;
      
      public var snapRadius:Number = 40;
      
      public function PieceData(x:Number = 0, y:Number = 0, snapRadius:Number = 40)
      {
         super();
         this.startingPos = new Point(x,y);
         this.snapRadius = snapRadius;
      }
   }
}

