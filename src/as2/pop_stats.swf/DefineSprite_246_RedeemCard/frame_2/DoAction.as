wait = 0;
if(_parent._name == "slider")
{
   onEnterFrame = function()
   {
      if(container.card.outfit == null || container.card.outfit.model.loadingFinished && container.card.outfit.model.avatar.partsLoading <= 0 && !container.card.waitForBitmap)
      {
         wait++;
         if(wait > 1)
         {
            delete onEnterFrame;
            mkBitmap();
            container.unloadMovie();
         }
      }
   };
}
else if(gColorButtonsPending)
{
   if(container.card.outfit)
   {
      onEnterFrame = function()
      {
         if(container.card.outfit.model.loadingFinished && container.card.outfit.model.avatar.partsLoading <= 0)
         {
            wait++;
            if(wait > 15)
            {
               delete onEnterFrame;
               enableButtons();
            }
         }
      };
   }
   else
   {
      enableButtons();
   }
}
