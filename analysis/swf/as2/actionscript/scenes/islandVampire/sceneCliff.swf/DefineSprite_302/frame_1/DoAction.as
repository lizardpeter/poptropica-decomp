function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandVampire/assets/sharedContent.swf");
}
function loadDay2Content()
{
   createEmptyMovieClip("day2content",fg.getDepth() - 1);
   day2content.loadMovie("scenes/islandVampire/assets/day2Content.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,"undefined",16703704,5257770,"squint",14,"VCchris",1,"VCchris","VCchris","SRmom",1,1,1,1);
   char1.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   sharedContent.raining = false;
   doRandomLightning = false;
   bg.mc1_0._x += 1;
   hideout.hitArea = hideout.hit;
   wolf1._visible = false;
   if(char.avatar.checkEvent("vampire_spokeToBoy") || char.avatar.checkItem(medalNum))
   {
      char1._visible = false;
   }
   else
   {
      setupInitialConversation();
   }
   if(!char.avatar.checkEvent("vampire_sawWolves"))
   {
      _root.camera.scene.onEnterFrame = waitForWolf1;
      sayHidingLine = true;
   }
   else
   {
      barrier1.id = "nohit";
   }
   if(!char.avatar.checkEvent("vampire_logFell"))
   {
      wolf2.onEnterFrame = wolf2EF;
      v1.id = "nohit";
      v2.id = "nohit";
      v3.id = "nohit";
      wolf2._visible = false;
   }
   else
   {
      c1.id = "nohit";
      bPlat1.id = "nohit";
      bPlat2.id = "nohit";
      log._visible = false;
      wolf2._visible = false;
   }
   if(!char.avatar.checkEvent("vampire_bridgeFell"))
   {
      wolf3.onEnterFrame = wolf3EF;
      wolf3._visible = false;
      bf1.id = "nohit";
      bf2.id = "nohit";
      bf3.id = "nohit";
      bf4.id = "nohit";
      bf5.id = "nohit";
      bf6.id = "nohit";
      bf7.id = "nohit";
      bf8.id = "nohit";
      bridgeCut.onRollOver = _root.useArrow;
      bridgeCut.onRelease = bridgeCutOnRelease;
   }
   else
   {
      bridge.gotoAndStop("end");
      b1.id = "nohit";
      b2.id = "nohit";
      b3.id = "nohit";
      b4.id = "nohit";
      b5.id = "nohit";
      wolf3._visible = false;
   }
   if(!char.avatar.checkEvent("vampire_day2Start") || char.avatar.checkEvent("vampire_day2Complete"))
   {
      caveExit.onRelease = function()
      {
         _root.manualSay(char,"I\'d have to be tiny\nto go through there.");
      };
   }
   if(char.avatar.checkEvent("vampire_day2Start") && !char.avatar.checkEvent("vampire_day2Complete"))
   {
      day2content.CharIntoBat();
      castleExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      mainExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
      caveExit.onRelease = function()
      {
         day2content.ExitBat(this);
      };
   }
   else
   {
      hideout.hit.onRollOver = _root.useArrow;
      hideout.hit.onPress = function()
      {
         if(hideout._currentframe == 1)
         {
            char.clickClipTarget(hideoutTarget);
            hideoutTarget.targetFunction = function()
            {
               if(sayHidingLine)
               {
                  _root.manualSay(char,"Maybe I could use\none of these branches\nas a weapon...");
                  sayHidingLine = false;
               }
               hiding = true;
               hideout.gotoAndStop(2);
               char.speed = 0;
               char.vSpeed = 0;
               tempCharEF = char.onEnterFrame;
               delete char.onEnterFrame;
               char._visible = false;
               panChar = hideoutPan;
            };
         }
         else
         {
            hiding = false;
            hideout.gotoAndStop(1);
            char.onEnterFrame = tempCharEF;
            char._visible = true;
            panChar = char;
         }
      };
   }
}
function init2()
{
}
function waitForWolf1()
{
   if(char._x > 550 && char._y < 1200)
   {
      _root.takeClick._visible = true;
      char.mouseFollow = false;
      char.airControl = false;
      wolf1._visible = true;
      panChar = wolfPan;
      var wait = 0;
      _root.camera.scene.onEnterFrame = function()
      {
         wait++;
         if(wait > 15)
         {
            if(char.charState = "stand")
            {
               char.action("tremble");
               _root.camera.scene.onEnterFrame = function()
               {
                  wolfPan._x -= 2;
                  wolfPan._y += 0.25;
                  if(wolfPan._x < 300)
                  {
                     barrier1.id = "nohit";
                     wolf1.gotoAndPlay(2);
                     panChar = char;
                     _root.takeClick._visible = false;
                     char.avatar.completeEvent("vampire_sawWolves");
                     delete _root.camera.scene.onEnterFrame;
                  }
               };
            }
         }
      };
   }
}
function setupInitialConversation()
{
   char1.action("sit");
   char1.interaction = "chat";
   char1.q1 = "You look upset,\nwhat\'s wrong?";
   char1.a1 = "It’s all Katya’s fault!\nI knew going to that castle\nwas a bad idea!";
   char1.q2 = "Where is she?";
   char1.a2 = "Count Bram came out of nowhere!\nI mean, I tried to fight him,\nbut he took Katya away.";
   char1.q3 = "Are you going back\nto rescue her?";
   char1.a3 = "Are you kidding?\nThere are plenty of other\ncute girls in the village.\nI’m going home!";
   char1.askFunction3 = function()
   {
      char1.sayFunction = function()
      {
         char1.clickClipTarget(christopherTarget);
         var currY = 0;
         christopherTarget.onEnterFrame = function()
         {
            char1._y += currY;
            currY += 0.15;
         };
         char1.reachedTargetFunction = function()
         {
            char1._visible = false;
            char.avatar.completeEvent("vampire_spokeToBoy");
            delete christopherTarget.onEnterFrame;
            delete char1.onEnterFrame;
         };
         delete this.sayFunction;
      };
   };
}
function wolf2EF()
{
   if(char._x > 2288 && char._y < 1161)
   {
      this.onEnterFrame = function()
      {
         if(char.currentHit == bPlat1 || char.currentHit == bPlat2)
         {
            _root.takeClick._visible = true;
            char.mouseFollow = false;
            char.airControl = false;
            char.speed = 0;
            this._visible = true;
            panChar = wolfPan2;
            var wait = 0;
            this.onEnterFrame = function()
            {
               wait++;
               if(wait > 15)
               {
                  if(char.charState = "stand")
                  {
                     char.action("tremble");
                     var wpSpeed = 0;
                     wait = 0;
                     this.onEnterFrame = function()
                     {
                        wait++;
                        if(wait == 10)
                        {
                           this.wolf.gotoAndPlay("howl");
                        }
                        if(wpSpeed < 15)
                        {
                           wpSpeed += 0.25;
                        }
                        wolfPan2._x += wpSpeed;
                        if(wolfPan2._x > 2900)
                        {
                           wolf2.gotoAndPlay(2);
                           this.wolf.head.gotoAndPlay("howlEnd");
                           hiding = true;
                           wait = 0;
                           this.onEnterFrame = function()
                           {
                              wolfPan._y++;
                              wolfPan._x--;
                              wait++;
                              if(wait > 30)
                              {
                                 panChar = char;
                                 delete this.onEnterFrame;
                              }
                           };
                        }
                     };
                  }
               }
            };
         }
      };
   }
}
function wolf3EF()
{
   if(char._x > 250 && char._y < 450)
   {
      this._visible = true;
      wolf3.gotoAndPlay("firstPass");
      this.onEnterFrame = function()
      {
         var _loc4_;
         var _loc3_;
         var _loc2_;
         if(bridgeIsCut)
         {
            breakBridge();
            _loc4_ = this.wolf._x;
            _loc3_ = this.wolf._y;
            _loc2_ = this.wolf._xscale;
            this.gotoAndStop("fall");
            this.wolfFall._x = _loc4_;
            this.wolfFall._y = _loc3_;
            var speed = 0;
            if(_loc2_ != 100)
            {
               speed = 20;
               this.wolfFall._xscale = -100;
            }
            else
            {
               speed = -20;
            }
            this.onEnterFrame = function()
            {
               this.wolfFall._x += speed;
               this.wolfFall._y += 20;
               this.wolfFall._rotation -= 5;
               if(this.wolfFall._y > 1000)
               {
                  if(panChar != char)
                  {
                     panChar = char;
                  }
               }
               if(this.wolfFall._y > baseGround)
               {
                  delete this.onEnterFrame;
                  this._visible = false;
               }
            };
         }
      };
   }
}
function bridgeCutOnRelease()
{
   _root.takeClick._visible = true;
   char.airControl = false;
   char.mouseFollow = false;
   char.clickClipTarget(bridgeTarget);
   bridgeTarget.targetFunction = function()
   {
      char._xscale = -100;
      _root.manualSay(char,"Maybe I can even the odds\nby breaking this rope...");
      char.sayFunction = function()
      {
         char.action("attack");
         wait = 0;
         bridgeTarget.onEnterFrame = function()
         {
            wait++;
            if(wait == 10)
            {
               bridge.gotoAndStop(2);
            }
            if(char.charState == "stand")
            {
               panChar = bgBridgeRight;
               bridgeIsCut = true;
               bridge.gotoAndStop(2);
               var wait = 0;
               bridgeTarget.onEnterFrame = function()
               {
                  wait++;
                  if(wait > 18)
                  {
                     char.avatar.completeEvent("vampire_bridgeFell");
                     delete this.onEnterFrame;
                  }
               };
               _root.takeClick._visible = false;
            }
         };
         delete this.sayFunction;
      };
   };
   delete this.onEnterFrame;
   delete this.onRollOver;
   delete this.onRelease;
}
function breakBridge()
{
   _root.camera.scene.shakeScene(10);
   bridge.gotoAndPlay(3);
   b1.id = "nohit";
   b2.id = "nohit";
   b3.id = "nohit";
   b4.id = "nohit";
   b5.id = "nohit";
   if(char.currentHit == b1 || char.currentHit == b2 || char.currentHit == b3 || char.currentHit == b4 || char.currentHit == b5)
   {
      char.currentHit = null;
      char.ground = baseGround;
   }
}
function setBridgePlats()
{
   bf1.id = "hit";
   bf2.id = "hit";
   bf3.id = "hit";
   bf4.id = "hit";
   bf5.id = "hit";
   bf6.id = "hit";
   bf7.id = "hit";
   bf8.id = "hit";
}
function breakBranch()
{
   _root.camera.scene.shakeScene(10);
   wolf2.wolf.gotoAndPlay("fall");
   c1.id = "nohit";
   bPlat1.id = "nohit";
   bPlat2.id = "nohit";
   v1.id = "hit";
   v2.id = "hit";
   v3.id = "hit";
   char.ground = baseGround;
   char.currentHit = null;
   char.airControl = false;
   char.mouseFollow = false;
   char.hurting = true;
   char.jumping = true;
   char.charState = "jump";
   char.avatar.gotoAndPlay("hurt");
   char.spin = -12;
   char.vSpeed = -15;
   char.speed = -5;
   var logSpeedX = -5;
   var logSpeedY = 0;
   log.onEnterFrame = function()
   {
      if(logSpeedY < 25)
      {
         logSpeedY++;
      }
      this._y += logSpeedY;
      this._x += logSpeedX;
      this._rotation += 10;
      if(this._y > baseGround + 200)
      {
         this._visible = false;
         _root.takeClick._visible = false;
         _root.pickedItem = logNum;
         _root.popup("getcard.swf");
         char.avatar.getItem(logNum);
         hiding = false;
         char.avatar.completeEvent("vampire_logFell");
         delete this.onEnterFrame;
      }
   };
   var wolfSpeedY = -3;
   wolf2.onEnterFrame = function()
   {
      if(wolfSpeedY < 28)
      {
         wolfSpeedY += 1.5;
      }
      this.wolfFall._rotation += 10;
      this._y += wolfSpeedY;
      this._x -= 5;
      if(this._y > baseGround + 200)
      {
         this._visible = true;
         delete this.onEnterFrame;
      }
   };
}
function shakeScene(s)
{
   shake = s;
   doShake = true;
   branch.onEnterFrame = function()
   {
      if(shake <= 0)
      {
         delete branch.onEnterFrame;
         return undefined;
      }
      if(doShake)
      {
         _root.camera.scene._y = shake;
         doShake = false;
         shake--;
      }
      else
      {
         _root.camera.scene._y = 0;
         doShake = true;
      }
   };
}
baseGround = 1710;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Clifface";
roomNo = 606;
vampireNovelNum = 410;
crowbarNum = 411;
glassEyeNum = 412;
armoryKeyNum = 413;
crossbowNum = 414;
notebookNum = 415;
garlicNum = 416;
wolfsbaneNum = 417;
mandrakeNum = 418;
amuletNum = 419;
logNum = 420;
rootBookNum = 421;
syringeNum = 422;
cageKeyNum = 423;
bucketNum = 424;
medalNum = 1025;
loadSharedContent();
loadDay2Content();
var hiding = false;
var tempCharEF;
var w3Growling = false;
var bridgeIsCut = false;
var sayHidingLine = false;
wolf2._visible = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(1);
branch.onRollOver = function()
{
   _root.useArrow();
};
branch.onPress = function()
{
   this.gotoAndPlay("bendUp");
};
branch.onRelease = branch.onReleaseOutside = function()
{
   this.gotoAndPlay("bendDown");
};
var doShake = false;
var shake = 0;
