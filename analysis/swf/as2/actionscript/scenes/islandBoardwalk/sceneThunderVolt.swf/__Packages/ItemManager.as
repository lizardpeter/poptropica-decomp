class ItemManager extends entity.EntityManager
{
   var width = 0;
   var height = 0;
   function ItemManager(container, base)
   {
      super(container,base);
   }
   function create(type, x, y)
   {
      var _loc3_;
      switch(type)
      {
         case "health":
            _loc3_ = new entity.Health(super.container,x,y,type);
            break;
         case "weaponUpgrade":
            _loc3_ = new entity.WeaponUpgrade(super.container,x,y,type);
            break;
         case "bomb":
            _loc3_ = new entity.Bomb(super.container,x,y,type);
            break;
         case "spreadShot":
            _loc3_ = new entity.SpreadShot(super.container,x,y,type);
            break;
         case "scoreBonus":
            _loc3_ = new entity.ScoreBonus(super.container,x,y,type);
            break;
         default:
            return null;
      }
      super.add(_loc3_);
      if(x > this.width * 0.5)
      {
         _loc3_.mover.velocity.x = utils.Utils.getRandomNumber(-0.25,-2);
      }
      else
      {
         _loc3_.mover.velocity.x = utils.Utils.getRandomNumber(0.25,2);
      }
      if(y > this.height * 0.5)
      {
         _loc3_.mover.velocity.y = utils.Utils.getRandomNumber(-0.25,-2);
      }
      else
      {
         _loc3_.mover.velocity.y = utils.Utils.getRandomNumber(0.25,2);
      }
      _loc3_.init();
      return _loc3_;
   }
   function update()
   {
      var _loc5_ = super.entities.getAllElements();
      var _loc3_;
      var _loc4_ = _loc5_.length;
      while(_loc4_-- > 0)
      {
         _loc3_ = _loc5_[_loc4_];
         _loc3_.update();
         if(utils.Utils.outOfBounds(_loc3_.x,_loc3_.y,this.width,this.height))
         {
            super.remove(_loc3_);
         }
      }
   }
   function checkHits(ship)
   {
      var _loc9_;
      var _loc8_;
      var _loc6_ = 15;
      var _loc7_ = 30;
      var _loc4_ = super.entities.getAllElements();
      var _loc2_;
      var _loc3_ = _loc4_.length;
      while(_loc3_-- > 0)
      {
         _loc2_ = _loc4_[_loc3_];
         if(_loc2_.clip.hitTest(ship.hit))
         {
            super.remove(_loc2_);
            return _loc2_.type;
         }
      }
      return null;
   }
}
