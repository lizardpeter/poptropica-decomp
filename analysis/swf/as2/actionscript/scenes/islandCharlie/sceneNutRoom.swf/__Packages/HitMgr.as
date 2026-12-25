class HitMgr
{
   var checkers;
   var objs;
   var plats;
   function HitMgr(platList, objList, checkList)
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
      var _loc3_;
      var _loc2_;
      var _loc5_ = this.objs.length - 1;
      var _loc4_;
      while(_loc5_ >= 0)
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
            _loc4_ = this.plats.length - 1;
            while(_loc4_ >= 0)
            {
               _loc3_ = this.plats[_loc4_];
               if(_loc2_.testHit(_loc3_))
               {
                  _loc2_.curHit = _loc3_;
                  _loc3_.objOn(_loc2_);
               }
               _loc4_ = _loc4_ - 1;
            }
            _loc4_ = this.checkers.length - 1;
            while(_loc4_ >= 0)
            {
               _loc3_ = this.checkers[_loc4_];
               if(_loc3_.checkObj(_loc2_) == true)
               {
                  this.objs[_loc5_] = this.objs[this.objs.length - 1];
                  this.objs.pop();
               }
               _loc4_ = _loc4_ - 1;
            }
         }
         _loc5_ = _loc5_ - 1;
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
      var _loc2_ = this.checkers.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.checkers[_loc2_] == c)
         {
            this.checkers[_loc2_] = this.checkers[this.checkers.length - 1];
            this.checkers.pop();
            return undefined;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function addObj(obj)
   {
      this.objs.push(obj);
   }
   function removeObj(obj)
   {
      var _loc2_ = this.objs.length - 1;
      while(_loc2_ >= 0)
      {
         if(this.objs[_loc2_] == obj)
         {
            this.objs[_loc2_] = this.objs[this.objs.length - 1];
            this.objs.length -= 1;
            return undefined;
         }
         _loc2_ = _loc2_ - 1;
      }
   }
}
