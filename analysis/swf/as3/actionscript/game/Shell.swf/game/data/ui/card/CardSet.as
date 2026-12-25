package game.data.ui.card
{
   public class CardSet
   {
      
      public var id:String;
      
      public var cardIds:Vector.<String>;
      
      public function CardSet(param1:String, ... rest)
      {
         var _loc3_:int = 0;
         super();
         this.id = param1;
         cardIds = new Vector.<String>();
         _loc3_ = 0;
         while(_loc3_ < rest.length)
         {
            cardIds.push(String(rest[_loc3_]));
            _loc3_++;
         }
      }
      
      public function has(param1:String) : Boolean
      {
         return cardIds.indexOf(param1) != -1;
      }
      
      public function add(param1:String) : Boolean
      {
         if(!has(param1))
         {
            cardIds.push(param1);
            return true;
         }
         return false;
      }
      
      public function remove(param1:String) : Boolean
      {
         var _loc2_:int = cardIds.indexOf(param1);
         if(_loc2_ > -1)
         {
            cardIds.splice(_loc2_,1);
            return true;
         }
         return false;
      }
      
      public function reset() : void
      {
         cardIds = new Vector.<String>();
      }
      
      public function duplicate() : CardSet
      {
         var _loc1_:CardSet = new CardSet(this.id);
         _loc1_.cardIds = this.cardIds.slice();
         return _loc1_;
      }
   }
}

