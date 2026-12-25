package game.scenes.virusHunter.backRoom.components
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class PaperPiece extends Component
   {
      
      public var down:Boolean = false;
      
      public var up:Boolean = true;
      
      public var offsetX:Number;
      
      public var offsetY:Number;
      
      public var id:int;
      
      public var type:int;
      
      public var joinedLeft:Entity;
      
      public var joinedRight:Entity;
      
      public function PaperPiece($id:int, $type:int)
      {
         super();
         id = $id;
         type = $type;
      }
   }
}

