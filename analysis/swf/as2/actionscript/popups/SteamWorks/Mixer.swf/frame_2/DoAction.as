function init()
{
   initBeaker();
   initColors();
   pts = [];
   faucets = [f0,f1,f2];
   var _loc2_;
   var _loc1_ = 0;
   while(_loc1_ < faucets.length)
   {
      _loc2_ = faucets[_loc1_];
      _loc2_.id = _loc1_;
      _loc2_.onPress = startFaucet;
      _loc2_.onRelease = _loc2_.onReleaseOutside = stopFaucet;
      _loc1_ = _loc1_ + 1;
   }
}
function initColors()
{
   var _loc2_;
   var _loc1_ = 0;
   while(_loc1_ < colors.length)
   {
      _loc2_ = colors[_loc1_];
      colors[_loc1_] = {r:Math.floor(_loc2_ / 65536),g:Math.floor((_loc2_ & 0xFF00) / 256),b:_loc2_ & 0xFF};
      _loc1_ = _loc1_ + 1;
   }
}
function initBeaker()
{
   beaker.swapDepths(BEAKER_DEPTH);
   beaker.onPress = grabBeaker;
   beaker.onRelease = beaker.onReleaseOutside = releaseBeaker;
   amts = new Array(3);
   var _loc1_ = 0;
   while(_loc1_ < 3)
   {
      amts[_loc1_] = 0;
      _loc1_ = _loc1_ + 1;
   }
   var _loc2_ = 100 / (goals[0] + goals[1] + goals[2]);
   goals[0] *= _loc2_;
   goals[1] *= _loc2_;
   goals[2] *= _loc2_;
   liqTot = 0;
   H_MAX = beaker.liquid._height;
   beaker.liquid._height = 0;
}
function doHit(id)
{
   amts[id] += 0.5;
   liqTot += 0.5;
   if(liqTot > 100)
   {
      amts[id] -= liqTot - 100;
      liqTot -= liqTot - 100;
      testWin();
      return undefined;
   }
   var _loc2_ = colors[id];
   beaker.liquid._height = liqTot / 100 * H_MAX;
   beaker.hit._height += 0.75;
   drawLiquid(beaker.liquid,_loc2_);
}
function testWin()
{
   var _loc4_ = amts[0] - goals[0];
   var _loc2_ = amts[1] - goals[1];
   var _loc3_ = amts[2] - goals[2];
   var _loc5_ = Math.sqrt((_loc4_ * _loc4_ + _loc2_ * _loc2_ + _loc3_ * _loc3_) / 3);
   if(_loc5_ <= 2)
   {
      _root.camera.scene.labDone();
   }
   else
   {
      _root.camera.scene.labFail();
   }
}
function drawLiquid(mc, col)
{
   var _loc1_ = mc.transform.colorTransform;
   _loc1_.redMultiplier = _loc1_.greenMultiplier = _loc1_.blueMultiplier = 0;
   _loc1_.redOffset = (amts[0] * colors[0].r + amts[1] * colors[1].r + amts[2] * colors[2].r) / liqTot;
   _loc1_.greenOffset = (amts[0] * colors[0].g + amts[1] * colors[1].g + amts[2] * colors[2].g) / liqTot;
   _loc1_.blueOffset = (amts[0] * colors[0].b + amts[1] * colors[1].b + amts[2] * colors[2].b) / liqTot;
   mc.transform.colorTransform = _loc1_;
}
function startFaucet()
{
   curClip = this._parent.attachMovie("Pour","p" + depth,depth++);
   curClip._x = this._x;
   curClip._y = this._y;
   curClip.init(this.id,beaker.hit,makeColor(colors[this.id]));
}
function makeColor(obj)
{
   return (obj.r << 16) + (obj.g << 8) + obj.b;
}
function stopFaucet()
{
   curClip.turnOff();
}
function grabBeaker()
{
   this.startDrag(false,0,this._y,640,this._y);
}
function releaseBeaker()
{
   this.stopDrag();
}
var BEAKER_DEPTH = 10000;
var H_MAX;
var colors = [9315873,1874456,2636431];
var curClip;
var faucets;
var depth = 1;
var liqTot;
var amts;
var goals = [4,2,3];
init();
