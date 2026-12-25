package game.components.ui
{
   import ash.core.Component;
   
   public class HUDIcon extends Component
   {
      
      public static const MIN_SCALE:Number = 0.3;
      
      public var isSpillStart:Boolean;
      
      public var isRetractStart:Boolean;
      
      public var index:int;
      
      public var ground:Number;
      
      public var startX:Number;
      
      public var targetX:Number;
      
      public var vyStart:Number = 0;
      
      public var retractYAccel:Number = 0;
      
      public var maxDeltaX:Number;
      
      public var hidden:Boolean = false;
      
      public var disabled:Boolean = false;
      
      public function HUDIcon()
      {
         super();
      }
      
      public function calculateVars() : void
      {
         this.vyStart = -(300 - 20 * index);
         this.retractYAccel = 8000 - 70 * index;
         this.maxDeltaX = startX - targetX;
      }
   }
}

