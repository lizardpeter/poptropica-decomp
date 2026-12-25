function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandWoodland/assets/sharedContent.swf");
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11390076, 3957004, "squint", "shadyCop", "TT_elf2", "TT_elf2", "bald", "TT_elf1", "TT_elf1", 1, "TT_elfKnife", "TT_elf1", "TT_elf1");
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11390076, 3957004, "squint", "shadyCop", "TT_elf2", "TT_elf2", "bald", "TT_elf1", "TT_elf1", 1, "TT_elfKnife", "TT_elf1", "TT_elf1");
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11390076, 3957004, "squint", "shadyCop", "TT_elf2", "TT_elf2", "bald", "TT_elf1", "TT_elf1", 1, "TT_elfKnife", "TT_elf1", "TT_elf1");
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11390076, 3957004, "squint", "shadyCop", "TT_elf2", "TT_elf2", "bald", "TT_elf1", "TT_elf1", 1, "TT_elfKnife", "TT_elf1", "TT_elf1");
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11390076, 3957004, "squint", "shadyCop", "TT_elf2", "TT_elf2", "bald", "TT_elf1", "TT_elf1", 1, "TT_elfKnife", "TT_elf1", "TT_elf1");
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11390076, 3957004, "squint", "shadyCop", "TT_elf2", "TT_elf2", "bald", "TT_elf1", "TT_elf1", 1, "TT_elfKnife", "TT_elf1", "TT_elf1");
   char6.avatar.nextFrame();
   char7.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11390076, 3957004, "squint", "shadyCop", "TT_elf2", "TT_elf2", "bald", "TT_elf1", "TT_elf1", 1, "TT_elfKnife", "TT_elf1", "TT_elf1");
   char7.avatar.nextFrame();
   char8.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11390076, 3957004, "squint", "shadyCop", "TT_elf2", "TT_elf2", "bald", "TT_elf1", "TT_elf1", 1, "TT_elfKnife", "TT_elf1", "TT_elf1");
   char8.avatar.nextFrame();
   char9.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11390076, 3957004, "squint", "shadyCop", "TT_elf2", "TT_elf2", "bald", "TT_elf1", "TT_elf1", 1, "TT_elfKnife", "TT_elf1", "TT_elf1");
   char9.avatar.nextFrame();
   char10.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 11390076, 3957004, "squint", "shadyCop", "TT_elf2", "TT_elf2", "bald", "TT_elf1", "TT_elf1", 1, "TT_elfKnife", "TT_elf1", "TT_elf1");
   char10.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   if(char.avatar.checkItem(medalNum))
   {
      vine7FirstCut = true;
      day2 = true;
   }
   else if(char.avatar.checkItem(rune2Num))
   {
      vine7FirstCut = true;
      rune._visible = false;
   }
   if(day2)
   {
      webHole.gotoAndStop(2);
      webHoleExit._visible = true;
      for(_loc4_ = 1; _loc4_ < 11; _loc4_++)
      {
         _loc3_ = this["char" + _loc4_];
         delete _loc3_.onEnterFrame;
         delete _loc3_.onRollOver;
         delete _loc3_.onPress;
         _loc3_.avatar.stop();
         _loc3_._visible = false;
      }
      if(!char.avatar.checkEvent("woodland_gotShard2"))
      {
         if(char.avatar.checkItem(shardsNum))
         {
            shard.hit.onRollOver = _root.useArrow;
            shard.hit.onRelease = function()
            {
               char.clickClipTarget(shard);
            };
            shard.hit.onEnterFrame = function()
            {
               if(this.hitTest(char.hit))
               {
                  char.avatar.completeEvent("woodland_gotShard2");
                  _root.pickedItem = shardsNum;
                  _root.popup("getcard.swf");
                  this._parent._visible = false;
                  delete this.onRollOver;
                  delete this.onRelease;
                  delete this.onEnterFrame;
               }
            };
         }
         else
         {
            shard.id = "hit";
            shard.item = shardsNum;
            shard.funcName = "itemHit";
            shard.getItemFunction = function()
            {
               char.avatar.completeEvent("woodland_gotShard2");
               setupBees();
            };
            shard.hit.onRollOver = _root.useArrow;
            shard.hit.onRelease = function()
            {
               char.clickClipTarget(shard);
            };
         }
      }
      else if(!char.avatar.checkEvent("woodland_gotShard2"))
      {
         shard.hit.onRollOver = _root.useArrow;
         shard.hit.onRelease = function()
         {
            char.clickClipTarget(shard);
            shard.targetFunction = function()
            {
               setupBees();
               char.avatar.completeEvent("woodland_gotShard2");
               shard._visible = false;
               _root.popup("inventory.swf", true);
            };
         };
      }
      else
      {
         setupBees();
         shard._visible = false;
      }
   }
   else
   {
      webHoleExit._visible = false;
      char9.runMaxSpeed = 12;
      char9.climbSpeed = 6;
      char9.checkHits = true;
      char10.runMaxSpeed = 12;
      char10.climbSpeed = 5;
      delete char9.onRollOver;
      delete char9.onPress;
      delete char10.onRollOver;
      delete char10.onPress;
      for(_loc4_ = 1; _loc4_ < 9; _loc4_++)
      {
         _loc3_ = this["char" + _loc4_];
         delete _loc3_.onEnterFrame;
         delete _loc3_.onRollOver;
         delete _loc3_.onPress;
         _loc3_.avatar.foot1._x += 1;
         _loc3_.avatar.foot2._x += 40;
         _loc3_.avatar.foot1._y -= 20;
         _loc3_.avatar.foot2._y -= 20;
      }
      shard._visible = false;
   }
   this.onEnterFrame = mainOnEF;
}
function init2()
{
}
function mainOnEF()
{
   if(!day2)
   {
      checkVines();
      checkClimbingVine1();
      runEnemies();
   }
   checkFall();
}
function runEnemies()
{
   if(chaser1Started)
   {
      if(char9.hit.hitTest(char.hit))
      {
         if(char.currentSpecialHit)
         {
            char.climbOff();
         }
         char.enemyHit(char, -2, -15, -15, "ouch");
         char.ground = baseGround;
         char.currentHit = null;
         chaser1Started = false;
         chaser1Active = false;
         char9.clickTarget(2752, 1682);
      }
      if(char._x > 2016 && chaser1Started)
      {
         char9.clickTarget(char._x, char._y);
      }
      if(chaser1Active)
      {
         if(char9._y > 1440)
         {
            chaser1Started = false;
            chaser1Active = false;
            char9.clickTarget(2752, 1682);
         }
      }
      else if(char9._y < 1440)
      {
         char9.climbSpeed = 9;
         chaser1Active = true;
      }
   }
   else if(char.currentSpecialHit == chaser1Hit)
   {
      chaser1Started = true;
      char9.climbSpeed = 16;
   }
   if(chaser2Started && char10._visible)
   {
      if(char10.hit.hitTest(char.hit))
      {
         if(char.currentSpecialHit)
         {
            char.climbOff();
         }
         char.enemyHit(char, -2, -15, -15, "ouch");
         char.ground = baseGround;
         char.currentHit = null;
         chaser2Started = false;
         chaser2Active = false;
         char10.clickTarget(683, 1420);
      }
      if(char._x < 1856 && chaser2Started)
      {
         char10.clickTarget(char._x, char._y);
      }
      if(chaser2Active)
      {
         if(char10._y > 1580)
         {
            chaser2Started = false;
            chaser2Active = false;
            delete char10.onEnterFrame;
            char10._visible = false;
         }
      }
      else if(char10._y < 1300)
      {
         chaser2Active = true;
      }
   }
   else if(char.currentSpecialHit == chaser2Hit || char.currentHit == chaser2Plat)
   {
      chaser2Started = true;
      char10.checkHits = true;
   }
}
function checkClimbingVine1()
{
   if(!vine7FirstCut)
   {
      if(char.currentSpecialHit == vine1Hit && char._y < 890)
      {
         delete char1.avatar.onEnterFrame;
         char1.avatar.gotoAndPlay("stand");
         vine1Hit.id = "nohit";
         vine1.gotoAndPlay("fall");
         char.climbOff();
         char.hurting = true;
         char.spin = 12;
         wait = 0;
         vine1.onEnterFrame = function()
         {
            wait++;
            if(wait > 300)
            {
               vine1.gotoAndPlay("growBack");
               vine1Hit.id = "hit";
               vine1Running = false;
               delete this.onEnterFrame;
            }
         };
      }
   }
}
function checkFall()
{
   if(belowScene == false)
   {
      if(char._y == baseGround)
      {
         _root.takeClick._visible = true;
         belowScene = true;
         char.mouseFollow = false;
         char.airControl = false;
         char._visible = false;
         chaser1Started = false;
         chaser1Active = false;
         char9.clickTarget(2752, 1682);
         wallRight.id = "nohit";
         char.clickClipTarget(startTarget);
         startTarget.targetFunction = function()
         {
            char._visible = true;
            char.clickClipTarget(startTarget2);
            startTarget2.targetFunction = function()
            {
               _root.takeClick._visible = false;
               belowScene = false;
               wallRight.id = "hit";
            };
         };
      }
   }
}
function checkVines() /*: 6 */
{
   for(var _loc3_ = 1; _loc3_ < 9; _loc3_++)
   {
      _loc4_ = this["vine" + _loc3_];
      _loc4_.num = _loc3_;
      if(char.currentSpecialHit == _loc4_.vineHit && _root.camera.scene["vine" + _loc3_ + "Running"] == false)
      {
         _loc4_.gotoAndPlay(2);
         this["vine" + _loc3_ + "Running"] = true;
         var wait = 0;
         var offset = 2;
         _loc4_.elf.avatar.gotoAndPlay("climb");
         _loc4_.elf.avatar.onEnterFrame = function()
         {
            if(this._currentframe % offset == 0)
            {
               if(offset == 1)
               {
                  offset = 2;
               }
               else
               {
                  offset = 1;
               }
               this.nextFrame();
            }
         };
         _loc4_.onEnterFrame = function()
         {
            wait++;
            var _loc3_ = 70;
            if(this == vine7 && _root.camera.scene.vine7FirstCut == false)
            {
               _loc3_ = 3;
               setupRune();
            }
            if(wait > _loc3_)
            {
               delete this.elf.avatar.onEnterFrame;
               this.elf.avatar.gotoAndPlay("stand");
               this.vineHit.id = "nohit";
               this.gotoAndPlay("fall");
               if(char.currentSpecialHit == this.vineHit)
               {
                  char.climbOff();
                  char.hurting = true;
                  char.spin = 12;
               }
               if(char9.currentSpecialHit == this.vineHit)
               {
                  char9.climbOff();
                  char9.hurting = true;
                  char9.spin = 12;
               }
               wait = 0;
               this.onEnterFrame = function()
               {
                  wait++;
                  if(wait > 300)
                  {
                     this.gotoAndPlay("growBack");
                     this.vineHit.id = "hit";
                     _root.camera.scene["vine" + this.num + "Running"] = false;
                     if(this == vine7)
                     {
                        _root.camera.scene.vine7FirstCut = true;
                     }
                     delete this.onEnterFrame;
                  }
               };
            }
         };
      }
   }
}
function setupRune()
{
   _root.takeClick._visible = true;
   char.mouseFollow = false;
   char.airControl = false;
   char.clickClipTarget(runeTarget);
   runeTarget.targetFunction = function()
   {
      char._xscale = 100;
      rune.funcName = "itemHit";
      rune.item = rune2Num;
      rune.id = "hit";
      rune.onRollOver = _root.useArrow;
      rune.onRelease = function()
      {
         char.clickClipTarget(this);
      };
      rune.onRelease();
      _root.takeClick._visible = false;
   };
}
function setupBees()
{
   var wait = 0;
   beeCont.onEnterFrame = function()
   {
      wait++;
      if(wait > 90)
      {
         delete this.onEnterFrame;
         setupBees2();
      }
   };
}
function setupBees2() /*: 4 */
{
   var init_x = 1222;
   var init_y = 123;
   var initRange = 40;
   var counter = 0;
   beeCont.onEnterFrame = function()
   {
      if(counter < 30)
      {
         _root.trc(counter);
         _loc3_ = beeCont.attachMovie("bee", "b" + counter, beeCont.getNextHighestDepth());
         _loc3_._x = Math.random() * initRange + init_x - initRange / 2;
         _loc3_._y = Math.random() * initRange + init_y - initRange / 2;
         _loc3_.xSpeed = 0;
         _loc3_.ySpeed = 0;
         _loc3_.range = 20;
         _loc3_.accel = 0.5;
         _loc3_._xscale = _loc3_._yscale = 80;
         _loc3_.onEnterFrame = moveBee;
      }
      else
      {
         delete this.onEnterFrame;
      }
      counter++;
   };
}
function moveBee()
{
   this._x += this.xSpeed;
   this._y += this.ySpeed;
   this.accel = Math.random();
   if(this._x < char._x)
   {
      this.xSpeed += this.accel;
      if(this.xSpeed < 0)
      {
         this.xSpeed += 1;
      }
   }
   if(this._x > char._x)
   {
      this.xSpeed -= this.accel;
      if(this.xSpeed > 0)
      {
         this.xSpeed -= 1;
      }
   }
   if(this._y < char._y - 70)
   {
      this.ySpeed += this.accel;
      if(this.ySpeed < 0)
      {
         this.ySpeed += 1;
      }
   }
   if(this._y > char._y - 70)
   {
      this.ySpeed -= this.accel;
      if(this.ySpeed > 0)
      {
         this.ySpeed -= 1;
      }
   }
   if(Math.round(this._x / 2) == Math.round(char._x / 2) || Math.round(this._y / 2) == Math.round((char._y - 70) / 2))
   {
      this.xSpeed += Math.random() * this.range - this.range / 2;
      this.ySpeed += Math.random() * this.range - this.range / 2;
   }
   var _loc4_ = this._x + this.xSpeed - this._x;
   var _loc2_ = this._y + this.ySpeed - this._y;
   var _loc3_ = Math.atan2(_loc2_, _loc4_);
   this._rotation = _loc3_ * 180 / 3.141592653589793;
}
baseGround = 1705;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Vines";
roomNo = 623;
rune1Num = 430;
rune2Num = 431;
rune3Num = 432;
rune4Num = 433;
rune5Num = 434;
amuletNum = 435;
shardsNum = 436;
medalNum = 1026;
loadSharedContent();
var vine1Running = false;
var vine2Running = false;
var vine3Running = false;
var vine4Running = false;
var vine5Running = false;
var vine6Running = false;
var vine7Running = false;
var vine8Running = false;
vine1.vineHit = vine1Hit;
vine2.vineHit = vine2Hit;
vine3.vineHit = vine3Hit;
vine4.vineHit = vine4Hit;
vine5.vineHit = vine5Hit;
vine6.vineHit = vine6Hit;
vine7.vineHit = vine7Hit;
vine8.vineHit = vine8Hit;
vine1.elf = char1;
vine2.elf = char2;
vine3.elf = char3;
vine4.elf = char4;
vine5.elf = char5;
vine6.elf = char6;
vine7.elf = char7;
vine8.elf = char8;
var belowScene = false;
var chaser1Started = false;
var chaser1Active = false;
var chaser2Started = false;
var chaser2Active = false;
var vine7FirstCut = false;
var day2 = false;
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.loadSceneChars(10);
