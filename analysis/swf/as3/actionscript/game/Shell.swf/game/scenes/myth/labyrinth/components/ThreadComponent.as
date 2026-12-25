package game.scenes.myth.labyrinth.components
{
   import ash.core.Component;
   import flash.display.Sprite;
   
   public class ThreadComponent extends Component
   {
      
      public var lastX:Number;
      
      public var lastY:Number;
      
      public var trail:Sprite;
      
      public var supported:Boolean = true;
      
      public function ThreadComponent()
      {
         super();
      }
   }
}

