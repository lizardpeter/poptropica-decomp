function changeCloseButton()
{
   _root.savedCloseRelease = _root.popupClose.btnClose.onRelease;
   _root.popupClose.loadMovie("scenes/islandPeanuts/assets/CloseButton.swf");
}
function loadPeanutsChars(charList)
{
   var numChars = charList.length;
   var _loc4_ = new MovieClipLoader();
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < charList.length)
   {
      _loc3_ = "scenes/islandPeanuts/assets/" + charList[_loc2_]._name + ".swf";
      _loc4_.loadClip(_loc3_,charList[_loc2_]);
      _loc2_ = _loc2_ + 1;
   }
   this.createEmptyMovieClip("PeanutsLoadCheck",getNextHighestDepth());
   PeanutsLoadCheck.onEnterFrame = function()
   {
      var _loc2_ = 0;
      while(_loc2_ < charList.length)
      {
         if(charList[_loc2_].loadingFinished)
         {
            charList[_loc2_].setFace = function()
            {
               if(this.curMouth)
               {
                  changePeanutsMouth(this,this.curMouth);
               }
               if(this.curEyes)
               {
                  changePeanutsEyes(this,this.curEyes);
               }
            };
            charList[_loc2_] = null;
            numChars--;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(numChars == 0)
      {
         delete this.onEnterFrame;
         initPeanutsChars();
         this.removeMovieClip();
      }
   };
}
function changePeanutsAvatar(clip, newAvatar)
{
   var _loc5_ = clip.avatar._x;
   var _loc4_ = clip.avatar._y;
   var _loc6_ = clip.avatar._xscale;
   var _loc7_ = clip.avatar.getDepth();
   var _loc2_ = clip.attachMovie(newAvatar,"avatar",_loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   _loc2_.mouthFrame = 1;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      this.gotoAndPlay("stand");
   };
}
function changePeanutsMouth(clip, newMouth)
{
   var _loc5_ = clip.avatar.head.mouth._x;
   var _loc4_ = clip.avatar.head.mouth._y;
   var _loc6_ = clip.avatar.head.mouth._xscale;
   var _loc7_ = clip.avatar.head.mouth.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newMouth,"mouth",_loc7_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curMouth = newMouth;
   _loc2_.onEnterFrame = function()
   {
      delete this.onEnterFrame;
      if(this._parent._parent._parent.talking)
      {
         this.gotoAndStop("talk");
      }
   };
}
function changePeanutsEyes(clip, newEyes)
{
   var _loc5_ = clip.avatar.head.eyes._x;
   var _loc4_ = clip.avatar.head.eyes._y;
   var _loc6_ = clip.avatar.head.eyes._xscale;
   var _loc3_ = clip.avatar.head.eyes.getDepth();
   var _loc2_ = clip.avatar.head.attachMovie(newEyes,"eyes",_loc3_);
   _loc2_._x = _loc5_;
   _loc2_._y = _loc4_;
   _loc2_._xscale = _loc2_._yscale = _loc6_;
   clip.curEyes = newEyes;
}
function makeNight()
{
   if(bd)
   {
      bdVector.nextFrame();
      _root.makeBackdrop();
   }
   if(bg)
   {
      bgVector.nextFrame();
      _root.makeBackground();
   }
   if(fg)
   {
      fgVector.nextFrame();
      _root.makeForeground();
   }
}
function init()
{
   initHides();
   hIndex = 0;
}
function init2()
{
   hidden = false;
   spot.init(ray,char);
   _root.takeClick._visible = true;
   char.sayFunction = startLight;
   _root.manualSay(char,"Uh oh, we\'re in\nenemy territory.\nI\'d better hide!");
}
function initHides()
{
   hides = [];
   var _loc3_ = 0;
   var _loc2_ = this["h" + _loc3_];
   while(_loc2_ != null)
   {
      hides[_loc3_] = _loc2_;
      _loc2_._visible = false;
      _loc2_.xmid = _loc2_._x + _loc2_._width / 2;
      _loc2_.ymid = _loc2_._y + _loc2_._height / 2;
      _loc3_ = _loc3_ + 1;
      _loc2_ = this["h" + _loc3_];
   }
}
function startLight()
{
   Snoopy.targetX = 780;
   _root.takeClick._visible = false;
   delete char.sayFunction;
   spot.doStart();
   _root.camera.scene.onEnterFrame = checkHides;
}
function checkHides()
{
   if(!movedSnoopy && char._x > 3000)
   {
      movedSnoopy = true;
      Snoopy._x = 2580;
      Snoopy.targetX = 3450;
   }
   if(!movedSnoopy2 && char._x > 5960)
   {
      movedSnoopy2 = true;
      Snoopy._x = 5530;
      Snoopy.targetX = 5960;
   }
   var _loc1_ = hides[hIndex];
   hidden = false;
   var _loc2_ = char._x - _loc1_.xmid;
   var _loc3_;
   var _loc4_;
   if(_loc2_ < - _loc1_._width / 2)
   {
      if(hIndex > 0)
      {
         hIndex--;
      }
   }
   else if(_loc2_ > _loc1_._width / 2)
   {
      if(hIndex < hides.length - 1)
      {
         hIndex++;
      }
   }
   else
   {
      _loc3_ = char.charScale / 100;
      _loc4_ = char._y - _loc1_._y;
      if(!(_loc4_ < 100 * _loc3_ || _loc4_ > _loc1_._height))
      {
         if(Math.abs(_loc2_) < (_loc1_._width - _loc3_ * 50) / 2)
         {
            hidden = true;
         }
      }
   }
   if(hidden == false && spot._visible == true)
   {
      _loc2_ = Math.abs(char._x - spot._x);
      if(_loc2_ < spot._width / 2)
      {
         doSpotted();
      }
      else if(char._x > 6500)
      {
         spot.doStop();
      }
   }
}
function doSpotted()
{
   this.t = 0;
   _root.manualSay(char,"I\'ve been spotted!");
   char.targetX = char._x;
   char.targetY = char._y;
   _root.takeClick._visible = true;
   char.mouseFollow = false;
   this.onEnterFrame = function()
   {
      if(++t == 60)
      {
         delete this.onEnterFrame;
         _root.loseScreenFrame = "CountrySide";
         _root.takeClick._visible = false;
         _root.popup("Peanuts/loseScreen.swf");
      }
   };
}
function doQuit()
{
   char.loadScene("PeanutsYard",540,616);
}
function doRetry()
{
   char.loadScene("Countryside");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   loadPeanutsChars([Snoopy]);
}
function initPeanutsChars()
{
   Snoopy.createNPC(0,0,0,0);
   Snoopy.avatar.nextFrame();
   Snoopy.interaction = "none";
   changePeanutsAvatar(Snoopy,"AvatarSneak");
   delete Snoopy.onRollOver;
   delete Snoopy.onPress;
   Snoopy._xscale = -100;
   _root.nextFrame();
}
baseGround = 700;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "French Countryside";
roomNo = 356;
hasItems = false;
bagNum = 220;
suckerNum = 221;
invitationNum = 222;
blanketNum = 223;
footballNum = 224;
penNum = 225;
maskNum = 226;
candyNum = 227;
medallionNum = 1015;
changeCloseButton();
var hides;
var hIndex;
var hidden;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(0);
_root.navBar._visible = false;
