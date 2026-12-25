package game.scenes.con2.shared.popups
{
   import ash.core.Component;
   import flash.geom.Point;
   
   public class CardOrganizer extends Component
   {
      
      public var id:String;
      
      public var index:Number;
      
      public var pos:Point;
      
      public var deckCard:Boolean;
      
      public function CardOrganizer(id:String, originalIndex:Number, originalPos:Point, isDeckCard:Boolean = true)
      {
         super();
         this.id = id;
         index = originalIndex;
         pos = originalPos;
         deckCard = isDeckCard;
      }
   }
}

