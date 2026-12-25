function bitmapChar()
{
   _root.trc("bitmapChar function\n");
   var _loc2_ = new flash.geom.Matrix();
   var _loc3_ = new flash.display.BitmapData(280, 400, true, 16777215);
   _loc2_.translate(-50, -200);
   _loc3_.draw(card.banana, _loc2_);
   card.outfitBitmap.attachBitmap(_loc3_, card.outfitBitmap.getNextHighestDepth());
   card.outfitBitmap._x -= 140;
   card.outfitBitmap._y -= 200;
   card.banana._visible = false;
}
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
