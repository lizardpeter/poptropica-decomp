class EventManager
{
   var _eventCallbacks;
   function EventManager()
   {
      this._eventCallbacks = new Array();
   }
   function destroy()
   {
      var _loc2_;
      var _loc3_;
      for(var _loc4_ in this._eventCallbacks)
      {
         _loc3_ = this._eventCallbacks[_loc4_];
         _loc2_ = _loc4_;
         this.removeAll(_loc3_,_loc2_);
      }
   }
   function add(target, id, event, callback)
   {
      if(this._eventCallbacks[id] == undefined)
      {
         this._eventCallbacks[id] = new Object();
      }
      target.addEventListener(event,callback);
      this._eventCallbacks[id][event] = callback;
   }
   function remove(target, id, event)
   {
      target.removeEventListener(event,this._eventCallbacks[id][event]);
      this._eventCallbacks[id][event] = null;
   }
   function removeAll(target, id)
   {
      var _loc2_ = this._eventCallbacks[id];
      for(var _loc3_ in _loc2_)
      {
         target.removeEventListener(_loc3_,_loc2_[_loc3_]);
      }
      this._eventCallbacks[id] = null;
   }
}
