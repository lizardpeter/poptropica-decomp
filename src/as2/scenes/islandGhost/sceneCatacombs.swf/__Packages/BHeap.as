class BHeap
{
   static var ROOT = 0;
   static var INIT_SIZE = 25;
   function BHeap()
   {
      this.heap = new Array(BHeap.INIT_SIZE);
      this.END = BHeap.ROOT;
   }
   function buildHeap(a, key_var) /*: 10 8 9 */
   {
      delete this.heap;
      var _loc6_ = a.length;
      this.heap = new Array(_loc6_);
      var _loc3_ = undefined;
      for(var _loc2_ = 0; _loc2_ < _loc6_; _loc2_++)
      {
         _loc3_ = a[_loc2_];
         this.heap[_loc2_] = {key: _loc3_[key_var], myObj: _loc3_};
      }
      this.END = _loc6_;
      var _loc7_ = Math.ceil(_loc6_ / 2);
      for(_loc2_ = _loc7_; _loc2_ >= 0; _loc2_--)
      {
         this.pushDown(this.heap[_loc2_], _loc2_);
      }
   }
   function empty()
   {
      delete this.heap;
      this.heap = new Array(BHeap.INIT_SIZE);
      this.END = BHeap.ROOT;
   }
   function peek(i)
   {
      if(i == null)
      {
         i = BHeap.ROOT;
      }
      if(i >= this.END)
      {
         return null;
      }
      return this.heap[i].myObj;
   }
   function getMin()
   {
      if(this.END == BHeap.ROOT)
      {
         return null;
      }
      var _loc2_ = this.heap[BHeap.ROOT].myObj;
      if(--this.END == BHeap.ROOT)
      {
         delete this.heap[BHeap.ROOT];
         return _loc2_;
      }
      var _loc3_ = this.heap[this.END];
      delete this.heap[this.END];
      this.pushDown(_loc3_, BHeap.ROOT);
      return _loc2_;
   }
   function deleteKey(val)
   {
      for(var _loc2_ = 0; _loc2_ < this.END; _loc2_++)
      {
         if(this.heap[_loc2_].key == val)
         {
            return this.removeNode(_loc2_);
         }
      }
   }
   function deleteObj(obj)
   {
      for(var _loc2_ = 0; _loc2_ < this.END; _loc2_++)
      {
         if(this.heap[_loc2_].myObj == obj)
         {
            return this.removeNode(_loc2_);
         }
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
      this.pushDown(_loc4_, index);
      return _loc2_;
   }
   function addObj(val, obj) /*: 7 5 6 */
   {
      var _loc2_ = {myObj: obj, key: val};
      this.pushUp(_loc2_, this.END);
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
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         trace(this.heap[_loc2_].key);
      }
   }
   function pushUp(node, index)
   {
      var _loc4_ = node.key;
      for(var _loc2_ = Math.floor((index - 1) / 2); _loc2_ >= 0; _loc2_ = Math.floor((index - 1) / 2))
      {
         if(this.heap[_loc2_].key <= _loc4_)
         {
            break;
         }
         this.heap[index] = this.heap[_loc2_];
         index = _loc2_;
      }
      this.heap[index] = node;
   }
   function pushDown(node, index)
   {
      var _loc6_ = node.key;
      var _loc2_ = undefined;
      var _loc5_ = undefined;
      var _loc3_ = undefined;
      do
      {
         _loc2_ = 2 * index + 1;
         _loc5_ = 2 * index + 2;
         if(_loc2_ >= this.END)
         {
            break;
         }
         else if(_loc5_ >= this.END)
         {
            _loc3_ = _loc2_;
         }
         else
         {
            _loc3_ = this.heap[_loc2_].key < this.heap[_loc5_].key ? _loc2_ : _loc5_;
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
