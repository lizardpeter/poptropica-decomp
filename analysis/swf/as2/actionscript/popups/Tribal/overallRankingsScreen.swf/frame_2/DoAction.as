function init()
{
   StartY = hilite._y;
   bg.onRollOver = _root.useArrow;
   displayRanks(poptropolis.getLeaders());
}
function displayRanks(leaders)
{
   var _loc6_;
   var _loc7_ = leaders.length;
   var _loc5_;
   var _loc3_;
   var _loc4_ = 0;
   var _loc2_;
   while(_loc4_ < _loc7_)
   {
      _loc6_ = leaders[_loc4_];
      if(_loc6_ == poptropolis.player)
      {
         doHilite(_loc4_);
      }
      _loc3_ = this["fldTribe" + _loc4_];
      _loc3_.autoSize = "center";
      _loc3_.text = _loc6_.getTribe().getName();
      _loc5_ = _loc6_.getRanks();
      _loc2_ = 8;
      while(_loc2_ >= 0)
      {
         _loc3_ = this["fldRank" + _loc4_ + "_" + _loc2_];
         if(_loc5_[_loc2_] == -1)
         {
            _loc3_.text = "";
         }
         else
         {
            _loc3_.text = (_loc5_[_loc2_] + 1).toString();
         }
         _loc3_.autoSize = "center";
         _loc2_ = _loc2_ - 1;
      }
      _loc4_ = _loc4_ + 1;
   }
}
function doHilite(ind)
{
   hilite._y = StartY + ind * hilite._height;
   playerArrow._y = hilite._y + hilite._height / 2;
}
function showRevealMask()
{
   this._y += (this.targetY - this._y) / 8;
   this.wait++;
   if(this.wait > 30)
   {
      this.wait = 0;
      this.targetY -= rowSpacing;
      this.steps++;
      if(this.steps > 8)
      {
         delete this.onEnterFrame;
         _root.popupClose.btnClose._visible = true;
      }
   }
}
function waitForHilite()
{
   if(revealMask.targetY <= this._y + 10)
   {
      this._alpha += 5;
      if(this._alpha >= 100)
      {
         delete this.onEnterFrame;
      }
   }
}
var poptropolis = _root.camera.scene.sharedContent.poptropolis;
var StartY;
init();
if(_root.camera.scene.showingFinalWinner)
{
   _root.popupClose.btnClose._visible = false;
   hilite._alpha = 0;
   rowSpacing = 47;
   revealMask._y += 8 * rowSpacing;
   revealMask.targetY = revealMask._y;
   revealMask.wait = 20;
   revealMask.steps = 0;
   revealMask.onEnterFrame = showRevealMask;
   hilite.onEnterFrame = waitForHilite;
}
