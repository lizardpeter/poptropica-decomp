class game.IdManager
{
   var _available;
   var _idCounter = 0;
   function IdManager()
   {
      this._available = new Array();
   }
   function reset()
   {
      this._idCounter = 0;
      this._available = new Array();
   }
   function setRange(min, max)
   {
      var _loc2_ = min;
      while(_loc2_ < max + 1)
      {
         this._available.push(_loc2_);
         _loc2_ = _loc2_ + 1;
      }
   }
   function lock()
   {
      if(this._available.length > 0)
      {
         return Number(this._available.pop());
      }
      return null;
   }
   function unlock(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this._available.length)
      {
         if(this._available[_loc2_] == id)
         {
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
      this._available.push(id);
   }
   function unique()
   {
      return ++this._idCounter;
   }
   function get available()
   {
      return this._available;
   }
}
