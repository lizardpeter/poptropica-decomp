function moveWand()
{
   if(winning)
   {
      wand._x += (213 - wand._x) / 4;
      wand._y += (34 - wand._y) / 4;
      wait++;
      if(wait > 60)
      {
         delete onEnterFrame;
         _root.camera.scene.discoverFake();
         _root.popupBack.btnClose.onRelease();
      }
   }
   else if(holding)
   {
      wand._x += (_xmouse - xOffset - wand._x) / 4;
      wand._y += (_ymouse - yOffset - wand._y) / 4;
      wand._rotation = (_xmouse - xOffset - wand._x) / 10;
      if(revealedPainting.viewedHit.hitTest(wand.hit))
      {
         foundItem();
      }
   }
   wandWindow._x = wand._x;
   wandWindow._y = wand._y;
   wandWindow._rotation = wand._rotation;
}
function foundItem()
{
   winning = true;
   takeHit.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
}
var holding = false;
var winning = false;
var wait = 0;
if(!_root.cfPainting)
{
   _root.cfPainting = 2;
}
revealedPainting.gotoAndStop(_root.cfPainting);
visiblePainting.gotoAndStop(_root.cfPainting);
onEnterFrame = moveWand;
wand.onRollOver = _root.useArrow;
_root.popupBack.btnClose.onRollOver = _root.useArrow;
_root.popupBack.bg.onRollOver = function()
{
   _root.pointer.gotoAndStop("arrow");
};
wand.onPress = function()
{
   xOffset = _xmouse - wand._x;
   yOffset = _ymouse - wand._y;
   holding = true;
};
wand.onRelease = wand.onReleaseOutside = function()
{
   holding = false;
};
