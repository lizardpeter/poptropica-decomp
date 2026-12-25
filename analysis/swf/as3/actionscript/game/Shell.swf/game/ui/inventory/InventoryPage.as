package game.ui.inventory
{
   import game.components.ui.CardItem;
   import game.data.ui.card.CardSet;
   
   public class InventoryPage
   {
      
      public var id:String = "";
      
      public var tabIndex:uint;
      
      public var emptyMessage:String = "";
      
      public var tabName:String = "";
      
      public var cardSets:Vector.<CardSet>;
      
      public var cards:Vector.<CardItem>;
      
      public var tabTitle:String = "";
      
      public var savedGridPercent:Number = 0;
      
      public function InventoryPage()
      {
         super();
         cardSets = new Vector.<CardSet>();
      }
      
      public function destroy() : void
      {
         cards = null;
      }
      
      public function numCards() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < cardSets.length)
         {
            _loc1_ += cardSets[_loc2_].cardIds.length;
            _loc2_++;
         }
         return _loc1_;
      }
   }
}

