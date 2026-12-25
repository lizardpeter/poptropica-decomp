if(container.card.interactive)
{
   container.card.bitmapCard();
   var targetCard = container.card;
   if(targetCard.outfit)
   {
      targetCard.enterFrameEvent = function()
      {
         if(targetCard.outfit.model.loadingFinished && targetCard.outfit.model.avatar.partsLoading <= 0)
         {
            targetCard.count++;
            if(targetCard.count > 1)
            {
               targetCard.bitmapChar();
               delete targetCard.onEnterFrame;
            }
         }
      };
      targetCard.recolorBitmapChar = Delegate.create(targetCard, targetCard.recolorBitmapChar);
      targetCard.bitmapChar = Delegate.create(targetCard, targetCard.bitmapChar);
      targetCard.onEnterFrame = Delegate.create(targetCard, targetCard.enterFrameEvent);
   }
}
else
{
   var translateMatrix = new flash.geom.Matrix();
   var cardBitmap = new flash.display.BitmapData(280, 400, false, 16777215);
   this.createEmptyMovieClip("cardClip", this.getNextHighestDepth());
   translateMatrix.translate(140, 200);
   cardBitmap.draw(container, translateMatrix);
   cardClip.attachBitmap(cardBitmap, this.getNextHighestDepth());
   cardClip._x -= 140;
   cardClip._y -= 200;
   container._visible = false;
}
