class code.slapJack.gameObjects.CardPile
{
   function CardPile()
   {
      this.reset();
   }
   function addCard(newCard)
   {
      this._cards.push(newCard);
   }
   function removeCard()
   {
      return <code.slapJack.gameObjects.Card>(this._cards.pop());
   }
   function reset()
   {
      this._cards = new Array();
   }
   function shuffle()
   {
      var _loc4_ = undefined;
      var _loc5_ = undefined;
      var _loc3_ = undefined;
      var _loc2_ = undefined;
      for(_loc4_ = 0; _loc4_ < 1000; _loc4_++)
      {
         _loc3_ = code.slapJack.utils.RandomGenerator.randomInteger(0, this._cards.length - 1);
         _loc2_ = code.slapJack.utils.RandomGenerator.randomInteger(0, this._cards.length - 1);
         if(_loc3_ != _loc2_)
         {
            _loc5_ = this._cards[_loc3_];
            this._cards[_loc3_] = this._cards[_loc2_];
            this._cards[_loc2_] = _loc5_;
         }
      }
   }
   function getCardsLeft()
   {
      return this._cards.length;
   }
   function getTopCardLabelAbbreviation()
   {
      return this._cards[this._cards.length - 1].getLabelAbbreviation();
   }
   function isTopCardJack()
   {
      return this._cards[this._cards.length - 1].isJack();
   }
}
