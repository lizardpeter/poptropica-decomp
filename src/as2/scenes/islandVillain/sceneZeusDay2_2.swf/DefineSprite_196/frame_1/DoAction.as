function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVillain/assets/sharedContent.swf");
}
function flipScene()
{
   _yscale = -100;
   _y = downLimit;
   createEmptyMovieClip("panClip", getNextHighestDepth());
   panChar = panClip;
   panClip.onEnterFrame = updatePan;
   createEmptyMovieClip("overlay", getNextHighestDepth());
   overlay.blendMode = "invert";
   overlay.beginFill(0);
   overlay.moveTo(-50, -50);
   overlay.lineTo(690, -50);
   overlay.lineTo(690, 530);
   overlay.lineTo(-50, 530);
   overlay.endFill();
   overlay._x = -_root.camera._x;
   overlay._y = downLimit + _root.camera._y - 480;
   overlay.onEnterFrame = updateOverlay;
   pointer = _root.pointer;
   pointer.onEnterFrame = updatePointer;
}
function updateOverlay()
{
   this._x = -_root.camera._x;
   this._y = downLimit + _root.camera._y - 480;
}
function updatePan()
{
   this._x = char._x;
   this._y = downLimit - char._y + 150;
}
function initCode()
{
   var _loc4_ = 0;
   var _loc3_ = this["codeClip" + _loc4_];
   codeClips = [];
   do
   {
      _loc3_.codeId = _loc4_;
      _loc3_.onRollOver = _root.useArrow;
      _loc3_.onPress = doClick;
      codeClips.push(_loc3_);
      _loc4_++;
      _loc3_ = this["codeClip" + _loc4_];
   }
   while(_loc3_ != null);
   if(char.avatar.checkEvent("villain_gotCode"))
   {
      char.loadScene("PrisonLabDamaged", 1183, 938);
   }
   else if(char.avatar.checkEvent("villain_gotCode2") && curScene != 3)
   {
      char.loadScene("ZeusDay2_3");
   }
   else if(char.avatar.checkEvent("villain_gotCode1") && curScene == 1)
   {
      char.loadScene("ZeusDay2_2");
   }
}
function testCodeHits()
{
   var _loc4_ = undefined;
   var _loc3_ = undefined;
   var _loc2_ = undefined;
   for(var _loc1_ = codeClips.length - 1; _loc1_ >= 0; _loc1_--)
   {
      _loc2_ = codeClips[_loc1_];
      _loc4_ = _loc2_._x - char._x;
      _loc3_ = _loc2_._y - (char._y - 50);
      if(Math.sqrt(_loc4_ * _loc4_ + _loc3_ * _loc3_) < 60)
      {
         _loc2_.onEnterFrame = seekChar;
         codeClips[_loc1_] = codeClips[codeClips.length - 1];
         codeClips.length--;
         break;
      }
   }
}
function seekChar()
{
   var _loc3_ = char._x - this._x;
   var _loc2_ = char._y - 50 - this._y;
   if(this._xscale < 12)
   {
      delete this.onEnterFrame;
      this._parent.getCodeClip(this);
   }
   else
   {
      this._xscale = this._yscale *= 0.9;
      this._x += 0.3 * _loc3_;
      this._y += 0.3 * _loc2_;
   }
}
function getCodeClip(mc)
{
   curVillainCode |= 1 << mc.codeId;
   mc._visible = false;
   if(char.avatar.checkItem(codeItemNum) != true)
   {
      char.avatar.getItem(codeItemNum);
   }
   this.getFunction = itemCardClosed;
   _root.pickedItem = codeItemNum;
   _root.popup("getcard.swf");
}
function itemCardClosed()
{
   delete this.getFunction;
   if(codeClips.length == 0)
   {
      if(curScene == 1)
      {
         char.avatar.completeEvent("villain_gotCode1");
      }
      else if(curScene == 2)
      {
         char.avatar.completeEvent("villain_gotCode2");
      }
      else
      {
         char.avatar.completeEvent("villain_gotCode");
      }
      if(allCollected != null)
      {
         allCollected();
      }
      else
      {
         fadeOut();
      }
   }
}
function doArrive()
{
   this._parent.getCodeClip(this);
}
function doClick()
{
   char.clickClipTarget(this);
}
function fadeOut()
{
   var _loc2_ = _root.createEmptyMovieClip("myFader", _root.getNextHighestDepth());
   _loc2_._x = -100;
   _loc2_._y = -100;
   _loc2_.beginFill(0, 100);
   _loc2_.lineTo(840, 0);
   _loc2_.lineTo(840, 680);
   _loc2_.lineTo(0, 680);
   _loc2_.endFill();
   _loc2_._alpha = 0;
   _loc2_.onEnterFrame = doFade;
}
function doFade()
{
   this._alpha += 1.2;
   if(this._alpha >= 80)
   {
      delete this.onEnterFrame;
      if(curScene == 1)
      {
         char.loadScene("ZeusDay2_2");
      }
      else if(curScene == 2)
      {
         char.loadScene("ZeusDay2_3");
      }
      else
      {
         sharedContent.startWakeEffect("PrisonLabDamaged", 1183, 938);
      }
   }
}
function updatePointer()
{
   pointer._x = _level0._xmouse;
   pointer._y = _level0._ymouse;
   if(pointer.directional == null)
   {
      return;
   }
   var _loc2_ = pointer._x - char.coordinates.x;
   var _loc1_ = pointer._y - char.coordinates.y;
   var _loc3_ = Math.atan((_loc1_ + 50) / _loc2_) * 180 / 3.141592653589793;
   var _loc4_ = Math.sqrt(_loc2_ * _loc2_ + (_loc1_ + 65) * (_loc1_ + 65));
   if(_loc2_ >= 0)
   {
      _loc3_ += 180;
   }
   if(_loc2_ < 60 && _loc2_ > -60 && _loc1_ > 10 && _loc1_ < 120)
   {
      pointer.directional.gotoAndStop("none");
      pointer.directional._rotation = _loc3_;
   }
   else if(_loc1_ > 120)
   {
      pointer.directional.gotoAndStop("up");
      pointer.directional._rotation = _loc3_;
      pointer.directional.base._xscale = 0 + _loc4_;
   }
   else if(_loc1_ < -10)
   {
      pointer.directional.gotoAndStop("down");
      pointer.directional._rotation = _loc3_;
   }
   else
   {
      pointer.directional.gotoAndStop("side");
      if(_loc2_ >= 0)
      {
         pointer.directional._rotation = 180;
      }
      else
      {
         pointer.directional._rotation = 0;
      }
      pointer.directional.base._xscale = 0 + _loc4_;
   }
   if(pointer.directional.base._xscale > 700)
   {
      pointer.directional.base._xscale = 700;
   }
}
function init()
{
   flipScene();
   initCode();
}
function init2()
{
   zeus.doStart();
   this.onEnterFrame = testCodeHits;
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, null, 16639670, 16777215, "squint", "shadyCop", "zeus", 1, "zeus", "zeus", "zeus", "zeus", "zeus", "zeus", "zeus");
   char1._xscale = char1._yscale = char1.charScale = 170;
   char1.avatar.nextFrame();
   char1.isPlayer = false;
   loadSharedContent();
   _root.nextFrame();
}
baseGround = 3670;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Day2_2";
roomNo = 698;
hasItems = false;
medallionNum = 1030;
tridentNum = 480;
turpentineNum = 481;
emptySprayerNum = 482;
fullSprayerNum = 483;
shrinkingPotionNum = 484;
crystalKeyNum = 485;
walkieTalkieNum = 486;
diamondDrillNum = 487;
stopWatchNum = 488;
astrolabeNum = 489;
modelShipNum = 490;
paintBrushNum = 491;
goldenCarrotNum = 492;
overrideCodesNum = 493;
var codeItemNum = 493;
var pointer;
var codeClips;
var curVillainCode = 0;
if(zeus != null)
{
   char1 = zeus.myChar;
}
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
var curScene = 2;
