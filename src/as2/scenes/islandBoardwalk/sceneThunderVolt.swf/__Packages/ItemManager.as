class ItemManager extends entity.EntityManager
{
   var width = 0;
   var height = 0;
   function ItemManager(container, base) /*: 4 3 2 */
   {
      super(container, base);
   }
   function create(type, x, y) /*: 7 6 5 4 */
   {
      var _loc3_ = undefined;
      switch(type)
      {
         case "health":
            _loc3_ = new entity.Health(super.__get__container(), x, y, type);
            break;
         case "weaponUpgrade":
            _loc3_ = new entity.WeaponUpgrade(super.__get__container(), x, y, type);
            break;
         case "bomb":
            _loc3_ = new entity.Bomb(super.__get__container(), x, y, type);
            break;
         case "spreadShot":
            _loc3_ = new entity.SpreadShot(super.__get__container(), x, y, type);
            break;
         case "scoreBonus":
            _loc3_ = new entity.ScoreBonus(super.__get__container(), x, y, type);
            break;
         default:
            return null;
      }
      super.add(_loc3_);
      if(x > this.width * 0.5)
      {
         _loc3_.__get__mover().__get__velocity().x = utils.Utils.getRandomNumber(-0.25, -2);
      }
      else
      {
         _loc3_.__get__mover().__get__velocity().x = utils.Utils.getRandomNumber(0.25, 2);
      }
      if(y > this.height * 0.5)
      {
         _loc3_.__get__mover().__get__velocity().y = utils.Utils.getRandomNumber(-0.25, -2);
      }
      else
      {
         _loc3_.__get__mover().__get__velocity().y = utils.Utils.getRandomNumber(0.25, 2);
      }
      _loc3_.init();
      return _loc3_;
   }
   function update()
   {
      var _loc5_ = super.__get__entities().getAllElements();
      var _loc3_ = undefined;
      var _loc4_ = _loc5_.length;
      while(_loc4_-- > 0)
      {
         _loc3_ = _loc5_[_loc4_];
         _loc3_.update();
         if(utils.Utils.outOfBounds(_loc3_.__get__x(), _loc3_.__get__y(), this.width, this.height))
         {
            super.remove(_loc3_);
         }
      }
   }
   function checkHits(ship)
   {
      var _loc9_ = undefined;
      var _loc8_ = undefined;
      var _loc6_ = 15;
      var _loc7_ = 30;
      var _loc4_ = super.__get__entities().getAllElements();
      var _loc2_ = undefined;
      var _loc3_ = _loc4_.length;
      while(_loc3_-- > 0)
      {
         _loc2_ = _loc4_[_loc3_];
         if(_loc2_.__get__clip().hitTest(ship.__get__hit()))
         {
            super.remove(_loc2_);
            return _loc2_.type;
         }
      }
      return null;
   }
}
