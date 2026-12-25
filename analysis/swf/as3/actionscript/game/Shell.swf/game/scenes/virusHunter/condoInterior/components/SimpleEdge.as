package game.scenes.virusHunter.condoInterior.components
{
   import ash.core.Component;
   
   public class SimpleEdge extends Component
   {
      
      public var top:Number;
      
      public var left:Number;
      
      public var right:Number;
      
      public var bottom:Number;
      
      public function SimpleEdge(left:Number = 0, top:Number = 0, right:Number = 0, bottom:Number = 0)
      {
         super();
         this.left = left;
         this.top = top;
         this.right = right;
         this.bottom = bottom;
      }
   }
}

