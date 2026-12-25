function loadSharedContent()
{
   createEmptyMovieClip("sharedContent", getNextHighestDepth());
   sharedContent.loadMovie("scenes/islandGameShow/assets/sharedContent.swf");
}
function sharedContentLoaded()
{
   sharedContent.loadAsRobots([char1, char2, char3, char4, char5, char6, char7, char8, char9, char10]);
   _root.loadSceneChars(10);
}
function initChars()
{
   char.createBackPlayer();
   char.avatar.nextFrame();
   char1.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 16777215, 1, 1, 1, 1, 1, "GSyoshiBowling", 1, 1, 1, 1, 1);
   char1.avatar.nextFrame();
   char2.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 16777215, 1, 1, 1, 1, 1, "GSyoshiBowling", 1, 1, 1, 1, 1);
   char2.avatar.nextFrame();
   char3.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 16777215, 1, 1, 1, 1, 1, "GSyoshiBowling", 1, 1, 1, 1, 1);
   char3.avatar.nextFrame();
   char4.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 16777215, 1, 1, 1, 1, 1, "GSyoshiBowling", 1, 1, 1, 1, 1);
   char4.avatar.nextFrame();
   char5.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 16777215, 1, 1, 1, 1, 1, "GSyoshiBowling", 1, 1, 1, 1, 1);
   char5.avatar.nextFrame();
   char6.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 16777215, 1, 1, 1, 1, 1, "GSyoshiBowling", 1, 1, 1, 1, 1);
   char6.avatar.nextFrame();
   char7.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 16777215, 1, 1, 1, 1, 1, "GSyoshiBowling", 1, 1, 1, 1, 1);
   char7.avatar.nextFrame();
   char8.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 16777215, 1, 1, 1, 1, 1, "GSyoshiBowling", 1, 1, 1, 1, 1);
   char8.avatar.nextFrame();
   char9.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 16777215, 1, 1, 1, 1, 1, "GSyoshiBowling", 1, 1, 1, 1, 1);
   char9.avatar.nextFrame();
   char10.createNPC(0, 0, 0, 0, "specific", 1, "undefined", 0, 16777215, 1, 1, 1, 1, 1, "GSyoshiBowling", 1, 1, 1, 1, 1);
   char10.avatar.nextFrame();
   _root.nextFrame();
}
function init()
{
   _root.navBar._visible = false;
   timer.pinsLeft._visible = false;
   timer.left._visible = false;
   timer.winner._visible = false;
   char.avatar.overshirtFrame = "GSbowlingBall";
   char.avatar.setParts();
   charEF = char.onEnterFrame;
   for(var _loc2_ = 0; _loc2_ < totalPins; _loc2_++)
   {
      pinsArray[_loc2_].checkHits = true;
      pinsArray[_loc2_].canRun = true;
      pinsArray[_loc2_].num = _loc2_ + 1;
      pinsArray[_loc2_].maxSpeed = pinsArray[_loc2_].runMaxSpeed - 8;
      pinsArray[_loc2_].alive = true;
      delete pinsArray[_loc2_].onRollOver;
      delete pinsArray[_loc2_].onPress;
   }
   delete char.onEnterFrame;
}
function init2()
{
}
function startGame()
{
   char.onEnterFrame = charEF;
   timer.onEnterFrame = timerEF;
   _root.camera.scene.onEnterFrame = onEF;
}
function gameOver(winState)
{
   _root.trc("Game Over");
   if(winState == "win")
   {
      char.avatar.FunBrain_so.data.yoshi3 = 1;
   }
   else
   {
      char.avatar.FunBrain_so.data.yoshi3 = 2;
   }
   var wait = 0;
   _root.camera.scene.onEnterFrame = function()
   {
      wait++;
      if(wait > 90)
      {
         char.loadScene("YoshiGameShow", 1244, 1306, "GameShow");
         delete _root.camera.scene.onEnterFrame;
      }
   };
}
function timerEF()
{
   timer._x = -_root.camera._x;
   timer._y = -_root.camera._y;
}
function onEF()
{
   time += timerNum;
   var _loc1_ = Math.floor(totalTime - time);
   if(_loc1_ > 59)
   {
      timer.mins.text = "1:";
      if(_loc1_ > 59 && _loc1_ < 70)
      {
         timer.secs.text = "0" + String(_loc1_ - 60);
      }
      else
      {
         timer.secs.text = _loc1_ - 60;
      }
   }
   else
   {
      timer.mins.text = "0:";
      if(_loc1_ >= 0 && _loc1_ < 10)
      {
         timer.secs.text = "0" + String(_loc1_);
      }
      else
      {
         timer.secs.text = _loc1_;
      }
   }
   if(_loc1_ == 0)
   {
      gameOver("lose");
   }
   pinEF();
}
function pinEF()
{
   if(counter % 20 == 0)
   {
      for(_loc3_ = 0; _loc3_ < totalPins; _loc3_++)
      {
         if(pinsArray[_loc3_].alive)
         {
            pinsArray[_loc3_].clickTarget(pArray[_loc3_]._x, pArray[_loc3_]._y);
         }
      }
   }
   for(var _loc4_ = 0; _loc4_ < totalPins; _loc4_++)
   {
      _loc2_ = pinsArray[_loc4_];
      _loc5_ = pArray[_loc4_];
      if(_loc2_.alive)
      {
         if(_loc2_._y < _loc5_._y)
         {
            if(_loc2_.currentHit != null)
            {
               _loc2_.ground = baseGround;
               _loc2_.currentHit = null;
            }
         }
         if(_loc2_.charState == "jump" && _loc2_.vSpeed < 0)
         {
            _loc2_.checkHits = false;
         }
         else
         {
            _loc2_.checkHits = true;
         }
         if(Math.abs(_loc5_._x - char._x) < 400 && Math.abs(_loc5_._y - char._y) < 400)
         {
            moveTarget(_loc2_);
         }
         if(!char.hurting)
         {
            if(Math.abs(_loc2_._x - char._x) < 25 && Math.abs(_loc2_._y - char._y) < 25)
            {
               _loc2_.alive = false;
               delete _loc2_.onEnterFrame;
               _loc2_.vSpeed = -20;
               if(char._x < _loc2_._x)
               {
                  _loc2_.speed = 15;
               }
               else
               {
                  _loc2_.speed = -15;
               }
               _loc2_.onEnterFrame = pinFall;
               _loc2_.avatar.gotoAndPlay("dizzy");
               if(timer.bowl._visible)
               {
                  timer.bowl._visible = false;
                  timer.pinsLeft._visible = true;
                  timer.left._visible = true;
               }
               pinsLeft--;
               timer.pinsLeft.text = pinsLeft;
               char.airControl = false;
               char.mouseFollow = false;
               _root.showSound("boom", char._x, char._y, 4);
               char.hurting = true;
               char.ground = baseGround;
               char.jumping = true;
               char.charState = "jump";
               char.avatar.gotoAndPlay("hurt");
               char.spin = -12;
               char.vSpeed = -20;
               if(char._x < _loc2_._x)
               {
                  char.speed = -30;
               }
               else
               {
                  char.speed = 30;
               }
               if(pinsLeft == 0)
               {
                  timer.left._visible = false;
                  timer.pinsLeft._visible = false;
                  timer.winner._visible = true;
                  gameOver("win");
               }
            }
         }
      }
   }
   if(char.hurting)
   {
      if(char.charState != "jump")
      {
         char.hurting = false;
      }
   }
   if(counter < 300)
   {
      counter++;
   }
   else
   {
      counter = 0;
   }
}
function pinFall()
{
   this.vSpeed++;
   if(this._y < baseGround)
   {
      this._y += this.vSpeed;
      this._x += this.speed;
   }
   else
   {
      this._rotation = 0;
      delete this.onEnterFrame;
   }
   if(this._x < 0 || this._x > sizeGuide._width)
   {
      this.speed *= -1;
   }
}
function moveTarget(t)
{
   var _loc2_ = randRange(0, targetsArray.length);
   this["p" + t.num]._x = targetsArray[_loc2_].x;
   this["p" + t.num]._y = targetsArray[_loc2_].y;
}
function randRange(min, max)
{
   var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
   return _loc1_;
}
baseGround = 1189;
gravity = 1.5;
leftLimit = sizeGuide._x;
rightLimit = Math.round(sizeGuide._width) + sizeGuide._x;
upLimit = sizeGuide._y;
downLimit = Math.round(sizeGuide._height) + sizeGuide._y;
sizeGuide._visible = false;
roomName = "Yoshi Task 3";
roomNo = 518;
var instructionsDepth;
var charEF;
var timerNum = 0.03225806451612903;
var time = 0;
var totalTime = 90;
var counter = 0;
var totalPins = 10;
var pinsLeft = 10;
var t1 = {x: 160, y: 515};
var t2 = {x: 440, y: 515};
var t3 = {x: 730, y: 515};
var t4 = {x: 1175, y: 516};
var t5 = {x: 131, y: 738};
var t6 = {x: 268, y: 738};
var t7 = {x: 712, y: 760};
var t8 = {x: 971, y: 760};
var t9 = {x: 1181, y: 760};
var t10 = {x: 132, y: 958};
var t11 = {x: 575, y: 958};
var t12 = {x: 360, y: 958};
var t13 = {x: 1010, y: 1012};
var t14 = {x: 1185, y: 1012};
var t15 = {x: 111, y: 1187};
var t16 = {x: 379, y: 1187};
var t17 = {x: 660, y: 1187};
var t18 = {x: 1000, y: 1187};
var t19 = {x: 1246, y: 1187};
var pinsArray = [char1, char2, char3, char4, char5, char6, char7, char8, char9, char10];
var pArray = [p1, p2, p3, p4, p5, p6, p7, p8, p9, p10];
var targetsArray = [];
for(var i = 1; i < 20; i++)
{
   targetsArray.push(this["t" + i]);
}
var availableTargetsArray = targetsArray.concat();
_root.makeBackdrop();
_root.makeBackground();
_root.makeForeground();
_root.convertToBitmap(timer.timerBG, false);
gogglesNum = 350;
toolkitNum = 351;
fanNum = 352;
nickelNum = 353;
jetRemoteNum = 354;
thumbDriveNum = 355;
brainiacsTicketNum = 356;
scaredyTicketNum = 357;
spinTicketNum = 358;
kerplunkTicketNum = 359;
yoshiTicketNum = 360;
medalNum = 1022;
loadSharedContent();
instructions.startBtn.onPress = function()
{
   this.gotoAndStop(2);
};
instructions.startBtn.onRelease = function() /*: 11 */
{
   _root.takeClick._visible = false;
   this.gotoAndStop(1);
   var _loc4_ = -_root.camera._x;
   var _loc3_ = -_root.camera._y;
   caurina.transitions.Tweener.addTween(this._parent, {_y: -210, time: 1, delay: 0.3, transition: "easeInOutSine"});
   caurina.transitions.Tweener.addTween(this._parent._parent.timer, {_x: _loc4_, _y: _loc3_, time: 1, transition: "easeInOutSine", onComplete: startGame});
};
instructions.startBtn.onRollOver = function()
{
   _root.useArrow();
   _root.pointer.gotoAndStop("pointer");
};
