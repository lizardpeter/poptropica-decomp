class game.character.VipType
{
   static var EDISON = 0;
   static var TESLA = 1;
   static var HOUDINI = 2;
   static var TWAIN = 3;
   static var EIFFEL = 4;
   static var names = ["Edison", "Tesla", "Houdini", "Twain", "Eiffel"];
   function VipType()
   {
   }
   static function reward(type)
   {
      var _loc1_ = undefined;
      switch(type)
      {
         case game.character.VipType.EDISON:
            _loc1_ = 348;
            break;
         case game.character.VipType.TESLA:
            _loc1_ = 346;
            break;
         case game.character.VipType.HOUDINI:
            _loc1_ = 349;
            break;
         case game.character.VipType.TWAIN:
            _loc1_ = 347;
            break;
         case game.character.VipType.EIFFEL:
            _loc1_ = 345;
            break;
      }
      return _loc1_;
   }
   static function look(type)
   {
      var _loc1_ = undefined;
      switch(type)
      {
         case game.character.VipType.EDISON:
            _loc1_ = [1, "norm", 16441545, 6710886, "squint", "fisherman", 1, 1, "mtEdison", "mtEdison", "mtEdison", 1, 1, 1, 1];
            break;
         case game.character.VipType.TESLA:
            _loc1_ = [1, "undefined", 16703704, 7230523, "squint", "leo", 1, "MTtesla", "MTtesla", "MTtesla", "MTtesla", 1, 1, 1, 1];
            break;
         case game.character.VipType.HOUDINI:
            _loc1_ = [1, "undefined", 16639670, 4470824, "squint", 14, 1, 1, "mtHoudini", "mtHoundini", "mtHoudini", 1, 1, 1, 1];
            break;
         case game.character.VipType.TWAIN:
            _loc1_ = [1, "undefined", 16639670, 16777215, "squint", "mtTwain", "oldSherpa", "mtTwain", "mtTwain", "mtTwain", "mtTwain", 1, 1, 1, 1];
            break;
         case game.character.VipType.EIFFEL:
            _loc1_ = [1, "undefined", 16441545, 10066329, "squint", "barPatron1", "beardMed1", "MTeiffel", "MTeiffel", "MTeiffel", "MTeiffel", 1, 1, 1, 1];
            break;
      }
      return _loc1_;
   }
}
