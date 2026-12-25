package game.scenes.ghd.lostTriangle.components
{
   import ash.core.Component;
   
   public class JetpackHealth extends Component
   {
      
      public const COLORS:Vector.<uint> = new <uint>[16777215,16777011,16737843,13369395,5570572];
      
      public var currentHealthValue:uint = 0;
      
      public var hurting:Boolean = false;
      
      public var launched:Boolean = false;
      
      private var _complete:Boolean = false;
      
      public function JetpackHealth()
      {
         super();
      }
      
      public function set complete(isComplete:Boolean) : void
      {
         _complete = isComplete;
      }
      
      public function get complete() : Boolean
      {
         return _complete;
      }
   }
}

