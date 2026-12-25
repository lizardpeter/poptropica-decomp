package game.components.entity.character
{
   import ash.core.Component;
   import engine.components.Spatial;
   import game.data.character.DrawLimbData;
   
   public class DrawLimb extends Component
   {
      
      public var previousDistX:Number = 0;
      
      public var previousDistY:Number = 0;
      
      public var previousColor:uint;
      
      public var leader:Spatial;
      
      public var lineWidth:Number = 4;
      
      public var maxDist:Number = 0;
      
      public var offset:Number = 0;
      
      public var isBendForward:Boolean = false;
      
      public var pose:Boolean = false;
      
      public function DrawLimb()
      {
         super();
      }
      
      public function applyData(param1:DrawLimbData) : void
      {
         this.lineWidth = param1.lineWidth;
         this.maxDist = param1.maxDist;
         this.offset = param1.offset;
         this.isBendForward = param1.isBendForward;
      }
   }
}

