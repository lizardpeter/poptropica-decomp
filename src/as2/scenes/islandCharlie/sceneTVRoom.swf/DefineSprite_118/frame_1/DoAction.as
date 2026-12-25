function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 16106581, "open", "wkolmale", 1, 1, "wkolmale", "wkolmale", 1, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 0, 1, 16441545, 5320220, "casual", 333, "beautymark", 1, "wkmsteavee", "wkmsteavee", "hero3", 1, 1, "wkmsteavee", 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 2104328, "open", "wwGSEvil", "mthscaredsumo", 1, "wkteavee01", "wkteavee01", "gasdude", "wkteavee01", 1, "wkteavee01", "wkteavee01");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, 1, 16703704, 2104328, "open", "wwGSEvil", "mthscaredsumo", 1, "wkteavee01", "wkteavee01", "gasdude", "wkteavee01", 1, "wkteavee01", "wkteavee01");
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 0, 1, 16703704, 16113531, "open", "steamSully", 1, 1, "wkolfemale", "wkolfemale", 1, 1, 1, 1, 1);
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 0, 1, 16703704, 16113531, "open", "steamSully", 1, 1, "wkolfemale", "wkolfemale", 1, 1, 1, 1, 1);
   char6.avatar.nextFrame();
   char7.createNPC(0, 0, 0, 0, "specific", 1, 1, 16441545, 7829367, "open", "wkwonka", "wkwonka", 1, "wkwonka", "wkwonka", "wkwonka", 1, 1, 1, 1);
   char7.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char1.avatar._y -= 70;
   char1.avatarStartY -= 70;
   char1.talkHeight = 90;
   char1.action("sit");
   char1._rotation += 13;
   char1._xscale = char1._yscale = char1.charScale = 50;
   char4._xscale = char4._yscale = char4.charScale = 50;
   char5._xscale = char5._yscale = char5.charScale = 50;
   char6._xscale = char6._yscale = char6.charScale = 50;
   char4.maxSpeed /= 2;
   char5.maxSpeed /= 2;
   char5._xscale *= -1;
   char6._xscale *= -1;
   char2._xscale = -100;
   if(char.avatar.checkEvent("charlie_mikeTakenAway"))
   {
      char2._visible = false;
      char3._visible = false;
      char4._visible = false;
      char5._visible = false;
      char6._visible = false;
      char7._visible = false;
      delete char2.onRollOver;
      delete char2.onPress;
      delete char2.onEnterFrame;
      delete char3.onRollOver;
      delete char3.onPress;
      delete char3.onEnterFrame;
      delete char4.onRollOver;
      delete char4.onPress;
      delete char4.onEnterFrame;
      delete char5.onRollOver;
      delete char5.onPress;
      delete char5.onEnterFrame;
      delete char6.onRollOver;
      delete char6.onPress;
      delete char6.onEnterFrame;
      delete char7.onRollOver;
      delete char7.onPress;
      delete char7.onEnterFrame;
      candyBar._visible = false;
      char1.onPress = function()
      {
         _root.manualSay(char1, "The best TV I've\nseen all day.");
         sit();
      };
   }
   else if(char.avatar.checkEvent("charlie_mikeShrunk"))
   {
      setupAntenna();
      setupStatic();
      setupMikeShrunk();
      char2._x = 1826;
      delete char6.onRollOver;
      delete char6.onPress;
      delete char6.onEnterFrame;
      delete char7.onRollOver;
      delete char7.onPress;
      delete char7.onEnterFrame;
      char6._visible = false;
      char7._visible = false;
      candyBar._visible = false;
   }
   else
   {
      setupStatic();
      waitForMike();
   }
}
function init2()
{
}
function setupStatic()
{
   var bmp = new flash.display.BitmapData(masker._width, masker._height);
   static_mc.attachBitmap(bmp, 1);
   static_mc.setMask(masker);
   var distA1 = Math.abs(-150 - a1._rotation);
   var distA2 = Math.abs(-120 - a2._rotation);
   var staticAlpha = 100;
   static_mc.onEnterFrame = function()
   {
      bmp.noise(Math.floor(1000 * Math.random()), 0, 255, 7, false);
      distA1 = Math.abs(-150 - a1._rotation);
      distA2 = Math.abs(-120 - a2._rotation);
      staticAlpha = 100;
      if(distA1 < 50)
      {
         staticAlpha -= 50 - distA1;
      }
      if(distA2 < 50)
      {
         staticAlpha -= 50 - distA2;
      }
      static_mc._alpha = staticAlpha;
      char4._alpha = 100 - static_mc._alpha;
      if(char4._alpha > 95)
      {
         char4.alpha = 100;
         static_mc._alpha = 0;
         _root.takeClick._visible = true;
         bg.onMouseUp();
         mikeOnTV();
         delete this.onEnterFrame;
      }
   };
}
function waitForMike()
{
   this.onEnterFrame = function()
   {
      if(char._x < 2350)
      {
         char.airControl = false;
         char.mouseFollow = false;
         _root.takeClick._visible = true;
         char.clickClipTarget(charTarg);
         charTarg.targetFunction = function()
         {
            char._xscale = 100;
         };
         startWonka();
         delete this.onEnterFrame;
      }
   };
}
function startWonka()
{
   panChar = panTarg;
   _root.manualSay(char7, "I shall now send a bar of\nmy very best chocolate from\none end of this room to the\nother -- by television!");
   char7.sayFunction = function()
   {
      var headY = char6.avatar.head._y;
      candyBar.onEnterFrame = function()
      {
         candyBar._x = char6._x + 10;
         candyBar._y = 790 - (headY - char6.avatar.head._y) / 3;
         candyBar._rotation += -0.5 + Math.random() * 1;
      };
      char6.clickClipTarget(oompaTarg);
      char6.reachedTargetFunction = function()
      {
         delete candyBar.onEnterFrame;
         candyBar._x = oompaTarg._x;
         candyBar._y = oompaTarg._y - 30;
         oompaTarg._x -= 500;
         char6.clickClipTarget(oompaTarg);
         char6.reachedTargetFunction = function()
         {
            this._visible = false;
            delete this.onRollOver;
            delete this.onPress;
            delete this.onEnterFrame;
            startCandyBar();
         };
      };
   };
}
function startCandyBar() /*: 6 */
{
   laser._alpha = 60;
   laser.play();
   reel.speed = 0;
   reel.onEnterFrame = function()
   {
      if(this.speed < 2)
      {
         this.speed += 0.1;
      }
      this._rotation += this.speed;
   };
   myColor = new Color(candyBar);
   myColorTransform = new Object();
   var offset = 0;
   var wait = 0;
   var wait2 = 0;
   this.onEnterFrame = function() /*: 6 */
   {
      wait++;
      if(wait > 30)
      {
         if(offset < 255)
         {
            offset += 10;
            myColorTransform = {rb: offset, gb: offset, bb: offset};
            myColor.setTransform(myColorTransform);
         }
         else
         {
            offset = 255;
            myColorTransform = {rb: offset, gb: offset, bb: offset};
            myColor.setTransform(myColorTransform);
            wait2++;
            if(wait2 > 20)
            {
               delete this.onEnterFrame;
               candyBar._visible = false;
               reel.onEnterFrame = function()
               {
                  if(this.speed > 0)
                  {
                     this.speed -= 0.1;
                  }
                  else
                  {
                     delete this.onEnterFrame;
                     laser.gotoAndStop(1);
                     laser._alpha = 0;
                  }
                  this._rotation += this.speed;
               };
               char7.interaction = "phrase";
               char7.talkyText = "They never listen...";
               _root.manualSay(char7, "Hah hah, there you have it!");
               char7.sayFunction = function()
               {
                  startMike();
                  delete this.sayFunction;
               };
            }
         }
      }
   };
}
function startMike() /*: 6 */
{
   panChar = char3;
   _root.manualSay(char3, "Look at me! I’m going\nto be the first person in the\nworld sent by television!");
   char3.sayFunction = function() /*: 6 */
   {
      char3.canRun = true;
      char3.maxSpeed = char3.runMaxSpeed - 8;
      char3.clickClipTarget(mikeTarget);
      char3.reachedTargetFunction = function() /*: 6 */
      {
         _root.manualSay(char7, "Wait... uh...");
         laser._alpha = 60;
         laser.play();
         char3._xscale = -100;
         reel.speed = 0;
         reel.onEnterFrame = function()
         {
            if(this.speed < 2)
            {
               this.speed += 0.1;
            }
            this._rotation += this.speed;
         };
         myColor = new Color(char3);
         myColorTransform = new Object();
         var offset = 0;
         var wait = 0;
         var wait2 = 0;
         this.onEnterFrame = function() /*: 5 */
         {
            wait++;
            if(wait > 30)
            {
               if(offset < 255)
               {
                  offset += 10;
                  myColorTransform = {rb: offset, gb: offset, bb: offset};
                  myColor.setTransform(myColorTransform);
               }
               else
               {
                  offset = 255;
                  myColorTransform = {rb: offset, gb: offset, bb: offset};
                  myColor.setTransform(myColorTransform);
                  wait2++;
                  if(wait2 > 20)
                  {
                     delete this.onEnterFrame;
                     mikeGone();
                     char.avatar.completeEvent("charlie_mikeShrunk");
                  }
               }
            }
         };
      };
   };
}
function mikeGone()
{
   laser.play();
   setupMikeShrunk();
   reel.onEnterFrame = function()
   {
      if(this.speed > 0)
      {
         this.speed -= 0.1;
      }
      else
      {
         delete this.onEnterFrame;
         momReacts();
      }
      this._rotation += this.speed;
   };
}
function setupMikeShrunk()
{
   char3._visible = false;
   delete char3.onRollOver;
   delete char3.onPress;
   delete char3.onEnterFrame;
   char2.interaction = "phrase";
   char2.talkyText = "Where did he go?\nWhere's Mike?";
   char1.interaction = "chat";
   char1.q1 = "What are you doing?";
   char1.a1 = "I'm trying to watch my show.";
   char1.q2 = "There's nothing on.";
   char1.a2 = "Well, there was...\nit just went on the fritz.";
   char1.q3 = "Is there anything I can do?";
   char1.a3 = "Try to adjust the\nantenna and we'll see if we\ncan get it back on.";
   char1.askFunction1 = sit;
   char1.askFunction2 = sit;
   char1.askFunction3 = sit;
   char2.canRun = true;
   char2.maxSpeed = char2.runMaxSpeed - 8;
}
function momReacts()
{
   panChar = char2;
   char2.clickClipTarget(mikeTarget);
   char2.reachedTargetFunction = function()
   {
      _root.manualSay(char2, "He's gone! He's gone!");
      setupAntenna();
      char2.sayFunction = function()
      {
         char2._xscale = 100;
         panChar = char;
         _root.takeClick._visible = false;
      };
      delete this.reachedTargetFunction;
   };
}
function sit()
{
   char1.action("sitstart");
}
function setupAntenna() /*: 6 */
{
   a1.onRollOver = _root.useArrow;
   a2.onRollOver = _root.useArrow;
   a1.onPress = function() /*: 5 */
   {
      this.onEnterFrame = function()
      {
         var _loc4_ = _xmouse - this._x;
         var _loc2_ = _ymouse - this._y;
         var _loc3_ = Math.atan2(_loc2_, _loc4_);
         this._rotation = _loc3_ * 180 / 3.141592653589793;
         if(this._rotation > -33)
         {
            if(_xmouse < this._x)
            {
               this._rotation = -170;
            }
            else
            {
               this._rotation = -33;
            }
         }
         if(this._rotation < -170)
         {
            this._rotation = -170;
         }
      };
      bg.onMouseUp = this.onRelease = function()
      {
         delete a1.onEnterFrame;
      };
   };
   a2.onPress = function() /*: 5 */
   {
      this.onEnterFrame = function()
      {
         var _loc4_ = _xmouse - this._x;
         var _loc2_ = _ymouse - this._y;
         var _loc3_ = Math.atan2(_loc2_, _loc4_);
         this._rotation = _loc3_ * 180 / 3.141592653589793;
         if(this._rotation > -10)
         {
            if(_xmouse < this._x)
            {
               this._rotation = -160;
            }
            else
            {
               this._rotation = -10;
            }
         }
         if(this._rotation < -160)
         {
            this._rotation = -160;
         }
      };
      bg.onMouseUp = this.onRelease = function()
      {
         delete a2.onEnterFrame;
      };
   };
}
function mikeOnTV()
{
   panChar = char2;
   mikeTarget._x = 700;
   char2.clickClipTarget(mikeTarget);
   char2.reachedTargetFunction = function()
   {
      char2._xscale = 100;
      _root.manualSay(char2, "Mike! Mike!\nWhat have they\ndone to you?");
      char2.sayFunction = function()
      {
         char2.talkyText = "What have they\ndone to Mike?";
         char5.clickClipTarget(shine.girlTarget);
         char5.reachedTargetFunction = function()
         {
            _root.manualSay(char5, "Come on.");
            char5.sayFunction = function()
            {
               shine.girlTarget._x = -140;
               char5.clickClipTarget(shine.girlTarget);
               char4.clickClipTarget(shine.girlTarget);
               char5.reachedTargetFunction = function()
               {
                  _root.manualSay(char2, "Where did he go?");
                  char2.sayFunction = function()
                  {
                     _root.manualSay(char2, "Mike!");
                     panChar = char1;
                     mikeTarget._x = 190;
                     char2.clickClipTarget(mikeTarget);
                     char2.reachedTargetFunction = function()
                     {
                        char.avatar.completeEvent("charlie_mikeTakenAway");
                        _root.takeClick._visible = false;
                        char2._visible = false;
                        delete char2.onRollOver;
                        delete char2.onPress;
                        delete char2.onEnterFrame;
                        char1.onPress = function()
                        {
                           _root.manualSay(char1, "The best TV I've\nseen all day.");
                           sit();
                        };
                        panChar = char;
                     };
                     delete this.sayFunction;
                  };
               };
               delete this.sayFunction;
            };
         };
         delete this.sayFunction;
      };
   };
}
baseGround = 812;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "TV Room";
roomNo = 728;
var char4 = shine.char4;
var char5 = shine.char5;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(7);
