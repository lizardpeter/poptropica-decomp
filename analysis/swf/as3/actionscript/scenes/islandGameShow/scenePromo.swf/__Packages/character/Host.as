class character.Host extends entity.character.Character
{
   var clip;
   function Host(clip)
   {
      super(clip);
      clip.npc = true;
   }
   function setup()
   {
      super.setup();
      delete this.clip.onRollOver;
      delete this.clip.onPress;
      var _loc3_ = new Array(0,0,0,0);
      var _loc4_ = this.clip.createNPC;
      if(super.look == null)
      {
         _loc3_.push("random");
      }
      else
      {
         _loc3_.push("specific");
         _loc3_ = _loc3_.concat(super.look.fullLook);
      }
      _loc4_.apply(this.clip,_loc3_);
   }
   function toString()
   {
      return "Host";
   }
}
