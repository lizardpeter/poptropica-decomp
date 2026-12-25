package game.scenes.hub.cardRoom.cardGame
{
   import flash.display.BitmapData;
   import game.ui.card.CardView;
   
   public class CollectedCardsData
   {
      
      public var cardView:CardView;
      
      public var quantity:uint;
      
      public var bitmapData:BitmapData;
      
      public function CollectedCardsData(cardView:CardView, quantity:uint, bitmapData:BitmapData)
      {
         super();
         this.cardView = cardView;
         this.quantity = quantity;
         this.bitmapData = bitmapData;
      }
   }
}

