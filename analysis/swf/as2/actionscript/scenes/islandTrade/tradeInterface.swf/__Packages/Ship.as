class Ship
{
   var autoHeal;
   var cannons;
   var cargoSpace;
   var cargos;
   var fireSpeed;
   var life;
   var sType;
   var sailSpeed;
   function Ship(type)
   {
      this.cannons = type.cannons;
      this.cargoSpace = type.cargoSpace;
      this.sailSpeed = type.sailSpeed;
      this.fireSpeed = type.fireSpeed;
      this.life = type.life;
      this.autoHeal = type.autoHeal;
      this.sType = type;
   }
   function setLife(hp)
   {
      if(hp < 0)
      {
         this.life = 0;
      }
      else
      {
         this.life = hp;
      }
   }
   function setCargo(newCargo)
   {
      this.cargos = newCargo.slice(0);
      var _loc3_ = 0;
      var _loc2_ = this.cargos.length - 1;
      while(_loc2_ >= 0)
      {
         _loc3_ += this.cargos[_loc2_];
         _loc2_ = _loc2_ - 1;
      }
      this.cargoSpace -= _loc3_;
      if(this.cargoSpace < 0)
      {
         return TradeIsland.NO_SPACE;
      }
      return TradeIsland.NO_ERR;
   }
   function applyCrew(crews)
   {
      var _loc2_ = crews.length - 1;
      while(_loc2_ >= 0)
      {
         crews[_loc2_].modShip(this,this.sType);
         _loc2_ = _loc2_ - 1;
      }
   }
   function addCrew(c)
   {
      c.modShip(this,this.sType);
      var _loc2_;
      if(c.prop == "cargoSpace")
      {
         _loc2_ = this.cargos.length - 1;
         while(_loc2_ >= 0)
         {
            this.cargoSpace -= this.cargos[_loc2_];
            _loc2_ = _loc2_ - 1;
         }
      }
   }
   function winCargo(level)
   {
      var _loc4_ = new Array(this.cargos.length);
      var _loc2_;
      var _loc5_ = false;
      var _loc3_ = _loc4_.length - 1;
      while(_loc3_ >= 0)
      {
         _loc2_ = Math.floor(20 * (level - 0.8) * (Math.random() * 2 + 1));
         if(_loc2_ > this.cargoSpace)
         {
            _loc2_ = this.cargoSpace;
            _loc5_ = true;
         }
         _loc4_[_loc3_] = _loc2_;
         this.cargos[_loc3_] += _loc2_;
         this.cargoSpace -= _loc2_;
         if(_loc5_)
         {
            return false;
         }
         _loc3_ = _loc3_ - 1;
      }
      return true;
   }
   function loseCargo(pct)
   {
      var _loc4_ = new Array(this.cargos.length);
      var _loc3_;
      var _loc2_ = _loc4_.length - 1;
      while(_loc2_ >= 0)
      {
         _loc4_[_loc2_] = _loc3_ = Math.ceil(pct * this.cargos[_loc2_]);
         this.cargos[_loc2_] -= _loc3_;
         this.cargoSpace += _loc3_;
         _loc2_ = _loc2_ - 1;
      }
      return _loc4_;
   }
   function loadCargo(type, amt)
   {
      if(amt > this.cargoSpace)
      {
         return TradeIsland.NO_SPACE;
      }
      this.cargoSpace -= amt;
      this.cargos[type] += amt;
      return TradeIsland.NO_ERR;
   }
   function freeCargo(type, amt)
   {
      if(this.cargos[type] < amt)
      {
         return TradeIsland.NO_CARGO;
      }
      this.cargos[type] -= amt;
      this.cargoSpace += amt;
      return TradeIsland.NO_ERR;
   }
   function getCargoType(id)
   {
      return this.cargos[id];
   }
   function getType()
   {
      return this.sType;
   }
   function hasSpace(amt)
   {
      if(this.cargoSpace > amt)
      {
         return true;
      }
      return false;
   }
   function getSpace()
   {
      return this.cargoSpace;
   }
   function getCargos()
   {
      return this.cargos;
   }
}
