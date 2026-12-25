class game.IdManager
{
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
   function setRange(min, max) /*: 5 4 3 */
   {
      for(var _loc2_ = min; _loc2_ < max + 1; _loc2_++)
      {
         this._available.push(_loc2_);
      }
   }
   function lock()
   {
      if(this._available.length > 0)
      {
         return Number(this._available.pop());
      }
      else
      {
         return null;
      }
   }
   function unlock(id)
   {
      for(var _loc2_ = 0; _loc2_ < this._available.length; _loc2_++)
      {
         if(this._available[_loc2_] == id)
         {
            return;
         }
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
