class character.Host extends entity.character.Character
{
   function Host(clip)
   {
      super(clip);
      clip.npc = true;
   }
   function setup()
   {
      super.setup();
      delete this.__get__clip().onRollOver;
      delete this.__get__clip().onPress;
      var _loc3_ = new Array(0, 0, 0, 0);
      var _loc4_ = this.__get__clip().createNPC;
      if(super.__get__look() == null)
      {
         _loc3_.push("random");
      }
      else
      {
         _loc3_.push("specific");
         _loc3_ = _loc3_.concat(super.__get__look().__get__fullLook());
      }
      _loc4_.apply(this.__get__clip(), _loc3_);
   }
   function toString()
   {
      return "Host";
   }
}
