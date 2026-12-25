function loadSharedContent()
{
   createEmptyMovieClip("sharedContent",getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWoodland/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0,0,0,0,"specific",1,"undefined",11390076,3957004,"squint","shadyCop","TT_elf2","TT_elf2","bald","TT_elf1","TT_elf1",1,"TT_elfKnife","TT_elf1","TT_elf1");
   char1.avatar.nextFrame();
   char2.createNPC(0,0,0,0,"specific",1,"undefined",11390076,3957004,"squint","shadyCop","TT_elf2","TT_elf2","bald","TT_elf1","TT_elf1",1,"TT_elfKnife","TT_elf1","TT_elf1");
   char2.avatar.nextFrame();
   char3.createNPC(0,0,0,0,"specific",1,"undefined",11390076,3957004,"squint","shadyCop","TT_elf2","TT_elf2","bald","TT_elf1","TT_elf1",1,"TT_elfKnife","TT_elf1","TT_elf1");
   char3.avatar.nextFrame();
   char4.createNPC(0,0,0,0,"specific",1,"undefined",11390076,3957004,"squint","shadyCop","TT_elf2","TT_elf2","bald","TT_elf1","TT_elf1",1,"TT_elfKnife","TT_elf1","TT_elf1");
   char4.avatar.nextFrame();
   char5.createNPC(0,0,0,0,"specific",1,"undefined",11390076,3957004,"squint","shadyCop","TT_elf2","TT_elf2","bald","TT_elf1","TT_elf1",1,"TT_elfKnife","TT_elf1","TT_elf1");
   char5.avatar.nextFrame();
   char6.createNPC(0,0,0,0,"specific",1,"undefined",11390076,3957004,"squint","shadyCop","TT_elf2","TT_elf2","bald","TT_elf1","TT_elf1",1,"TT_elfKnife","TT_elf1","TT_elf1");
   char6.avatar.nextFrame();
   char7.createNPC(0,0,0,0,"specific",1,"undefined",11390076,3957004,"squint","shadyCop","TT_elf2","TT_elf2","bald","TT_elf1","TT_elf1",1,"TT_elfKnife","TT_elf1","TT_elf1");
   char7.avatar.nextFrame();
   char8.createNPC(0,0,0,0,"specific",1,"undefined",11390076,3957004,"squint","shadyCop","TT_elf2","TT_elf2","bald","TT_elf1","TT_elf1",1,"TT_elfKnife","TT_elf1","TT_elf1");
   char8.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   char1.startX = char5.startX = 115;
   char2.startX = char6.startX = 253;
   char3.startX = char7.startX = 387;
   char4.startX = char8.startX = 528;
   if(char.avatar.checkItem(medalNum))
   {
      day2 = true;
   }
   var _loc4_;
   var _loc2_;
   var _loc3_;
   if(day2)
   {
      _loc4_ = 0;
      while(_loc4_ < 8)
      {
         _loc2_ = this["char" + (_loc4_ + 1)];
         delete _loc2_.onEnterFrame;
         delete _loc2_.onRollOver;
         delete _loc2_.onPress;
         _loc2_.avatar.stop();
         _loc2_._visible = false;
         _loc2_._x = -400;
         _loc4_ = _loc4_ + 1;
      }
      this.onEnterFrame = function()
      {
         if(char.currentSpecialHit)
         {
            canopyExit._x = char._x;
         }
         if(char._y == baseGround || v1End._y > baseGround && v2End._y > baseGround && v3End._y > baseGround && v4End._y > baseGround && char.currentHit == startPlat)
         {
            doLose();
            delete this.onEnterFrame;
         }
      };
   }
   else
   {
      v1Hit.startY = v1Hit._y;
      v2Hit.startY = v2Hit._y;
      v3Hit.startY = v3Hit._y;
      v4Hit.startY = v4Hit._y;
      _loc4_ = 0;
      while(_loc4_ < 4)
      {
         _loc2_ = this["char" + (_loc4_ + 1)];
         _loc2_.vineArray = this["v" + (_loc4_ + 1) + "Array"];
         _loc2_.hitClip = this["v" + (_loc4_ + 1) + "Hit"];
         _loc2_.vineEnd = this["v" + (_loc4_ + 1) + "End"];
         _loc2_.targ = this["v" + (_loc4_ + 1) + "Target"];
         _loc2_.elf = this["char" + (_loc4_ + 5)];
         _loc2_.checkHits = true;
         _loc2_.cutting = false;
         _loc2_.active = true;
         delete _loc2_.onRollOver;
         delete _loc2_.onPress;
         _loc2_.ground = baseGround;
         _loc2_.climbSpeed = 0;
         _loc2_.stopTarg = randRange(0,3);
         if(_loc2_ == char4)
         {
            if(char1.stopTarg == char2.stopTarg && char1.stopTarg == char3.stopTarg)
            {
               char4.stopTarg = char1.stopTarg + 2;
            }
         }
         _loc2_.targ._y = _loc2_.vineArray[_loc2_.stopTarg]._y;
         _loc2_.clickClipTarget(_loc2_.targ);
         _loc2_.doing = "climbing";
         _loc4_ = _loc4_ + 1;
      }
      _loc4_ = 5;
      while(_loc4_ < 9)
      {
         _loc3_ = this["char" + _loc4_];
         delete _loc3_.onEnterFrame;
         delete _loc3_.onRollOver;
         delete _loc3_.onPress;
         _loc3_.elf = this["char" + (_loc4_ - 4)];
         _loc3_.avatar.gotoAndPlay("climb");
         _loc3_.onEnterFrame = elfEF;
         _loc4_ = _loc4_ + 1;
      }
      this.onEnterFrame = mainEF;
   }
}
function init2()
{
}
function mainEF()
{
   var _loc3_ = 0;
   var _loc2_;
   var _loc4_;
   while(_loc3_ < 4)
   {
      _loc2_ = this["char" + (_loc3_ + 1)];
      if(_loc2_.active)
      {
         if(_loc2_.doing == "climbing")
         {
            if(Math.abs(_loc2_.targ._y - _loc2_._y) < 20)
            {
               _loc2_.doing = "cutting";
            }
         }
         else if(char.currentSpecialHit == _loc2_.hitClip)
         {
            if(_loc2_.doing == "cutting")
            {
               if(!_loc2_.cutting)
               {
                  if(char._y < _loc2_._y + 300)
                  {
                     if(char._y < _loc2_._y)
                     {
                        aquireNewTarget(_loc2_);
                     }
                     else
                     {
                        _loc2_.climbSpeed = 0;
                        cutVine(_loc2_);
                        _loc2_.cutting = true;
                     }
                  }
               }
            }
            if(_loc2_.doing == "waiting")
            {
               if(char._y < _loc2_._y - 300)
               {
                  aquireNewTarget(_loc2_);
               }
            }
         }
         if(!_loc2_.cutting)
         {
            if(_loc2_.hit.hitTest(char.hit))
            {
               if(char.currentSpecialHit)
               {
                  char.climbOff();
                  tempOff(_loc2_.hitClip);
               }
               _loc2_.doing = "climbing";
               _loc4_ = randRange(-10,10);
               char.enemyHit(char,-2,-15,_loc4_,"ouch");
               char.ground = baseGround;
               char.currentHit = null;
            }
         }
      }
      _loc3_ = _loc3_ + 1;
   }
   if(char._y == baseGround || v1End._y > baseGround && v2End._y > baseGround && v3End._y > baseGround && v4End._y > baseGround && char.currentHit == startPlat)
   {
      doLose();
      delete this.onEnterFrame;
   }
   if(char.currentSpecialHit)
   {
      canopyExit._x = char._x;
   }
}
function elfEF()
{
   this._y = this.elf._y - 105;
   if(this._y < 30)
   {
      this.elf.active = false;
   }
   if(this._y > 4500)
   {
      this.elf.active = false;
      this.elf._visible = false;
      this._visible = false;
   }
   if(this.elf.doing == "cutting" || this.elf.doing == "waiting")
   {
      this.elf.checkHits = false;
      this.elf._x = -400;
      this._x = this.startX;
      this.elf._visible = false;
      this._visible = true;
   }
   else
   {
      this._x = -400;
      this.elf._x = this.startX;
      this.elf.checkHits = true;
      this.elf._visible = true;
      this._visible = false;
   }
   if(this.elf.doing == "climbing")
   {
      if(this.elf.climbSpeed < 12)
      {
         this.elf.climbSpeed += 0.25;
      }
   }
}
function cutVine(c)
{
   var vineStartX = c.vineArray[0]._x;
   var wait = 0;
   c.hitClip.onEnterFrame = function()
   {
      c.elf.avatar.nextFrame();
      var _loc2_ = randRange(-2,2);
      var _loc1_ = 0;
      while(_loc1_ < 10)
      {
         c.vineArray[_loc1_]._x = vineStartX + _loc2_;
         _loc1_ = _loc1_ + 1;
      }
      wait++;
      if(wait > 20)
      {
         c.hitClip._y = c.hitClip.startY - (c.stopTarg + 1) * 450 - 125;
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            c.vineArray[_loc1_]._x = vineStartX;
            _loc1_ = _loc1_ + 1;
         }
         _loc1_ = 0;
         while(_loc1_ < c.stopTarg + 1)
         {
            dropVine(c.vineArray[_loc1_]);
            _loc1_ = _loc1_ + 1;
         }
         dropVine(c.vineEnd);
         c.doing = "waiting";
         c.cutting = false;
         c.elf.avatar.gotoAndPlay("climb");
         delete c.hitClip.onEnterFrame;
      }
   };
}
function aquireNewTarget(c)
{
   c.doing = "climbing";
   var _loc3_;
   var _loc4_;
   if(_loc3_ + 1 <= c.vineArray.length - 1)
   {
      _loc3_ = c.stopTarg + 1;
   }
   else
   {
      _loc3_ = c.vineArray.length - 1;
   }
   if(_loc3_ + 2 <= c.vineArray.length - 1)
   {
      _loc4_ = _loc3_ + 2;
   }
   else
   {
      _loc4_ = c.vineArray.length - 1;
   }
   c.stopTarg = randRange(_loc3_,_loc4_);
   c.targ._y = c.vineArray[c.stopTarg]._y;
   c.clickClipTarget(c.targ);
   c.reachedTargetFunction = function()
   {
      this.doing = "cutting";
   };
}
function tempOff(vhit)
{
   vhit.id = "nohit";
   var wait = 0;
   vhit.onEnterFrame = function()
   {
      wait++;
      if(wait > 15)
      {
         this.id = "hit";
         char.hurting = false;
         delete this.onEnterFrame;
      }
   };
}
function dropVine(v)
{
   var vy = 0;
   v.onEnterFrame = function()
   {
      if(vy < 40)
      {
         vy += 2;
      }
      v._y += vy;
      if(v._y > baseGround)
      {
         delete v.onEnterFrame;
      }
   };
}
function doLose()
{
   _root.trc("DO LOSE");
   char.airControl = false;
   char.mouseFollow = false;
   _root.takeClick._visible = true;
   loseWait = 0;
   createEmptyMovieClip("loseWaitClip",getNextHighestDepth());
   loseWaitClip.onEnterFrame = function()
   {
      loseWait++;
      if(loseWait > 60)
      {
         if(day2)
         {
            loseText = "Watch your step. It\'s a long way down.\nWant to try again?";
         }
         else
         {
            loseText = "Getting past those Elves can be harder than it looks! Want to try again?";
         }
         delete this.onEnterFrame;
         _root.popup("Woodland/loseScreen.swf");
      }
   };
}
function doRetry()
{
   char.loadScene("Vines2",34,4695,"Woodland");
}
function doQuit()
{
   char.loadScene("Vines",3463,411,"Woodland");
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = 5000;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Vines2";
roomNo = 631;
rune1Num = 430;
rune2Num = 431;
rune3Num = 432;
rune4Num = 433;
rune5Num = 434;
amuletNum = 435;
shardsNum = 436;
medalNum = 1026;
loadSharedContent();
var v1Array = [v1_1,v1_2,v1_3,v1_4,v1_5,v1_6,v1_7,v1_8,v1_9,v1_10];
var v2Array = [v2_1,v2_2,v2_3,v2_4,v2_5,v2_6,v2_7,v2_8,v2_9,v2_10];
var v3Array = [v3_1,v3_2,v3_3,v3_4,v3_5,v3_6,v3_7,v3_8,v3_9,v3_10];
var v4Array = [v4_1,v4_2,v4_3,v4_4,v4_5,v4_6,v4_7,v4_8,v4_9,v4_10];
var day2 = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(8);
