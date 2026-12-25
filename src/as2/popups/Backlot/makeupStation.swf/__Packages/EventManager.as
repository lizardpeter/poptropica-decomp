class EventManager
{
   function EventManager()
   {
      this._eventCallbacks = new Array();
   }
   function destroy()
   {
      var _loc2_ = undefined;
      var _loc3_ = undefined;
      for(var _loc4_ in this._eventCallbacks)
      {
         _loc3_ = this._eventCallbacks[_loc4_];
         _loc2_ = _loc4_;
         this.removeAll(_loc3_, _loc2_);
      }
   }
   function add(target, id, event, callback) /*: 6 5 2 4 3 */
   {
      if(this._eventCallbacks[id] == undefined)
      {
         this._eventCallbacks[id] = new Object();
      }
      target.addEventListener(event, callback);
      this._eventCallbacks[id][event] = callback;
   }
   function remove(target, id, event)
   {
      target.removeEventListener(event, this._eventCallbacks[id][event]);
      this._eventCallbacks[id][event] = null;
   }
   function removeAll(target, id) /*: 6 4 5 */
   {
      var _loc2_ = this._eventCallbacks[id];
      for(var _loc3_ in _loc2_)
      {
         target.removeEventListener(_loc3_, _loc2_[_loc3_]);
      }
      this._eventCallbacks[id] = null;
   }
}
