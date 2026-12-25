function init()
{
   digits = new Array(NUM_DIGITS);
   values = new Array(NUM_DIGITS);
   var _loc2_;
   var _loc1_ = 0;
   while(_loc1_ < NUM_DIGITS)
   {
      _loc2_ = span["d" + _loc1_];
      _loc2_.gotoAndStop(1);
      values[_loc1_] = 0;
      digits[_loc1_] = _loc2_;
      _loc1_ = _loc1_ + 1;
   }
   highest = 0;
   H = digits[0]._height;
}
function setCount(n)
{
   var _loc3_;
   var _loc2_ = 0;
   while(n > 0)
   {
      _loc3_ = n % 10;
      values[_loc2_] = _loc3_;
      digits[_loc2_].gotoAndStop(_loc3_ + 1);
      _loc2_ = _loc2_ + 1;
      n = Math.floor(n / 10);
   }
}
function rollTo(n)
{
   var _loc1_ = 0;
   var _loc3_;
   var _loc4_ = 0;
   while(n > 0)
   {
      _loc3_ = n % 10;
      if(_loc3_ != values[_loc1_])
      {
         _loc4_ = _loc1_;
      }
      values[_loc1_] = _loc3_;
      _loc1_ = _loc1_ + 1;
      n = Math.floor(n / 10);
   }
   if(_loc4_ <= highest)
   {
      return undefined;
   }
   highest = _loc4_;
   _loc1_ = 0;
   while(_loc1_ <= _loc4_)
   {
      doDigit(_loc1_);
      _loc1_ = _loc1_ + 1;
   }
}
function doDigit(i)
{
   var _loc1_ = digits[i];
   var _loc4_ = _loc1_._currentframe - 1;
   var _loc3_ = values[i];
   if(i > highest)
   {
      return undefined;
   }
   if(highest == i)
   {
      if(_loc4_ != _loc3_)
      {
         doRoll(_loc1_,i,_loc3_);
      }
      else
      {
         highest--;
      }
   }
   else if(_loc1_.onEnterFrame == null)
   {
      doRoll(_loc1_,i,_loc4_ + 1);
   }
}
function doRoll(mc, i, n)
{
   function roll()
   {
      if(t >= 1.5707963267948966)
      {
         this._y = 0;
         this._height = H;
         mc.removeMovieClip();
         delete this.onEnterFrame;
         doDigit(i);
         return undefined;
      }
      t += 0.15;
      this._y = H * Math.cos(t);
      this._height = (H + H * Math.sin(t)) / 2;
      mc._y = this._y - H;
      mc._height = this._y - mc._y;
   }
   n %= 10;
   var _loc2_ = span.attachMovie("Digit","d" + depth,depth++);
   _loc2_._x = mc._x;
   _loc2_._y = mc._y + mc._height;
   _loc2_.gotoAndStop(n + 1);
   _loc2_.onEnterFrame = roll;
   digits[i] = _loc2_;
   var t = 0;
}
var NUM_DIGITS = 7;
var H;
var depth = 0;
var span;
var digits;
var values;
var highest;
init();
