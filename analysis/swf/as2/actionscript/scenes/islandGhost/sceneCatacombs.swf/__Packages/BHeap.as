class BHeap
{
   var END;
   var heap;
   static var ROOT = 0;
   static var INIT_SIZE = 25;
   function BHeap()
   {
      this.heap = new Array(INIT_SIZE);
      this.END = ROOT;
   }
   function buildHeap(a, key_var)
   {
      delete this.heap;
      var _loc6_ = a.length;
      this.heap = new Array(_loc6_);
      var _loc3_;
      var _loc2_ = 0;
      while(_loc2_ < _loc6_)
      {
         _loc3_ = a[_loc2_];
         this.heap[_loc2_] = {key:_loc3_[key_var],myObj:_loc3_};
         _loc2_ = _loc2_ + 1;
      }
      this.END = _loc6_;
      var _loc7_ = Math.ceil(_loc6_ / 2);
      _loc2_ = _loc7_;
      while(_loc2_ >= 0)
      {
         this.pushDown(this.heap[_loc2_],_loc2_);
         _loc2_ = _loc2_ - 1;
      }
   }
   function empty()
   {
      delete this.heap;
      this.heap = new Array(INIT_SIZE);
      this.END = ROOT;
   }
   function peek(i)
   {
      if(i == null)
      {
         i = ROOT;
      }
      if(i >= this.END)
      {
         return null;
      }
      return this.heap[i].myObj;
   }
   function getMin()
   {
      if(this.END == ROOT)
      {
         return null;
      }
      var _loc2_ = this.heap[ROOT].myObj;
      if(--this.END == ROOT)
      {
         delete this.heap[ROOT];
         return _loc2_;
      }
      var _loc3_ = this.heap[this.END];
      delete this.heap[this.END];
      this.pushDown(_loc3_,ROOT);
      return _loc2_;
   }
   function deleteKey(val)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.END)
      {
         if(this.heap[_loc2_].key == val)
         {
            return this.removeNode(_loc2_);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function deleteObj(obj)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.END)
      {
         if(this.heap[_loc2_].myObj == obj)
         {
            return this.removeNode(_loc2_);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function removeNode(index)
   {
      var _loc2_ = this.heap[index];
      if(--this.END == index)
      {
         delete this.heap[index];
         return _loc2_;
      }
      var _loc4_ = this.heap[this.END];
      delete this.heap[this.END];
      this.pushDown(_loc4_,index);
      return _loc2_;
   }
   function addObj(val, obj)
   {
      var _loc2_ = {myObj:obj,key:val};
      this.pushUp(_loc2_,this.END);
      this.END++;
   }
   function getHeap()
   {
      return this.heap;
   }
   function printHeap()
   {
      trace("-------");
      var _loc3_ = this.heap.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         trace(this.heap[_loc2_].key);
         _loc2_ = _loc2_ + 1;
      }
   }
   function pushUp(node, index)
   {
      var _loc4_ = node.key;
      var _loc2_ = Math.floor((index - 1) / 2);
      while(_loc2_ >= 0)
      {
         if(this.heap[_loc2_].key <= _loc4_)
         {
            break;
         }
         this.heap[index] = this.heap[_loc2_];
         index = _loc2_;
         _loc2_ = Math.floor((index - 1) / 2);
      }
      this.heap[index] = node;
   }
   function pushDown(node, index)
   {
      var _loc6_ = node.key;
      var _loc2_;
      var _loc5_;
      var _loc3_;
      do
      {
         _loc2_ = 2 * index + 1;
         _loc5_ = 2 * index + 2;
         if(_loc2_ >= this.END)
         {
            break;
         }
         if(_loc5_ >= this.END)
         {
            _loc3_ = _loc2_;
         }
         else
         {
            _loc3_ = this.heap[_loc2_].key >= this.heap[_loc5_].key ? _loc5_ : _loc2_;
         }
         if(_loc6_ <= this.heap[_loc3_].key)
         {
            break;
         }
         this.heap[index] = this.heap[_loc3_];
         index = _loc3_;
      }
      while(true);
      this.heap[index] = node;
   }
}
