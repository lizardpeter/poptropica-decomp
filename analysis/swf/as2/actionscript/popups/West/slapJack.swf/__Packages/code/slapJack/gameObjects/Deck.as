class code.slapJack.gameObjects.Deck
{
   var _cards;
   function Deck()
   {
      this.rebuild();
   }
   function rebuild()
   {
      var _loc4_;
      var _loc5_;
      var _loc3_;
      var _loc2_;
      this._cards = new Array();
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_TWO,code.slapJack.gameObjects.Card.SUIT_HEART));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_THREE,code.slapJack.gameObjects.Card.SUIT_HEART));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_JACK,code.slapJack.gameObjects.Card.SUIT_HEART));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_QUEEN,code.slapJack.gameObjects.Card.SUIT_HEART));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_KING,code.slapJack.gameObjects.Card.SUIT_HEART));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_ACE,code.slapJack.gameObjects.Card.SUIT_HEART));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_TWO,code.slapJack.gameObjects.Card.SUIT_DIAMOND));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_THREE,code.slapJack.gameObjects.Card.SUIT_DIAMOND));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_JACK,code.slapJack.gameObjects.Card.SUIT_DIAMOND));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_QUEEN,code.slapJack.gameObjects.Card.SUIT_DIAMOND));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_KING,code.slapJack.gameObjects.Card.SUIT_DIAMOND));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_ACE,code.slapJack.gameObjects.Card.SUIT_DIAMOND));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_TWO,code.slapJack.gameObjects.Card.SUIT_SPADE));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_THREE,code.slapJack.gameObjects.Card.SUIT_SPADE));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_JACK,code.slapJack.gameObjects.Card.SUIT_SPADE));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_QUEEN,code.slapJack.gameObjects.Card.SUIT_SPADE));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_KING,code.slapJack.gameObjects.Card.SUIT_SPADE));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_ACE,code.slapJack.gameObjects.Card.SUIT_SPADE));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_TWO,code.slapJack.gameObjects.Card.SUIT_CLUB));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_THREE,code.slapJack.gameObjects.Card.SUIT_CLUB));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_JACK,code.slapJack.gameObjects.Card.SUIT_CLUB));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_QUEEN,code.slapJack.gameObjects.Card.SUIT_CLUB));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_KING,code.slapJack.gameObjects.Card.SUIT_CLUB));
      this._cards.push(new code.slapJack.gameObjects.Card(code.slapJack.gameObjects.Card.LABEL_ACE,code.slapJack.gameObjects.Card.SUIT_CLUB));
      _loc4_ = 0;
      while(_loc4_ < 1000)
      {
         _loc3_ = code.slapJack.utils.RandomGenerator.randomInteger(0,this._cards.length - 1);
         _loc2_ = code.slapJack.utils.RandomGenerator.randomInteger(0,this._cards.length - 1);
         if(_loc3_ != _loc2_)
         {
            _loc5_ = this._cards[_loc3_];
            this._cards[_loc3_] = this._cards[_loc2_];
            this._cards[_loc2_] = _loc5_;
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function removeCard()
   {
      if(this._cards.length <= 0)
      {
         return new code.slapJack.gameObjects.Card("X","X");
      }
      return code.slapJack.gameObjects.Card(this._cards.pop());
   }
   function getCardsLeft()
   {
      return this._cards.length;
   }
}
