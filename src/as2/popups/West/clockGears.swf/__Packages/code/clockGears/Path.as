class code.clockGears.Path
{
   function Path(pathNumParam, initialRustParam, scopeParam) /*: 5 4 2 3 */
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
      for(var _loc2_ = 0; _loc2_ < this._gearArray.length; _loc2_++)
      {
         _loc3_ += this._gearArray[_loc2_].rust;
      }
      this.totalRust = _loc3_;
   }
   function getGears()
   {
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
      for(var _loc2_ = 0; _loc2_ < this._gearArray.length; _loc2_++)
      {
         this._gearArray[_loc2_].setRust(this.rustArray[_loc2_]);
      }
   }
   function createRustArray()
   {
      this.rustArray = new Array();
      var _loc4_ = this._gearArray.length;
      for(var _loc2_ = 0; _loc2_ < this._gearArray.length; _loc2_++)
      {
         this.rustArray.push(0);
      }
      while(this.initialRust > 0)
      {
         this.initialRust--;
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
