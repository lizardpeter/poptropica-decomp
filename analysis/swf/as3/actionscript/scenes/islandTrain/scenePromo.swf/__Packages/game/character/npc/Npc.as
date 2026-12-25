class game.character.npc.Npc extends game.character.Character implements game.character.INpc
{
   var _moveRange;
   var clip;
   function Npc(clip)
   {
      super(clip);
      this._moveRange = new Array(0,0,0,0);
      clip.npc = true;
   }
   function setup()
   {
      super.setup();
      var _loc3_ = this._moveRange.slice();
      var _loc4_ = this.clip.createNPC;
      if(super.look == null)
      {
         _loc3_.push("random");
      }
      else
      {
         _loc3_.push("specific");
         _loc3_ = _loc3_.concat(super.look);
      }
      _loc4_.apply(this.clip,_loc3_);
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
