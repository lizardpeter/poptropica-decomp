function setBrightness(amount) /*: 12 4 */
{
   var _loc1_ = hex2rgb(skinColor);
   var _loc5_ = new Color(clr_btn.btn);
   myColorTransform = {ra: amount, rb: _loc1_.r, ga: amount, gb: _loc1_.g, ba: amount, bb: _loc1_.b};
   _loc5_.setTransform(myColorTransform);
   brightClr = amount;
   var _loc2_ = new flash.display.BitmapData(clr_btn._width, clr_btn._height, true, 0);
   _loc2_.draw(clr_btn);
   var _loc3_ = _loc2_.getPixel(10, 10).toString(16);
   if(_loc3_.toString() != "0")
   {
      tanColor = "0x" + _loc3_;
   }
}
function hex2rgb(hex) /*: 9 5 */
{
   var _loc1_ = hex >> 16;
   var _loc2_ = hex - (_loc1_ << 16);
   var _loc3_ = _loc2_ >> 8;
   var _loc4_ = _loc2_ - (_loc3_ << 8);
   return {r: _loc1_, g: _loc3_, b: _loc4_};
}
function getColor(srcMC)
{
   var _loc1_ = new flash.display.BitmapData(srcMC._width, srcMC._height, true, 0);
   _loc1_.draw(srcMC);
   var _loc2_ = _loc1_.getPixel(clr.dragger._x, clr.dragger._y).toString(16);
   if(_loc2_.toString() != "0")
   {
      skinColor = "0x" + _loc2_;
      setBrightness(brightClr);
   }
}
skinColor = 6659711;
brightClr = 0;
tanColor = 6659711;
clr_btn.onRelease = function()
{
   _root.camera.scene.tanColor = tanColor;
   _root.camera.scene.sprayTan();
};
stop();
