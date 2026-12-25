class HitMgr
{
   function HitMgr(platList, objList, checkList) /*: 5 3 4 2 */
   {
      if(platList != null)
      {
         this.plats = platList;
      }
      else
      {
         this.plats = [];
      }
      if(objList != null)
      {
         this.objs = objList;
      }
      else
      {
         this.objs = [];
      }
      if(checkList != null)
      {
         this.checkers = checkList;
      }
      else
      {
         this.checkers = [];
      }
   }
   function doUpdate()
   {
      var _loc3_ = undefined;
      var _loc2_ = undefined;
      for(var _loc5_ = this.objs.length - 1; _loc5_ >= 0; _loc5_--)
      {
         _loc2_ = this.objs[_loc5_];
         if(_loc2_.curHit != null)
         {
            if(_loc2_.testHit(_loc2_.curHit) != true)
            {
               _loc2_.curHit.objOff(_loc2_);
               _loc2_.curHit = null;
            }
         }
         else
         {
            for(_loc4_ = this.plats.length - 1; _loc4_ >= 0; _loc4_--)
            {
               _loc3_ = this.plats[_loc4_];
               if(_loc2_.testHit(_loc3_))
               {
                  _loc2_.curHit = _loc3_;
                  _loc3_.objOn(_loc2_);
               }
            }
            for(_loc4_ = this.checkers.length - 1; _loc4_ >= 0; _loc4_--)
            {
               _loc3_ = this.checkers[_loc4_];
               if(_loc3_.checkObj(_loc2_) == true)
               {
                  this.objs[_loc5_] = this.objs[this.objs.length - 1];
                  this.objs.pop();
               }
            }
         }
      }
   }
   function addObjs(a)
   {
      this.objs = this.objs.concat(a);
   }
   function addChecker(c)
   {
      this.checkers.push(c);
   }
   function removeChecker(c)
   {
      for(var _loc2_ = this.checkers.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.checkers[_loc2_] == c)
         {
            this.checkers[_loc2_] = this.checkers[this.checkers.length - 1];
            this.checkers.pop();
            return;
         }
      }
   }
   function addObj(obj)
   {
      this.objs.push(obj);
   }
   function removeObj(obj)
   {
      for(var _loc2_ = this.objs.length - 1; _loc2_ >= 0; _loc2_--)
      {
         if(this.objs[_loc2_] == obj)
         {
            this.objs[_loc2_] = this.objs[this.objs.length - 1];
            this.objs.length -= 1;
            return;
         }
      }
   }
}
