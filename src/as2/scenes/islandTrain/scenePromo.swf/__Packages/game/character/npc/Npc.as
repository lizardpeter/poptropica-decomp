class game.character.npc.Npc extends game.character.Character implements game.character.INpc
{
   function Npc(clip)
   {
      super(clip);
      this._moveRange = new Array(0, 0, 0, 0);
      clip.npc = true;
   }
   function setup()
   {
      super.setup();
      var _loc3_ = this._moveRange.slice();
      var _loc4_ = this.__get__clip().createNPC;
      if(super.__get__look() == null)
      {
         _loc3_.push("random");
      }
      else
      {
         _loc3_.push("specific");
         _loc3_ = _loc3_.concat(super.__get__look());
      }
      _loc4_.apply(this.__get__clip(), _loc3_);
   }
   function get moveRange()
   {
      return this._moveRange;
   }
   function set moveRange(moveRange)
   {
      this._moveRange = moveRange;
   }
}
