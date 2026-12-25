function setup()
{
   bg._y = - startPos;
   if(_root.camera.scene.lookingForKeys)
   {
      searchingForKeys = true;
      bg.sunbather._visible = false;
      bg.token1._x = 500;
      bg.token1._y = 1320;
      numTokens = 1;
      tokensLeft = 1;
   }
   else
   {
      if(_root.camera.scene.ladyIsGone)
      {
         bg.sunbather._visible = false;
         placeTokens();
      }
      else
      {
         placeTokens();
      }
      if(_root.camera.scene.char.avatar.checkEvent("boardwalk_foundKeys"))
      {
         foundKeys = true;
      }
   }
   var _loc4_ = 0;
   var _loc6_ = 0;
   while(_loc6_ < 500)
   {
      bg.sandContainer.attachMovie("sand","sand" + _loc4_,bg.sandContainer.getNextHighestDepth());
      bg.sandContainer["sand" + _loc4_]._x = Math.random() * 1060;
      bg.sandContainer["sand" + _loc4_]._y = Math.random() * 3190 + 190;
      bg.sandContainer["sand" + _loc4_]._rotation = Math.random() * 360;
      _loc4_ = _loc4_ + 1;
      _loc6_ = _loc6_ + 1;
   }
   var _loc7_ = Math.ceil(Math.random() * 8 + 1);
   var _loc3_ = 0;
   var _loc5_ = 0;
   while(_loc5_ < _loc7_)
   {
      bg.sandContainer.attachMovie("items","items" + _loc3_,bg.sandContainer.getNextHighestDepth());
      bg.sandContainer["items" + _loc3_]._x = Math.random() * 1060;
      bg.sandContainer["items" + _loc3_]._y = Math.random() * 3190 + 190;
      bg.sandContainer["items" + _loc3_]._rotation = Math.random() * 360;
      bg.sandContainer["items" + _loc3_].gotoAndStop(Math.ceil(Math.random() * 4));
      _loc3_ = _loc3_ + 1;
      _loc5_ = _loc5_ + 1;
   }
   instructions.startBtn.onRollOver = function()
   {
      _root.useArrow();
      _root.pointer.gotoAndStop("pointer");
   };
   instructions.startBtn.onPress = function()
   {
      startGame();
      this._parent._visible = false;
      delete this.onRollOver;
      delete this.onPress;
   };
}
function placeTokens()
{
   var _loc1_ = 1;
   while(_loc1_ <= numTokens)
   {
      placeToken(bg["token" + _loc1_]);
      _loc1_ = _loc1_ + 1;
   }
}
function placeToken(t)
{
   t._x = Math.random() * 1030 + 15;
   t._y = Math.random() * 3115 + 225;
   towel._alpha = 50;
   if(t._x > limitLeft - 20 && t._x < limitRight + 20 && t._y > limitTop - 20 && t._y < limitBot + 20)
   {
      placeToken(t);
   }
}
function startGame()
{
   this.onEnterFrame = mainEF;
   detector.light.onEnterFrame = detectorEF;
   detector.light.onPress = detectorOnPress;
}
function mainEF()
{
   var _loc10_ = _xmouse - gameCenterX;
   var _loc9_ = _ymouse - gameCenterY;
   bg._x -= _loc10_ * (scrollEase * 2) * (shortDist / 100);
   bg._y -= _loc9_ * (scrollEase * 2) * (shortDist / 100);
   if(bg._x > 0)
   {
      bg._x = 0;
   }
   if(bg._x < -420)
   {
      bg._x = -420;
   }
   if(bg._y > 0)
   {
      bg._y = 0;
   }
   if(bg._y < -3000)
   {
      bg._y = -3000;
   }
   lastXPos = detector._x;
   detector._x += (_xmouse - detector._x) * (scrollEase * 2);
   detector._y += (_ymouse - detector._y) * (scrollEase * 2);
   var _loc8_ = detector._x - lastXPos;
   detector._rotation = _loc8_ * 0.5;
   if(!searchingForKeys && !foundKeys)
   {
      if(detector._x > limitLeft - 50 + bg._x && detector._x < limitRight + 50 + bg._x)
      {
         if(detector._y > limitTop - 50 + bg._y && detector._y < limitBot + 50 + bg._y)
         {
            _root.camera.scene.annoySunbather();
            delete this.onEnterFrame;
         }
      }
   }
   var _loc7_ = 200;
   var _loc3_ = 1;
   var _loc5_;
   var _loc4_;
   var _loc6_;
   while(_loc3_ <= numTokens)
   {
      if(bg["token" + _loc3_].found == false)
      {
         _loc5_ = bg["token" + _loc3_]._x + bg._x - detector._x;
         _loc4_ = bg["token" + _loc3_]._y + bg._y - detector._y;
         _loc6_ = Math.sqrt(_loc5_ * _loc5_ + _loc4_ * _loc4_);
         if(_loc6_ < _loc7_)
         {
            _loc7_ = _loc6_;
            currentToken = bg["token" + _loc3_];
         }
      }
      _loc3_ = _loc3_ + 1;
   }
   if(_loc7_ < 100)
   {
      shortDist = _loc7_;
      detector.effect._alpha = 100 - _loc7_;
      lightInterval = Math.ceil(_loc7_ / 30);
      if(!lightOn)
      {
         lightOn = true;
      }
   }
   else
   {
      if(_loc7_ < 100)
      {
         _loc7_ += 5;
      }
      else
      {
         shortDist = 100;
      }
      detector.effect._alpha = 0;
      if(lightOn)
      {
         lightOn = false;
      }
   }
   _root.camera.scene.setCharPos(bg._y / -3000);
}
function detectorEF()
{
   if(!foundToken)
   {
      if(lightOn)
      {
         if(lightInterval > 1)
         {
            if(lightCount % lightInterval == 0)
            {
               detector.light._alpha != 100 ? (detector.light._alpha = 100) : (detector.light._alpha = 0);
            }
            if(detector.light._currentframe != 1)
            {
               detector.light.gotoAndStop(1);
            }
            lightCount++;
         }
         else
         {
            detector.light._alpha = 100;
            if(detector.light._currentframe != 2)
            {
               detector.light.gotoAndStop(2);
            }
         }
      }
      else if(detector.light._alpha != 0)
      {
         detector.light._alpha = 0;
      }
   }
   else
   {
      detector.light.gotoAndStop(3);
   }
}
function detectorOnPress()
{
   if(detector.light._currentframe == 2)
   {
      var wait = 0;
      if(tokensLeft > 1)
      {
         if(searchingForKeys)
         {
            tokensLeft--;
         }
         foundToken = true;
         _root.camera.scene.sharedContent.addToken();
         if(!_root.camera.scene.char.avatar.checkEvent("boardwalk_gotDetectorToken"))
         {
            _root.camera.scene.char.avatar.completeEvent("boardwalk_gotDetectorToken");
         }
         bg.token1.onEnterFrame = function()
         {
            wait++;
            if(wait > 15)
            {
               foundToken = false;
               placeToken(currentToken);
               delete bg.token1.onEnterFrame;
            }
         };
      }
      else
      {
         delete this.onEnterFrame;
         delete this._parent._parent.onEnterFrame;
         this.gotoAndStop(3);
         this.onEnterFrame = function()
         {
            wait++;
            if(wait > 15)
            {
               _root.camera.scene.getToken();
            }
         };
      }
   }
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
stop();
var gameCenterX = 320;
var gameCenterY = 240;
var scrollEase = 0.02;
var lightCount = 0;
var lightInterval = 10;
var lightOn = false;
var numTokens = 5;
var tokensLeft = numTokens;
var currentToken;
var foundToken = false;
var searchingForKeys = false;
var foundKeys = false;
var shortDist = 0;
var startPos = _root.camera.scene.currBeachPos * 3000;
var lastXPos = 0;
var limitLeft = bg.towel._x;
var limitRight = bg.towel._x + bg.towel._width;
var limitTop = bg.towel._y;
var limitBot = bg.towel._y + bg.towel._height;
bg.token1.found = false;
bg.token2.found = false;
bg.token3.found = false;
bg.token4.found = false;
bg.token5.found = false;
setup();
bg.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("arrow");
};
detector.light.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
