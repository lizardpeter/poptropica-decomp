class utils.Utils
{
   function Utils()
   {
   }
   static function getRandomNumber(minVal, maxVal, op) /*: 5 3 4 2 */
   {
      var _loc1_ = minVal + Math.random() * (maxVal - minVal);
      if(op != undefined)
      {
         _loc1_ = op.apply(null, [_loc1_]);
      }
      return _loc1_;
   }
   static function pickRandomNumber(vals)
   {
      return vals[utils.Utils.getRandomNumber(0, vals.length, Math.floor)];
   }
   static function showBanner(target, label, time, fade, kill, fontSize, font, fontColor, borderColor, fontBold) /*: 16 12 14 5 13 15 11 9 8 10 6 */
   {
      var _loc4_ = target.getNextHighestDepth();
      var _loc1_ = target.createTextField("banner" + _loc4_, _loc4_, 0, 0, 640, 480);
      if(fontSize == undefined)
      {
         fontSize = 60;
      }
      if(font == undefined)
      {
         font = "CreativeBlock BB";
      }
      if(fontColor == undefined)
      {
         fontColor = 16777215;
      }
      if(borderColor == undefined)
      {
         borderColor = 1286141;
      }
      if(fontBold == undefined)
      {
         fontBold = false;
      }
      _loc1_.text = label;
      _loc1_.selectable = false;
      _loc1_.wordWrap = true;
      _loc1_.multiline = true;
      _loc1_.autoSize = true;
      _loc1_.antiAliasType = "advanced";
      var _loc3_ = new TextFormat();
      _loc3_.size = fontSize;
      _loc3_.color = fontColor;
      _loc3_.font = font;
      _loc3_.align = "center";
      _loc3_.bold = fontBold;
      _loc1_.setTextFormat(_loc3_);
      var _loc7_ = new flash.filters.GlowFilter(borderColor, 100, 4, 4, 999, 1, false, false);
      _loc1_.filters = [_loc7_];
      _loc1_._y += 240 - _loc1_.textHeight * 0.5;
      var _loc2_ = new Object();
      _loc2_.time = time;
      if(kill)
      {
         _loc2_.onComplete = mx.utils.Delegate.create(utils.Utils, utils.Utils.bannerDone);
         _loc2_.onCompleteParams = [_loc1_];
      }
      if(fade)
      {
         _loc2_.delay = time * 0.5;
         _loc2_.time = time * 0.5;
         _loc2_._alpha = 0;
      }
      _loc2_.transition = "linear";
      caurina.transitions.Tweener.addTween(_loc1_, _loc2_);
   }
   static function bannerDone(clip)
   {
      clip.removeTextField();
   }
   static function isNull(stringToCheck)
   {
      if(stringToCheck == undefined || stringToCheck == "undefined" || utils.Utils.onlySpaces(stringToCheck) || stringToCheck == null || stringToCheck == "null")
      {
         return true;
      }
      else
      {
         return false;
      }
   }
   static function onlySpaces(stringToCheck)
   {
      var _loc1_ = stringToCheck.split(" ");
      var _loc2_ = _loc1_.join("");
      if(length(_loc2_) == 0)
      {
         return true;
      }
      else
      {
         return false;
      }
   }
}
