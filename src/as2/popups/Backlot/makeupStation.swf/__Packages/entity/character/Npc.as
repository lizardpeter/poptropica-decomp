class entity.character.Npc extends entity.character.Character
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
      var _loc6_ = this.__get__clip().createNPC;
      var _loc5_ = false;
      if(super.__get__look() == null)
      {
         _loc5_ = true;
         _loc3_.push("random");
      }
      else
      {
         _loc4_ = undefined;
         if(!super.__get__look().__get__npcFormat())
         {
            _loc4_ = super.convertToNpcFormat(super.__get__look().__get__fullLook());
         }
         else
         {
            _loc4_ = super.__get__look().fullLook;
         }
         _loc4_.unshift(super.__get__look().__get__fullLook()[0]);
         _loc4_[1] = null;
         _loc3_.push("specific");
         _loc3_ = _loc3_.concat(_loc4_);
      }
      _loc6_.apply(this.__get__clip(), _loc3_);
      if(_loc5_)
      {
         super.syncLookFromAvatar();
      }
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
