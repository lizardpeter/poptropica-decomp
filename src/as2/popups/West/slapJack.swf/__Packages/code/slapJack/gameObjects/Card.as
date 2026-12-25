class code.slapJack.gameObjects.Card
{
   static var LABEL_ONE = "ONE";
   static var LABEL_TWO = "TWO";
   static var LABEL_THREE = "THREE";
   static var LABEL_FOUR = "FOUR";
   static var LABEL_FIVE = "FIVE";
   static var LABEL_SIX = "SIX";
   static var LABEL_SEVEN = "SEVEN";
   static var LABEL_EIGHT = "EIGHT";
   static var LABEL_NINE = "NINE";
   static var LABEL_TEN = "TEN";
   static var LABEL_JACK = "JACK";
   static var LABEL_QUEEN = "QUEEN";
   static var LABEL_KING = "KING";
   static var LABEL_ACE = "ACE";
   static var SUIT_HEART = "HEART";
   static var SUIT_DIAMOND = "DIAMOND";
   static var SUIT_SPADE = "SPADE";
   static var SUIT_CLUB = "CLUB";
   function Card(label, suit) /*: 4 3 2 */
   {
      this._label = label;
      this._suit = suit;
   }
   function isJack()
   {
      return this._label == code.slapJack.gameObjects.Card.LABEL_JACK;
   }
   function getLabelAbbreviation()
   {
      var _loc2_ = undefined;
      switch(this._label)
      {
         case code.slapJack.gameObjects.Card.LABEL_ONE:
            _loc2_ = "1";
            break;
         case code.slapJack.gameObjects.Card.LABEL_TWO:
            _loc2_ = "2";
            break;
         case code.slapJack.gameObjects.Card.LABEL_THREE:
            _loc2_ = "3";
            break;
         case code.slapJack.gameObjects.Card.LABEL_FOUR:
            _loc2_ = "4";
            break;
         case code.slapJack.gameObjects.Card.LABEL_FIVE:
            _loc2_ = "5";
            break;
         case code.slapJack.gameObjects.Card.LABEL_SIX:
            _loc2_ = "6";
            break;
         case code.slapJack.gameObjects.Card.LABEL_SEVEN:
            _loc2_ = "7";
            break;
         case code.slapJack.gameObjects.Card.LABEL_EIGHT:
            _loc2_ = "8";
            break;
         case code.slapJack.gameObjects.Card.LABEL_NINE:
            _loc2_ = "9";
            break;
         case code.slapJack.gameObjects.Card.LABEL_TEN:
            _loc2_ = "10";
            break;
         case code.slapJack.gameObjects.Card.LABEL_JACK:
            _loc2_ = "J";
            break;
         case code.slapJack.gameObjects.Card.LABEL_QUEEN:
            _loc2_ = "Q";
            break;
         case code.slapJack.gameObjects.Card.LABEL_KING:
            _loc2_ = "K";
            break;
         case code.slapJack.gameObjects.Card.LABEL_ACE:
            _loc2_ = "A";
            break;
      }
      switch(this._suit)
      {
         case code.slapJack.gameObjects.Card.SUIT_HEART:
            _loc2_ += "H";
            break;
         case code.slapJack.gameObjects.Card.SUIT_DIAMOND:
            _loc2_ += "D";
            break;
         case code.slapJack.gameObjects.Card.SUIT_SPADE:
            _loc2_ += "S";
            break;
         case code.slapJack.gameObjects.Card.SUIT_CLUB:
            _loc2_ += "C";
            break;
      }
      return _loc2_;
   }
}
