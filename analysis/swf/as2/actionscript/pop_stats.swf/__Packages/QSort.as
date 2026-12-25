class QSort
{
   var a;
   var prop;
   var prop2;
   function QSort()
   {
   }
   function revsort(list, comp1, comp2)
   {
      this.a = list;
      this.prop = comp1;
      if(comp2 != null)
      {
         this.prop2 = comp2;
         this.p2rsort(0,list.length - 1);
      }
      else
      {
         this.prsort(0,list.length - 1);
      }
   }
   function p2rsort(begin, end)
   {
      var _loc8_ = Math.floor((begin + end) / 2);
      var _loc5_ = this.a[_loc8_][this.prop];
      var _loc6_ = this.a[_loc8_][this.prop2];
      var _loc4_;
      this.swap(_loc8_,end);
      var _loc3_ = begin;
      var _loc2_ = end - 1;
      while(_loc3_ <= _loc2_)
      {
         _loc4_ = this.a[_loc3_][this.prop];
         if(_loc4_ > _loc5_ || _loc4_ == _loc5_ && this.a[_loc3_][this.prop2] > _loc6_)
         {
            _loc3_ = _loc3_ + 1;
         }
         else
         {
            while(_loc2_ > _loc3_)
            {
               _loc4_ = this.a[_loc2_][this.prop];
               if(!(_loc4_ < _loc5_ || _loc4_ == _loc5_ && this.a[_loc2_][this.prop2] <= _loc6_))
               {
                  this.swap(_loc3_,_loc2_);
                  break;
               }
               _loc2_ = _loc2_ - 1;
            }
            if(_loc2_ == _loc3_)
            {
               this.swap(_loc3_,end);
               break;
            }
         }
      }
      if(begin < _loc3_)
      {
         this.p2rsort(begin,_loc3_);
      }
      _loc3_ = _loc3_ + 1;
      if(_loc3_ < end)
      {
         this.p2rsort(_loc3_,end);
      }
   }
   function prsort(begin, end)
   {
      var _loc7_ = Math.floor((begin + end) / 2);
      var _loc4_ = this.a[_loc7_][this.prop];
      this.swap(_loc7_,end);
      var _loc3_ = begin;
      var _loc2_ = end - 1;
      while(_loc3_ <= _loc2_)
      {
         if(this.a[_loc3_][this.prop] > _loc4_)
         {
            _loc3_ = _loc3_ + 1;
         }
         else
         {
            while(_loc2_ > _loc3_)
            {
               if(this.a[_loc2_][this.prop] > _loc4_)
               {
                  this.swap(_loc3_,_loc2_);
                  break;
               }
               _loc2_ = _loc2_ - 1;
            }
            if(_loc2_ == _loc3_)
            {
               this.swap(_loc3_,end);
               break;
            }
         }
      }
      if(begin < _loc3_)
      {
         this.prsort(begin,_loc3_);
      }
      _loc3_ = _loc3_ + 1;
      if(_loc3_ < end)
      {
         this.prsort(_loc3_,end);
      }
   }
   function doSort(myList, comp)
   {
      this.a = myList;
      this.prop = comp;
      if(comp != null)
      {
         this.psort(0,myList.length - 1);
      }
      else
      {
         this.subsort(0,myList.length - 1);
      }
   }
   function psort(begin, end)
   {
      var _loc7_ = Math.floor((begin + end) / 2);
      var _loc4_ = this.a[_loc7_][this.prop];
      this.swap(_loc7_,end);
      var _loc3_ = begin;
      var _loc2_ = end - 1;
      while(_loc3_ <= _loc2_)
      {
         if(this.a[_loc3_][this.prop] < _loc4_)
         {
            _loc3_ = _loc3_ + 1;
         }
         else
         {
            while(_loc2_ > _loc3_)
            {
               if(this.a[_loc2_][this.prop] < _loc4_)
               {
                  this.swap(_loc3_,_loc2_);
                  break;
               }
               _loc2_ = _loc2_ - 1;
            }
            if(_loc2_ == _loc3_)
            {
               this.swap(_loc3_,end);
               break;
            }
         }
      }
      if(begin < _loc3_)
      {
         this.psort(begin,_loc3_);
      }
      _loc3_ = _loc3_ + 1;
      if(_loc3_ < end)
      {
         this.psort(_loc3_,end);
      }
   }
   function subsort(begin, end)
   {
      var _loc7_ = Math.floor((begin + end) / 2);
      var _loc4_ = this.a[_loc7_];
      this.swap(_loc7_,end);
      var _loc3_ = begin;
      var _loc2_ = end - 1;
      while(_loc3_ <= _loc2_)
      {
         if(this.a[_loc3_] < _loc4_)
         {
            _loc3_ = _loc3_ + 1;
         }
         else
         {
            while(_loc2_ > _loc3_)
            {
               if(this.a[_loc2_] < _loc4_)
               {
                  this.swap(_loc3_,_loc2_);
                  break;
               }
               _loc2_ = _loc2_ - 1;
            }
            if(_loc2_ == _loc3_)
            {
               this.swap(_loc3_,end);
               break;
            }
         }
      }
      if(begin < _loc3_)
      {
         this.subsort(begin,_loc3_);
      }
      _loc3_ = _loc3_ + 1;
      if(_loc3_ < end)
      {
         this.subsort(_loc3_,end);
      }
   }
   function swap(i, j)
   {
      var _loc2_ = this.a[i];
      this.a[i] = this.a[j];
      this.a[j] = _loc2_;
   }
}
