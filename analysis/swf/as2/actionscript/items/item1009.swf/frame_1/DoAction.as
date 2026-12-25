wait = 0;
onEnterFrame = function()
{
   wait++;
   if(wait > 30)
   {
      delete onEnterFrame;
      trace(card.outfit.model.avatar.getLook());
   }
};
_root.trc("card base " + this + "\n");
