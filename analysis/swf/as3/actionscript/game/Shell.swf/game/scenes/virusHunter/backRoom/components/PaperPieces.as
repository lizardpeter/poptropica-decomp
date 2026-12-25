package game.scenes.virusHunter.backRoom.components
{
   import ash.core.Component;
   import ash.core.Entity;
   
   public class PaperPieces extends Component
   {
      
      public var bpPieces:Vector.<Entity> = new Vector.<Entity>();
      
      public var pdPieces:Vector.<Entity> = new Vector.<Entity>();
      
      public var psPieces:Vector.<Entity> = new Vector.<Entity>();
      
      public function PaperPieces()
      {
         super();
      }
   }
}

