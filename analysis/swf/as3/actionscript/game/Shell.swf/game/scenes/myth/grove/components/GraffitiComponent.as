package game.scenes.myth.grove.components
{
   import ash.core.Component;
   
   public class GraffitiComponent extends Component
   {
      
      public var active:Boolean = true;
      
      public var number:int;
      
      public function GraffitiComponent(_number:int)
      {
         super();
         number = _number;
      }
   }
}

