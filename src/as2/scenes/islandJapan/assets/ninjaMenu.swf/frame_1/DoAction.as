function init()
{
   slider = btnMenu.slider;
   sliderMinX = slider._x;
   sliderMaxX = sliderMinX + slider._width;
   btnMenu.ninjaHead.onRollOver = openMenu;
   btnMenu.hit.onRollOver = _root.useArrow;
   btnMenu.btnEye.btn.onRelease = function()
   {
      startEye();
   };
   btnMenu.btnBombs.btn.onRelease = setBombs;
   btnMenu.btnStars.btn.onRelease = setStars;
   btnMenu.btnStaff.btn.onRelease = setStaff;
   char = _root.camera.scene.char;
}
function doMenuClick()
{
   var _loc2_ = slider._xmouse;
   var _loc1_ = slider._ymouse;
   if(btnHit(btnMenu.btnStaff, _loc2_, _loc1_) == true)
   {
      setStaff();
   }
   else if(btnHit(btnMenu.btnStars, _loc2_, _loc1_) == true)
   {
      setStars();
   }
   else if(btnHit(btnMenu.btnBombs, _loc2_, _loc1_) == true)
   {
      setBombs();
   }
   else if(btnHit(btnMenu.btnEye, _loc2_, _loc1_) == true)
   {
      startEye();
   }
}
function btnHit(btn, x, y) /*: 4 1 3 2 */
{
   if(x < btn._x || x > btn._x + btn._width)
   {
      return false;
   }
   if(y < btn._y || y > btn._y + btn._height)
   {
      return false;
   }
   return true;
}
function startEye()
{
   ninjaEyeMask = this.attachMovie("NinjaEyeMask", "NEM", 10);
   ninjaEyeMask.onPress = ninjaEyeMask.onRelease = endEye;
   ninjaEyeMask._alpha = 0;
   ninjaEyeMask.onEnterFrame = eyeFadeIn;
   ninjaEyeMask.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
   ninjaEye = _root.camera.scene.createEmptyMovieClip("NinjaEye", _root.camera.scene.getNextHighestDepth());
   ninjaEye._x = _root.camera.scene.char._x;
   ninjaEye._y = _root.camera.scene.char._y;
   _root.camera.scene.panChar = ninjaEye;
   btnMenu.onEnterFrame = doClose;
}
function moveEye()
{
   this._x += (_root.camera._xmouse - this._x) / 4;
   this._y += (_root.camera._ymouse - this._y) / 4;
}
function endEye()
{
   _root.camera.scene.panChar = char;
   ninjaEye.removeMovieClip();
   ninjaEyeMask.onEnterFrame = eyeFadeOut;
}
function eyeFadeIn()
{
   this._alpha += (100 - this._alpha) / 6;
   if(Math.abs(100 - this._alpha) <= 2)
   {
      this._alpha = 100;
      delete this.onEnterFrame;
      ninjaEye.onEnterFrame = moveEye;
   }
}
function eyeFadeOut()
{
   this._alpha += -this._alpha / 6;
   if(this._alpha <= 2)
   {
      this.removeMovieClip();
   }
}
function setStaff()
{
   char.avatar.itemFrame = "ninjaStaff";
   char.avatar.setParts();
   char.avatar.savePartsToSO();
   btnMenu.onEnterFrame = doClose;
}
function setStars()
{
   char.avatar.itemFrame = "ninjaStar";
   char.avatar.setParts();
   char.avatar.savePartsToSO();
   btnMenu.onEnterFrame = doClose;
}
function setBombs()
{
   char.avatar.itemFrame = "ninjaBomb";
   char.avatar.setParts();
   char.avatar.savePartsToSO();
   btnMenu.onEnterFrame = doClose;
}
function openMenu()
{
   _root.useArrow();
   btnMenu.onEnterFrame = doOpen;
}
function closeMenu()
{
   btnMenu.onEnterFrame = doClose;
}
function doOpen()
{
   this.nextFrame();
   var _loc4_ = _root._xmouse;
   var _loc3_ = _root._ymouse - 480;
   var _loc5_ = Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_);
   if(_loc5_ > 122)
   {
      this.onEnterFrame = doClose;
   }
}
function doClose()
{
   this.prevFrame();
   if(this._currentframe == 1)
   {
      delete this.onEnterFrame;
   }
}
init();
var sliderMinX;
var sliderMaxX;
var slider;
var char;
var ninjaEyeMask;
var ninjaEye;
