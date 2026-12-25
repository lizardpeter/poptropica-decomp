class game.character.CharacterResponses
{
   static var NO_EMPTY_SEATS = "There aren\'t any empty seats left.";
   static var COOK_BUSY = "I can\'t take any more orders until I finish this one!";
   static var KITCHEN_FULL = "I have to clear out these orders to make room for new ones!";
   static var TRAY_FULL = "My tray is full!";
   static var NO_DIRTY = "I don\'t have any dirty dishes to wash.";
   static var NO_ORDERS = "I don\'t have anything to throw away.";
   static var ORDER_READY = "Order up!";
   static var NO_CLEAN_SEATS = "I have to clear off dirty dishes so new guests can sit!";
   static var COOK_SHOW_MENU = "What do you need?";
   static var HOST = "I\'ll seat the guests. You worry about taking their orders.";
   static var BUSBOY = "I\'ll wash any dirty plates for you!";
   function CharacterResponses()
   {
   }
   static function orderRequest(orderLabel)
   {
      return orderLabel + ", please.";
   }
   static function orderConfirm(orderLabel)
   {
      return "one " + orderLabel + " comin\' up!";
   }
   static function cookOrderReady(orderLabel)
   {
      return orderLabel + " up!";
   }
   static function cookOrderStarted(orderLabel)
   {
      return "One " + orderLabel + " comin\' up!";
   }
   static function order(orderLabel)
   {
      return utils.Utils.pickRandomElement(["I\'ll have a " + orderLabel + ", please","Bring me a " + orderLabel + " and don\'t lollygag!","A " + orderLabel + " sounds capital!  I\'ll have that."]);
   }
   static function takeASeat()
   {
      return utils.Utils.pickRandomElement(["Sit anywhere you\'d like.","Welcome!  Have a seat.","Your seat is ready!"]);
   }
   static function thanks()
   {
      return utils.Utils.pickRandomElement(["Thanks!","Thank you.","Excellent","Good show!"]);
   }
   static function seated()
   {
      return utils.Utils.pickRandomElement(["Thanks!","I\'m famished!","About time!","Tarnation!","I haven\'t eaten in days!"]);
   }
   static function dirtySeat()
   {
      return utils.Utils.pickRandomElement(["I\'d rather eat in a barn than sit there!","Balderdash!  I refuse to sit in that mess!","I\'d prefer a clean seat if it\'s all the same."]);
   }
   static function order_empty()
   {
      return utils.Utils.pickRandomElement(["Where\'s my order?!","What is taking so long?","Any day now...","Why is your tray empty?!"]);
   }
   static function order_wrong()
   {
      return utils.Utils.pickRandomElement(["What is this?","That isn\'t what I ordered!  Send it back at once!","Nope, none of those are mine.","What the deuce?!"]);
   }
   static function order_ok()
   {
      return utils.Utils.pickRandomElement(["I thought it would never come.","Perfection!","Thanks, just what I wanted!","Nicely done!"]);
   }
   static function leave()
   {
      return utils.Utils.pickRandomElement(["What a lovely diner.","Fantastic Vittles!","That wasn\'t too shabby.","I need to catch a train!","Good show!","I\'ve had better.","My goodness, that food was wonderful!","I can\'t wait to get to the World\'s Fair!"]);
   }
   static function leaveVip()
   {
      return utils.Utils.pickRandomElement(["This diner is worthy of sonnets.","Good for body and soul.","The food will be better at the fair.","I must remember to come back here.","I shall spread word of this diner far and wide.","*burp*","And now, a nap.","This food will visit me in dreams."]);
   }
   static function addLineBreaks(str)
   {
      var _loc2_ = str.split(" ");
      var _loc5_ = 20;
      var _loc3_ = 0;
      var _loc4_ = "";
      var _loc1_ = 0;
      while(_loc1_ < _loc2_.length)
      {
         if(_loc3_ + _loc2_[_loc1_].length + 1 > _loc5_)
         {
            _loc4_ += "\n";
            _loc3_ = 0;
         }
         _loc4_ += _loc2_[_loc1_] + " ";
         _loc3_ += _loc2_[_loc1_].length + 1;
         _loc1_ = _loc1_ + 1;
      }
      return _loc4_;
   }
}
