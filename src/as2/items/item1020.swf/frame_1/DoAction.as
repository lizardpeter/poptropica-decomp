function init()
{
   card.bitmapCard = Delegate.create(this, bitmapCard);
   if(card.outfit && card._parent._parent._parent.deckDropDown)
   {
      card.count = 0;
      card.recolorBitmapChar = Delegate.create(this, recolorBitmapChar);
      card.bitmapChar = Delegate.create(this, bitmapChar);
      card.onEnterFrame = Delegate.create(this, enterFrameEvent);
   }
}
function bitmapCard()
{
   trace("this : " + this);
   var _loc2_ = new flash.geom.Matrix();
   var _loc3_ = new flash.display.BitmapData(280, 400, false, 16777215);
   _loc2_.translate(140, 200);
   _loc3_.draw(card.backVector, _loc2_);
   card.back.attachBitmap(_loc3_, card.back.getNextHighestDepth());
   card.back._x -= 140;
   card.back._y -= 200;
   card.backVector._visible = false;
}
function recolorBitmapChar()
{
   var bitmapVisible = card.outfitBitmap._visible;
   var outfitVisible = card.outfit._visible;
   card.outfitBitmap._visible = false;
   card.outfit._visible = true;
   card.onEnterFrame = function()
   {
      bitmapChar();
      card.outfit._visible = outfitVisible;
      card.outfitBitmap._visible = bitmapVisible;
      delete card.onEnterFrame;
   };
}
function bitmapChar()
{
   trace("BITMAP CHAR");
   var _loc1_ = new flash.geom.Matrix();
   var _loc2_ = new flash.display.BitmapData(280, 400, true, 16777215);
   _loc1_.translate(140, 200);
   _loc2_.draw(card.outfit, _loc1_);
   card.outfitBitmap.removeMovieClip();
   card.createEmptyMovieClip("outfitBitmap", 5000);
   card.outfitBitmap._x = card.outfit._x;
   card.outfitBitmap._y = card.outfit._y;
   card.outfitBitmap.attachBitmap(_loc2_, 5001);
   card.outfitBitmap._x -= 140;
   card.outfitBitmap._y -= 200;
   card.outfit._visible = false;
   false;
   false;
}
function enterFrameEvent()
{
   if(card.outfit.model.loadingFinished)
   {
      card.count++;
      if(card.count > 1)
      {
         bitmapChar();
         delete card.onEnterFrame;
      }
   }
}
init();
