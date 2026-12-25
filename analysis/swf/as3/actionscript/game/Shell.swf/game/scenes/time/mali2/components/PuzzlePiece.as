package game.scenes.time.mali2.components
{
   import ash.core.Component;
   
   public class PuzzlePiece extends Component
   {
      
      public var columnId:int;
      
      public var rowId:int;
      
      public var connected:Boolean = false;
      
      public var joinedLeft:Boolean = false;
      
      public var joinedRight:Boolean = false;
      
      public var joinedTop:Boolean = false;
      
      public var joinedBottom:Boolean = false;
      
      public function PuzzlePiece(columnId:int, rowId:int)
      {
         super();
         this.columnId = columnId;
         this.rowId = rowId;
      }
   }
}

