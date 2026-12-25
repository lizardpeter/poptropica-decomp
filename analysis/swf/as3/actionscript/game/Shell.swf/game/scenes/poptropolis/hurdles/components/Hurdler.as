package game.scenes.poptropolis.hurdles.components
{
   import ash.core.Component;
   import game.components.input.Input;
   
   public class Hurdler extends Component
   {
      
      public var state:String;
      
      public var trackIndex:int;
      
      public var groundPosY:Number;
      
      public var startPosX:Number;
      
      public var isPlayer:Boolean;
      
      public var triggerJump:Boolean;
      
      public var crossedFinish:Boolean;
      
      public var nextJumpX:Number;
      
      public var nextHurdleX:Number;
      
      public function Hurdler()
      {
         super();
      }
      
      public function onActiveInput(input:Input = null) : void
      {
         triggerJump = true;
      }
   }
}

