class game.character.CharacterType
{
   static var PLAYER = 1;
   static var COOK = 2;
   static var GUEST = 3;
   static var HOST = 4;
   static var VIP = 5;
   static var BARTENDER = 6;
   static var BUSBOY = 7;
   static var COOK_FAST = 8;
   function CharacterType()
   {
   }
   static function look(type)
   {
      var _loc1_ = undefined;
      switch(type)
      {
         case game.character.CharacterType.COOK:
            _loc1_ = [1, "undefined", 16506827, 5382915, "open", "mtSlowCookMouth", "mtPromo_SlowChef", 1, "mtCookSlowHair", "mtCookSlowShirt", 2, 1, 1, "dinerCook", 1];
            break;
         case game.character.CharacterType.HOST:
            _loc1_ = [0, "undefined", 16506815, 11189302, "open", "pPirateGirl1", 1, 1, "MTtownie01", "mtHostess", "mtSusanB", 1, 1, 0, 1];
            break;
         case game.character.CharacterType.BUSBOY:
            _loc1_ = [1, "undefined", 16506815, 5382682, "open", "magician", 1, 1, "Mtferris", "mtCookSlowShirt", 2, 1, 1, "bartenderPub", 1];
            break;
         case game.character.CharacterType.COOK_FAST:
            _loc1_ = [1, "undefined", 16506827, 5382915, "open", "teethGrin2", "mtChefFast", 1, "mtCookFastHair", "mtCookFastShirt", 2, 1, 1, 0, 1];
            break;
      }
      return _loc1_;
   }
}
