class code.clockGears.Path
{
   var _complete;
   var _gearArray;
   var driverGear;
   var initialRust;
   var pathNum;
   var rustArray;
   var scope;
   var totalRust;
   function Path(pathNumParam, initialRustParam, scopeParam)
   {
      this._gearArray = new Array();
      this.scope = scopeParam;
      this.initialRust = initialRustParam.valueOf();
      this.pathNum = pathNumParam;
      this.getGears();
      this.totalRust = initialRustParam.valueOf();
      trace(initialRustParam + " " + this.totalRust);
      this._complete = false;
   }
   function updateTotal()
   {
      var _loc3_ = 0;
      var _loc2_ = 0;
      while(_loc2_ < this._gearArray.length)
      {
         _loc3_ += this._gearArray[_loc2_].rust;
         _loc2_ = _loc2_ + 1;
      }
      this.totalRust = _loc3_;
   }
   function getGears()
   {
      var _loc2_;
      var _loc3_;
      for(var _loc4_ in this.scope)
      {
         _loc2_ = this.scope[_loc4_].gearName;
         if(_loc2_)
         {
            _loc3_ = Number(_loc2_.charAt(1));
            if(_loc3_ == this.pathNum)
            {
               if(_loc2_.charAt(3) == "0")
               {
                  this.driverGear = this.scope[_loc4_];
               }
               this.scope[_loc4_].setPath(this);
               this._gearArray.push(this.scope[_loc4_]);
            }
         }
      }
      this.setRust();
   }
   function setRust()
   {
      this.createRustArray();
      var _loc2_ = 0;
      while(_loc2_ < this._gearArray.length)
      {
         this._gearArray[_loc2_].setRust(this.rustArray[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
   }
   function createRustArray()
   {
      this.rustArray = new Array();
      var _loc4_ = this._gearArray.length;
      var _loc2_ = 0;
      while(_loc2_ < this._gearArray.length)
      {
         this.rustArray.push(0);
         _loc2_ = _loc2_ + 1;
      }
      var _loc3_;
      while(this.initialRust > 0)
      {
         this.initialRust = this.initialRust - 1;
         _loc3_ = random(_loc4_);
         if(this.rustArray[_loc3_] < 10)
         {
            this.rustArray[_loc3_] += 1;
         }
      }
   }
   function rotateGears(_rot)
   {
      this.driverGear.setRotation(_rot);
   }
   function get complete()
   {
      if(this.totalRust == 0)
      {
         this._complete = true;
      }
      else
      {
         this._complete = false;
      }
      trace(this._complete + " " + this.totalRust);
      return this._complete;
   }
}
