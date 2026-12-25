package game.components.entity.character.part.item
{
   import ash.core.Component;
   
   public class ItemMotion extends Component
   {
      
      public static const ROTATE_TO_SHOULDER:String = "shoulder";
      
      public static const SPIN:String = "spin";
      
      public static const NONE:String = "";
      
      public var isFront:Boolean = true;
      
      private var _state:String = "shoulder";
      
      public var spinCount:int = 0;
      
      public var spinSpeed:Number = 5;
      
      public var isSpinForward:Boolean = true;
      
      public function ItemMotion()
      {
         super();
      }
      
      public function get state() : String
      {
         return _state;
      }
      
      public function set state(param1:String) : void
      {
         _state = param1;
      }
      
      public function setSpin(param1:int = 1, param2:Number = 10, param3:Boolean = true) : void
      {
         this.spinCount = param1;
         this.spinSpeed = param2;
         this.isSpinForward = param3;
         state = "spin";
      }
   }
}

